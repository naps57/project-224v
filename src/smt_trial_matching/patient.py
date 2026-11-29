from smt_trial_matching.data import patient_note
from smt_trial_matching.llm import ask_llm

file = open("docs/nl_simulator_prompt.md")
text = file.read()
file.close()
PATIENT_PROMPT = text.split("```")[1].strip()


def ask_patient(patient_id, question):
    note = patient_note(patient_id)
    prompt = PATIENT_PROMPT.replace("{patient_note}", note)
    prompt = prompt.replace("{question}", question)
    return ask_llm(prompt)
