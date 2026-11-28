module

public import Mathlib

@[expose] public section

namespace Tau.odd_add_odd

/-- The sum of two odd integers is even. -/
abbrev statement : Prop :=
  ∀ m n : ℤ, Odd m → Odd n → Even (m + n)

end Tau.odd_add_odd
