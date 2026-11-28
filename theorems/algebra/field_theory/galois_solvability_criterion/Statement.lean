module

public import Mathlib

@[expose] public section

namespace Tau.galois_solvability_criterion

/-- Galois's criterion, in the direction "solvable by radicals ⇒ solvable group": let `F ⊆ E` be
fields and `q` an irreducible polynomial over `F` with a root `x ∈ E`. If `x` can be obtained from
the elements of `F` by additions, subtractions, multiplications, divisions and `n`-th roots
(`x ∈ solvableByRad F E`), then the Galois group of `q` (the automorphism group of its splitting
field over `F`) is a solvable group. -/
abbrev statement : Prop :=
  ∀ (F E : Type) [Field F] [Field E] [Algebra F E] (q : Polynomial F) (x : E),
    Irreducible q → Polynomial.aeval x q = 0 → x ∈ solvableByRad F E →
      Group.IsSolvable q.Gal

end Tau.galois_solvability_criterion
