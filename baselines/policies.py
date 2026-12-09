"""Baseline questioning policy (no LLM needed). Returns (nct, variable) or None to stop."""

def _undetermined(states):
    return [n for n, s in states.items() if s.status() == 'undetermined']

def greedy_smt(states, asked, rng):
    """SMT-guided: ask an INFORMATIVE variable (one whose answer can change a trial's status), preferring answers that
    would decide the trial (eligible/ineligible) and Bool over numeric; stop when no trial has an informative question."""
    best, best_score = None, -1
    for n in _undetermined(states):
        for v, res in states[n].informative():
            if (n, v) in asked: continue
            outcomes = [r for k, r in res.items() if k in (True, False)]
            score = 2 * sum(r != 'undetermined' for r in outcomes) + (1 if outcomes else 0)
            if score > best_score: best, best_score = (n, v), score
    return best
