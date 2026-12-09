# SMT-Guided Interviews for Clinical Trial Matching

CS 224V final project (Arda Dastan, John Napoli).

## Setup

Python 3.11+. From this folder:

```
pip install z3-solver numpy google-genai pytest
export GEMINI_API_KEY=...   # only needed for runs that call Gemini
```

Run every command from this folder.

## Commands

| Command | What it does | Calls Gemini? |
|---|---|---|
| `python run.py --split dev` | All 5 agents with the LLM patient, prints accuracy and CIs | yes |
| `python run.py --split dev --patient lookup` | Ours vs Greedy SMT with the answer-key patient (Table 3) | no |
| `python analysis.py` | Ablation, answer reader check, why each wrong verdict was wrong | no |
| `python measure_costs.py` | Cost and time per interview on 10 dev patients | yes |
| `python demo/demo.py --split dev` | Opens a page that replays the saved conversations | no |
| `PYTHONPATH=src python -m pytest` | Tests | no |

Use `--split test` for the test set.

## Folders

- `src/smt_trial_matching/`: our policy, the interview loop (question writer, reader), the LLM-only agents
- `smtstate/`: solver state, runner, answer-key patient
- `baselines/`: Greedy SMT
- `data/`: patients, trials, compiled SMT programs, answer key
- `docs/`: the simulated patient and LLM-only prompts (read by the code)
- `results/`: saved logs and numbers; see `results/SUMMARY.md` for which files the paper uses
