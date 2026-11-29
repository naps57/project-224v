import argparse
import json
import sys
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "src"))
sys.path.insert(0, str(ROOT))

from baselines.policies import greedy_smt, no_questions
from smt_trial_matching import llm_only
from smt_trial_matching.data import load_match, patients
from smt_trial_matching.interview import LLMPatient
from smt_trial_matching.policies import ours
from smtstate.runner import run_patient
from smtstate.sim import AnswerKeySimulator

AGENTS = {
    "no_questions": no_questions,  # asks nothing
    "llm_only": None,  # Gemini on its own, no solver (LLM patient only)
    "greedy_smt": greedy_smt,  # the staff's baseline
    "ours": ours,
}


def interview(patient, trials, agent, who, budget):
    if agent == "llm_only":
        return llm_only.interview(patient, trials, budget)
    if who == "lookup":
        return run_patient(patient, trials, AGENTS[agent], AnswerKeySimulator("gpt5_oracle"), budget=budget)
    sim = LLMPatient()
    log = run_patient(patient, trials, sim.attach(AGENTS[agent]), sim, budget=budget)
    log["transcript"] = sim.transcript
    return log


def show_after(budget):
    # which question counts to print: 0, 5, 10, 20, 30 (up to the budget) and the budget itself
    shown = []
    for num_questions in [0, 5, 10, 20, 30]:
        if num_questions < budget:
            shown.append(num_questions)
    shown.append(budget)
    return shown


def verdicts_at(log, num_questions):
    # the verdicts after k questions; if the agent stopped early, its last verdicts stand
    turns = log["turns"]
    if num_questions == 0 or len(turns) == 0:
        return log["initial_verdicts"]
    if num_questions > len(turns):
        num_questions = len(turns)
    return turns[num_questions - 1]["verdicts"]


def correct_counts(logs, match, budget):
    # correct[i][k] = how many verdicts are right for patient i after k questions
    # trials[i] = how many trials patient i has
    correct = []
    trials = []
    for log in logs:
        row = []
        for num_questions in range(budget + 1):
            verdicts = verdicts_at(log, num_questions)
            right = 0
            for trial_id in log["trials"]:
                if (verdicts[trial_id] == "eligible") == match[(log["qid"], trial_id)]:
                    right += 1
            row.append(right)
        correct.append(row)
        trials.append(len(log["trials"]))
    return np.array(correct), np.array(trials)


def describe_gap(gap, redrawn_gaps):
    # the gap, the middle 95% of the redrawn gaps, and a two-sided p-value
    low, high = np.percentile(redrawn_gaps, [2.5, 97.5])
    p_value = 2 * min(np.mean(redrawn_gaps <= 0), np.mean(redrawn_gaps >= 0))
    if p_value > 1:
        p_value = 1.0
    if p_value < 0.001:
        p_text = "p < 0.001"
    else:
        p_text = "p = %.3f" % p_value
    return "%+.3f [%+.3f, %+.3f], %s" % (gap, low, high, p_text)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--split", choices=["dev", "test"], default="dev")
    parser.add_argument("--patient", choices=["llm", "lookup"], default="llm")
    parser.add_argument("--budget", type=int, default=10)
    args = parser.parse_args()

    if args.patient == "llm":
        agents = ["no_questions", "llm_only", "ours", "greedy_smt"]
    else:
        agents = ["no_questions", "ours", "greedy_smt"]

    patient_list = patients(args.split)
    match = load_match()
    budget = args.budget
    shown = show_after(budget)
    out = ROOT / "runs" / (args.split + "_" + args.patient)
    out.mkdir(parents=True, exist_ok=True)

    # each row is one bootstrap redraw of the patients; every agent uses the same redraws
    redraws = np.random.default_rng(0).integers(0, len(patient_list), size=(2000, len(patient_list)))

    n_pairs = 0
    for patient, trials in patient_list:
        n_pairs += len(trials)
    print(f"split {args.split} ({len(patient_list)} patients, {n_pairs} pairs), "
          f"patient {args.patient}, budget {budget}\n")
    print(f"{'policy':<24}" + "".join(f"{'k=' + str(num_questions):>8}" for num_questions in shown)
          + f"{'questions':>11}")

    accuracy = {}
    redrawn_accuracy = {}
    for agent in agents:
        logs = []
        for patient, trials in patient_list:
            logs.append(interview(patient, trials, agent, args.patient, budget))
        with open(out / (agent + ".jsonl"), "w") as file:
            for log in logs:
                file.write(json.dumps(log) + "\n")
        correct, trials = correct_counts(logs, match, budget)
        accuracy[agent] = correct.sum(0) / trials.sum()
        # the same accuracy curve for each bootstrap redraw of the patients
        rows = []
        for redraw in redraws:
            rows.append(correct[redraw].sum(0) / trials[redraw].sum())
        redrawn_accuracy[agent] = np.array(rows)

        n_turns = 0
        for log in logs:
            n_turns += len(log["turns"])
        questions = n_turns / len(patient_list)
        print(f"{agent:<24}" + "".join(f"{accuracy[agent][num_questions]:>8.3f}" for num_questions in shown)
              + f"{questions:>11.1f}", flush=True)

    # compare every agent with greedy_smt, and our agents with llm_only
    for ref in ["greedy_smt", "llm_only"]:
        if ref not in agents:
            continue
        print(f"\ndifference from {ref} [95% CI] (paired bootstrap over patients)")
        for agent in agents:
            if agent in (ref, "no_questions"):
                continue
            if ref == "llm_only" and agent != "ours":
                continue
            gap = describe_gap(accuracy[agent][budget] - accuracy[ref][budget],
                               redrawn_accuracy[agent][:, budget] - redrawn_accuracy[ref][:, budget])
            print(f"{agent:<24} k={budget}: {gap}")


if __name__ == "__main__":
    main()
