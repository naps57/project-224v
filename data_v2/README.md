# data_v2

A drop-in copy of `data/` with the 18 TREC 2021 patients the staff left out (topics 3, 4, 10, 11, 50, 54, 55,
65–75) added as a fresh holdout. Nothing in `data/` is changed.

- The staff's files for the 57 patients (pairs, notes, trials, variables, programs, answer keys) are copied as
  they are. `splits.json` keeps `dev` and `test` and adds `holdout`.
- New pairs: each holdout topic's judged trials (TREC qrel 1 or 2) sampled at the staff's rate (363 of 9,613),
  at least one per patient: 76 pairs, 37 eligible and 39 ineligible. Patient notes are the TREC topic texts.
- New trials: texts from TrialGPT's TREC 2021 corpus, the same source as the staff's (their 263 trial files
  rebuild byte for byte). One holdout trial, NCT04251286, was already in the staff's set and keeps their files.
- New programs and variables: each trial's criteria are formalized by hand in `specs/<NCT>.json`, then
  `datagen/build.py` writes them in the staff's format: the same qualifier-linker pass (it reproduces 688 of the
  staff's 695 programs exactly), the same polarity labels (99.8% agreement on the staff's variables), and every
  program checked with Z3 to parse and be satisfiable.
- The holdout pairs have no answer keys.

Rebuild with `uv run python -m datagen.build` (it downloads the corpus into `source/` if missing).
