#!/usr/bin/env python3
"""Check every theorem in theorems/ against the Tau conventions.

Usage: python3 scripts/validate.py
Exits with status 1 and lists every problem found, or prints "OK".
"""

from __future__ import annotations

import re
import sys

from library import (
    RELATION_FIELDS,
    ROOT,
    Taxonomy,
    Theorem,
    lean_imports,
    load_source_prefixes,
    load_theorems,
    url_allowed,
)

ID_RE = re.compile(r"^[a-z][a-z0-9_]*$")
FORBIDDEN_LEAN = [
    (re.compile(r"\bsorry\b"), "`sorry`"),
    (re.compile(r"\badmit\b"), "`admit`"),
    (re.compile(r"\bnative_decide\b"), "`native_decide`"),
    (re.compile(r"^\s*axiom\s", re.MULTILINE), "an `axiom` declaration"),
    (re.compile(r"maxHeartbeats\s+0\b"), "`maxHeartbeats 0`"),
    (re.compile(r"\bunsafe\b"), "`unsafe`"),
    (re.compile(r"implemented_by"), "`implemented_by`"),
]
PLACEHOLDER_RE = re.compile(r"<[a-z_ 0-9-]+>|THEOREM_ID|PROOF_ID|DOMAIN\.AREA")
REQUIRED_KEYS = ["id", "title", "status", "statement", "categories", "level", "relations", "sources", "review"]


def strip_lean_comments(text: str) -> str:
    text = re.sub(r"/-.*?-/", "", text, flags=re.DOTALL)
    return re.sub(r"--.*", "", text)


