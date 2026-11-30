import json
import random
import sys

sys.path.insert(0, "src")

from smt_trial_matching.llm import load_match, patients
from smt_trial_matching.policies import ValueConfig, ValuePolicy
from smtstate.runner import run_patient
from smtstate.sim import AnswerKeySimulator

match = load_match()


def accuracy(config):
    right = 0
    total = 0
    for patient, trials in patients("dev"):
        policy = lambda states, asked, rng: ValuePolicy(states, asked, rng, config)
        log = run_patient(patient, trials, policy, AnswerKeySimulator("gpt5_oracle"), budget=10)
        for trial in trials:
            if (log["final_verdicts"][trial] == "eligible") == match[(patient, trial)]:
                right = right + 1
            total = total + 1
    return right / total


#change one setting at a time and see if accuracy drops
print("normal:", accuracy(ValueConfig()))
print("use_value=False:", accuracy(ValueConfig(use_value=False)))
print("w_numeric=0:", accuracy(ValueConfig(w_numeric=0.0)))
print("w_eligible=0:", accuracy(ValueConfig(w_eligible=0.0)))
print("p_yes=0.5:", accuracy(ValueConfig(p_yes=0.5)))

#print 20 wrong answers from the official dev run so we can see why they went wrong
wrong = []
for line in open("runs/official_run1/dev_llm_10_questions/ours.jsonl"):
    log = json.loads(line)
    for trial in log["trials"]:
        if (log["final_verdicts"][trial] == "eligible") != match[(log["qid"], trial)]:
            wrong.append((log, trial))

for log, trial in random.Random(0).sample(wrong, 20):
    print()
    print(log["qid"], trial, "we said", log["final_verdicts"][trial])
    for turn in log["transcript"]:
        print("  Q:", turn["question"])
        print("  A:", turn["reply"])
