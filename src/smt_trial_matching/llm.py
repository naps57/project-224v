import hashlib
import json
from pathlib import Path

MODEL = "gemini-3.8-flash"
TEMPERATURE = 0.0
CACHE = Path(__file__).resolve().parents[2] / "cache" / "llm"


def ask_llm(prompt):
    key = hashlib.sha256(json.dumps([MODEL, TEMPERATURE, prompt]).encode()).hexdigest()
    path = CACHE / (key + ".json")
    if path.exists():
        saved = json.loads(path.read_text())
        return saved["reply"]
    reply = call_gemini(prompt)
    CACHE.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps({"model": MODEL, "prompt": prompt, "reply": reply}, indent=1))
    return reply


def call_gemini(prompt):
    from google import genai
    retry = genai.types.HttpRetryOptions(attempts=5)
    client = genai.Client(http_options=genai.types.HttpOptions(timeout=300_000, retry_options=retry))
    config = genai.types.GenerateContentConfig(temperature=TEMPERATURE)
    response = client.models.generate_content(model=MODEL, contents=prompt, config=config)
    return response.text.strip()
