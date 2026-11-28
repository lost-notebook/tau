module

public import theorems.geometry.trigonometry.pythagorean_identity.Statement

public section

namespace Tau.pythagorean_identity

/-- Proof from the subtraction formula for cosine: `cos (x − x) = cos x · cos x + sin x · sin x`,
and the left side is `cos 0 = 1`. -/
theorem cosine_of_difference : statement := by
  intro x
  -- Step 1: the subtraction formula with y = x.
  have diff : Real.cos (x - x) = Real.cos x * Real.cos x + Real.sin x * Real.sin x :=
    Real.cos_sub x x
  -- Step 2: x − x = 0, and cos 0 = 1.
  rw [sub_self, Real.cos_zero] at diff
  -- Step 3: rewrite the products as squares and reorder.
  rw [← sq, ← sq] at diff
  linarith

end Tau.pythagorean_identity
