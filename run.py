# Runs every agent on the patients and prints how accurate each one is.
#
#   python run.py                       # dev patients, LLM patient
#   python run.py --split test          # test patients
#   python run.py --patient lookup      # answer-key lookup instead of the LLM patient (no API key needed)
#   python run.py --ablations           # also run ours without the value score
#
# Each agent asks each patient up to 10 questions using the staff's runner (smtstate/runner.py). After every
# question we count how many trial verdicts are right (an undecided trial counts as eligible). Then we compare
# agents with a paired bootstrap: redraw the patients at random 2000 times and see how much the gap moves.
# Logs go to runs/<split>_<patient>/.

import argparse
import json
import os
import sys
from multiprocessing import Pool
from pathlib import Path

import numpy as np

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "src"))
sys.path.insert(0, str(ROOT))

from baselines.policies import greedy_smt, no_questions
from smt_trial_matching import llm_only
from smt_trial_matching.data import load_gold, patients
from smt_trial_matching.interview import LLMPatient
from smt_trial_matching.policies import ours, ours_no_value
from smtstate.runner import run_patient
from smtstate.sim import AnswerKeySimulator

AGENTS = {
    "no_questions": no_questions,  # asks nothing
    "llm_only": None,  # Gemini on its own, no solver (LLM patient only)
    "greedy_smt": greedy_smt,  # the staff's baseline
    "ours": ours,
    "ours_no_value": ours_no_value,
}


def interview(job):
    patient, trials, agent, who, budget = job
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
    for k in [0, 5, 10, 20, 30]:
        if k < budget:
            shown.append(k)
    shown.append(budget)
    return shown


def verdicts_at(log, k):
    # the verdicts after k questions; if the agent stopped early, its last verdicts stand
    turns = log["turns"]
    if k == 0 or len(turns) == 0:
        return log["initial_verdicts"]
    if k > len(turns):
        k = len(turns)
    return turns[k - 1]["verdicts"]


def correct_counts(logs, gold, budget):
    # correct[i][k] = how many verdicts are right for patient i after k questions
    # trials[i] = how many trials patient i has
    correct = []
    trials = []
    for log in logs:
        row = []
        for k in range(budget + 1):
            verdicts = verdicts_at(log, k)
            right = 0
            for t in log["trials"]:
                if (verdicts[t] == "eligible") == gold[(log["qid"], t)]:
                    right += 1
            row.append(right)
        correct.append(row)
        trials.append(len(log["trials"]))
    return np.array(correct), np.array(trials)


def auc(accuracy, budget):
    # area under the accuracy curve from 0 to budget questions, scaled to 0-1 (trapezoid rule)
    return np.trapezoid(accuracy, dx=1.0, axis=-1) / budget


def describe_gap(gap, redrawn_gaps):
    # the gap, the middle 95% of the redrawn gaps, and a two-sided p-value
    low, high = np.percentile(redrawn_gaps, [2.5, 97.5])
    p = 2 * min(np.mean(redrawn_gaps <= 0), np.mean(redrawn_gaps >= 0))
    if p > 1:
        p = 1.0
    if p < 0.001:
        p_text = "p < 0.001"
    else:
        p_text = "p = %.3f" % p
    return "%+.3f [%+.3f, %+.3f], %s" % (gap, low, high, p_text)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--split", choices=["dev", "test"], default="dev")
    parser.add_argument("--patient", choices=["llm", "lookup"], default="llm")
    parser.add_argument("--budget", type=int, default=10)
    parser.add_argument("--ablations", action="store_true")
    parser.add_argument("--agents", help="comma-separated list, instead of the default agents")
    args = parser.parse_args()

    if args.agents:
        agents = args.agents.split(",")
    elif args.patient == "llm":
        agents = ["no_questions", "llm_only", "ours", "greedy_smt"]
    else:
        agents = ["no_questions", "ours", "greedy_smt"]
    if args.ablations:
        agents.append("ours_no_value")

    patient_list = patients(args.split)
    gold = load_gold()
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
    print(f"{'policy':<24}" + "".join(f"{'k=' + str(k):>8}" for k in shown)
          + f"{'AUC':>8}{'questions':>11}{'unanswered':>12}")

    accuracy = {}
    redrawn_accuracy = {}
    with Pool(os.cpu_count()) as pool:  # several patients at once, to go faster
        for agent in agents:
            jobs = []
            for patient, trials in patient_list:
                jobs.append((patient, trials, agent, args.patient, budget))
            logs = pool.map(interview, jobs)
            with open(out / (agent + ".jsonl"), "w") as f:
                for log in logs:
                    f.write(json.dumps(log) + "\n")
            correct, trials = correct_counts(logs, gold, budget)
            accuracy[agent] = correct.sum(0) / trials.sum()
            # the same accuracy curve for each bootstrap redraw of the patients
            rows = []
            for redraw in redraws:
                rows.append(correct[redraw].sum(0) / trials[redraw].sum())
            redrawn_accuracy[agent] = np.array(rows)

            n_turns = 0
            n_not_sure = 0
            for log in logs:
                for turn in log["turns"]:
                    n_turns += 1
                    if turn["answer"] is None:
                        n_not_sure += 1
            questions = n_turns / len(patient_list)
            not_sure = n_not_sure / n_turns if n_turns > 0 else 0.0
            print(f"{agent:<24}" + "".join(f"{accuracy[agent][k]:>8.3f}" for k in shown)
                  + f"{auc(accuracy[agent], budget):>8.3f}{questions:>11.1f}{not_sure:>12.1%}", flush=True)

    # compare every agent with greedy_smt, and our agents with llm_only
    for ref in ["greedy_smt", "llm_only"]:
        if ref not in agents:
            continue
        print(f"\ndifference from {ref} [95% CI] (paired bootstrap over patients)")
        for agent in agents:
            if agent in (ref, "no_questions"):
                continue
            if ref == "llm_only" and not agent.startswith("ours"):
                continue
            gap = describe_gap(accuracy[agent][budget] - accuracy[ref][budget],
                               redrawn_accuracy[agent][:, budget] - redrawn_accuracy[ref][:, budget])
            auc_gap = describe_gap(float(auc(accuracy[agent], budget) - auc(accuracy[ref], budget)),
                                   auc(redrawn_accuracy[agent], budget) - auc(redrawn_accuracy[ref], budget))
            print(f"{agent:<24} k={budget}: {gap}   AUC: {auc_gap}")


if __name__ == "__main__":
    main()
