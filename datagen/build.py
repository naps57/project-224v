"""Build data_v2, a drop-in copy of data/ with the 18 unused TREC 2021 patients added: the staff's files for the
57 patients are copied unchanged, and the new trials' programs and variables are built in the same format.

    uv run python -m datagen.build

Each trial's criteria are formalized by hand in data_v2/specs/<NCT>.json:

    {"cohorts": ["who cohort a is", "who cohort b is"],      # [] for a single cohort
     "vars": {"<name>": "<phrase>", "<numeric name>": ["Real", "<phrase>"]},
     "inclusion": [<requirement>, ...],                       # or {"a": [...], "b": [...]} per cohort
     "exclusion": [<requirement>, ...]}

A requirement is one written criterion, in order (REQ0, REQ1, ...): {"aux": ["<formula>", ...],
"c": [["P"|"O"|"C"|"N", "<formula>"], ...]}, where the letter is the component's category
(P = PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE, O = OTHER_REQUIREMENTS,
C = CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED, N = not a requirement, dropped as the staff's pipeline does).
A Bool's phrase completes "the patient ...", e.g. "currently has a diagnosis of asthma"; a number's phrase
completes "the patient's ...", e.g. "current age in years".
"""

from __future__ import annotations

import json
import random
import re
import shutil
import urllib.request
from pathlib import Path

import z3

from datagen.smt import parse, polarities, program, show

ROOT = Path(__file__).resolve().parents[1]
STAFF, OUT = ROOT / "data", ROOT / "data_v2"
SOURCE, SPECS = OUT / "source", OUT / "specs"
CORPUS_URL = "https://ftp.ncbi.nlm.nih.gov/pub/lu/TrialGPT/trec_2021_corpus.jsonl"
SIDES = ("inclusion", "exclusion")
CATEGORIES = {"P": "PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE", "O": "OTHER_REQUIREMENTS",
              "C": "CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED", "N": None}
# The staff sampled each topic's judged trials (eligible or excluded) at about this rate: 363 of 9,613.
PAIR_RATE = 363 / 9613
OPS = {"and", "or", "not", "=>", "=", "ite", "true", "false"}


def _jsonl(path: Path) -> list[dict]:
    return [json.loads(line) for line in path.open()]


def _write_jsonl(path: Path, rows: list[dict]) -> None:
    path.write_text("".join(json.dumps(r) + "\n" for r in rows))


def holdout(corpus: dict[str, dict]) -> None:
    """Patients, pairs and splits: the staff's 57 as they are, plus a sample for the 18 unused topics."""
    topics = dict(re.findall(r'<topic number="(\d+)">\s*(.*?)\s*</topic>',
                             (SOURCE / "topics2021.xml").read_text(), re.S))
    qrels: dict[str, dict[str, int]] = {}
    for line in (SOURCE / "qrels2021.txt").open():
        t, _, nct, r = line.split()
        qrels.setdefault(t, {})[nct] = int(r)
    pairs = _jsonl(STAFF / "pairs.jsonl")
    used = {p["qid"] for p in pairs}
    new = sorted((t for t in topics if f"trec-2021{t}" not in used), key=int)
    rng = random.Random(224)
    for t in new:
        judged = sorted(n for n, r in qrels[t].items() if r > 0 and n in corpus)
        picked = [n for n in judged if rng.random() < PAIR_RATE] or [rng.choice(judged)]
        for n in picked:
            r = qrels[t][n]
            pairs.append({"pair": f"trec-2021{t}__{n}", "qid": f"trec-2021{t}", "nct": n,
                          "gold": "eligible" if r == 2 else "ineligible", "trec_qrel": r})
    _write_jsonl(OUT / "pairs.jsonl", pairs)
    patients = _jsonl(STAFF / "patients.jsonl")
    patients += [{"qid": f"trec-2021{t}", "text": topics[t]} for t in new]
    _write_jsonl(OUT / "patients.jsonl", patients)
    splits = json.loads((STAFF / "splits.json").read_text())
    splits["holdout"] = [f"trec-2021{t}" for t in new]
    (OUT / "splits.json").write_text(json.dumps(splits, indent=1))


def trial_record(c: dict) -> dict:
    m = c["metadata"]
    return {"nct": c["_id"], "title": c["title"], "conditions": m["diseases_list"], "phase": m["phase"],
            "brief_summary": m["brief_summary"], "inclusion_criteria": m["inclusion_criteria"],
            "exclusion_criteria": m["exclusion_criteria"]}


