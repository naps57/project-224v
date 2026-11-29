import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "data"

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
    if nct not in variables:
        variables[nct] = {}
        with open(DATA / "variables" / (nct + ".json")) as f:
            for v in json.load(f):
                variables[nct][v["name"]] = v
    return variables[nct].get(name)


def patients(split):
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
