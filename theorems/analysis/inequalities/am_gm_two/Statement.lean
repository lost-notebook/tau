module

public import Mathlib

@[expose] public section

namespace Tau.am_gm_two

/-- The inequality of arithmetic and geometric means for two numbers: for real
numbers `a, b ≥ 0`, the geometric mean `√(ab)` is at most the arithmetic mean
`(a + b) / 2`. -/
abbrev statement : Prop :=
  ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → Real.sqrt (a * b) ≤ (a + b) / 2

end Tau.am_gm_two
