import hashlib
import json
import os

from google import genai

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
