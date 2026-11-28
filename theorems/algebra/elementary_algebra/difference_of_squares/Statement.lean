module

public import Mathlib

@[expose] public section

namespace Tau.difference_of_squares

/-- The difference of two squares: for all real numbers `a` and `b`,
`a² − b² = (a + b)(a − b)`. -/
abbrev statement : Prop :=
  ∀ a b : ℝ, a ^ 2 - b ^ 2 = (a + b) * (a - b)

end Tau.difference_of_squares
