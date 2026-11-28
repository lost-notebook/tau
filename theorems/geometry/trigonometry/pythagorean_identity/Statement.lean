module

public import Mathlib

@[expose] public section

namespace Tau.pythagorean_identity

/-- The Pythagorean identity: for every real number `x`, `sin² x + cos² x = 1`. -/
abbrev statement : Prop :=
  ∀ x : ℝ, Real.sin x ^ 2 + Real.cos x ^ 2 = 1

end Tau.pythagorean_identity
