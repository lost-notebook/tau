module

public import Mathlib

@[expose] public section

namespace Tau.hall_marriage_theorem

/-- Hall's marriage theorem: a finite family of finite sets `t i` (indexed by a finite type `ι`)
has a system of distinct representatives, that is, a one-to-one choice `f i ∈ t i`, if and only
if Hall's condition holds: every `k` of the sets together contain at least `k` elements. -/
abbrev statement : Prop :=
  ∀ (ι α : Type) [Fintype ι] [DecidableEq α] (t : ι → Finset α),
    (∀ s : Finset ι, s.card ≤ (s.biUnion t).card) ↔
      ∃ f : ι → α, Function.Injective f ∧ ∀ i, f i ∈ t i

end Tau.hall_marriage_theorem
