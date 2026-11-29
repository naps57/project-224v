# Our question-asking policy: ask about the fact whose answer could settle the most trials.
#
# For each open fact we work out how much a yes and a no would settle, and we assume the answer is
# yes only 20% of the time (most patients don't have most of the conditions a trial asks about).
#   - ruling a trial out is worth 1
#   - ruling out some of a trial's cohorts is worth that fraction of 1
#   - making a trial definitely eligible is worth 0.2
#   - a number question (like age) is always worth 0.3
# A fact's score is added up over every undecided trial that asks about it.
# Nothing here is learned from the answer key.

W_INELIGIBLE = 1.0
W_COHORT = 1.0
W_ELIGIBLE = 0.2
W_NUMBER = 0.3
P_YES = 0.2


def open_cohorts(state):
    result = []
    for cohort, status in state.cohort_status().items():
        if status == "open":
            result.append(cohort)
    return result


def answer_value(state, var, val, cohorts):
    # how much we would learn about one trial if the patient said var = val
    answers = dict(state.answers)
    answers[var] = val
    after = state.cohort_status(answers)
    if all(s == "ineligible" for s in after.values()):
        return W_INELIGIBLE
    if any(s == "eligible" for s in after.values()):
        return W_ELIGIBLE
    knocked_out = 0
    for c in cohorts:
        if after[c] == "ineligible":
            knocked_out += 1
    return W_COHORT * knocked_out / len(cohorts)


def candidate_questions(state):
    # every unanswered variable in the trial's open cohorts
    names = set()
    for c in open_cohorts(state):
        for program in state.cohorts[c]:
            for var in program.types:
                if state.answers.get(var) is None:
                    names.add(var)
    return sorted(names)


def score_question(state, var, use_value=True):
    cohorts = open_cohorts(state)
    if len(cohorts) == 0:
        return 0.0
    if state.types[var] != "Bool":
        return W_NUMBER
    if_yes = answer_value(state, var, True, cohorts)
    if_no = answer_value(state, var, False, cohorts)
    if not use_value:
        if if_yes > 0 or if_no > 0:
            return 1.0
        return 0.0
    return P_YES * if_yes + (1 - P_YES) * if_no


def tie_key(name):
    # for breaking ties: alphabetical, except a name that is the start of a longer name goes after it
    # (so the more specific fact, like asthma_now@@uncontrolled, goes before asthma_now)
    return name + "~"


def ours(states, asked, rng, use_value=True):
    # returns (trial, variable) to ask about next, or None to stop
    total = {}  # variable -> its score added up over all trials
    best_score = {}  # variable -> its highest score in any one trial
    best_trial = {}  # variable -> the trial with that score
    for nct, state in states.items():
        if state.status() != "undetermined":
            continue
        for var in candidate_questions(state):
            if (nct, var) in asked:
                continue
            score = score_question(state, var, use_value)
            if score <= 0:
                continue
            if var not in total:
                total[var] = 0.0
                best_score[var] = score
                best_trial[var] = nct
            total[var] += score
            if score > best_score[var]:
                best_score[var] = score
                best_trial[var] = nct
            elif score == best_score[var] and tie_key(nct) < tie_key(best_trial[var]):
                best_trial[var] = nct

    if len(total) == 0:
        return None
    pick = None
    for var in sorted(total, key=tie_key):
        if pick is None or total[var] > total[pick]:
            pick = var
    return best_trial[pick], pick


def ours_no_value(states, asked, rng):
    # ablation: every question that could decide something counts the same
    return ours(states, asked, rng, use_value=False)
