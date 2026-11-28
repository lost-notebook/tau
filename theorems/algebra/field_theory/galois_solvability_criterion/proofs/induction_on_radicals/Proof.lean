module

public import theorems.algebra.field_theory.galois_solvability_criterion.Statement

public section

namespace Tau.galois_solvability_criterion

/-- Uses Mathlib's `isSolvable_gal_of_irreducible` (in `Mathlib/FieldTheory/AbelRuffini.lean`).
Mathlib proves it by induction on how `x` is built from `F`: the minimal polynomial of every
element of `solvableByRad F E` has a solvable Galois group, because solvable Galois groups survive
sums, products and `n`-th roots (the Galois group of `Xⁿ − a` is solvable). -/
theorem induction_on_radicals : statement :=
  fun _ _ _ _ _ _ _ hq hx hrad => isSolvable_gal_of_irreducible hrad hq hx

end Tau.galois_solvability_criterion
