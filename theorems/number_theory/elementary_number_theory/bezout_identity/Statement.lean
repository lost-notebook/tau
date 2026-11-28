module

public import Mathlib

@[expose] public section

namespace Tau.bezout_identity

/-- Bézout's identity: for any integers `a` and `b`, there are integers `x` and `y`
with `gcd(a, b) = a·x + b·y`. -/
abbrev statement : Prop :=
  ∀ a b : ℤ, ∃ x y : ℤ, (Int.gcd a b : ℤ) = a * x + b * y

end Tau.bezout_identity
