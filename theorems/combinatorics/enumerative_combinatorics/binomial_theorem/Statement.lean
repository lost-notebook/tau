module

public import Mathlib

@[expose] public section

namespace Tau.binomial_theorem

/-- The binomial theorem: for all real numbers `x`, `y` and every natural number `n`,
`(x + y)ⁿ = ∑_{k=0}^{n} C(n, k) · xᵏ · y^(n−k)`. -/
abbrev statement : Prop :=
  ∀ (x y : ℝ) (n : ℕ),
    (x + y) ^ n = ∑ k ∈ Finset.range (n + 1), (n.choose k : ℝ) * x ^ k * y ^ (n - k)

end Tau.binomial_theorem
