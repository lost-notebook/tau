module

public import Mathlib

@[expose] public section

namespace Tau.even_add_even

/-- The sum of two even integers is even. -/
abbrev statement : Prop :=
  ∀ m n : ℤ, Even m → Even n → Even (m + n)

end Tau.even_add_even
