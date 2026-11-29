import json
from pathlib import Path

from smt_trial_matching.policies import candidate_questions, ours, score_question
from smtstate import TrialState
from smtstate.runner import run_patient
from smtstate.sim import AnswerKeySimulator

ROOT = Path(__file__).resolve().parents[1]
DEMO_PATIENT_ID = "trec-202112"  # dev patient from the onboarding doc
SLEEP_TRIAL = "NCT01029561"  # gold ineligible; 3 cohorts


def trials_of(patient_id):
    return [pair["nct"] for pair in map(json.loads, (ROOT / "data/pairs.jsonl").open()) if pair["qid"] == patient_id]


def test_candidates_include_cohort_knockouts_missed_by_informative():
    state = TrialState(SLEEP_TRIAL)
    informative = {var for var, _ in state.informative()}
    assert "patient_is_included_in_obesity_surgery_program_now" in set(candidate_questions(state)) - informative


def test_score_rewards_ruling_out_cohorts():
    state = TrialState(SLEEP_TRIAL)
    assert score_question(state, "patient_is_included_in_obesity_surgery_program_now") > 0
    state.answers["patient_is_included_in_obesity_surgery_program_now"] = False
    state.answers["patient_is_included_in_obesity_surgery_program"] = False
    state.answers["patient_has_diagnosis_of_sleep_apnea_now"] = False
    assert state.status() == "ineligible" and candidate_questions(state) == []


def test_policy_fixes_the_demo_patient_and_never_repeats():
    log = run_patient(DEMO_PATIENT_ID, trials_of(DEMO_PATIENT_ID), ours, AnswerKeySimulator(), budget=60)
    asked = [(turn["nct"], turn["var"]) for turn in log["turns"]]
    assert len(asked) == len(set(asked))
    assert log["final_verdicts"][SLEEP_TRIAL] == "ineligible"
