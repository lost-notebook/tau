# Tau: Project Plan

## Vision

Tau is an open library of mathematical theorems. Each theorem comes with:

- a **human-readable explanation** (intuition, step-by-step proof, diagrams),
- a **machine-verified proof** in [Lean 4](https://lean-lang.org/), checked by the Lean compiler,
- **categorization** so anyone can find every theorem in an area (algebra, geometry, …),
- **connections** to the theorems it builds on, generalizes or relates to.

It serves two audiences from the same files:

- **People** who want to study a topic and follow its proofs and their prerequisites.
- **AI systems** that need clean, verified, structured mathematical context, whether for training or as context in a conversation.

Contributions are made mostly through AI coding agents (Claude Code, Codex, …). A contributor clones the repo, asks their agent to add a theorem, and the agent follows [`AGENTS.md`](AGENTS.md). Lean checks the proof and maintainers review the statement and the explanation.

## What makes it different

Existing Lean datasets (Mathlib, Lean Workbook, miniF2F, PutnamBench, Compfiles, …) are mostly bare Lean code built for AI benchmarks or as reusable libraries. Tau adds:

1. Human explanations on top of every verified proof.
2. Consistent categorization against a fixed taxonomy mapped to MSC 2020.
3. Explicit, partly machine-checked connections between theorems.
4. Several proofs per theorem, each explained.

## Core design decisions

| # | Decision | Why |
|---|---|---|
| D1 | **Lean is the only judge of proof correctness.** Websites never "verify" a proof. | Lean cannot be fooled; websites can be wrong. |
| D2 | **Trusted websites verify statements and explanations only**, from a fixed allowlist ([`sources.yaml`](sources.yaml)). | The one thing Lean can't check is whether the Lean statement means what the problem says. |
| D3 | **Each theorem lives in the folder of its main area**: `theorems/<domain>/<area>/<id>/`. Its other areas list it on generated category pages. | Browsing the folders shows the library organized by subject, and a theorem in several areas still appears in each. |
| D4 | **Theorem ids are permanent.** | Every link and import depends on them. |
| D5 | **One fixed taxonomy** ([`taxonomy.yaml`](taxonomy.yaml)) mapped to MSC 2020. Unknown tags fail CI. | Free-form tags decay into duplicates ("geometry", "Geometry", "euclid"). |
| D6 | **The order of work doesn't matter.** Level is a label for filtering, not a queue. | Organization is the goal; contributors work on whatever they like. |
| D7 | **The theorem is the unit; it can have many proofs.** All proofs prove the same `Statement.lean`. | The statement is reviewed once, and alternative proofs can't drift. |
| D8 | **Reverse links and index pages are generated, never hand-written.** | Hand-maintained backlinks go stale. |
| D9 | **`uses` relations are checked against Lean imports.** | Dependencies become verified facts, not claims. |
| D10 | **CI is the enforcement; `AGENTS.md` is guidance.** | We can't control contributors' agents, only what gets merged. |
| D11 | **Explanations are original writing.** Sources are cited, never copied. | Licensing, and quality. |
| D12 | **Two licences: Apache-2.0 for code, CC BY 4.0 for content.** | Apache-2.0 matches Mathlib. CC BY 4.0 lets people, websites and datasets reuse the content, with credit. |

## Repository layout (target)

```
AGENTS.md                ← rules every agent follows (CLAUDE.md points here)
PLAN.md                  ← this file
ROADMAP.md               ← every planned topic and theorem, by level
BACKLOG.md               ← theorems planned next
CHANGELOG.md             ← every change, explained (newest first)
CONTRIBUTING.md          ← short human guide
taxonomy.yaml            ← allowed categories, techniques, levels, relation types
sources.yaml             ← allowlisted websites
docs/
  categorization.md      ← how to categorize and connect a theorem
  lean-conventions.md    ← how Lean files are structured
  writing-guide.md       ← how READMEs and diagrams are written
  review.md              ← what maintainers check before merging
templates/               ← starting files for a new theorem / proof
theorems/
  <domain>/<area>/       ← the theorem's main area, from taxonomy.yaml
    <theorem_id>/
      README.md          ← the theorem: statement, intuition, list of proofs
      meta.yaml          ← categories, level, relations, sources, review status
      Statement.lean     ← the Lean statement (reviewed once)
      proofs/
        <proof_id>/
          README.md      ← this proof, explained step by step
          Proof.lean     ← the verified Lean proof
          figures/       ← SVG diagrams
categories/              ← GENERATED: one page per category
techniques/              ← GENERATED: one page per proof technique
levels/                  ← GENERATED: one page per level
graph.json               ← GENERATED: every theorem and connection
scripts/                 ← validate + generate
lakefile.toml, lean-toolchain, lake-manifest.json
.github/workflows/       ← CI
```

## Contribution pipeline (per theorem)

Full instructions are in [`AGENTS.md`](AGENTS.md). In short:

1. **Check the library**: does it already exist? Which existing theorems does it build on?
2. **Research** on allowlisted sources only, recording the URLs.
3. **Write `Statement.lean`**, translate it back into plain English, and confirm it matches the sources.
4. **Prove it**: write `Proof.lean`, build, read the errors, retry until it compiles with no `sorry` and no extra axioms.
5. **Explain it**: theorem README, proof README, diagrams.
6. **Categorize and connect it**: `meta.yaml`.
7. **Validate and generate**: run the scripts.
8. **Open a pull request.** CI checks everything mechanical, and a maintainer reviews the statement and the explanation.

## Trust levels

Every theorem shows how far it has been verified:

| Check | Who does it | Recorded where |
|---|---|---|
| Proof compiles, no `sorry`, only standard axioms | CI | Computed on every build, never stored by hand |
| Lean statement matches the real theorem | Maintainer | `meta.yaml → review.statement` |
| Explanation is correct and clear | Maintainer | `meta.yaml → review.explanation` |

Only maintainers may change `review` fields.

## Roadmap

### Phase 0: Design ✅
- [x] Plan, agent rules, categorization rules, Lean conventions, writing guide, review checklist
- [x] Taxonomy and source allowlist (first version)
- [x] Templates

### Phase 1: Infrastructure
- [x] Install Lean (elan) and create the Lake project with Mathlib pinned (`v4.36.0`)
- [x] `scripts/validate.py`: checks `meta.yaml` against `taxonomy.yaml`, checks relations point to existing ids, checks sources against `sources.yaml`, checks required files exist
- [x] `scripts/generate.py`: builds `categories/`, `techniques/`, `levels/`, the "Connections" section of every README, and `graph.json`
- [x] `scripts/check_axioms.py`: confirms each proof uses only `propext`, `Classical.choice`, `Quot.sound`
- [x] Check that `uses` relations match Lean imports (part of `validate.py`)
- [x] GitHub Actions CI running all of the above on every pull request (written; first run happens on push)
- [x] Git repository + GitHub remote
- [x] Licence decision (see D12)
- [x] One end-to-end example theorem, to test the whole pipeline (done with the four Level 0 theorems)

### Phase 2: Choose the starting list
- [x] Discuss and agree the first batch of theorems: the roadmap's Levels 0–4 (`ROADMAP.md`)
- [x] Prefer a connected cluster, so the links can be tested (see "Chains to test" in `ROADMAP.md`)

### Phase 3: Pilot
- [x] Add the first batch through the agent pipeline (38 theorems, Levels 0–4)
- [x] Record what went wrong at each step; adjust conventions and templates (see `CHANGELOG.md`: module headers, folder layout, per-theorem commits)
- [ ] Freeze conventions v1

### Phase 4: Open to contributors
- [ ] Pull request template with checklist
- [ ] Issue templates: "request a theorem", "report an error"
- [ ] Maintainer review rota

### Phase 5: Website
- [ ] Static site generated from the READMEs and `meta.yaml`
- [ ] Browse by category, technique and level; interactive graph from `graph.json`
- [ ] Discussion under each theorem (e.g. GitHub Discussions embedded via Giscus)

### Phase 6: Dataset export
- [ ] JSONL export (statement, Lean, explanation, metadata, trust level)
- [ ] Publish versioned snapshots (e.g. Hugging Face)

## Open decisions

| Topic | Options | Leaning |
|---|---|---|
| Policy when Mathlib already proves the theorem | Allow a one-line `mathlib` proof only alongside an `explanatory` proof, or allow it alone | Allow it alone, but mark it, and prefer an explanatory proof |
| Who are the maintainers | Just the owner at first | Owner |
| Website stack | Decide in Phase 5 | — |

## Risks

| Risk | Mitigation |
|---|---|
| Wrong Lean statements (Lean proves the wrong thing) | Back-translation step, `statement.lean_reading` in `meta.yaml`, mandatory maintainer statement review |
| Wrong or misleading explanations | Maintainer explanation review; proof README must map each step to the Lean proof |
| Mathlib upgrades break proofs | Pin Mathlib; upgrade deliberately in dedicated PRs |
| Taxonomy decays | Fixed vocabulary, CI enforcement, changes only via `taxonomy.yaml` PRs |
| Copyright | Cite, never copy; allowlist favours freely licensed sources |
| Duplicates | Agents search ids, titles and `aliases` before adding |
