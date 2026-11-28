module

public import Mathlib

@[expose] public section

namespace Tau.pythagorean_theorem

open EuclideanGeometry

/-- The Pythagorean theorem: if the triangle `ABC` in the Euclidean plane has a right angle
at `C`, then `BC² + AC² = AB²` (the legs `a = BC` and `b = AC`, the hypotenuse `c = AB`). -/
abbrev statement : Prop :=
  ∀ A B C : EuclideanSpace ℝ (Fin 2), ∠ A C B = Real.pi / 2 →
    dist B C ^ 2 + dist A C ^ 2 = dist A B ^ 2

end Tau.pythagorean_theorem
