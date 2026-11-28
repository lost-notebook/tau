module

public import Mathlib

@[expose] public section

namespace Tau.law_of_cosines

open EuclideanGeometry

/-- The law of cosines: in a triangle `ABC` in the Euclidean plane, with `a = BC`, `b = AC`,
`c = AB` and `γ` the angle at `C`, we have `c² = a² + b² − 2ab · cos γ`. -/
abbrev statement : Prop :=
  ∀ A B C : EuclideanSpace ℝ (Fin 2),
    dist A B ^ 2 = dist B C ^ 2 + dist A C ^ 2 - 2 * dist B C * dist A C * Real.cos (∠ A C B)

end Tau.law_of_cosines
