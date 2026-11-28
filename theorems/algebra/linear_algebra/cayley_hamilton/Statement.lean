module

public import Mathlib

@[expose] public section

namespace Tau.cayley_hamilton

/-- The Cayley–Hamilton theorem: every square matrix `A` over a commutative ring `R` is a root
of its own characteristic polynomial `p(t) = det(t·I - A)`. Substituting `A` for `t` in `p`
gives the zero matrix. -/
abbrev statement : Prop :=
  ∀ (R : Type) [CommRing R] (n : ℕ) (A : Matrix (Fin n) (Fin n) R),
    Polynomial.aeval A (Matrix.charpoly A) = 0

end Tau.cayley_hamilton