def check_theorem(t: Theorem, tax: Taxonomy, ids: set[str], prefixes: list[str], errors: list[str],
                  statuses: dict[str, str]) -> None:
    m = t.meta
    where = t.rel_path

    def err(msg: str) -> None:
        errors.append(f"{where}: {msg}")

    for key in REQUIRED_KEYS:
        if key not in m:
            err(f"missing field `{key}`")
    if errors and any(e.startswith(where + ": missing field") for e in errors):
        return

    # Placeholders left from the template.
    meta_text = (t.path / "meta.yaml").read_text(encoding="utf-8")
    meta_body = "\n".join(line.split("#", 1)[0] for line in meta_text.splitlines())
    if PLACEHOLDER_RE.search(meta_body):
        err("meta.yaml still contains template placeholders")

    # Id and folder.
    tid = m["id"]
    if not isinstance(tid, str) or not ID_RE.match(tid):
        err(f"id `{tid}` is not snake_case")
    if t.path.name != tid:
        err(f"folder name `{t.path.name}` does not match id `{tid}`")

    # Categories and folder location.
    cats = m.get("categories") or []
    if not 1 <= len(cats) <= 3:
        err("`categories` must list 1 to 3 areas")
    for c in cats:
        if c not in tax.areas:
            err(f"unknown area `{c}` (see taxonomy.yaml)")
        elif tax.areas[c].get("deprecated"):
            err(f"area `{c}` is deprecated; use `{tax.areas[c].get('replaced_by')}`")
    if len(set(cats)) != len(cats):
        err("`categories` has duplicates")
    if cats and cats[0] in tax.areas:
        primary = cats[0]
        expected = ROOT / "theorems" / tax.areas[primary]["domain"] / primary / tid
        if t.path != expected:
            err(f"folder should be `{expected.relative_to(ROOT).as_posix()}` (main area `{primary}`)")

    # Level, status, statement.
    if m.get("level") not in tax.levels:
        err(f"level `{m.get('level')}` must be one of {sorted(tax.levels)}")
    if m.get("status") not in tax.raw["status"]:
        err(f"status `{m.get('status')}` must be one of {tax.raw['status']}")
    stmt = m.get("statement") or {}
    for key in ("informal", "lean_reading"):
        if not (isinstance(stmt.get(key), str) and stmt[key].strip()):
            err(f"`statement.{key}` is missing or empty")

    # Required files.
    for name in ("README.md", "Statement.lean"):
        if not (t.path / name).is_file():
            err(f"missing `{name}`")

    # Proofs.
    proofs = m.get("proofs") or []
    proof_ids = [p.get("id") for p in proofs]
    if m.get("status") == "proven":
        if not proofs:
            err("status is `proven` but no proofs are listed")
        if m.get("primary_proof") not in proof_ids:
            err("`primary_proof` must be one of the listed proofs")
    if m.get("status") == "statement_only":
        # An unproven statement must never look like a proven one.
        if proofs or m.get("primary_proof") or (t.path / "proofs").exists():
            err("status is `statement_only`, so it must have no proofs, no `primary_proof` and no `proofs/` folder")
        note = m.get("status_note")
        if not (isinstance(note, str) and note.strip()):
            err("status is `statement_only`, so `status_note` must say why (e.g. open problem, or proved but not yet formalized)")
    for p in proofs:
        pid = p.get("id")
        pwhere = f"proof `{pid}`"
        if not isinstance(pid, str) or not ID_RE.match(pid):
            err(f"{pwhere}: id is not snake_case")
            continue
        pdir = t.path / "proofs" / pid
        for name in ("README.md", "Proof.lean"):
            if not (pdir / name).is_file():
                err(f"{pwhere}: missing `proofs/{pid}/{name}`")
        if p.get("style") not in tax.raw["proof_styles"]:
            err(f"{pwhere}: style must be one of {tax.raw['proof_styles']}")
        techs = p.get("techniques") or []
        if not 1 <= len(techs) <= 3:
            err(f"{pwhere}: list 1 to 3 techniques")
        for tech in techs:
            if tech not in tax.techniques:
                err(f"{pwhere}: unknown technique `{tech}`")
        d = p.get("difficulty")
        if d is not None and d not in (1, 2, 3, 4, 5):
            err(f"{pwhere}: difficulty must be 1-5")
    listed_dirs = {p.name for p in (t.path / "proofs").glob("*") if p.is_dir()}
    for extra in sorted(listed_dirs - set(proof_ids)):
        err(f"proof folder `proofs/{extra}` is not listed in meta.yaml")

    # Relations.
    rel_raw = m.get("relations") or {}
    for key in rel_raw:
        if key not in RELATION_FIELDS:
            err(f"unknown relation type `{key}`")
    rels = t.relations()
    for key, targets in rels.items():
        for target in targets:
            if target == tid:
                err(f"`{key}` points to itself")
            elif target not in ids:
                err(f"`{key}` points to `{target}`, which is not in the library (use `wanted:` instead)")
            elif key == "uses" and statuses.get(target) == "statement_only":
                err(f"`uses` points to `{target}`, which is statement-only: a proof can't depend on an unproven statement")

    # Lean files: forbidden constructs and namespace.
    lean_files = [t.path / "Statement.lean", *t.proof_files()]
    for lf in lean_files:
        if not lf.is_file():
            continue
        code = strip_lean_comments(lf.read_text(encoding="utf-8"))
        for pattern, label in FORBIDDEN_LEAN:
            if pattern.search(code):
                err(f"`{lf.relative_to(t.path).as_posix()}` contains {label}")
        if f"namespace Tau.{tid}" not in code:
            err(f"`{lf.relative_to(t.path).as_posix()}` must use `namespace Tau.{tid}`")
    for pf in t.proof_files():
        pid = pf.parent.name
        code = strip_lean_comments(pf.read_text(encoding="utf-8"))
        if not re.search(rf"theorem\s+(«{pid}»|{pid})\s*:\s*statement\b", code):
            err(f"`proofs/{pid}/Proof.lean` must contain `theorem {pid} : statement`")

    # `uses` must match imports of other Tau theorems.
    imported = set()
    for pf in t.proof_files():
        for mod in lean_imports(pf):
            parts = mod.split(".")
            if parts[0] == "theorems" and len(parts) >= 5:
                other = parts[3]
                if other != tid:
                    imported.add(other)
    uses = set(rels["uses"])
    for missing in sorted(imported - uses):
        err(f"a proof imports `{missing}`, so it must be listed under `relations.uses`")
    for unused in sorted(uses - imported):
        err(f"`relations.uses` lists `{unused}`, but no proof imports it")

    # Sources.
    sources = m.get("sources") or []
    if not sources:
        err("at least one source is required")
    for s in sources:
        url = s.get("url", "") if isinstance(s, dict) else ""
        if not url_allowed(url, prefixes):
            err(f"source `{url}` is not on the allowlist (sources.yaml), or not https")
        if isinstance(s, dict) and not s.get("supports"):
            err(f"source `{url}` needs a `supports` description")

    # Review.
    review = m.get("review") or {}
    for key in ("statement", "explanation"):
        if review.get(key) not in tax.raw["review_values"]:
            err(f"`review.{key}` must be one of {tax.raw['review_values']}")


def main() -> int:
    tax = Taxonomy.load()
    theorems = load_theorems()
    prefixes = load_source_prefixes()
    errors: list[str] = []

    seen: dict[str, str] = {}
    for t in theorems:
        if t.id in seen:
            errors.append(f"{t.rel_path}: id `{t.id}` is already used by {seen[t.id]}")
        seen[t.id] = t.rel_path
    ids = set(seen)

    statuses = {t.id: t.meta.get("status") for t in theorems}
    for t in theorems:
        check_theorem(t, tax, ids, prefixes, errors, statuses)

    if errors:
        print(f"{len(errors)} problem(s) found:\n")
        for e in errors:
            print(f"  - {e}")
        return 1
    print(f"OK: {len(theorems)} theorem(s) checked.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
