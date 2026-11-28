# AGENTS.md: Instructions for AI agents

You are working in **Tau**, a library of theorems. Each theorem has a human explanation and a Lean 4 proof verified by the compiler. Read this file fully before making any change.

> **Setup:** install Lean with [elan](https://github.com/leanprover/elan), then run `lake exe cache get` once in the repo to download Mathlib's prebuilt files (several GB). The scripts need Python 3 with `pyyaml`.

## Required reading

Read these before adding or editing a theorem:

| File | What it defines |
|---|---|
| [`docs/categorization.md`](docs/categorization.md) | Ids, categories, techniques, levels, relations |
| [`docs/lean-conventions.md`](docs/lean-conventions.md) | Where Lean files go and how they are structured |
| [`docs/writing-guide.md`](docs/writing-guide.md) | How READMEs and diagrams are written |
| [`taxonomy.yaml`](taxonomy.yaml) | The only allowed category, technique, level and relation values |
| [`sources.yaml`](sources.yaml) | The only websites you may use and cite |

## Hard rules

1. **Lean decides whether a proof is correct.** Never claim a proof is verified unless it compiled. Never submit `sorry`, `admit`, a new `axiom`, or `native_decide`.
2. **Use only allowlisted sources** from `sources.yaml` to research and cite. If you need a site that isn't listed, stop and tell the user; don't use it.
3. **Never invent a source.** Every URL you cite must be one you actually opened and that supports what you cite it for.
4. **Write explanations in your own words.** Do not copy text from sources. Short quoted definitions are fine if marked as quotes and cited.
5. **Never change an existing theorem id or proof id.** Never rename or move a theorem folder.
6. **Never edit generated content**: `categories/`, `techniques/`, `levels/`, `graph.json`, or anything between `<!-- BEGIN GENERATED -->` and `<!-- END GENERATED -->` markers. Regenerate it instead.
7. **Never set or change `review:` fields** in `meta.yaml`. Only maintainers do that. New entries start as `pending`. The one exception: if you change a reviewed `Statement.lean`, reset its `review.statement` to `pending` (see "Recording changes").
8. **Use only values from `taxonomy.yaml`** for categories, techniques, levels and relation types. To propose a new one, make a separate PR that changes `taxonomy.yaml` (see `docs/categorization.md`).
9. **Don't change another theorem's `Statement.lean`.** If you believe it is wrong, report it in your PR description or an issue instead.
10. **One theorem per pull request** (plus any taxonomy change it needs, as a separate PR).
11. **Record every change in [`CHANGELOG.md`](CHANGELOG.md).** This applies to any change at all: theorems, proofs, explanations, docs, taxonomy, sources, scripts, CI. Add the entry in the same change, never later. See "Recording changes" below.

## Workflow: adding a theorem or a proof

### Step 1: Check the library
- Search `theorems/**/meta.yaml` for the theorem's title, `aliases`, and statement. Also search by key words (e.g. "pythagor", "hypotenuse").
- **If it already exists**, you are adding a **new proof**: go to Step 4 and add a folder under its `proofs/`. The proof must take a genuinely different approach from the existing ones.
- **If it doesn't exist**, you are adding a **new theorem**.
- List existing theorems that this one **uses**, **generalizes**, is a **special case of**, or is **related** to. You will need them in Step 6.

### Step 2: Research
- Find the statement on at least one allowlisted source; two is better for anything beyond level 2.
- Check Mathlib for the theorem and its building blocks, using the Lean search tools in `sources.yaml` (Loogle, LeanSearch, Mathlib docs). Record the Mathlib names you find.
- Note the conditions in the statement carefully (e.g. "n ≥ 1", "p prime", "real numbers"). These are where formalization mistakes happen.

### Step 3: Write the statement (new theorems only)
- Pick the id and the main area following `docs/categorization.md`.
- Copy `templates/theorem/` to `theorems/<domain>/<area>/<theorem_id>/`, where `<area>` is the main (first) area and `<domain>` is its parent in `taxonomy.yaml`. Below, `<path>` means this folder.
- Write `Statement.lean` following `docs/lean-conventions.md`.
- **Back-translate:** without looking at the sources again, read your Lean statement and write in plain English exactly what it says, into `statement.lean_reading` in `meta.yaml`. Include every hypothesis and the type of every variable.
- Compare `lean_reading` against the sources. If anything differs (a missing condition, the wrong number type, an off-by-one), fix `Statement.lean` and repeat.
- Make sure the statement is not **trivially true by accident**, e.g. hypotheses that can never hold together, or division by zero quietly giving 0.

### Step 4: Prove it
- Copy `templates/proof/` to `<path>/proofs/<proof_id>/`.
- Write `Proof.lean`. Build it:
  ```
  lake build theorems.<domain>.<area>.<theorem_id>.proofs.<proof_id>.Proof
  ```
- Read the errors, fix them, and repeat until it compiles.
- Check axioms: the proof may use only `propext`, `Classical.choice` and `Quot.sound`.
- Prefer an **explanatory** proof whose Lean steps follow the human proof in the README. Use Mathlib for building blocks, not to replace the whole argument (see `docs/lean-conventions.md`, "Proof styles").
- If you cannot finish the proof, do not submit it. A theorem may be submitted as `status: statement_only` only when the user explicitly asks for that (e.g. for open problems). Such an entry has a `Statement.lean`, no `proofs/` folder, and a `status_note` saying why it is unproven; no other theorem may `use` it. See `docs/lean-conventions.md`, "Statement-only entries".

### Step 5: Explain it
- Write the theorem `README.md` and the proof `README.md` following `docs/writing-guide.md`.
- Every proof README must map each step of the human proof to the part of the Lean proof that carries it out.
- Add diagrams as SVG files in `figures/` where a picture helps (geometry always does).

### Step 6: Categorize and connect it
- Fill in `meta.yaml` following `docs/categorization.md`: categories, techniques, level, relations, Mathlib references, sources.
- Every theorem id you put in `relations` must already exist in `theorems/`. Relations to theorems that don't exist yet go under `wanted:`.
- If your Lean proof imports another Tau theorem, that theorem **must** be listed under `relations.uses`, and vice versa.

### Step 7: Validate and generate
```
python3 scripts/validate.py
python3 scripts/generate.py
lake build
python3 scripts/check_axioms.py
```
All four must pass. Commit the generated files together with your change.

### Step 8: Record the change
Add an entry to `CHANGELOG.md` (see "Recording changes" below).

### Step 9: Open a pull request
Include in the description:
- What you added (new theorem, or new proof of an existing one)
- The **statement check**: the original statement from the source, your `lean_reading`, and why they match
- Any doubts about the statement or the explanation
- Any checks you could not run

## Recording changes

Every change, however small, gets an entry at the **top** of `CHANGELOG.md` in the same commit or PR. The goal is that anyone can later see what changed, why, and what it affects, without digging through git history.

### Entry format

```markdown
## YYYY-MM-DD: <short title>

- **Type:** <theorem | proof | explanation | statement | taxonomy | sources | docs | tooling | ci | fix>
- **Changed:** <files or theorem ids affected>
- **What:** <what was changed, in one or two sentences>
- **Why:** <the reason: request, bug found, review feedback, convention update, ...>
- **Impact:** <what else this affects, or "None">
- **By:** <who made it, and the agent used, e.g. "username via Claude Code">
```

### Rules
- **Explain why, not just what.** "Fixed statement" is not enough; "Added the missing hypothesis `n ≥ 1`; the statement was false for `n = 0`" is.
- **Changes to a reviewed `Statement.lean`** must say so in **Impact**, and set that theorem's `review.statement` back to `pending` for a maintainer to re-check. This is the one case where an agent may touch `review` fields, and only to reset them to `pending`.
- **Taxonomy or convention changes** must list in **Impact** which existing entries need updating.
- Git commit messages and PR descriptions should also explain the change. The changelog doesn't replace them; it is the readable summary in one place.
- Never edit or delete old entries. If an entry was wrong, add a new entry correcting it.

## When to stop and ask the user
- The only good sources are not on the allowlist.
- The theorem has several common versions (e.g. with or without a condition) and it isn't clear which one is wanted.
- It needs a new category, technique or relation type.
- An existing theorem's statement looks wrong.
- The proof can't be completed after a reasonable effort.
