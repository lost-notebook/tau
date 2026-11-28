module

public import Mathlib

@[expose] public section

namespace Tau.hilbert_basis_theorem

/-- Hilbert's basis theorem: if `R` is a commutative Noetherian ring (every ideal of `R` is
finitely generated), then the polynomial ring `R[X]` is Noetherian too. -/
abbrev statement : Prop :=
  ∀ (R : Type) [CommRing R], IsNoetherianRing R → IsNoetherianRing (Polynomial R)

end Tau.hilbert_basis_theorem
