module

public import Mathlib

@[expose] public section

namespace Tau.e_irrational

/-- Euler's number `e = exp 1 = 2.71828…` is irrational: it is not equal to any fraction of
integers. -/
abbrev statement : Prop :=
  Irrational (Real.exp 1)

end Tau.e_irrational
