import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "data"

pairs = []
with open(DATA / "pairs.jsonl") as file:
    for line in file:
        pairs.append(json.loads(line))

notes = {}
with open(DATA / "patients.jsonl") as file:
    for line in file:
        patient = json.loads(line)
        notes[patient["qid"]] = patient["text"]

var = {}


def load_match():
    match = {}
    for pair in pairs:
        match[(pair["qid"], pair["nct"])] = pair["gold"] == "eligible"
    return match


def patient_note(patient_id):
    return notes[patient_id]


def variable(trial_id, name):
    if trial_id not in var:
        var[trial_id] = {}
        with open(DATA / "variables" / (trial_id + ".json")) as file:
            for definition in json.load(file):
                var[trial_id][definition["name"]] = definition
    return var[trial_id].get(name)


def patients(split):
    with open(DATA / "splits.json") as file:
        keep = json.load(file)[split]
    trials = {}
    for pair in pairs:
        if pair["qid"] not in trials:
            trials[pair["qid"]] = []
        trials[pair["qid"]].append(pair["nct"])
    result = []
    for patient_id in sorted(trials):
        if patient_id in keep:
            result.append((patient_id, trials[patient_id]))
    return result
