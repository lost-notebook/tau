# Maintainer review checklist

CI checks everything mechanical: the build, `sorry` and axioms, metadata validity, source allowlist, imports matching `uses`, generated files up to date. Maintainers check what CI can't.

## Statement review (sets `review.statement`)

- [ ] Open `Statement.lean` and the cited sources side by side.
- [ ] Every hypothesis in the source is present in Lean, and Lean adds none the source lacks (or the difference is explained in the README).
- [ ] Number types are right (`ℕ` / `ℤ` / `ℚ` / `ℝ` / `ℂ`).
- [ ] No traps: truncated subtraction, rounding division, division by zero, an empty or impossible set of hypotheses.
- [ ] `statement.lean_reading` in `meta.yaml` is an accurate reading of the Lean.
- [ ] The statement is the commonly accepted version, or the README says which variant it is.

## Explanation review (sets `review.explanation`)

- [ ] The human proof is correct, with no skipped steps.
- [ ] The step-to-Lean mapping table matches what `Proof.lean` actually does.
- [ ] Diagrams match the text and are labelled correctly.
- [ ] Readable at the stated level; terms are defined or linked.
- [ ] Original writing, not copied from sources.

## Metadata review

- [ ] Categories follow `docs/categorization.md` (primary first, by statement, most specific).
- [ ] Level is sensible.
- [ ] Relations are correct; no obvious missing `uses` or `special_case_of`.
- [ ] Not a duplicate of an existing theorem under another name.

## Review values

| Value | Meaning |
|---|---|
| `pending` | Not yet reviewed (default) |
| `approved` | Reviewed and correct |
| `changes_requested` | Problems found; see the PR or issue |

Record who reviewed and when:

```yaml
review:
  statement: approved
  explanation: approved
  reviewed_by: <github-username>
  reviewed_on: 2026-12-01
```
