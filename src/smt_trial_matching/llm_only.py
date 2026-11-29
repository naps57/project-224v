import json

from smt_trial_matching.interview import parse_json
from smt_trial_matching.llm import ask_llm
from smt_trial_matching.patient import ask_patient

file = open("docs/llm_only_baseline_prompt.md")
text = file.read()
file.close()
QUESTIONER_PROMPT = text.split("```")[1].strip()
STOP_NOW = "\nYou have no questions left: stop now and give your verdicts."


def trial_text(trial_id):
    file = open("data/trials/" + trial_id + ".json")
    trial = json.load(file)
    file.close()
    text = "## " + trial_id + ": " + trial["title"] + "\n"
    text = text + trial["inclusion_criteria"] + "\n"
    text = text + trial["exclusion_criteria"]
    return text


def interview(patient_id, trials, budget):
    all_trials = ""
    for trial_id in trials:
        if all_trials != "":
            all_trials = all_trials + "\n\n"
        all_trials = all_trials + trial_text(trial_id)
    base = QUESTIONER_PROMPT.replace("{trials}", all_trials)

    questions = []
    answers = []
    verdicts = None
    while verdicts == None:
        conversation = ""
        for i in range(len(questions)):
            if conversation != "":
                conversation = conversation + "\n"
            conversation = conversation + "Coordinator: " + questions[i] + "\nPatient: " + answers[i]
        if conversation == "":
            conversation = "(none yet)"
        prompt = base.replace("{transcript}", conversation)
        if len(questions) >= budget:
            prompt = prompt + STOP_NOW

        move = parse_json(ask_llm(prompt))
        wants_to_ask = False
        if "action" in move and move["action"] == "ask":
            if "question" in move and move["question"]:
                if len(questions) < budget:
                    wants_to_ask = True

        if wants_to_ask:
            question = move["question"]
            questions.append(question)
            answers.append(ask_patient(patient_id, question))
        else:
            said = {}
            if "verdicts" in move and move["verdicts"]:
                said = move["verdicts"]
            # if a trial is missing or the answer is weird, count it as eligible
            verdicts = {}
            for trial_id in trials:
                if trial_id in said and said[trial_id] == "ineligible":
                    verdicts[trial_id] = "ineligible"
                else:
                    verdicts[trial_id] = "eligible"

    turns = []
    for i in range(len(questions)):
        turn = {}
        turn["nct"] = None
        turn["var"] = None
        turn["question"] = questions[i]
        turn["answer"] = answers[i]
        turn["informative"] = False
        turn["verdicts"] = verdicts
        turns.append(turn)

    initial = {}
    for trial_id in trials:
        initial[trial_id] = "eligible"

    log = {}
    log["qid"] = patient_id
    log["trials"] = trials
    log["initial_verdicts"] = initial
    log["turns"] = turns
    log["final_verdicts"] = verdicts
    return log
