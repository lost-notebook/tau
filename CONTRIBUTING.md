# Contributing to LeanBook

You don't need to know Lean to contribute, but your AI agent does the Lean work and you remain responsible for what you submit.

## Adding a theorem or a new proof

1. Clone the repo and open it in your coding agent (Claude Code, Codex, …).
2. Ask it, e.g. *"Add the Pythagorean theorem to the library"* or *"Add a similar-triangles proof of the Pythagorean theorem."*
3. The agent follows [`AGENTS.md`](AGENTS.md): it researches on allowlisted sites, writes the Lean statement and proof, explains it, categorizes it, and runs the checks.
4. **Read the result yourself**, especially the plain-English statement and `statement.lean_reading` in `meta.yaml`. Do they say the same thing as the theorem you asked for?
5. Open a pull request. CI checks the proof and metadata; a maintainer reviews the statement and explanation ([`docs/review.md`](docs/review.md)).

## Other ways to help

- **Review** open pull requests against [`docs/review.md`](docs/review.md).
- **Improve explanations** of existing theorems (don't change their `Statement.lean` without discussion).
- **Report errors** by opening an issue.
- **Request theorems** by adding them to [`BACKLOG.md`](BACKLOG.md) or opening an issue.
- **Propose taxonomy changes** following [`docs/categorization.md`](docs/categorization.md#6-changing-the-taxonomy).
