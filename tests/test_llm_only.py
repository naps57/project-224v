from smt_trial_matching import llm, llm_only

TRIALS = ["NCT04772456", "NCT00001640"]


def test_asks_then_stops_with_verdicts(monkeypatch, tmp_path):
    def fake_gemini(prompt):
        if prompt.startswith("You are role-playing"):
            return "I'm not sure."
        asked = prompt.count("Coordinator:")
        if asked < 2:
            return '{"action": "ask", "question": "How old are you? ' + str(asked) + '"}'
        return '```json\n{"action": "stop", "verdicts": {"NCT04772456": "ineligible"}}\n```'

    monkeypatch.setattr(llm, "CACHE", tmp_path)
    monkeypatch.setattr(llm, "call_gemini", fake_gemini)
    log = llm_only.interview("trec-20211", TRIALS, 15)

    assert len(log["turns"]) == 2
    assert log["turns"][0]["answer"] == "I'm not sure."
    # NCT00001640 was left out, so it counts as eligible
    assert log["final_verdicts"]["NCT04772456"] == "ineligible"
    assert log["final_verdicts"]["NCT00001640"] == "eligible"
    for turn in log["turns"]:
        assert turn["verdicts"] == log["final_verdicts"]


def test_budget_forces_a_stop_and_bad_json_means_eligible(monkeypatch, tmp_path):
    def fake_gemini(prompt):
        if prompt.startswith("You are role-playing"):
            return "I'm not sure."
        if llm_only.STOP_NOW in prompt:
            return "sorry, no JSON here"
        asked = prompt.count("Coordinator:")
        return '{"action": "ask", "question": "Q' + str(asked) + '?"}'

    monkeypatch.setattr(llm, "CACHE", tmp_path)
    monkeypatch.setattr(llm, "call_gemini", fake_gemini)
    log = llm_only.interview("trec-20211", TRIALS, 3)

    assert len(log["turns"]) == 3
    assert log["final_verdicts"]["NCT04772456"] == "eligible"
    assert log["final_verdicts"]["NCT00001640"] == "eligible"
