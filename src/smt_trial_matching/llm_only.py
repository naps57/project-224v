# The LLM-only baseline: Gemini reads the trials' criteria, interviews the patient and decides on its own,
# with no solver. It uses the course's prompt (docs/llm_only_baseline_prompt.md), the same patient and the
# same number of questions as our agent. The log is in the same format as the staff runner's.

import json

from smt_trial_matching.data import DATA, ROOT
from smt_trial_matching.interview import parse_json
from smt_trial_matching.llm import ask_llm
from smt_trial_matching.patient import ask_patient

text = (ROOT / "docs" / "llm_only_baseline_prompt.md").read_text()
QUESTIONER_PROMPT = text.split("```")[1].strip()
STOP_NOW = "\nYou have no questions left: stop now and give your verdicts."


def trial_text(nct):
    with open(DATA / "trials" / (nct + ".json")) as f:
        t = json.load(f)
    return "## " + nct + ": " + t["title"] + "\n" + t["inclusion_criteria"] + "\n" + t["exclusion_criteria"]


def interview(qid, trials, budget):
    all_trials = []
    for n in trials:
        all_trials.append(trial_text(n))
    base = QUESTIONER_PROMPT.replace("{trials}", "\n\n".join(all_trials))

    transcript = []  # list of (question, answer)
    verdicts = None
    while verdicts is None:
        lines = []
        for q, a in transcript:
            lines.append("Coordinator: " + q + "\nPatient: " + a)
        conversation = "\n".join(lines)
        if conversation == "":
            conversation = "(none yet)"
        prompt = base.replace("{transcript}", conversation)
        if len(transcript) >= budget:
            prompt += STOP_NOW

        move = parse_json(ask_llm(prompt))
        if move.get("action") == "ask" and move.get("question") and len(transcript) < budget:
            question = move["question"]
            transcript.append((question, ask_patient(qid, question)))
        else:
            said = move.get("verdicts")
            if not said:
                said = {}
            # anything missing or unreadable counts as eligible (the course's rule for unknowns)
            verdicts = {}
            for n in trials:
                if said.get(n) == "ineligible":
                    verdicts[n] = "ineligible"
                else:
                    verdicts[n] = "eligible"

    turns = []
    for q, a in transcript:
        turns.append({"nct": None, "var": None, "question": q, "answer": a, "informative": False,
                      "verdicts": verdicts})
    initial = {}
    for n in trials:
        initial[n] = "eligible"
    return {"qid": qid, "trials": list(trials), "initial_verdicts": initial, "turns": turns,
            "final_verdicts": verdicts}
