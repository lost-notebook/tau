module

public import Mathlib

@[expose] public section

namespace Tau.pigeonhole_principle

/-- The pigeonhole principle: if a finite set `α` has more elements than a finite set `β`,
then every function `f : α → β` sends two different elements to the same place. -/
abbrev statement : Prop :=
  ∀ (α β : Type) [Fintype α] [Fintype β] (f : α → β),
    Fintype.card β < Fintype.card α → ∃ x y : α, x ≠ y ∧ f x = f y

end Tau.pigeonhole_principle
