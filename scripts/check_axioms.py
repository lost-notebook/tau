#!/usr/bin/env python3
"""Check that every proof uses only the standard axioms.

Usage: python3 scripts/check_axioms.py   (after `lake build`)

For each theorems/**/proofs/<proof_id>/Proof.lean, runs `#print axioms` on
LeanBook.<theorem_id>.<proof_id> and fails if it depends on anything other
than propext, Classical.choice and Quot.sound (e.g. sorryAx, or
Lean.ofReduceBool from native_decide).
"""

from __future__ import annotations

import re
import subprocess
import sys

from library import ROOT, load_theorems

ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
CHECK_FILE = ROOT / ".lake" / "axiom_check.lean"


def main() -> int:
    targets = []  # (module, declaration)
    for t in load_theorems():
        for pf in t.proof_files():
            pid = pf.parent.name
            module = ".".join(pf.with_suffix("").relative_to(ROOT).parts)
            targets.append((module, f"LeanBook.{t.id}.{pid}"))
    if not targets:
        print("OK: no proofs to check.")
        return 0

    lines = [f"import {m}" for m, _ in targets] + [""]
    lines += [f"#print axioms {d}" for _, d in targets]
    CHECK_FILE.parent.mkdir(exist_ok=True)
    CHECK_FILE.write_text("\n".join(lines) + "\n", encoding="utf-8")

    result = subprocess.run(
        ["lake", "env", "lean", str(CHECK_FILE)], cwd=ROOT, capture_output=True, text=True
    )
    output = result.stdout + result.stderr
    if result.returncode != 0:
        print(output)
        print("Lean failed while checking axioms. Run `lake build` first.")
        return 1

    found: dict[str, set[str]] = {}
    for m in re.finditer(r"'([^']+)' depends on axioms: \[([^\]]*)\]", output):
        found[m.group(1)] = {a.strip() for a in m.group(2).split(",") if a.strip()}
    for m in re.finditer(r"'([^']+)' does not depend on any axioms", output):
        found[m.group(1)] = set()

    problems = []
    for _, decl in targets:
        if decl not in found:
            problems.append(f"{decl}: no axiom report (does the theorem exist with this name?)")
        elif found[decl] - ALLOWED:
            problems.append(f"{decl}: uses non-standard axioms {sorted(found[decl] - ALLOWED)}")

    if problems:
        print(f"{len(problems)} problem(s) found:\n")
        for p in problems:
            print(f"  - {p}")
        return 1
    print(f"OK: {len(targets)} proof(s) use only standard axioms.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
