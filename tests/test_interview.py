"""Question writer, answer reader and LLMPatient, with the model call replaced (no API key needed)."""

from smt_trial_matching import interview, llm

NCT = "NCT04772456"
BOOL_VAR = "patient_has_finding_of_lesion_of_brain_now@@interpreted_as_suspected_infiltrating_glioma"


def fake_model(monkeypatch, tmp_path, reply):
    monkeypatch.setattr(llm, "CACHE", tmp_path)
    monkeypatch.setattr(llm, "call_gemini", lambda prompt: reply(prompt))


def test_reader_keeps_only_values_of_the_right_type(monkeypatch, tmp_path):
    facts = [(NCT, BOOL_VAR), (NCT, "patient_age_value_recorded_now_in_years")]
    fake_model(monkeypatch, tmp_path, lambda p: '```json\n{"1": "yes", "2": 34}\n```')
    assert interview.read_reply("q", "r", facts) == {facts[1]: 34}  # "yes" is not a bool: left unknown
    fake_model(monkeypatch, tmp_path / "b", lambda p: "nothing useful")
    assert interview.read_reply("q", "r", facts) == {}


def test_one_reply_fills_other_open_facts(monkeypatch, tmp_path):
    from smtstate import TrialState

    states = {NCT: TrialState(NCT, {})}
    p = interview.LLMPatient()
    p.attach(lambda s, a, r: None)(states, set(), None)
    facts = p.open_facts(NCT, BOOL_VAR)
    assert facts[0] == (NCT, BOOL_VAR) and len(facts) > 1
    i, other = next((i, v) for i, (n, v) in enumerate(facts[1:], 2) if states[NCT].types[v] == "Bool")
    fake_model(monkeypatch, tmp_path, lambda prompt: '{"%d": false}' % i if prompt.startswith("A research") else "No.")
    assert p.answer("trec-20211", NCT, BOOL_VAR) is None
    assert states[NCT].answers[other] is False


def test_intake_comes_first_and_unknown_topics_are_skipped(monkeypatch, tmp_path):
    from smtstate import TrialState

    states = {NCT: TrialState(NCT, {})}
    p = interview.LLMPatient()
    fake_model(monkeypatch, tmp_path, lambda prompt: "I'm not sure." if prompt.startswith("You are role")
               else "{}" if prompt.startswith("A research") else "A question?")
    picks = iter([(NCT, BOOL_VAR), (NCT, BOOL_VAR), (NCT, "patient_age_value_recorded_now_in_years")])
    policy = p.attach(lambda s, asked, r: next(picks))
    policy(states, set(), None)
    for _ in interview.INTAKE:
        p.answer("trec-20211", NCT, BOOL_VAR)
    assert [t["question"] for t in p.transcript] == list(interview.INTAKE)
    assert not p.unknown_topics  # "not sure" to an intake question rules out no topic
    p.answer("trec-20211", NCT, BOOL_VAR)  # "not sure": this topic is now known to be unknown
    asked = set()
    assert policy(states, asked, None) == (NCT, "patient_age_value_recorded_now_in_years")  # skipped the topic
    assert (NCT, BOOL_VAR) in asked
