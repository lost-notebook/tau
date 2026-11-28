module

public import Mathlib

@[expose] public section

namespace Tau.ax_grothendieck

/-- The Ax–Grothendieck theorem: let `K` be an algebraically closed field (for example `ℂ`) and
let `p₀, …, pₙ₋₁` be `n` polynomials in `n` variables with coefficients in `K`. If the polynomial
map `Kⁿ → Kⁿ`, `x ↦ (p₀(x), …, pₙ₋₁(x))`, is one-to-one, then it is onto. -/
abbrev statement : Prop :=
  ∀ (K : Type) [Field K] [IsAlgClosed K] (n : ℕ) (p : Fin n → MvPolynomial (Fin n) K),
    Function.Injective (fun x : Fin n → K => fun i => MvPolynomial.eval x (p i)) →
      Function.Surjective (fun x : Fin n → K => fun i => MvPolynomial.eval x (p i))

end Tau.ax_grothendieck
