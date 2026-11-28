"""Shared loading code for LeanBook scripts.

Reads taxonomy.yaml, sources.yaml and every theorems/**/meta.yaml.
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
THEOREMS_DIR = ROOT / "theorems"

RELATION_FIELDS = ["uses", "generalizes", "special_case_of", "converse_of", "equivalent_to", "related"]


def load_yaml(path: Path):
    with path.open(encoding="utf-8") as f:
        return yaml.safe_load(f)


@dataclass
class Taxonomy:
    raw: dict
    areas: dict[str, dict] = field(default_factory=dict)  # area id -> area data (+ "domain")
    domains: dict[str, dict] = field(default_factory=dict)

    @classmethod
    def load(cls) -> "Taxonomy":
        raw = load_yaml(ROOT / "taxonomy.yaml")
        t = cls(raw=raw)
        for domain_id, domain in raw["domains"].items():
            t.domains[domain_id] = domain
            for area_id, area in domain["areas"].items():
                t.areas[area_id] = {**area, "domain": domain_id}
        return t

    @property
    def techniques(self) -> dict:
        return self.raw["techniques"]

    @property
    def levels(self) -> dict:
        return {int(k): v for k, v in self.raw["levels"].items()}

    @property
    def relations(self) -> dict:
        return self.raw["relations"]


@dataclass
class Theorem:
    path: Path  # folder containing meta.yaml
    meta: dict

    @property
    def id(self) -> str:
        return self.meta.get("id", "")

    @property
    def rel_path(self) -> str:
        return self.path.relative_to(ROOT).as_posix()

    @property
    def module_prefix(self) -> str:
        """Lean module prefix, e.g. theorems.foundations.logic.de_morgan_laws"""
        return ".".join(self.path.relative_to(ROOT).parts)

    def relations(self) -> dict[str, list[str]]:
        rel = self.meta.get("relations") or {}
        return {k: list(rel.get(k) or []) for k in RELATION_FIELDS}

    def proof_files(self) -> list[Path]:
        return sorted((self.path / "proofs").glob("*/Proof.lean"))


def load_theorems() -> list[Theorem]:
    out = []
    for meta_path in sorted(THEOREMS_DIR.rglob("meta.yaml")):
        out.append(Theorem(path=meta_path.parent, meta=load_yaml(meta_path) or {}))
    return out


IMPORT_RE = re.compile(r"^\s*(?:public\s+|private\s+)?import\s+(\S+)", re.MULTILINE)


def lean_imports(path: Path) -> list[str]:
    return IMPORT_RE.findall(path.read_text(encoding="utf-8"))


def load_source_prefixes() -> list[str]:
    """Allowlisted URL prefixes (host or host/path), without scheme."""
    raw = load_yaml(ROOT / "sources.yaml")
    prefixes = []
    for key, entries in raw.items():
        if key == "version":
            continue
        for entry in entries:
            prefixes.append(entry["domain"].rstrip("/"))
    return prefixes


def url_allowed(url: str, prefixes: list[str]) -> bool:
    m = re.match(r"^https://(.+)$", url)
    if not m:
        return False
    rest = m.group(1)
    for p in prefixes:
        if rest == p or rest.startswith(p + "/") or rest.startswith(p + "?") or rest.startswith(p + "#"):
            return True
    return False
