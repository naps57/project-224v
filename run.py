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


def describe_gap(gap, redrawn_gaps):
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
    if p_value < 0.001:
        p_text = "p < 0.001"
    else:
        p_text = "p = " + "%.3f" % p_value
    return "%+.3f" % gap + " [" + "%+.3f" % low + ", " + "%+.3f" % high + "], " + p_text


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

    # which question counts to show in the table
    shown = []
    for num_questions in [0, 5, 10, 20, 30]:
        if num_questions < budget:
            shown.append(num_questions)
    shown.append(budget)

    folder = "runs/" + split + "_" + who
    if not os.path.exists(folder):
        os.makedirs(folder)

    # bootstrap: each redraw picks num_patients patients at random (with repeats); every agent uses the same ones
    redraws = np.random.default_rng(0).integers(0, num_patients, size=(2000, num_patients))

    num_pairs = 0
    for patient, trials in patient_list:
        num_pairs = num_pairs + len(trials)
    print("split " + split + " (" + str(num_patients) + " patients, " + str(num_pairs) + " pairs), patient "
          + who + ", budget " + str(budget) + "\n")
    header = "policy".ljust(24)
    for num_questions in shown:
        header = header + ("k=" + str(num_questions)).rjust(8)
    header = header + "questions".rjust(11)
    print(header)

    accuracy = {}  # agent -> accuracy after 0, 1, ..., budget questions
    redrawn_accuracy = {}  # agent -> accuracy at the budget, for each redraw
    for agent in agents:
        logs = []
        for patient, trials in patient_list:
            logs.append(interview(patient, trials, agent, who, budget))

        file = open(folder + "/" + agent + ".jsonl", "w")
        for log in logs:
            file.write(json.dumps(log) + "\n")
        file.close()

        # correct[i][k] = how many verdicts are right for patient i after k questions
        correct = []
        num_trials = []
        for log in logs:
            row = []
            for num_questions in range(budget + 1):
                row.append(count_correct(log, match, num_questions))
            correct.append(row)
            num_trials.append(len(log["trials"]))

        total_trials = 0
        for n in num_trials:
            total_trials = total_trials + n
        accuracy[agent] = []
        for num_questions in range(budget + 1):
            total_right = 0
            for i in range(num_patients):
                total_right = total_right + correct[i][num_questions]
            accuracy[agent].append(total_right / total_trials)

        redrawn_accuracy[agent] = []
        for redraw in redraws:
            total_right = 0
            total_trials_redrawn = 0
            for i in redraw:
                total_right = total_right + correct[i][budget]
                total_trials_redrawn = total_trials_redrawn + num_trials[i]
            redrawn_accuracy[agent].append(total_right / total_trials_redrawn)

        num_turns = 0
        for log in logs:
            num_turns = num_turns + len(log["turns"])
        questions = num_turns / num_patients
        line = agent.ljust(24)
        for num_questions in shown:
            line = line + ("%.3f" % accuracy[agent][num_questions]).rjust(8)
        line = line + ("%.1f" % questions).rjust(11)
        print(line)

    # compare every agent with greedy_smt, and ours with llm_only
    for baseline in ["greedy_smt", "llm_only"]:
        if baseline not in agents:
            continue
        print("\ndifference from " + baseline + " [95% CI] (paired bootstrap over patients)")
        for agent in agents:
            if agent == baseline or agent == "no_questions":
                continue
            if baseline == "llm_only" and agent != "ours":
                continue
            gap = accuracy[agent][budget] - accuracy[baseline][budget]
            redrawn_gaps = []
            for i in range(len(redraws)):
                redrawn_gaps.append(redrawn_accuracy[agent][i] - redrawn_accuracy[baseline][i])
            print(agent.ljust(24) + " k=" + str(budget) + ": " + describe_gap(gap, redrawn_gaps))


main()
