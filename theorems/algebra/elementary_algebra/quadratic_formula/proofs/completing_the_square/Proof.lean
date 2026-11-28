module

public import theorems.algebra.elementary_algebra.quadratic_formula.Statement
public import theorems.algebra.elementary_algebra.square_of_sum.proofs.distributive_law.Proof

public section

namespace Tau.quadratic_formula

/-- Proof by completing the square: `a x² + b x + c = 0` is equivalent to
`(2ax + b)² = b² − 4ac`, and then we take square roots. -/
theorem completing_the_square : statement := by
  intro a b c x ha hD
  -- Name the discriminant D = b² − 4ac and its square root s = √D.
  set D := b ^ 2 - 4 * a * c with hD_def
  set s := Real.sqrt D with hs_def
  have hs : s ^ 2 = D := Real.sq_sqrt hD
  -- Step 1: expand (2ax + b)² with the square of a sum, and regroup:
  -- (2ax + b)² = 4a · (a x² + b x + c) + D.
  have expand : (2 * a * x + b) ^ 2 = 4 * a * (a * x ^ 2 + b * x + c) + D := by
    rw [Tau.square_of_sum.distributive_law (2 * a * x) b, hD_def]
    ring
  -- Step 2: since 4a ≠ 0, x is a root exactly when (2ax + b)² = D = s².
  have h4a : 4 * a ≠ 0 := mul_ne_zero four_ne_zero ha
  have complete : a * x ^ 2 + b * x + c = 0 ↔ (2 * a * x + b) ^ 2 = s ^ 2 := by
    rw [expand, hs]
    constructor
    · intro h
      rw [h, mul_zero, zero_add]
    · intro h
      have h0 : 4 * a * (a * x ^ 2 + b * x + c) = 0 := by linarith
      exact (mul_eq_zero.mp h0).resolve_left h4a
  -- Step 3: two numbers have the same square exactly when they are equal or opposite.
  rw [complete, sq_eq_sq_iff_eq_or_eq_neg]
  -- Step 4: solve the two simple equations 2ax + b = t for x (t = s or t = −s).
  have h2a : 2 * a ≠ 0 := mul_ne_zero two_ne_zero ha
  have solve : ∀ t : ℝ, 2 * a * x + b = t ↔ x = (-b + t) / (2 * a) := by
    intro t
    rw [eq_div_iff h2a]
    constructor <;> intro h <;> linarith
  rw [solve s, solve (-s), ← sub_eq_add_neg]

end Tau.quadratic_formula
