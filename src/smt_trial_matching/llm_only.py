import json

from smt_trial_matching.data import DATA, ROOT
from smt_trial_matching.interview import parse_json
from smt_trial_matching.llm import ask_llm
from smt_trial_matching.patient import ask_patient

text = (ROOT / "docs" / "llm_only_baseline_prompt.md").read_text()
QUESTIONER_PROMPT = text.split("```")[1].strip()
STOP_NOW = "\nYou have no questions left: stop now and give your verdicts."


def trial_text(trial_id):
    with open(DATA / "trials" / (trial_id + ".json")) as file:
        trial = json.load(file)
    return "## " + trial_id + ": " + trial["title"] + "\n" + trial["inclusion_criteria"] + "\n" + trial["exclusion_criteria"]


def interview(patient_id, trials, budget):
    all_trials = []
    for trial_id in trials:
        all_trials.append(trial_text(trial_id))
    base = QUESTIONER_PROMPT.replace("{trials}", "\n\n".join(all_trials))

    transcript = []  # list of (question, answer)
    verdicts = None
    while verdicts is None:
        lines = []
        for question, answer in transcript:
            lines.append("Coordinator: " + question + "\nPatient: " + answer)
        conversation = "\n".join(lines)
        if conversation == "":
            conversation = "(none yet)"
        prompt = base.replace("{transcript}", conversation)
        if len(transcript) >= budget:
            prompt += STOP_NOW

        move = parse_json(ask_llm(prompt))
        if move.get("action") == "ask" and move.get("question") and len(transcript) < budget:
            question = move["question"]
            transcript.append((question, ask_patient(patient_id, question)))
        else:
            said = move.get("verdicts")
            if not said:
                said = {}
            verdicts = {}
            for trial_id in trials:
                if said.get(trial_id) == "ineligible":
                    verdicts[trial_id] = "ineligible"
                else:
                    verdicts[trial_id] = "eligible"

    turns = []
    for question, answer in transcript:
        turns.append({"nct": None, "var": None, "question": question, "answer": answer, "informative": False,
                      "verdicts": verdicts})
    initial = {}
    for trial_id in trials:
        initial[trial_id] = "eligible"
    return {"qid": patient_id, "trials": list(trials), "initial_verdicts": initial, "turns": turns,
            "final_verdicts": verdicts}
