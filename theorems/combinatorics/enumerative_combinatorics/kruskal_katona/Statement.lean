module

public import Mathlib

@[expose] public section

namespace Tau.kruskal_katona

/-- The Kruskal–Katona theorem: among all families of `r`-element subsets of `{0, …, n − 1}` with
a given number of sets, the first sets in the colexicographic order have the smallest shadow.
Precisely: if every set of `𝒜` has `r` elements and `𝒞` is an initial segment of the colex order
on `r`-sets with as many sets as `𝒜`, then the shadow of `𝒞` (all sets obtained by deleting one
element from a set of `𝒞`) has at most as many sets as the shadow of `𝒜`. -/
abbrev statement : Prop :=
  ∀ (n r : ℕ) (𝒜 𝒞 : Finset (Finset (Fin n))),
    (∀ s ∈ 𝒜, s.card = r) → Finset.Colex.IsInitSeg 𝒞 r → 𝒞.card = 𝒜.card →
      (Finset.shadow 𝒞).card ≤ (Finset.shadow 𝒜).card

end Tau.kruskal_katona
