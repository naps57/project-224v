import json
import random
import sys

import numpy as np

sys.path.insert(0, "src")

from smt_trial_matching.llm import load_match, patients
from smt_trial_matching.policies import ValueConfig, ValuePolicy
from smtstate.runner import run_patient
from smtstate.sim import AnswerKeySimulator
from smtstate.state import TrialState

match = load_match()


def right_per_patient(config):
    right = []
    total = []
    for patient, trials in patients("dev"):
        policy = lambda states, asked, rng: ValuePolicy(states, asked, rng, config)
        log = run_patient(patient, trials, policy, AnswerKeySimulator("gpt5_oracle"), budget=10)
        count = 0
        for trial in trials:
            if (log["final_verdicts"][trial] == "eligible") == match[(patient, trial)]:
                count = count + 1
        right.append(count)
        total.append(len(trials))
    return right, total


#same redraws as run.py: 2000 bootstrap redraws of the dev patients, seed 0
num_patients = len(patients("dev"))
redraws = np.random.default_rng(0).integers(0, num_patients, size=(2000, num_patients))


def redrawn_accuracy(right, total):
    result = []
    for redraw in redraws:
        right_sum = 0
        total_sum = 0
        for i in redraw:
            right_sum = right_sum + right[i]
            total_sum = total_sum + total[i]
        result.append(right_sum / total_sum)
    return result


#change one setting at a time and see if accuracy drops (dev, answer-key patient, 10 questions)
normal_right, normal_total = right_per_patient(ValueConfig())
normal_accuracy = sum(normal_right) / sum(normal_total)
normal_redrawn = redrawn_accuracy(normal_right, normal_total)
print("ablation on dev (answer-key patient, 10 questions); gap = setting minus normal, paired 95% CI")
print("normal:", round(normal_accuracy, 4))
settings = [
    ("use_value=False", ValueConfig(use_value=False)),
    ("w_numeric=0", ValueConfig(w_numeric=0.0)),
    ("w_eligible=0", ValueConfig(w_eligible=0.0)),
    ("p_yes=0.5", ValueConfig(p_yes=0.5)),
]
for name, config in settings:
    right, total = right_per_patient(config)
    setting_accuracy = sum(right) / sum(total)
    setting_redrawn = redrawn_accuracy(right, total)
    gaps = []
    for i in range(len(redraws)):
        gaps.append(setting_redrawn[i] - normal_redrawn[i])
    low = np.percentile(gaps, 2.5)
    high = np.percentile(gaps, 97.5)
    print(name + ":", round(setting_accuracy, 4), " gap", round(setting_accuracy - normal_accuracy, 4),
          "(95% CI", round(low, 4), "to", str(round(high, 4)) + ")")


#the correct value of every fact, from the gpt5_oracle answer key
answer_key = {}
for line in open("data/answer_keys/gpt5_oracle.jsonl"):
    row = json.loads(line)
    answer_key[row["pair"]] = row["assign"]


def key_value(patient, trial, name):
    pair = patient + "__" + trial
    if pair not in answer_key:
        return None
    if name not in answer_key[pair]:
        return None
    return answer_key[pair][name]


def same_value(reader_value, key):
    if isinstance(reader_value, bool) or isinstance(key, bool):
        return reader_value == key
    #numbers: count as the same if within 5%
    return abs(reader_value - key) <= 0.05 * abs(key)


def load_logs(split):
    logs = []
    for line in open("runs/official_run1/" + split + "_llm_10_questions/ours.jsonl"):
        logs.append(json.loads(line))
    return logs


#every fact the reader filled in, in the same order the agent saw them
def reader_answers(log):
    answers = {}
    for trial in log["trials"]:
        answers[trial] = {}
    for turn in log["transcript"]:
        for trial, name, value in turn["also"]:
            answers[trial][name] = value
        answers[turn["nct"]][turn["var"]] = turn["value"]
    return answers


#(b) how often the answer reader agrees with the answer key
print()
print("answer reader vs gpt5_oracle answer key (official run, ours):")
for split in ["dev", "test"]:
    agree = 0
    disagree = 0
    key_unknown = 0
    missed = 0
    for log in load_logs(split):
        patient = log["qid"]
        answers = reader_answers(log)
        for trial in log["trials"]:
            for name in answers[trial]:
                value = answers[trial][name]
                key = key_value(patient, trial, name)
                if value is None:
                    if key is not None:
                        missed = missed + 1
                elif key is None:
                    key_unknown = key_unknown + 1
                elif same_value(value, key):
                    agree = agree + 1
                else:
                    disagree = disagree + 1
    print(" ", split + ":", agree, "agree,", disagree, "disagree ->", round(agree / (agree + disagree), 3), "agreement")
    print("     ", key_unknown, "values the key says the note does not settle,", missed, "asked facts left blank that the key knows")


#(c) why each wrong verdict went wrong, checked in this order:
#program error: even the full answer key gives the wrong verdict
#reader error: putting the key's value in place of what the reader read fixes it
#patient not sure / reader missed it: filling in an asked fact that came back blank fixes it
#budget ran out: the fact that decides it was never asked
def is_right(trial, answers, patient):
    said_eligible = TrialState(trial, answers).verdict() == "eligible"
    return said_eligible == match[(patient, trial)]


def blank_reply_was_unsure(log, trial, name):
    for turn in log["transcript"]:
        if turn["nct"] == trial and turn["var"] == name:
            reply = turn["reply"].lower()
            if "not sure" in reply or "don't know" in reply or "do not know" in reply or "don't remember" in reply:
                return True
    return False


def why_wrong(log, trial):
    patient = log["qid"]
    full_key = {}
    pair = patient + "__" + trial
    if pair in answer_key:
        full_key = dict(answer_key[pair])
    if not is_right(trial, full_key, patient):
        return "program error"

    read = reader_answers(log)[trial]
    fixed = {}
    for name in read:
        if read[name] is not None:
            fixed[name] = key_value(patient, trial, name)
    if is_right(trial, fixed, patient):
        return "reader error"

    unsure_fixes = False
    for name in read:
        if read[name] is None and key_value(patient, trial, name) is not None:
            fixed[name] = key_value(patient, trial, name)
            if blank_reply_was_unsure(log, trial, name):
                unsure_fixes = True
    if is_right(trial, fixed, patient):
        if unsure_fixes:
            return "patient said not sure"
        return "reader missed it"
    return "budget ran out"


print()
for split in ["dev", "test"]:
    counts = {}
    wrong_total = 0
    for log in load_logs(split):
        for trial in log["trials"]:
            if (log["final_verdicts"][trial] == "eligible") != match[(log["qid"], trial)]:
                reason = why_wrong(log, trial)
                counts[reason] = counts.get(reason, 0) + 1
                wrong_total = wrong_total + 1
    print("why ours was wrong,", split, "(" + str(wrong_total), "wrong pairs):", counts)

#20 wrong answers from the official dev run, with the reason, so we can read them
wrong = []
for log in load_logs("dev"):
    for trial in log["trials"]:
        if (log["final_verdicts"][trial] == "eligible") != match[(log["qid"], trial)]:
            wrong.append((log, trial))

for log, trial in random.Random(0).sample(wrong, 20):
    print()
    print(log["qid"], trial, "we said", log["final_verdicts"][trial], "->", why_wrong(log, trial))
    for turn in log["transcript"]:
        print("  Q:", turn["question"])
        print("  A:", turn["reply"])
