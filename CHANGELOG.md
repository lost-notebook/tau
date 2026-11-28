# Changelog

Every change to LeanBook, newest first. Format and rules: [`AGENTS.md` → Recording changes](AGENTS.md#recording-changes).

## 2026-11-28: Organize theorem folders by main area

- **Type:** docs
- **Changed:** `PLAN.md` (decision D3), `AGENTS.md`, `docs/categorization.md`, `docs/lean-conventions.md`, `templates/proof/Proof.lean`
- **What:** Theorems now live in `theorems/<domain>/<area>/<theorem_id>/`, where the area is the theorem's main (first) category. Their other areas still list them on generated category pages.
- **Why:** The owner wants every topic in its proper place when browsing, not one long mixed folder.
- **Impact:** Changing a theorem's main area moves its folder and Lean module path; `docs/categorization.md` explains how to do that safely.
- **By:** Owner, via Claude Code

## 2026-11-28: Add roadmap for levels 0–4

- **Type:** docs
- **Changed:** `ROADMAP.md`, `README.md`, `PLAN.md`, `BACKLOG.md`
- **What:** Added `ROADMAP.md` listing 38 planned theorems across levels 0–4, each with a planned id, areas, planned connections and status, plus rules for adding new entries at the right level and the chains to test. Linked it from `README.md`, `PLAN.md` and `BACKLOG.md`.
- **Why:** The owner wants one place listing the topics to cover, easy to hard, which can grow as new ideas come up.
- **Impact:** `BACKLOG.md`'s first batch will be chosen from this roadmap. Levels 5–7 are still to be added.
- **By:** Owner, via Claude Code

## 2026-11-28: Add change-tracking rule

- **Type:** docs
- **Changed:** `AGENTS.md`, `CHANGELOG.md`, `PLAN.md`
- **What:** Added hard rule 11 and a "Recording changes" section to `AGENTS.md`, with an entry format. Created this changelog and added it to the layout in `PLAN.md`.
- **Why:** The owner wants every change explained so the project's history can be tracked properly.
- **Impact:** All future changes must include a changelog entry.
- **By:** Owner, via Claude Code

## 2026-11-28: Initial design documents

- **Type:** docs
- **Changed:** `PLAN.md`, `AGENTS.md`, `CLAUDE.md`, `README.md`, `CONTRIBUTING.md`, `BACKLOG.md`, `taxonomy.yaml`, `sources.yaml`, `docs/`, `templates/`, `.gitignore`
- **What:** Created the project plan, agent rules, categorization rules, Lean conventions, writing guide, review checklist, taxonomy (v1), source allowlist (v1), and templates for theorems and proofs.
- **Why:** Phase 0 of the plan: agree on structure and conventions before any theorems are added.
- **Impact:** None (first version).
- **By:** Owner, via Claude Code
