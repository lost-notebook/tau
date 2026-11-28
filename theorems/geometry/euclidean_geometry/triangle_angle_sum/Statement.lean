module

public import Mathlib

@[expose] public section

namespace Tau.triangle_angle_sum

open EuclideanGeometry

/-- The angles of a triangle add up to 180° (`π` radians): for three different points
`A`, `B`, `C` in the Euclidean plane, the angles at `A`, at `B` and at `C` add up to `π`. -/
abbrev statement : Prop :=
  ∀ A B C : EuclideanSpace ℝ (Fin 2), A ≠ B → B ≠ C → C ≠ A →
    ∠ B A C + ∠ A B C + ∠ A C B = Real.pi

end Tau.triangle_angle_sum
