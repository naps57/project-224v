"""Question writer, answer reader and LLMPatient, with the model call replaced (no API key needed)."""

from smt_trial_matching import interview, llm

NCT = "NCT04772456"
BOOL_VAR = "patient_has_finding_of_lesion_of_brain_now@@interpreted_as_suspected_infiltrating_glioma"
AGE = "patient_age_value_recorded_now_in_years"

def fake_model(monkeypatch, tmp_path, reply):
    monkeypatch.setattr(llm, "CACHE", tmp_path)
    monkeypatch.setattr(llm, "_call_gemini", lambda prompt: reply(prompt))


def test_reader_keeps_only_values_of_the_right_type(monkeypatch, tmp_path):
    facts = [(NCT, BOOL_VAR), (NCT, "patient_age_value_recorded_now_in_years")]
    fake_model(monkeypatch, tmp_path, lambda p: '```json\n{"1": "yes", "2": 34}\n```')
    assert interview.read_reply("q", "r", facts) == {facts[1]: 34}  # "yes" is not a bool: left unknown
    fake_model(monkeypatch, tmp_path / "b", lambda p: "nothing useful")
    assert interview.read_reply("q", "r", facts) == {}


def test_llm_patient_writes_asks_reads_and_logs(monkeypatch, tmp_path):
    def reply(prompt):
        if prompt.startswith("You are a research coordinator"):
            return "Have your doctors said the brain lesion might be a glioma?"
        if prompt.startswith("You are role-playing a patient"):
            return "Yes, they did."
        return '{"1": true}'

    fake_model(monkeypatch, tmp_path, reply)
    p = interview.LLMPatient()
    assert p.answer("trec-20211", NCT, BOOL_VAR) is True
    assert p.transcript[0]["reply"] == "Yes, they did."


def test_one_reply_fills_other_open_facts(monkeypatch, tmp_path):
    from smtstate import TrialState

    states = {NCT: TrialState(NCT, {})}
    p = interview.LLMPatient()
    p.attach(lambda s, a, r: None)(states, set(), None)
    facts = p.open_facts(NCT, BOOL_VAR)
    assert facts[0] == (NCT, BOOL_VAR) and len(facts) > 1
    other = next(v for n, v in facts[1:] if states[NCT].types[v] == "Bool")
    line = "yes/no: " + interview.describe(interview.variable(NCT, other))

    def reply(prompt):
        if not prompt.startswith("A research"):
            return "No."
        i = next(row.split(".")[0] for row in prompt.splitlines() if row.endswith(line))  # the id the reader sees
        return '{"%s": false}' % i
    
    fake_model(monkeypatch, tmp_path, reply)
    assert p.answer("trec-20211", NCT, BOOL_VAR) is None
    assert states[NCT].answers[other] is False


def test_a_variable_without_a_meaning_is_described_by_its_name():
    v = {"name": "patient_has_finding_of_skin_lesion_now@@precludes_attachment_of_sensors", "meaning": None}
    assert interview.describe(v) == ("patient has finding of skin lesion now, "
                                     "specifically: precludes attachment of sensors")


def test_facts_on_the_same_topic_share_one():
    t = interview.topic
    assert t("patient_has_finding_of_asthma_now") == t("patient_has_finding_of_asthma_inthehistory") \
        == t("patient_has_diagnosis_of_asthma_now") == t("patient_has_finding_of_asthma_now@@uncontrolled")
    assert t("patient_has_finding_of_asthma_now") != t("patient_has_finding_of_diabetes_mellitus_now")


def test_a_group_is_asked_in_one_question(monkeypatch, tmp_path):
    sent = []
    fake_model(monkeypatch, tmp_path, lambda p: sent.append(p) or "Have you had asthma, and do you still?")
    interview.write_question([("NCT00000577", "patient_has_diagnosis_of_asthma_now"),
                              ("NCT00000577", "patient_has_diagnosis_of_asthma_now"),  # same meaning: one line
                              ("NCT00512837", "patient_has_finding_of_uncontrolled_asthma_now")])
    assert sent[0].startswith("You are a research coordinator screening a patient for clinical trials")
    assert sent[0].count("\n- ") == 2 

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

def test_a_fact_shared_by_trials_is_listed_once_and_fills_all(monkeypatch, tmp_path):
    sent = []
    fake_model(monkeypatch, tmp_path, lambda p: sent.append(p) or '{"1": 34}')
    facts = [("NCT00039962", AGE), ("NCT00042705", AGE)]  # same meaning in both trials
    assert interview.read_reply("q", "r", facts) == {facts[0]: 34, facts[1]: 34}
    assert "2. " not in sent[0].split("Facts")[1].split("Rules")[0]  # one line, not two


def test_a_group_question_covers_at_most_group_size_distinct_facts(monkeypatch, tmp_path):
    from smtstate import TrialState

    sent = []
    fake_model(monkeypatch, tmp_path, lambda p: sent.append(p) or "A question?")
    vs = [v for v in TrialState(NCT, {}).candidates() if interview.variable(NCT, v)][:interview.GROUP_SIZE + 1]
    interview.write_question([(NCT, vs[0])] * 3 + [(NCT, v) for v in vs[1:]])  # copies don't use up slots
    assert sent[0].count("\n- ") == interview.GROUP_SIZE


def test_a_variable_without_a_definition_is_skipped_not_asked(monkeypatch, tmp_path):
    from smtstate import TrialState

    fake_model(monkeypatch, tmp_path, lambda p: "unused")
    undefined = ("NCT01772147", "serum_pregnancy_test_result_at_screening")
    p = interview.LLMPatient()
    assert p.answer("trec-20211", *undefined) is None and not p.transcript  # no question asked
    picks = iter([undefined, (NCT, AGE)])
    asked = set()
    assert p.attach(lambda s, a, r: next(picks))({NCT: TrialState(NCT, {})}, asked, None) == (NCT, AGE)
    assert undefined in asked


def test_intake_picks_left_unsettled_are_asked_again(monkeypatch, tmp_path):
    from smtstate.runner import run_patient

    fake_model(monkeypatch, tmp_path, lambda p: "I'm not sure." if p.startswith("You are role")
               else "{}" if p.startswith("A research") else "A question?")
    p = interview.LLMPatient()

    def policy(states, asked, rng):
        return next(((NCT, v) for v in states[NCT].candidates() if (NCT, v) not in asked), None)

    turns = run_patient("trec-20211", [NCT], p.attach(policy), p, budget=len(interview.INTAKE) + 1)["turns"]
    assert turns[len(interview.INTAKE)]["var"] == turns[0]["var"]  # first intake pick comes back