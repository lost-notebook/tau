module

public import theorems.geometry.euclidean_geometry.law_of_cosines.Statement

public section

namespace Tau.law_of_cosines

open EuclideanGeometry

/-- Proof with vectors: with `u = A − C` and `v = B − C`, the side `AB` is `u − v`, and
`‖u − v‖² = ‖u‖² − 2⟪u, v⟫ + ‖v‖²`, where `⟪u, v⟫ = ‖u‖ ‖v‖ cos γ`. -/
theorem vectors : statement := by
  intro A B C
  -- Step 1: the two sides at C as arrows: u from C to A, v from C to B.
  set u : EuclideanSpace ℝ (Fin 2) := A -ᵥ C with hu
  set v : EuclideanSpace ℝ (Fin 2) := B -ᵥ C with hv
  -- Step 2: the arrow from B to A is u − v.
  have huv : A -ᵥ B = u - v := (vsub_sub_vsub_cancel_right A B C).symm
  -- Step 3: each side length is the length of its arrow.
  have hBC : dist B C = ‖v‖ := dist_eq_norm_vsub _ B C
  have hAC : dist A C = ‖u‖ := dist_eq_norm_vsub _ A C
  have hAB : dist A B = ‖u - v‖ := by rw [dist_eq_norm_vsub _ A B, huv]
  -- Step 4: the angle at C is the angle between u and v, so ⟪u, v⟫ = ‖u‖ ‖v‖ cos γ.
  have hangle : ∠ A C B = InnerProductGeometry.angle u v := rfl
  have hdot : inner ℝ u v = ‖u‖ * ‖v‖ * Real.cos (∠ A C B) := by
    rw [hangle, ← InnerProductGeometry.cos_angle_mul_norm_mul_norm u v]
    ring
  -- Step 5: ‖u − v‖² = ‖u‖² − 2⟪u, v⟫ + ‖v‖²; put in ⟪u, v⟫ and reorder.
  rw [hBC, hAC, hAB, norm_sub_sq_real, hdot]
  ring

end Tau.law_of_cosines
