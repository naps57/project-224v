# The simulated patient: Gemini answers from the patient's note, using the course's prompt
# (the part between ``` in docs/nl_simulator_prompt.md).

from smt_trial_matching.data import ROOT, patient_note
from smt_trial_matching.llm import ask_llm

text = (ROOT / "docs" / "nl_simulator_prompt.md").read_text()
PATIENT_PROMPT = text.split("```")[1].strip()


def ask_patient(qid, question):
    prompt = PATIENT_PROMPT.format(patient_note=patient_note(qid), question=question)
    return ask_llm(prompt)
