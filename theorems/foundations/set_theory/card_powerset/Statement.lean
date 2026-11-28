module

public import Mathlib

@[expose] public section

namespace LeanBook.card_powerset

/-- A finite set with `n` elements has exactly `2 ^ n` subsets:
for every finite set `s`, the number of subsets of `s` is `2` to the power
of the number of elements of `s`. -/
abbrev statement : Prop :=
  ∀ (α : Type) (s : Finset α), s.powerset.card = 2 ^ s.card

end LeanBook.card_powerset
