module

public import theorems.geometry.euclidean_geometry.pythagorean_theorem.Statement

public section

namespace Tau.pythagorean_theorem

open EuclideanGeometry

/-- Proof with vectors: with `u = A − C` and `v = B − C`, the hypotenuse is `u − v`, and
`‖u − v‖² = ‖u‖² − 2⟪u, v⟫ + ‖v‖²`, where `⟪u, v⟫ = 0` because the angle at `C` is right. -/
theorem vectors : statement := by
  intro A B C h
  -- Step 1: the two legs as arrows starting at C: u from C to A, v from C to B.
  set u : EuclideanSpace ℝ (Fin 2) := A -ᵥ C with hu
  set v : EuclideanSpace ℝ (Fin 2) := B -ᵥ C with hv
  -- Step 2: the arrow from B to A is u − v.
  have huv : A -ᵥ B = u - v := (vsub_sub_vsub_cancel_right A B C).symm
  -- Step 3: each side length is the length of its arrow.
  have hBC : dist B C = ‖v‖ := dist_eq_norm_vsub _ B C
  have hAC : dist A C = ‖u‖ := dist_eq_norm_vsub _ A C
  have hAB : dist A B = ‖u - v‖ := by rw [dist_eq_norm_vsub _ A B, huv]
  -- Step 4: the angle at C is the angle between u and v; it is right, so ⟪u, v⟫ = 0.
  have hperp : inner ℝ u v = 0 :=
    (InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two u v).mpr h
  -- Step 5: ‖u − v‖² = ‖u‖² − 2⟪u, v⟫ + ‖v‖², and the middle term is 0.
  rw [hBC, hAC, hAB, norm_sub_sq_real, hperp]
  ring

end Tau.pythagorean_theorem
