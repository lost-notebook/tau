# Tau

An open library of mathematical theorems. Each one is **explained for people** and **proven in Lean**, so every proof is checked by a computer.

- **Read** a theorem: plain-English statement, intuition, diagrams, a step-by-step proof.
- **Trust** it: the Lean proof compiles, and maintainers review the statement and the explanation.
- **Find** it: browse by subject, proof technique or level.
- **Follow** it: every theorem links to what it builds on and what builds on it.

> **Status:** Levels 0 (foundations), 1 (arithmetic), 2 (school mathematics), 3 (pre-university), 4 (undergraduate core), 5 (upper undergraduate), 6 (graduate) and 7A (research results with complete Lean proofs) are complete: 82 theorems, each with a verified Lean proof. Level 7B (famous problems stated precisely in Lean but not proven) is in progress: 4 of 5 added. Browse by [category](categories/), [technique](techniques/) or [level](levels/). See [`ROADMAP.md`](ROADMAP.md) for what's next.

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
