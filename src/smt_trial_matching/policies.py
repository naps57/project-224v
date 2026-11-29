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


def answer_value(state, var, value, cohorts):
    # how much we would learn about one trial if the patient said var = val
    answers = dict(state.answers)
    answers[var] = value
    after = state.cohort_status(answers)
    if all(status == "ineligible" for status in after.values()):
        return W_INELIGIBLE
    if any(status == "eligible" for status in after.values()):
        return W_ELIGIBLE
    knocked_out = 0
    for cohort in cohorts:
        if after[cohort] == "ineligible":
            knocked_out += 1
    return W_COHORT * knocked_out / len(cohorts)


def candidate_questions(state):
    # every unanswered variable in the trial's open cohorts
    names = set()
    for cohort in open_cohorts(state):
        for program in state.cohorts[cohort]:
            for var in program.types:
                if state.answers.get(var) is None:
                    names.add(var)
    return sorted(names)


def score_question(state, var):
    cohorts = open_cohorts(state)
    if len(cohorts) == 0:
        return 0.0
    if state.types[var] != "Bool":
        return W_NUMBER
    yes = answer_value(state, var, True, cohorts)
    no = answer_value(state, var, False, cohorts)
    return P_YES * yes + (1 - P_YES) * no


def tie_key(name):
    # for breaking ties: alphabetical, except a name that is the start of a longer name goes after it
    # (so the more specific fact, like asthma_now@@uncontrolled, goes before asthma_now)
    return name + "~"


def ours(states, asked, rng):
    # returns (trial, variable) to ask about next, or None to stop
    total = {}  # variable -> its score added up over all trials
    best_score = {}  # variable -> its highest score in any one trial
    best_trial = {}  # variable -> the trial with that score
    for trial_id, state in states.items():
        if state.status() != "undetermined":
            continue
        for var in candidate_questions(state):
            if (trial_id, var) in asked:
                continue
            score = score_question(state, var)
            if score <= 0:
                continue
            if var not in total:
                total[var] = 0.0
                best_score[var] = score
                best_trial[var] = trial_id
            total[var] += score
            if score > best_score[var]:
                best_score[var] = score
                best_trial[var] = trial_id
            elif score == best_score[var] and tie_key(trial_id) < tie_key(best_trial[var]):
                best_trial[var] = trial_id

    if len(total) == 0:
        return None
    pick = None
    for var in sorted(total, key=tie_key):
        if pick is None or total[var] > total[pick]:
            pick = var
    return best_trial[pick], pick

