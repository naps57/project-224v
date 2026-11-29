from smt_trial_matching import interview, llm

TRIAL_ID = "NCT04772456"
BOOL_VAR = "patient_has_finding_of_lesion_of_brain_now@@interpreted_as_suspected_infiltrating_glioma"


def fake_model(monkeypatch, tmp_path, reply):
    monkeypatch.setattr(llm, "CACHE", tmp_path)
    monkeypatch.setattr(llm, "call_gemini", lambda prompt: reply(prompt))


def test_reader_keeps_only_values_of_the_right_type(monkeypatch, tmp_path):
    facts = [(TRIAL_ID, BOOL_VAR), (TRIAL_ID, "patient_age_value_recorded_now_in_years")]
    fake_model(monkeypatch, tmp_path, lambda prompt: '```json\n{"1": "yes", "2": 34}\n```')
    assert interview.read_reply("q", "r", facts) == {facts[1]: 34}  # "yes" is not a bool: left unknown
    fake_model(monkeypatch, tmp_path / "b", lambda prompt: "nothing useful")
    assert interview.read_reply("q", "r", facts) == {}


def test_one_reply_fills_other_open_facts(monkeypatch, tmp_path):
    from smtstate import TrialState

    states = {TRIAL_ID: TrialState(TRIAL_ID, {})}
    patient = interview.LLMPatient()
    patient.attach(lambda states, asked, rng: None)(states, set(), None)
    facts = patient.open_facts(TRIAL_ID, BOOL_VAR)
    assert facts[0] == (TRIAL_ID, BOOL_VAR) and len(facts) > 1
    number, other = next((number, var) for number, (trial_id, var) in enumerate(facts[1:], 2) if states[TRIAL_ID].types[var] == "Bool")
    fake_model(monkeypatch, tmp_path, lambda prompt: '{"%d": false}' % number if prompt.startswith("A research") else "No.")
    assert patient.answer("trec-20211", TRIAL_ID, BOOL_VAR) is None
    assert states[TRIAL_ID].answers[other] is False


def test_intake_comes_first_and_unknown_topics_are_skipped(monkeypatch, tmp_path):
    from smtstate import TrialState

    states = {TRIAL_ID: TrialState(TRIAL_ID, {})}
    patient = interview.LLMPatient()
    fake_model(monkeypatch, tmp_path, lambda prompt: "I'm not sure." if prompt.startswith("You are role")
               else "{}" if prompt.startswith("A research") else "A question?")
    picks = iter([(TRIAL_ID, BOOL_VAR), (TRIAL_ID, BOOL_VAR), (TRIAL_ID, "patient_age_value_recorded_now_in_years")])
    policy = patient.attach(lambda states, asked, rng: next(picks))
    policy(states, set(), None)
    for _ in interview.INTAKE:
        patient.answer("trec-20211", TRIAL_ID, BOOL_VAR)
    assert [turn["question"] for turn in patient.transcript] == list(interview.INTAKE)
    assert not patient.unknown_topics  # "not sure" to an intake question rules out no topic
    patient.answer("trec-20211", TRIAL_ID, BOOL_VAR)  # "not sure": this topic is now known to be unknown
    asked = set()
    assert policy(states, asked, None) == (TRIAL_ID, "patient_age_value_recorded_now_in_years")  # skipped the topic
    assert (TRIAL_ID, BOOL_VAR) in asked
