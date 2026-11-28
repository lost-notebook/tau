module

public import Mathlib

@[expose] public section

namespace Tau.square_of_sum

/-- The square of a sum: for all real numbers `a` and `b`,
`(a + b)² = a² + 2ab + b²`. -/
abbrev statement : Prop :=
  ∀ a b : ℝ, (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2

end Tau.square_of_sum
