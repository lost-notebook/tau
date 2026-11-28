module

public import theorems.geometry.algebraic_geometry.hilbert_nullstellensatz.Statement

public section

namespace Tau.hilbert_nullstellensatz

/-- Uses Mathlib's Nullstellensatz `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`
(`I(V(I)) = √I`), which Mathlib proves with maximal ideals: every maximal ideal of `k[x₁, …, xₙ]`
is the ideal of a point, and the radical of `I` is the intersection of the maximal ideals
containing it. The proof below only unfolds `I(V(I))` and `√I` into the form of the statement. -/
theorem maximal_ideals : statement := by
  intro k _ _ n I f
  -- Mathlib: the polynomials vanishing on the zero set of `I` form the radical of `I`.
  have h := MvPolynomial.vanishingIdeal_zeroLocus_eq_radical (K := k) I
  -- `f ∈ √I` means that some power of `f` lies in `I`.
  have hf : f ∈ I.radical ↔ ∃ m : ℕ, f ^ m ∈ I := Iff.rfl
  rw [← hf, ← h, MvPolynomial.mem_vanishingIdeal_iff]
  -- Unfold "`x` is in the zero set of `I`".
  simp only [MvPolynomial.mem_zeroLocus_iff]
  rfl

end Tau.hilbert_nullstellensatz
