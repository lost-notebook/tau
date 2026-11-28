module

public import Mathlib

@[expose] public section

namespace Tau.hilbert_nullstellensatz

/-- Hilbert's Nullstellensatz: let `k` be an algebraically closed field and `I` an ideal of the
polynomial ring `k[x₁, …, xₙ]`. A polynomial `f` vanishes at every common zero of the polynomials
in `I` (every point `x ∈ kⁿ` with `g(x) = 0` for all `g ∈ I`) exactly when some power `f ^ m`
lies in `I`. -/
abbrev statement : Prop :=
  ∀ (k : Type) [Field k] [IsAlgClosed k] (n : ℕ) (I : Ideal (MvPolynomial (Fin n) k))
    (f : MvPolynomial (Fin n) k),
    (∀ x : Fin n → k, (∀ g ∈ I, MvPolynomial.eval x g = 0) → MvPolynomial.eval x f = 0) ↔
      ∃ m : ℕ, f ^ m ∈ I

end Tau.hilbert_nullstellensatz
