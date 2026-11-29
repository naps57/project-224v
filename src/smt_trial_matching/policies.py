"""Our question-asking policy: ask the question whose answer could settle the most.

A policy is a function ``policy(states, asked, rng) -> (trial, variable) | None`` (None = stop), where
``states`` maps each candidate trial to its solver state (smtstate/state.py).
"""

from __future__ import annotations
from dataclasses import dataclass
from typing import Any
import functools


@dataclass(frozen=True)
class ValueConfig:
    """Weights for the value of a possible answer and an ablation switch."""
    w_numeric: float = 0.3
    w_eligible: float = 0.2  # sensitivity analysis, see what happens when 0 
    p_yes: float = 0.2  # assumed chance a yes/no answer is yes (set once, not learned or tuned)
    use_value: bool = True  # False (ablation)


def _answer_value(state, var, val, open_cohorts, cfg):
    """Value of ``var = val`` for one trial"""
    after = state.cohort_status({**state.answers, var: val})
    if any(s == "eligible" for s in after.values()):
        return cfg.w_eligible
    knocked = sum(after[c] == "ineligible" for c in open_cohorts)
    return knocked / len(open_cohorts)


def trial_scores(state, cfg):
    open_c = [c for c, s in state.cohort_status().items() if s == "open"]
    scores = {}
    for v in state.candidates(open_c): #YET TO DEFINE STATE.CANDIDATES (just names)
        if state.answers.get(v) is not None:
            continue
        if state.types[v] != "Bool":
            scores[v] = cfg.w_numeric if cfg.use_value else 1.0
        else:
            yes, no = (_answer_value(state, v, x, open_c, cfg) for x in (True, False))
            scores[v] = cfg.p_yes * yes + (1 - cfg.p_yes) * no if cfg.use_value else float(yes or no)
    return scores


def ValuePolicy(states, asked, _rng, cfg=ValueConfig()):
    """Ask about the fact whose answer could settle the most"""
    total = {}
    max_trial = {}
    for n, s in states.items():
        if s.status() != "undetermined":
            continue
        scores = trial_scores(s, cfg)
        for v, score in scores.items():
            if (n, v) in asked or score <= 0:
                continue
            total[v] = total.get(v, 0.0) + score
            if v not in max_trial or score > max_trial[v][0] or \
                    (score == max_trial[v][0] and tie_key(n) < tie_key(max_trial[v][1])):
                max_trial[v] = (score, n)
    if not total:
        return None
    pick = None
    for v in sorted(total, key=tie_key):
        if pick is None or total[v] > total[pick]:
            pick = v
    return (max_trial[pick][1], pick)


def tie_key(name):
    # ties go alphabetically, except a name that is the start of a longer one goes after it
    # (so the more specific fact, like asthma_now@@uncontrolled, goes before asthma_now)
    return name + "~"

value_policy = ValuePolicy
value_policy_no_value = functools.partial(ValuePolicy, cfg=ValueConfig(use_value=False))  # ablation