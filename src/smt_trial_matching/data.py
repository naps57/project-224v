import json


def load_match():
    match = {}
    file = open("data/pairs.jsonl")
    for line in file:
        pair = json.loads(line)
        if pair["gold"] == "eligible":
            match[(pair["qid"], pair["nct"])] = True
        else:
            match[(pair["qid"], pair["nct"])] = False
    file.close()
    return match


def patient_note(patient_id):
    file = open("data/patients.jsonl")
    for line in file:
        patient = json.loads(line)
        if patient["qid"] == patient_id:
            file.close()
            return patient["text"]
    file.close()
    return None


def variable(trial_id, name):
    file = open("data/variables/" + trial_id + ".json")
    definitions = json.load(file)
    file.close()
    for definition in definitions:
        if definition["name"] == name:
            return definition
    return None


def patients(split):
    file = open("data/splits.json")
    splits = json.load(file)
    file.close()
    keep = splits[split]

    trials = {}
    file = open("data/pairs.jsonl")
    for line in file:
        pair = json.loads(line)
        if pair["qid"] not in trials:
            trials[pair["qid"]] = []
        trials[pair["qid"]].append(pair["nct"])
    file.close()

    result = []
    for patient_id in sorted(trials):
        if patient_id in keep:
            result.append((patient_id, trials[patient_id]))
    return result
