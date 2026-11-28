module

public import theorems.combinatorics.combinatorial_structures.erdos_ginzburg_ziv.Statement

public section

namespace Tau.erdos_ginzburg_ziv

/-- Uses Mathlib's `Int.erdos_ginzburg_ziv`, which is proved as in the README: the prime case
with the Chevalley–Warning theorem, then induction on the prime factorization of `n`. Mathlib's
version takes the integers indexed by any finite set `s` with at least `2n − 1` elements; here
`s` is all of `Fin (2n − 1)`. -/
theorem chevalley_warning : statement := by
  intro n _ a
  obtain ⟨t, -, ht, hdvd⟩ :=
    Int.erdos_ginzburg_ziv (n := n) (s := (Finset.univ : Finset (Fin (2 * n - 1)))) a (by simp)
  exact ⟨t, ht, hdvd⟩

end Tau.erdos_ginzburg_ziv
