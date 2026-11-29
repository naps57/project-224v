import hashlib
import json
import os

from google import genai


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


MODEL = "gemini-3.8-flash"
TEMPERATURE = 0.0
CACHE = "cache/llm"


def ask_llm(prompt):
    # every reply is saved in a file named after the prompt, so asking the same thing again is free
    key = hashlib.sha256(json.dumps([MODEL, TEMPERATURE, prompt]).encode()).hexdigest()
    path = os.path.join(CACHE, key + ".json")
    if os.path.exists(path):
        file = open(path)
        saved = json.load(file)
        file.close()
        return saved["reply"]

    reply = call_gemini(prompt)
    if not os.path.exists(CACHE):
        os.makedirs(CACHE)
    file = open(path, "w")
    json.dump({"model": MODEL, "prompt": prompt, "reply": reply}, file, indent=1)
    file.close()
    return reply


def call_gemini(prompt):
    retry = genai.types.HttpRetryOptions(attempts=5)
    options = genai.types.HttpOptions(timeout=300000, retry_options=retry)
    client = genai.Client(http_options=options)
    config = genai.types.GenerateContentConfig(temperature=TEMPERATURE)
    response = client.models.generate_content(model=MODEL, contents=prompt, config=config)
    return response.text.strip()


file = open("docs/nl_simulator_prompt.md")
text = file.read()
file.close()
PATIENT_PROMPT = text.split("```")[1].strip()


def ask_patient(patient_id, question):
    note = patient_note(patient_id)
    prompt = PATIENT_PROMPT.replace("{patient_note}", note)
    prompt = prompt.replace("{question}", question)
    return ask_llm(prompt)
