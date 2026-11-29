# Loading the dataset: gold labels, patient notes, trial variables and the dev/test splits.

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "data"

# files we already read, so we only read each one once
pairs = []
notes = {}
variables = {}


def load_pairs():
    if not pairs:
        with open(DATA / "pairs.jsonl") as f:
            for line in f:
                pairs.append(json.loads(line))
    return pairs


def load_gold():
    # (patient, trial) -> True if the patient is eligible for the trial
    gold = {}
    for p in load_pairs():
        gold[(p["qid"], p["nct"])] = p["gold"] == "eligible"
    return gold


def patient_note(qid):
    if not notes:
        with open(DATA / "patients.jsonl") as f:
            for line in f:
                p = json.loads(line)
                notes[p["qid"]] = p["text"]
    return notes[qid]


def variable(nct, name):
    # a trial variable's definition (type, meaning, ...), or None if the trial doesn't have it
    if nct not in variables:
        variables[nct] = {}
        with open(DATA / "variables" / (nct + ".json")) as f:
            for v in json.load(f):
                variables[nct][v["name"]] = v
    return variables[nct].get(name)


def patients(split):
    # list of (patient, [their candidate trials]) for "dev" or "test", sorted by patient id
    with open(DATA / "splits.json") as f:
        keep = json.load(f)[split]
    trials = {}
    for p in load_pairs():
        if p["qid"] not in trials:
            trials[p["qid"]] = []
        trials[p["qid"]].append(p["nct"])
    result = []
    for qid in sorted(trials):
        if qid in keep:
            result.append((qid, trials[qid]))
    return result
