module

public import theorems.analysis.real_analysis.derivative_of_power.Statement
public import theorems.analysis.real_analysis.product_rule.proofs.limit_of_difference_quotient.Proof

public section

namespace Tau.derivative_of_power

/-- Proof by induction on `n`: `yⁿ⁺¹ = yⁿ · y`, and the product rule gives the derivative
of the next power from the derivative of the previous one. -/
theorem induction : statement := by
  intro n x
  induction n with
  | zero =>
    -- Step 1: `y⁰ = 1` is constant, so its derivative is `0 = 0 · x⁰⁻¹`.
    simpa using hasDerivAt_const x (1 : ℝ)
  | succ k ih =>
    -- Step 2: write `yᵏ⁺¹` as the product `yᵏ · y`.
    have hfun : (fun y : ℝ => y ^ (k + 1)) = fun y => y ^ k * y := by
      funext y; exact pow_succ y k
    rw [hfun]
    -- Step 3: the derivative of `y` is `1`.
    have hid : HasDerivAt (fun y : ℝ => y) 1 x := hasDerivAt_id x
    -- Step 4: the product rule gives `(k · xᵏ⁻¹) · x + xᵏ · 1`.
    have h := Tau.product_rule.limit_of_difference_quotient _ _ _ _ x ih hid
    -- Step 5: simplify `(k · xᵏ⁻¹) · x + xᵏ · 1` to `(k + 1) · xᵏ`.
    convert h using 1
    rcases k with _ | m
    · simp
    · simp only [Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, pow_succ]
      ring

end Tau.derivative_of_power
