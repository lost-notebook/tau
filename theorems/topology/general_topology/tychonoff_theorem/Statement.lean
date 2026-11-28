module

public import Mathlib

@[expose] public section

namespace Tau.tychonoff_theorem

/-- Tychonoff's theorem: for any family of compact topological spaces `X i`, indexed by an
arbitrary type `ι`, the product space `∀ i, X i` (with the product topology) is compact. -/
abbrev statement : Prop :=
  ∀ (ι : Type) (X : ι → Type) [∀ i, TopologicalSpace (X i)] [∀ i, CompactSpace (X i)],
    CompactSpace ((i : ι) → X i)

end Tau.tychonoff_theorem
