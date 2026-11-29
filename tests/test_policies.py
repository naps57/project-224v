"""Our question-choice policy (no LLM calls; the policy never reads an answer key)."""

import json
from pathlib import Path

from smt_trial_matching.policies import candidate_questions, ours, score_question
from smtstate import TrialState
from smtstate.runner import run_patient
from smtstate.sim import AnswerKeySimulator

ROOT = Path(__file__).resolve().parents[1]
DEMO_QID = "trec-202112"  # dev patient from the onboarding doc
SLEEP_TRIAL = "NCT01029561"  # gold ineligible; 3 cohorts


def trials_of(qid):
    return [p["nct"] for p in map(json.loads, (ROOT / "data/pairs.jsonl").open()) if p["qid"] == qid]


def test_candidates_include_cohort_knockouts_missed_by_informative():
    s = TrialState(SLEEP_TRIAL)
    informative = {v for v, _ in s.informative()}
    assert "patient_is_included_in_obesity_surgery_program_now" in set(candidate_questions(s)) - informative


def test_score_rewards_ruling_out_cohorts():
    s = TrialState(SLEEP_TRIAL)
    assert score_question(s, "patient_is_included_in_obesity_surgery_program_now") > 0
    s.answers["patient_is_included_in_obesity_surgery_program_now"] = False
    s.answers["patient_is_included_in_obesity_surgery_program"] = False
    s.answers["patient_has_diagnosis_of_sleep_apnea_now"] = False
    assert s.status() == "ineligible" and candidate_questions(s) == []


def test_policy_fixes_the_demo_patient_and_never_repeats():
    ep = run_patient(DEMO_QID, trials_of(DEMO_QID), ours, AnswerKeySimulator(), budget=60)
    asked = [(t["nct"], t["var"]) for t in ep["turns"]]
    assert len(asked) == len(set(asked))
    assert ep["final_verdicts"][SLEEP_TRIAL] == "ineligible"
