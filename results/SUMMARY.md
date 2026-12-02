# Final results

Everything for the poster and report is in this folder. No more runs are needed.

## Table 1: accuracy (95% CI, bootstrap over patients)

28 dev patients, 29 test patients, LLM patient, 10 questions.

| Agent | Avg questions (dev / test) | Dev | Test |
|---|---|---|---|
| LLM Only | 3.8 / 4.0 | .803 [.729, .869] | .783 [.663, .890] |
| + Intake | 5.2 / 5.5 | .809 [.740, .875] | .794 [.697, .884] |
| + Intake + FullBudget | 10 / 10 | .825 [.761, .882] | .811 [.704, .914] |
| Greedy SMT | 9.1 / 9.0 | .750 [.676, .822] | .697 [.621, .791] |
| Ours | 9.1 / 9.2 | .739 [.649, .826] | .754 [.672, .851] |

All agents have a budget of 10. The SMT agents stop early once every trial is decided.

Footnote: LLM-only rows rerun after fixing a bug where a reply that was not JSON ended the conversation and marked every trial eligible.

Where the numbers come from:
- Ours and Greedy SMT: the official run, `results/dev` and `results/test`. Not rerun, so test was run once.
- The three LLM-only agents: `results/fixed_run/dev` and `results/fixed_run/test`.
- All CIs and p-values: `results/fixed_run/cis.txt`.

## Ours vs each baseline (paired 95% CI)

| Ours vs | Dev | Test |
|---|---|---|
| Greedy SMT | -.011 [-.064, +.046] | +.057 [-.007, +.128] |
| LLM Only | -.064 [-.130, .000] | -.029 [-.114, +.046] |
| + Intake | -.069 [-.140, .000] | -.040 [-.104, +.022] |
| + Intake + FullBudget | **-.085 [-.163, -.011]** | -.057 [-.139, +.012] |

Only one CI excludes 0: on dev, FullBudget is reliably better than ours. Every other comparison shows no reliable difference.

**Conclusion:** at 10 questions, SMT-backed question choice does not beat an LLM-only agent given the same intake and budget, and ours and greedy SMT show no reliable difference. With about 28 patients per split the intervals are wide; this belongs in the limitations.

## The bug that changed the LLM-only rows

- Sometimes Gemini wrote its question as plain text instead of JSON.
- `llm_only.py` treated that as "stop" and marked every trial eligible.
- In FullBudget mode it also retried with the identical prompt, which returned the same cached reply.
- This hit all three LLM-only agents, not just FullBudget: 13 conversations across dev and test.
- The fix: retry up to 3 times with a reminder line that changes on each try, so each retry makes a new call.
- The other conversations are unchanged from the latest run, `results/latest_run`. The official run's LLM-only replies were no longer in the cache, so the rerun follows the latest run's conversations.

## Analysis (Cyrus's 3b, 3c, 3d)

Full output: `results/analysis.txt`. Run it with `python analysis.py`; it makes no API calls.

These use ours from the official run, which was not rerun, so they are final.

**3b: answer reader vs the gpt5_oracle answer key**
- When both have a value: 98.2% agree on dev (545/555), 99.1% on test (528/533).
- The reader filled in 72 dev / 86 test values that the key says the note does not settle.
- 28 dev / 40 test asked facts came back blank although the key has a value.
- Takeaway: errors do not mainly come from reading replies.

**3c: why ours got verdicts wrong (all wrong pairs)**

| Reason | Dev (49) | Test (43) |
|---|---|---|
| Budget ran out (deciding fact never asked) | 31 | 30 |
| Reader error | 9 | 5 |
| Patient said "not sure" | 5 | 3 |
| Program error (wrong even with every fact correct) | 4 | 3 |
| Reader missed it (blank, patient did not say "not sure") | 0 | 2 |

- Reasons are checked in that order: program, then reader, then not sure / missed, then budget. A pair with two causes counts under the first one.
- `results/analysis.txt` also prints 20 of the dev cases with their full conversations, for examples (12 budget, 4 reader, 4 not sure).

**3d: ablation (dev only, answer-key patient, 10 questions)**

| Setting | Accuracy | Gap vs normal (paired 95% CI) |
|---|---|---|
| normal | .654 | |
| use_value=False | .601 | -.053 [-.103, -.013] |
| w_numeric=0 | .601 | -.053 [-.092, -.021] |
| w_eligible=0 | .654 | .000 [.000, .000] |
| p_yes=0.5 | .612 | -.043 [-.097, +.005] |

- This uses the answer-key patient, not the LLM patient, so compare these rows only with each other, not with Table 1.

## Known limitations (Cyrus's two code issues, not fixed)

Fixing either one would mean rerunning ours on test, so they are listed as limitations instead.
- ValuePolicy adds up a variable's score across trials, but in lookup mode the answer is recorded for only one trial, so that value is overcounted.
- When the reader fails to extract a value, the topic is skipped for good, so a reading failure is treated the same as the patient not knowing.
