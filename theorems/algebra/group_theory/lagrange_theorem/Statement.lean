module

public import Mathlib

@[expose] public section

namespace Tau.lagrange_theorem

/-- Lagrange's theorem: in a finite group `G`, the number of elements of any subgroup `H`
divides the number of elements of `G`. -/
abbrev statement : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (H : Subgroup G), Nat.card H ∣ Nat.card G

end Tau.lagrange_theorem
