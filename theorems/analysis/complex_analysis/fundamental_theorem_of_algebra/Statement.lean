module

public import Mathlib

@[expose] public section

namespace Tau.fundamental_theorem_of_algebra

/-- The fundamental theorem of algebra: every polynomial `p` with complex coefficients and
degree at least 1 has a complex root, a complex number `z` with `p(z) = 0`. -/
abbrev statement : Prop :=
  ∀ p : Polynomial ℂ, 0 < p.degree → ∃ z : ℂ, p.IsRoot z

end Tau.fundamental_theorem_of_algebra
