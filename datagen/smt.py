"""Write the SMT programs in the staff's layout, and read variable polarities back out of them."""

from __future__ import annotations

import re

HEADER = """;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux={} Removed_reverse={} Removed_illtyped={} Skipped_nonbool_pairs={}
;; =============================================================
"""


def parse(text: str):
    """One s-expression: a str atom or a list."""
    tokens = re.findall(r"\(|\)|[^\s()]+", text)
    stack: list[list] = [[]]
    for t in tokens:
        if t == "(":
            stack.append([])
        elif t == ")":
            done = stack.pop()
            stack[-1].append(done)
        else:
            stack[-1].append(t)
    if len(stack) != 1 or len(stack[0]) != 1:
        raise ValueError(f"unbalanced expression: {text}")
    return stack[0][0]


def show(e) -> str:
    return e if isinstance(e, str) else "(" + " ".join(map(show, e)) + ")"


def atoms(e) -> set[str]:
    return {e} if isinstance(e, str) else set().union(*map(atoms, e)) if e else set()


def program(decls: dict[str, str], aux: list[tuple[str, str]], comps: list[tuple[str, str]]) -> str:
    """decls: name -> Bool/Real/Int in order; aux and comps: (name, formula). Applies the qualifier linker."""
    if not decls and not comps:
        return HEADER.format(0, 0, 0, 0)
    decls = dict(decls)
    kept, reverse, illtyped = [], 0, 0
    for name, f in aux:
        e = parse(f)
        if isinstance(e, list) and e[0] == "=>" and len(e) == 3:
            a, b = e[1], e[2]
            if any(isinstance(x, str) and x in decls and decls[x] != "Bool" for x in (a, b)):
                illtyped += 1
                continue
            if isinstance(a, str) and isinstance(b, str) and "@@" in b and b.split("@@")[0] == a:
                reverse += 1
                continue
        kept.append((name, f))
    present = {show(parse(f)) for _, f in kept}
    links, skipped = [], 0
    for q in sorted(n for n in decls if "@@" in n):
        stem = q.split("@@")[0]
        if decls[q] != "Bool" or decls.get(stem, "Bool") != "Bool":
            skipped += 1
            continue
        if f"(=> {q} {stem})" in present:
            continue
        decls.setdefault(stem, "Bool")
        links.append(f"(=> {q} {stem})")
    out = [HEADER.format(len(links), reverse, illtyped, skipped)]
    out.append(";; Declarations/definitions (original + any auto-added Bool stems)")
    out += [f"(declare-const {n} {t})" for n, t in decls.items()]
    if kept:
        out += ["", ";; Existing auxiliary assertions"]
        out += [f"(assert (! {f} :named {n}))" for n, f in kept]
    if links:
        out += ["", ";; AUTO auxiliary (qualifier => stem) links [Bool→Bool]"]
        out += [f"(assert (! {f} :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_{i}))" for i, f in enumerate(links)]
    out += ["", ";; Other kept assertions"]
    out += [f"(assert (! {f} :named {n}))" for n, f in comps]
    return "\n".join(out) + "\n"


def read_program(text: str) -> tuple[dict[str, str], list, list]:
    """(declarations, auxiliary formulas, component formulas) of a program file."""
    decls = dict(re.findall(r"^\(declare-const (\S+) (\S+)\)", text, re.M))
    aux, comps = [], []
    for line in text.splitlines():
        if line.startswith("(assert"):
            e = parse(line)[1]
            (comps if "COMPONENT" in e[-1] else aux).append(e[1])
    return decls, aux, comps


CMP = {"<", "<=", ">", ">=", "="}


def _num(x: str) -> str:
    return f"{float(x):g}" if re.fullmatch(r"-?[\d.]+(e-?\d+)?", x) else x


def polarities(programs: list[str]) -> dict[str, str]:
    """name -> polarity wording. A Bool is "met when true/false" when its program forces that value (Z3);
    a number takes the first comparison it is used in."""
    import z3

    types: dict[str, str] = {}
    numeric: dict[str, str] = {}
    forced: dict[str, set] = {}

    def comparisons(e):
        if isinstance(e, list) and e:
            if isinstance(e[0], str) and e[0] in CMP and len(e) == 3:
                v, n = (e[1], e[2]) if isinstance(e[1], str) and e[1] in types else (e[2], e[1])
                if isinstance(v, str) and v in types and isinstance(n, str) and n not in types:
                    numeric.setdefault(v, f"criterion met when {e[0]} {_num(n)}")
            for a in e:
                comparisons(a)

    for text in programs:
        decls, aux, comps = read_program(text)
        types.update(decls)
        for f in comps + aux:
            comparisons(f)
        solver = z3.Solver()
        solver.add(z3.parse_smt2_string(text))
        if solver.check() != z3.sat:
            continue
        for name, t in decls.items():
            if t == "Bool":
                b = z3.Bool(name)
                if solver.check(b) == z3.unsat:
                    forced.setdefault(name, set()).add("F")
                if solver.check(z3.Not(b)) == z3.unsat:
                    forced.setdefault(name, set()).add("T")
    out = {}
    for v, t in types.items():
        p = forced.get(v, set())
        out[v] = (numeric.get(v, "numeric criterion") if t != "Bool" else
                  "appears with opposing polarity" if p == {"T", "F"} else
                  "criterion met when true" if p == {"T"} else
                  "criterion met when false" if p == {"F"} else "part of a compound criterion")
    return out
