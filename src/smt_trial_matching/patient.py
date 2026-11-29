from smt_trial_matching.data import ROOT, patient_note
from smt_trial_matching.llm import ask_llm

text = (ROOT / "docs" / "nl_simulator_prompt.md").read_text()
PATIENT_PROMPT = text.split("```")[1].strip()


def ask_patient(patient_id, question):
    prompt = PATIENT_PROMPT.format(patient_note=patient_note(patient_id), question=question)
    return ask_llm(prompt)
