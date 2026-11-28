module

public import Mathlib

@[expose] public section

namespace Tau.sum_first_n_odds

/-- The sum of the first `n` odd numbers is `n²`:
`1 + 3 + 5 + ⋯ + (2n − 1) = n²`. The odd numbers are written `2i + 1` for
`i = 0, 1, …, n − 1`, which avoids subtraction. -/
abbrev statement : Prop :=
  ∀ n : ℕ, ∑ i ∈ Finset.range n, (2 * i + 1) = n ^ 2

end Tau.sum_first_n_odds
