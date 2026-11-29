import json
import os
import sys

import numpy as np

sys.path.insert(0, "src")

from baselines.policies import greedy_smt, no_questions
from smt_trial_matching import llm_only
from smt_trial_matching.data import load_match, patients
from smt_trial_matching.interview import LLMPatient
from smt_trial_matching.policies import ours
from smtstate.runner import run_patient
from smtstate.sim import AnswerKeySimulator


def interview(patient, trials, agent, who, budget):
    if agent == "llm_only":
        return llm_only.interview(patient, trials, budget)

    if agent == "no_questions":
        policy = no_questions
    elif agent == "greedy_smt":
        policy = greedy_smt
    elif agent == "ours":
        policy = ours

    if who == "lookup":
        sim = AnswerKeySimulator("gpt5_oracle")
        return run_patient(patient, trials, policy, sim, budget=budget)
    else:
        sim = LLMPatient()
        log = run_patient(patient, trials, sim.attach(policy), sim, budget=budget)
        log["transcript"] = sim.transcript
        return log


def verdicts_at(log, num_questions):
    # the verdicts after this many questions; if the agent stopped early, its last verdicts count
    turns = log["turns"]
    if num_questions == 0:
        return log["initial_verdicts"]
    if len(turns) == 0:
        return log["initial_verdicts"]
    if num_questions > len(turns):
        num_questions = len(turns)
    return turns[num_questions - 1]["verdicts"]


def count_correct(log, match, num_questions):
    verdicts = verdicts_at(log, num_questions)
    right = 0
    for trial_id in log["trials"]:
        said_eligible = verdicts[trial_id] == "eligible"
        if said_eligible == match[(log["qid"], trial_id)]:
            right = right + 1
    return right


def print_gap(agent, baseline, gap, redrawn_gaps):
    # the gap, the middle 95% of the redrawn gaps, and a two-sided p-value
    low = np.percentile(redrawn_gaps, 2.5)
    high = np.percentile(redrawn_gaps, 97.5)
    at_most_zero = 0
    at_least_zero = 0
    for redrawn_gap in redrawn_gaps:
        if redrawn_gap <= 0:
            at_most_zero = at_most_zero + 1
        if redrawn_gap >= 0:
            at_least_zero = at_least_zero + 1
    p_value = 2 * min(at_most_zero, at_least_zero) / len(redrawn_gaps)
    if p_value > 1:
        p_value = 1.0
    print(agent, "vs", baseline + ":", round(gap, 3), "(95% range", round(low, 3), "to", str(round(high, 3)) + "),",
          "p =", round(p_value, 3))


def main():
    # python run.py [--split dev/test] [--patient llm/lookup] [--budget 10]
    split = "dev"
    who = "llm"
    budget = 10
    for i in range(len(sys.argv)):
        if sys.argv[i] == "--split":
            split = sys.argv[i + 1]
        if sys.argv[i] == "--patient":
            who = sys.argv[i + 1]
        if sys.argv[i] == "--budget":
            budget = int(sys.argv[i + 1])

    if who == "llm":
        agents = ["no_questions", "llm_only", "ours", "greedy_smt"]
    else:
        agents = ["no_questions", "ours", "greedy_smt"]

    patient_list = patients(split)
    match = load_match()
    num_patients = len(patient_list)

    folder = "runs/" + split + "_" + who
    if not os.path.exists(folder):
        os.makedirs(folder)

    # bootstrap: each redraw picks num_patients patients at random (with repeats); every agent uses the same ones
    redraws = np.random.default_rng(0).integers(0, num_patients, size=(2000, num_patients))

    print(split, "split,", who, "patient,", budget, "questions")
    print()
    print("accuracy:")

    accuracy = {}  # agent -> accuracy after all the questions
    redrawn_accuracy = {}  # agent -> the same accuracy, for each redraw
    for agent in agents:
        logs = []
        for patient, trials in patient_list:
            logs.append(interview(patient, trials, agent, who, budget))

        file = open(folder + "/" + agent + ".jsonl", "w")
        for log in logs:
            file.write(json.dumps(log) + "\n")
        file.close()

        # how many verdicts are right for each patient, and how many trials each patient has
        correct = []
        num_trials = []
        for log in logs:
            correct.append(count_correct(log, match, budget))
            num_trials.append(len(log["trials"]))

        total_right = 0
        total_trials = 0
        for i in range(num_patients):
            total_right = total_right + correct[i]
            total_trials = total_trials + num_trials[i]
        accuracy[agent] = total_right / total_trials

        redrawn_accuracy[agent] = []
        for redraw in redraws:
            total_right = 0
            total_trials = 0
            for i in redraw:
                total_right = total_right + correct[i]
                total_trials = total_trials + num_trials[i]
            redrawn_accuracy[agent].append(total_right / total_trials)

        print(agent, round(accuracy[agent], 3))

    print()
    print("differences:")
    for baseline in ["greedy_smt", "llm_only"]:
        if baseline not in agents:
            continue
        for agent in agents:
            if agent == baseline or agent == "no_questions":
                continue
            if baseline == "llm_only" and agent != "ours":
                continue
            gap = accuracy[agent] - accuracy[baseline]
            redrawn_gaps = []
            for i in range(len(redraws)):
                redrawn_gaps.append(redrawn_accuracy[agent][i] - redrawn_accuracy[baseline][i])
            print_gap(agent, baseline, gap, redrawn_gaps)

main()
