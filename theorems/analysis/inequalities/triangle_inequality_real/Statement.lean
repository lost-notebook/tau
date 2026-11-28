module

public import Mathlib

@[expose] public section

namespace Tau.triangle_inequality_real

/-- The triangle inequality for real numbers: for all real numbers `a` and `b`,
`|a + b| ≤ |a| + |b|`. -/
abbrev statement : Prop :=
  ∀ a b : ℝ, |a + b| ≤ |a| + |b|

end Tau.triangle_inequality_real
