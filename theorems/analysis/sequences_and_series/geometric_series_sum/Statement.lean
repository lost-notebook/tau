module

public import Mathlib

@[expose] public section

namespace Tau.geometric_series_sum

/-- The sum of a finite geometric series: for every real number `r ≠ 1` and every natural
number `n`, `1 + r + r² + ⋯ + r^(n-1) = (rⁿ − 1) / (r − 1)`. -/
abbrev statement : Prop :=
  ∀ (r : ℝ) (n : ℕ), r ≠ 1 → ∑ i ∈ Finset.range n, r ^ i = (r ^ n - 1) / (r - 1)

end Tau.geometric_series_sum
