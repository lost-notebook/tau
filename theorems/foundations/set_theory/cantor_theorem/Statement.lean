module

public import Mathlib

@[expose] public section

namespace Tau.cantor_theorem

/-- Cantor's theorem: for every type `α`, no function `f` from `α` to the sets of elements of
`α` (its power set) is onto. Some subset of `α` is never a value of `f`. -/
abbrev statement : Prop :=
  ∀ (α : Type) (f : α → Set α), ¬ Function.Surjective f

end Tau.cantor_theorem
