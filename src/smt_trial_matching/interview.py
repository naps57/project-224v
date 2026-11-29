"""One question to the simulated patient: write the question, ask it, and read the reply back into values."""

from __future__ import annotations
import json
import re

from smt_trial_matching.data import variable
from smt_trial_matching.llm import ask_llm
from smt_trial_matching.patient import ask_patient

WRITER_PROMPT = """You are a research coordinator screening a patient for a clinical trial.
Write ONE short question, in plain everyday language, that asks the patient about this fact:
{meaning}
Reply with the question only."""

GROUP_PROMPT = """You are a research coordinator screening a patient for clinical trials.
Write ONE short, natural question, in plain everyday language, that covers all of these related facts:
{meanings}
Reply with the question only."""


INTAKE = (
    "Could you tell me your age, sex, and roughly your height and weight? And what language are you most "
    "comfortable speaking and reading?",
    "What are your main health conditions, and roughly when was each one diagnosed?",
    "What medications are you taking now, or have taken in the last month, including inhalers, injections and "
    "supplements? And do you have any drug allergies?",
    "Have you had any surgeries, procedures or hospital stays? Do you smoke or drink alcohol? And, if it applies "
    "to you, are you pregnant, breastfeeding, or using birth control?",
)

TIMEFRAME = re.compile(r"_(now|inthehistory|inthepast\w*|prior_to\w*|within\w*|during\w*)$")
GROUP_SIZE = 4  # most distinct facts asked in a question
GENERIC_WORDS = frozenset({"patient", "has", "is", "of", "finding", "diagnosis", "undergone", "taking", "exposed",
                           "to", "value", "recorded", "the", "a", "an", "and", "or", "in", "with"})

READER_PROMPT = """A research coordinator asked a patient a question. Find every fact below that the patient's
reply clearly settles.

Question: {question}
Patient's reply: {reply}

Facts (id. type: description):
{facts}

Rules:
- Fact 1 is what the coordinator asked about: give it a value whenever the reply settles it.
- Use only what the reply says. Do not infer that something is false just because it was not mentioned.
- yes/no facts take true or false; number facts take a number.
- Examples: "Not that I know of, no" -> false. "Nobody has ever told me I have that" -> false.
  "I'm not sure" or "I think so, maybe?" -> leave it out. "I'm 34" -> 34 for age.

Reply with JSON only, mapping fact id to value, e.g. {{"3": true, "7": 34}}. Reply {{}} if the reply settles nothing."""


def describe(v: dict) -> str:
    """The fact in words: its written meaning, or (for the quarter of variables without one) its name."""
    return v["meaning"] or v["name"].replace("@@", ", specifically: ").replace("_", " ")


def topic(name: str) -> frozenset[str]:
    """What a fact is about, without its timeframe or detail: "asthma" for has_finding_of_asthma_now,
    has_finding_of_asthma_inthehistory and has_diagnosis_of_asthma_now alike."""
    stem = TIMEFRAME.sub("", name.partition("@@")[0])
    return frozenset(w for w in re.split(r"[^a-z0-9]+", stem) if w and w not in GENERIC_WORDS)


def write_question(facts: list[tuple[str, str]]) -> str:
    """One question about a fact, or about a group of related facts at once."""
    meanings = list(dict.fromkeys(describe(variable(n, v)) for n, v in facts))[:GROUP_SIZE]
    if len(meanings) == 1:
        return ask_llm(WRITER_PROMPT.format(meaning=meanings[0]))
    return ask_llm(GROUP_PROMPT.format(meanings="\n".join(f"- {m}" for m in meanings)))


def read_reply(question: str, reply: str, facts: list[tuple[str, str]]) -> dict:
    groups = {}
    for n, v in facts:
        d = variable(n, v)
        groups.setdefault(("yes/no" if d["type"] == "Bool" else "number", describe(d)), []).append((n, v))
    listed = "\n".join(f"{i}. {kind}: {text}" for i, (kind, text) in enumerate(groups, 1))
    found = parse_json(ask_llm(READER_PROMPT.format(question=question, reply=reply, facts=listed)))
    values = {}
    for i, ((kind, _), members) in enumerate(groups.items(), 1):
        x = found.get(str(i))
        if kind == "yes/no" and isinstance(x, bool) or kind == "number" and isinstance(x, (int, float)) and not isinstance(x, bool):
            for fact in members:
                values[fact] = x
    return values


def parse_json(text: str) -> dict:
    """The JSON object in a model reply, or {} if there is none."""
    try:
        found = json.loads(text[text.index("{"):text.rindex("}") + 1])
    except ValueError:
        return {}
    return found if isinstance(found, dict) else {}


class LLMPatient:
    
    def __init__(self):
        self.transcript = []
        self.states = None
        self.unknown_topics = set()  # topics the patient already said they don't know about
        self.intake_best = []

    def attach(self, policy):
        def wrapped(states, asked, rng):
            self.states = states
            if self.intake_best and len(self.transcript) >= len(INTAKE):
                for n, v in self.intake_best:
                    if states[n].answers.get(v) is None:
                        asked.discard((n, v))
                self.intake_best = []
            pick = policy(states, asked, rng)
            while pick and (variable(*pick) is None or topic(pick[1]) in self.unknown_topics):
                asked.add(pick)
                pick = policy(states, asked, rng)
            return pick
        return wrapped

    def open_facts(self, nct: str, var: str) -> list[tuple[str, str]]:
        """The asked fact first, then every fact of the undecided trials that could still change a verdict."""
        facts = [(nct, var)]
        for n, s in (self.states or {}).items():
            if s.status() == "undetermined":
                facts += [(n, v) for v in s.candidates() if (n, v) != (nct, var) and variable(n, v)]
        return facts

    def answer(self, qid: str, nct: str, var: str) -> bool | float | None:
        if variable(nct, var) is None:
            return None
        facts = self.open_facts(nct, var)
        t = topic(var)
        turn = len(self.transcript)
        intake = self.states is not None and turn < len(INTAKE)
        if intake:
            question = INTAKE[turn]
            self.intake_best.append((nct, var))
        else: 
            question = write_question([f for f in facts if topic(f[1]) == t])
        reply = ask_patient(qid, question)
        values = read_reply(question, reply, facts)
        if not intake and not any(topic(v) == t for _, v in values):
            self.unknown_topics.add(t)
        for (n, v), x in values.items():
            if (n, v) != (nct, var):
                self.states[n].answers[v] = x
        value = values.get((nct, var))
        self.transcript.append(dict(qid=qid, nct=nct, var=var, question=question, reply=reply, value=value,
                                    also=[[n, v, x] for (n, v), x in values.items() if (n, v) != (nct, var)]))
        return value