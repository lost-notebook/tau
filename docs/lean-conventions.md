# Lean conventions

## Toolchain

- **Lean 4** (`v4.36.0`) with **Mathlib** (`v4.36.0`), pinned in `lean-toolchain`, `lakefile.toml` and `lake-manifest.json`.
- Install Lean with [elan](https://github.com/leanprover/elan). In the repo, run `lake exe cache get` once to download Mathlib's prebuilt files, then `lake build`.
- Don't change the pinned versions in a theorem PR. Mathlib upgrades happen in dedicated PRs that fix every proof they break.

## Files per theorem

```
theorems/<domain>/<area>/<theorem_id>/
  Statement.lean                 ← the statement, once
  proofs/<proof_id>/Proof.lean   ← one per proof
```

Lean module names follow the path, e.g. `theorems.geometry.euclidean_geometry.pythagorean_theorem.Statement`. This is why ids are `snake_case`: hyphens aren't valid in Lean module names.

### `Statement.lean`

Defines the statement as a proposition. Every proof proves exactly this, so the statement is reviewed once and all proofs are guaranteed to prove the same thing.

```lean
module

public import Mathlib

@[expose] public section

namespace Tau.sum_first_n_naturals

/-- For every natural number `n`, `0 + 1 + ⋯ + n = n(n+1)/2`,
stated without division as `2 · (0 + 1 + ⋯ + n) = n(n+1)`. -/
abbrev statement : Prop :=
  ∀ n : ℕ, 2 * (∑ i ∈ Finset.range (n + 1), i) = n * (n + 1)

end Tau.sum_first_n_naturals
```

Rules:
- **Header:** the first lines are always `module`, `public import Mathlib` and `@[expose] public section`, exactly as above. They use Lean's module system, which Mathlib is built for; `@[expose]` lets proofs see what `statement` means.
- Namespace: `Tau.<theorem_id>`.
- Name the proposition `statement`, and define it with `abbrev` so proofs and users can apply it directly.
- **Use Mathlib's definitions** (`Nat.Prime`, `Real.sqrt`, `EuclideanGeometry.angle`, …). Define your own only when Mathlib has nothing suitable, and put such definitions above `statement` with a docstring.
- Add a docstring giving the plain-English statement.
- **Watch for the classic formalization traps:**
  - Natural-number subtraction truncates (`2 - 5 = 0` in `ℕ`) and division rounds down. Prefer stating results without them, as in the example, or use `ℤ`, `ℚ` or `ℝ`.
  - Division by zero is `0` in Lean, which can make a statement accidentally true.
  - Missing hypotheses (`n ≥ 1`, `p` prime, `x > 0`).
  - The wrong number system (`ℕ` vs `ℤ` vs `ℝ`).
- When the statement is complete, Lean must be able to check it: `lake build theorems.<domain>.<area>.<theorem_id>.Statement`.

### `Proof.lean`

```lean
module

public import theorems.analysis.sequences_and_series.sum_first_n_naturals.Statement

public section

namespace Tau.sum_first_n_naturals

/-- Proof by induction on `n`. -/
theorem induction : statement := by
  intro n
  induction n with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, mul_add, ih]
    ring

end Tau.sum_first_n_naturals
```

Rules:
- **Header:** `module`, then `public import` of the theorem's `Statement` (and any other Tau theorems used), then `public section`.
- Same namespace as the statement.
- The main theorem is named after the **proof id** and has type exactly `statement`.
- Helper lemmas are allowed: give them clear names and a docstring each, and prefer `private` unless another theorem may want them.
- Use comments to mark which README step each part carries out, e.g. `-- Step 2: rearrange the four triangles`.
- Formatting follows Mathlib style: 2-space indentation, lines of at most 100 characters.

## Using other Tau theorems

When a proof needs another theorem from the library:

```lean
public import theorems.geometry.euclidean_geometry.area_of_square.proofs.direct.Proof
```

and use `Tau.area_of_square.direct`. Import the proof listed as `primary_proof` in that theorem's `meta.yaml`. Then add the theorem to `relations.uses`; CI checks that imports and `uses` match.

## Forbidden

| Not allowed | Why |
|---|---|
| `sorry`, `admit` | Unfinished proof |
| `axiom` declarations | Can prove anything |
| `native_decide` | Trusts compiled code instead of the kernel |
| `set_option maxHeartbeats 0` | Hides runaway proofs. A raised finite limit is allowed with a comment explaining why. |
| `@[implemented_by]`, `unsafe` | Bypass the kernel |

`python3 scripts/check_axioms.py` checks every proof with `#print axioms`. It allows only `propext`, `Classical.choice` and `Quot.sound`. These are the standard axioms Mathlib itself uses.

## Statement-only entries

Some entries state a result precisely without proving it: open problems (e.g. the Riemann hypothesis), or results proved by mathematicians but not yet formalized in Lean (e.g. Fermat's Last Theorem). They are allowed only when the owner explicitly asks for them, and they must never look like proven theorems:

- `status: statement_only` in `meta.yaml`, plus a `status_note` saying why (for example "Open problem since 1742." or "Proved by Wiles in 1995; the proof is not yet formalized in Lean.").
- A `Statement.lean`, written and reviewed exactly like any other statement. It must compile.
- **No `proofs/` folder**, no `proofs:` entries and no `primary_proof`.
- **No other theorem may list it under `uses`**, so nothing in the library depends on an unproven statement. `related`, `generalizes` and `special_case_of` are fine.
- The README explains the statement, why it matters and what is known (partial results, numerical evidence), and says clearly that it is unproven.

`scripts/validate.py` enforces these rules, and the generated pages mark such entries "statement only, not proven".

## Proof styles

Each proof in `meta.yaml` has a `style`:

| Style | Meaning | When |
|---|---|---|
| `explanatory` | The Lean proof follows the same steps as the README's human proof, using Mathlib only for building blocks | Preferred |
| `mathlib` | The Lean proof mostly applies Mathlib's existing proof of the same theorem | Allowed as a verified link to Mathlib, but the README must still explain a human proof and say the Lean part reuses Mathlib |

A theorem should eventually have at least one `explanatory` proof.
