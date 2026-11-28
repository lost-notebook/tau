module

public import Mathlib

@[expose] public section

namespace Tau.cayley_theorem

/-- Cayley's theorem: every group `G` is isomorphic to a group of permutations of a set, namely
of `G` itself: there is a one-to-one group homomorphism from `G` into the group of all
permutations (bijections) of `G`. -/
abbrev statement : Prop :=
  ∀ (G : Type) [Group G], ∃ f : G →* Equiv.Perm G, Function.Injective f

end Tau.cayley_theorem