def side_program(reqs: list[dict], types: dict[str, str]) -> str:
    """One cohort's side, checked: every name declared, Z3 reads it, and some patient can satisfy it."""
    aux, comps = [], []
    for i, r in enumerate(reqs):
        aux += [(f"REQ{i}_AUXILIARY{k}", show(parse(f))) for k, f in enumerate(r.get("aux", []))]
        comps += [(f"REQ{i}_COMPONENT{j}_{CATEGORIES[cat]}", show(parse(f)))
                  for j, (cat, f) in enumerate(r["c"]) if CATEGORIES[cat]]
    names = set(re.findall(r"[A-Za-z_][\w@.]*", " ".join(f for _, f in aux + comps))) - OPS
    if missing := sorted(names - set(types)):
        raise ValueError(f"undefined variables: {', '.join(missing)}")
    text = program({n: types[n] for n in types if n in names}, aux, comps)
    solver = z3.Solver()
    solver.add(z3.parse_smt2_string(text))
    if solver.check() != z3.sat:
        raise ValueError("no patient can satisfy this program")
    return text


def _negate(phrase: str) -> str:
    verb, _, rest = phrase.partition(" ")
    if verb in ("currently", "previously", "ever", "recently"):
        return f"{verb} {_negate(rest)}"
    neg = {"is": "is not", "was": "was not", "has": "does not have", "had": "did not have", "can": "cannot",
           "will": "will not", "would": "would not", "meets": "does not meet", "requires": "does not require"}
    if verb in neg:
        return f"{neg[verb]} {rest}".strip()
    return f"does not {verb[:-1] if verb.endswith('s') else verb} {rest}".strip()


def describe(spec) -> dict:
    t, phrase = spec if isinstance(spec, list) else ("Bool", spec)
    if t == "Bool":
        return {"type": t, "meaning": f"Boolean indicating whether the patient {phrase}.",
                "when_true": f"Set to true if the patient {phrase}.",
                "when_false": f"Set to false if the patient {_negate(phrase)}.",
                "when_unknown": f"Set to null if it is unknown, not documented, or cannot be determined whether "
                                f"the patient {phrase}.", "when_value": None}
    return {"type": t, "meaning": f"Numeric value indicating the patient's {phrase}.", "when_true": None,
            "when_false": None,
            "when_unknown": f"Set to null if the patient's {phrase} is unknown, not documented, or cannot be "
                            f"determined.", "when_value": f"Set to the patient's {phrase} if it is known and documented."}


def build_trial(t: dict, spec: dict) -> None:
    labels = [chr(ord("a") + i) for i in range(len(spec["cohorts"]))] or [""]
    vars_ = dict(spec["vars"])
    for q in [n for n in vars_ if "@@" in n]:  # a plain fact the linker adds for a qualified one
        stem = q.split("@@")[0]
        vars_.setdefault(stem, "has " + stem.removeprefix("patient_").replace("_", " "))
    types = {n: (v[0] if isinstance(v, list) else "Bool") for n, v in vars_.items()}
    texts = {}
    for side in SIDES:
        reqs = spec.get(side) or []
        for label in labels:
            try:
                texts[label, side] = side_program(reqs[label] if isinstance(reqs, dict) else reqs, types)
            except ValueError as e:
                raise ValueError(f"{label} {side}: {e}") from None
    order = [(label, side) for side in SIDES for label in labels]
    pol = polarities([texts[k] for k in order])
    variables, seen = [], set()
    for label, side in order:
        for name in re.findall(r"^\(declare-const (\S+)", texts[label, side], re.M):
            if name not in seen:
                seen.add(name)
                d = describe(vars_[name])
                variables.append({"name": name, "type": d.pop("type"), "side": side, **d, "polarity": pol[name]})
    for (label, side), text in texts.items():
        (OUT / "programs" / f"{t['nct']}{label}_{side}_program.smt2").write_text(text)
    (OUT / "variables" / f"{t['nct']}.json").write_text(json.dumps(variables, indent=1))
    (OUT / "trials" / f"{t['nct']}.json").write_text(json.dumps({**t, "cohorts": labels}, indent=1))


def main() -> None:
    for sub in ("trials", "variables", "programs", "answer_keys"):
        shutil.copytree(STAFF / sub, OUT / sub, dirs_exist_ok=True)
    corpus_path = SOURCE / "trec_2021_corpus.jsonl"
    if not corpus_path.exists():
        urllib.request.urlretrieve(CORPUS_URL, corpus_path)
    corpus = {c["_id"]: c for c in _jsonl(corpus_path)}
    holdout(corpus)
    for path in sorted(SPECS.glob("*.json")):
        if (STAFF / "trials" / path.name).exists():  # a trial the staff already formalized keeps their version
            continue
        try:
            build_trial(trial_record(corpus[path.stem]), json.loads(path.read_text()))
        except (ValueError, KeyError, z3.Z3Exception) as e:
            print(f"{path.stem}: {e}")
    splits = json.loads((OUT / "splits.json").read_text())
    ncts = {p["nct"] for p in _jsonl(OUT / "pairs.jsonl") if p["qid"] in splits["holdout"]}
    if missing := sorted(n for n in ncts if not (OUT / "trials" / f"{n}.json").exists()):
        print(f"{len(missing)} holdout trials have no spec yet")


if __name__ == "__main__":
    main()
