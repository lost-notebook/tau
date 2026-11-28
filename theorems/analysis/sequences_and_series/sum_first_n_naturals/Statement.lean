module

public import Mathlib

@[expose] public section

namespace Tau.sum_first_n_naturals

/-- For every natural number `n`, `0 + 1 + ⋯ + n = n(n+1)/2`,
stated without division as `2 · (0 + 1 + ⋯ + n) = n(n+1)`. -/
abbrev statement : Prop :=
  ∀ n : ℕ, 2 * (∑ i ∈ Finset.range (n + 1), i) = n * (n + 1)

end Tau.sum_first_n_naturals
