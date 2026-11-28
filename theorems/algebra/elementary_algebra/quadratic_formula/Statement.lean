module

public import Mathlib

@[expose] public section

namespace Tau.quadratic_formula

/-- The quadratic formula: for real numbers `a ≠ 0`, `b`, `c` with
`b² − 4ac ≥ 0`, a real number `x` solves `a x² + b x + c = 0` exactly when
`x = (−b + √(b² − 4ac)) / (2a)` or `x = (−b − √(b² − 4ac)) / (2a)`. -/
abbrev statement : Prop :=
  ∀ a b c x : ℝ, a ≠ 0 → 0 ≤ b ^ 2 - 4 * a * c →
    (a * x ^ 2 + b * x + c = 0 ↔
      x = (-b + Real.sqrt (b ^ 2 - 4 * a * c)) / (2 * a) ∨
      x = (-b - Real.sqrt (b ^ 2 - 4 * a * c)) / (2 * a))

end Tau.quadratic_formula
