# One turn of the conversation with the simulated patient: write a question about a fact, ask the patient,
# then have Gemini read the reply back into values for every open fact it settles (not just the one asked).
# LLMPatient.answer(qid, nct, var) works like the staff's AnswerKeySimulator.answer, so the staff runner can use it.

import json
import re

from smt_trial_matching.data import variable
from smt_trial_matching.llm import ask_llm
from smt_trial_matching.patient import ask_patient
from smt_trial_matching.policies import candidate_questions

WRITER_PROMPT = """You are a research coordinator screening a patient for a clinical trial.
Write ONE short question, in plain everyday language, that asks the patient about this fact:
{meaning}
Reply with the question only."""

GROUP_PROMPT = """You are a research coordinator screening a patient for clinical trials.
Write ONE short, natural question, in plain everyday language, that covers all of these related facts:
{meanings}
Reply with the question only."""

# The first 4 questions are always the same intake, in the usual order of a medical history.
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
GROUP_SIZE = 4  # most facts asked about in one question
GENERIC_WORDS = ["patient", "has", "is", "of", "finding", "diagnosis", "undergone", "taking", "exposed",
                 "to", "value", "recorded", "the", "a", "an", "and", "or", "in", "with"]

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


def describe(v):
    # the fact in words; about a quarter of the variables have no meaning written, so use the name instead
    if v["meaning"]:
        return v["meaning"]
    return v["name"].replace("@@", ", specifically: ").replace("_", " ")


def topic(name):
    # what a fact is about, ignoring the timeframe and details, so that has_finding_of_asthma_now and
    # has_diagnosis_of_asthma_inthehistory both give "asthma"
    stem = name.split("@@")[0]
    stem = TIMEFRAME.sub("", stem)
    words = set()
    for w in re.split(r"[^a-z0-9]+", stem):
        if w != "" and w not in GENERIC_WORDS:
            words.add(w)
    return " ".join(sorted(words))


def write_question(facts):
    meanings = []
    for nct, var in facts:
        m = describe(variable(nct, var))
        if m not in meanings:
            meanings.append(m)
    if len(meanings) == 1:
        return ask_llm(WRITER_PROMPT.format(meaning=meanings[0]))
    lines = []
    for m in meanings:
        lines.append("- " + m)
    return ask_llm(GROUP_PROMPT.format(meanings="\n".join(lines)))


def is_number(x):
    # True and False count as ints in Python, so rule them out
    return (type(x) == int or type(x) == float)


def read_reply(question, reply, facts):
    # returns {(trial, variable): value} for every fact the reply settles
    lines = []
    for i, (nct, var) in enumerate(facts, 1):
        if variable(nct, var)["type"] == "Bool":
            kind = "yes/no"
        else:
            kind = "number"
        lines.append(str(i) + ". " + kind + ": " + describe(variable(nct, var)))
    prompt = READER_PROMPT.format(question=question, reply=reply, facts="\n".join(lines))
    found = parse_json(ask_llm(prompt))

    values = {}
    for i, (nct, var) in enumerate(facts, 1):
        x = found.get(str(i))
        is_bool = variable(nct, var)["type"] == "Bool"
        if is_bool and type(x) == bool:
            values[(nct, var)] = x
        elif not is_bool and is_number(x):
            values[(nct, var)] = x
        # anything else (missing or the wrong type) stays unknown
    return values


def parse_json(text):
    # the JSON object in a model reply, or {} if there isn't one
    try:
        start = text.index("{")
        end = text.rindex("}")
        found = json.loads(text[start:end + 1])
    except ValueError:
        return {}
    if type(found) != dict:
        return {}
    return found


class LLMPatient:
    def __init__(self):
        self.transcript = []
        self.states = None  # the trial states, so one reply can fill in facts for every trial
        self.unknown_topics = set()  # topics the patient already said they don't know about

    def attach(self, policy):
        # wraps the policy so we can see the trial states and skip topics the patient doesn't know
        def wrapped(states, asked, rng):
            self.states = states
            pick = policy(states, asked, rng)
            while pick is not None and topic(pick[1]) in self.unknown_topics:
                asked.add(pick)  # skipped, so it doesn't use up a question
                pick = policy(states, asked, rng)
            return pick
        return wrapped

    def open_facts(self, nct, var):
        # the asked fact first, then every fact that could still change an undecided trial
        facts = [(nct, var)]
        if self.states is None:
            return facts
        for n, state in self.states.items():
            if state.status() != "undetermined":
                continue
            for v in candidate_questions(state):
                if (n, v) != (nct, var) and variable(n, v) is not None:
                    facts.append((n, v))
        return facts

    def answer(self, qid, nct, var):
        facts = self.open_facts(nct, var)
        turn = len(self.transcript)
        if self.states is not None and turn < len(INTAKE):
            question = INTAKE[turn]
        else:
            # ask about this fact plus up to 3 other open facts on the same topic
            group = [(nct, var)]
            for n, v in facts[1:]:
                if len(group) < GROUP_SIZE and topic(v) == topic(var):
                    group.append((n, v))
            question = write_question(group)
        reply = ask_patient(qid, question)
        values = read_reply(question, reply, facts)

        # if the reply settled nothing on this topic, the patient doesn't know about it
        if question not in INTAKE:
            settled = False
            for n, v in values:
                if topic(v) == topic(var):
                    settled = True
            if not settled:
                self.unknown_topics.add(topic(var))

        # write the other facts the reply settled into their trials
        also = []
        for (n, v), x in values.items():
            if (n, v) != (nct, var):
                self.states[n].answers[v] = x
                also.append([n, v, x])
        value = values.get((nct, var))
        self.transcript.append({"qid": qid, "nct": nct, "var": var, "question": question, "reply": reply,
                                "value": value, "also": also})
        return value
