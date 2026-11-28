module

public import theorems.geometry.euclidean_geometry.triangle_angle_sum.Statement

public section

namespace Tau.triangle_angle_sum

open EuclideanGeometry

/-- This proof reuses Mathlib's `EuclideanGeometry.angle_add_angle_add_angle_eq_pi`, which
is proved with vectors. The README explains the classic proof with a parallel line. -/
theorem parallel_line : statement := by
  intro A B C hAB _ _
  -- Mathlib's theorem, applied to A, B, C: ∠ A B C + ∠ B C A + ∠ C A B = π.
  -- It needs only B ≠ A.
  have h := angle_add_angle_add_angle_eq_pi C hAB.symm
  -- Reorder: the angle at C is the same whichever way round it is written,
  -- and so is the angle at A.
  rw [angle_comm B C A, angle_comm C A B] at h
  linarith

end Tau.triangle_angle_sum
