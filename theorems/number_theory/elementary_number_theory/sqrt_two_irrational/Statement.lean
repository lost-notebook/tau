module

public import Mathlib

@[expose] public section

namespace Tau.sqrt_two_irrational

/-- The square root of 2 is irrational: it is not equal to any fraction of integers. -/
abbrev statement : Prop :=
  Irrational (Real.sqrt 2)

end Tau.sqrt_two_irrational
