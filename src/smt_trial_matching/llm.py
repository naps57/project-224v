import hashlib
import json
import os
import functools
from google import genai


MODEL = "gemini-3.8-flash"
TEMPERATURE = 0.0
CACHE = "cache/llm"


def load_match():
    match = {}
    file = open("data/pairs.jsonl")
    for line in file:
        pair = json.loads(line)
        if pair["gold"] == "eligible":
            match[(pair["qid"], pair["nct"])] = True
        else:
            match[(pair["qid"], pair["nct"])] = False
    return match


@functools.cache
def _notes():
    notes = {}
    for line in open("data/patients.jsonl"):
        patient = json.loads(line)
        notes[patient["qid"]] = patient["text"]
    return notes


def patient_note(patient_id):
    return _notes()[patient_id]


@functools.cache
def _variables(trial_id):
    file = open("data/variables/" + trial_id + ".json")
    return {d["name"]: d for d in json.load(file)}


def variable(trial_id, name):
    return _variables(trial_id).get(name)


def patients(split):
    file = open("data/splits.json")
    splits = json.load(file)
    keep = splits[split]

    trials = {}
    file = open("data/pairs.jsonl")
    for line in file:
        pair = json.loads(line)
        if pair["qid"] not in trials:
            trials[pair["qid"]] = []
        trials[pair["qid"]].append(pair["nct"])

    result = []
    for patient_id in sorted(trials):
        if patient_id in keep:
            result.append((patient_id, trials[patient_id]))
    return result


def ask_llm(prompt):
    key = hashlib.sha256(json.dumps([MODEL, TEMPERATURE, prompt]).encode()).hexdigest()
    path = os.path.join(CACHE, key + ".json")
    if os.path.exists(path):
        file = open(path)
        saved = json.load(file)
        return saved["reply"]

    reply = _call_gemini(prompt)
    if not os.path.exists(CACHE):
        os.makedirs(CACHE)
    file = open(path, "w")
    json.dump({"model": MODEL, "prompt": prompt, "reply": reply}, file, indent=1)
    file.close()
    return reply


#tokens used by the agent's real Gemini calls (cached replies are free, and the simulated patient is not counted)
INPUT_TOKENS = 0
OUTPUT_TOKENS = 0
COUNTING = True


def _call_gemini(prompt):
    retry = genai.types.HttpRetryOptions(attempts=5)
    options = genai.types.HttpOptions(timeout=300000, retry_options=retry)
    client = genai.Client(http_options=options)
    config = genai.types.GenerateContentConfig(temperature=TEMPERATURE)
    response = client.models.generate_content(model=MODEL, contents=prompt, config=config)

    global INPUT_TOKENS, OUTPUT_TOKENS
    usage = response.usage_metadata
    if COUNTING and usage is not None:
        if usage.prompt_token_count:
            INPUT_TOKENS = INPUT_TOKENS + usage.prompt_token_count
        if usage.candidates_token_count:
            OUTPUT_TOKENS = OUTPUT_TOKENS + usage.candidates_token_count
        #thinking tokens are billed as output
        if usage.thoughts_token_count:
            OUTPUT_TOKENS = OUTPUT_TOKENS + usage.thoughts_token_count
    return response.text.strip()


file = open("docs/nl_simulator_prompt.md")
text = file.read()
PATIENT_PROMPT = text.split("```")[1].strip()

def ask_patient(patient_id, question):
    note = patient_note(patient_id)
    prompt = PATIENT_PROMPT.replace("{patient_note}", note)
    prompt = prompt.replace("{question}", question)
    global COUNTING
    COUNTING = False
    reply = ask_llm(prompt)
    COUNTING = True
    return reply
