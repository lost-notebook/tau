# De Morgan's laws: case analysis proof

[← Back to the theorem](../../)

## Idea

Each law is an "if and only if", so it splits into two directions, four in total. Three of them follow directly from what "and", "or" and "not" mean. The remaining one, "not both, therefore at least one is false", is proved by splitting into two cases: $p$ is true, or $p$ is false.

## Proof

Remember that "not $p$" means "assuming $p$ leads to a contradiction".

**Law 1: not ($p$ and $q$) ⟺ (not $p$) or (not $q$).**

1. **From "not both" to "one is false".** Assume $p$ and $q$ are not both true. Either $p$ is true or $p$ is false:
   - If $p$ is true, then $q$ must be false. If $q$ were also true, both would be true, contradicting the assumption. So "not $q$" holds.
   - If $p$ is false, then "not $p$" holds.

   In both cases, "not $p$ or not $q$" holds.
2. **From "one is false" to "not both".** Assume not $p$, or not $q$. If $p$ and $q$ were both true, then whichever one is false would also be true, a contradiction. So they are not both true.

**Law 2: not ($p$ or $q$) ⟺ (not $p$) and (not $q$).**

3. **From "neither" to "both false".** Assume "$p$ or $q$" is false. If $p$ were true, then "$p$ or $q$" would be true, a contradiction, so not $p$. In the same way, not $q$.
4. **From "both false" to "neither".** Assume not $p$ and not $q$. If "$p$ or $q$" were true, then $p$ is true or $q$ is true, and either one contradicts the assumption. So "$p$ or $q$" is false.

Steps 1–4 prove all four directions, so both laws hold. ∎

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `-- Step 1` block: assume `h : ¬(p ∧ q)`, split on `p`, choose `right` (not q) or `left` (not p) | `by_cases` (uses excluded middle) |
| 2 | `-- Step 2` block: take `¬p` or `¬q`, and a pair `⟨hp, hq⟩`, and derive a contradiction | `rintro` pattern matching |
| 3 | `-- Step 3` block: build `¬p` and `¬q` from `h : ¬(p ∨ q)` using `Or.inl` / `Or.inr` | `Or.inl`, `Or.inr` |
| 4 | `-- Step 4` block: take `⟨¬p, ¬q⟩` and a proof of `p ∨ q`, derive a contradiction in each case | `rintro` pattern matching |

The proof uses no Mathlib lemmas, only Lean's basic logic. Mathlib's own versions are `not_and_or` and `not_or`.

[View the Lean proof](Proof.lean)
