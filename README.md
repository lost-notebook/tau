# Tau

An open library of mathematical theorems. Each one is **explained for people** and **proven in Lean**, so every proof is checked by a computer.

- **Read** a theorem: plain-English statement, intuition, diagrams, a step-by-step proof.
- **Trust** it: the Lean proof compiles, and maintainers review the statement and the explanation.
- **Find** it: browse by subject, proof technique or level.
- **Follow** it: every theorem links to what it builds on and what builds on it.

> **Status:** Levels 0–7 are complete: 82 theorems, each with a verified Lean proof, plus 5 famous problems stated precisely but not proved in this library (Level 7B). Browse by [category](categories/), [technique](techniques/) or [level](levels/). See [`ROADMAP.md`](ROADMAP.md) for what's next.

## Contributing

Contributions are made with an AI coding agent (Claude Code, Codex, …). Clone the repo, ask your agent to add a theorem, and it will follow [`AGENTS.md`](AGENTS.md). See [`CONTRIBUTING.md`](CONTRIBUTING.md).

## Key files

| File | Purpose |
|---|---|
| [`PLAN.md`](PLAN.md) | Vision, design decisions, roadmap |
| [`AGENTS.md`](AGENTS.md) | Step-by-step rules for agents adding theorems |
| [`taxonomy.yaml`](taxonomy.yaml) | Allowed categories, techniques, levels, relations |
| [`sources.yaml`](sources.yaml) | Websites agents may use and cite |
| [`docs/`](docs/) | Categorization, Lean conventions, writing guide, review checklist |
| [`ROADMAP.md`](ROADMAP.md) | Every topic and theorem planned, easy to hard, by level |
| [`BACKLOG.md`](BACKLOG.md) | Theorems planned next |
| [`CHANGELOG.md`](CHANGELOG.md) | Every change, with what and why |
| [`LICENSE`](LICENSE), [`LICENSE-CONTENT`](LICENSE-CONTENT) | The two licences, explained below |
| [`NOTICE`](NOTICE) | Copyright, creator and contact details |

## Licence

Copyright 2026 [Ash310u](https://github.com/Ash310u) and the Tau contributors. Tau was created and is maintained by Ash310u; contributors keep the copyright in their own contributions. The full notice is in [`NOTICE`](NOTICE).

Tau contains both code and written content, so it uses two licences:

| What | Licence |
|---|---|
| **Code:** Lean files (`*.lean`), `scripts/`, build and CI configuration (`lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `.github/`, `.gitignore`), and Lean or other code shown in the explanations | [Apache License 2.0](LICENSE), the same as Mathlib |
| **Content:** everything else, including explanations and docs (`*.md`), diagrams (`*.svg`), theorem metadata (`meta.yaml`), `taxonomy.yaml`, `sources.yaml` and the generated pages and `graph.json` | [Creative Commons Attribution 4.0 International (CC BY 4.0)](LICENSE-CONTENT) |

The same split applies inside `templates/`. Both licences allow sharing, changes and commercial use, as long as you follow their terms. The licence texts themselves are not covered by this split.

To credit Tau when you reuse its content, for example: *"From [Tau](https://github.com/lost-notebook/tau) by Ash310u and the Tau contributors, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)."* Link to the theorem's page if you can, and say if you changed anything.

Neither licence covers the mathematical facts themselves, marked quotations, or the websites Tau cites. Mathlib and the other dependencies are downloaded separately and keep their own licences.
