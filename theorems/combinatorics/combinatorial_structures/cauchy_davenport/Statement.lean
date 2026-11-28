module

public import Mathlib

@[expose] public section

open scoped Pointwise

namespace Tau.cauchy_davenport

/-- The Cauchy–Davenport theorem: let `p` be a prime and `A`, `B` nonempty sets of integers
modulo `p`. Then the sumset `A + B = {a + b | a ∈ A, b ∈ B}` has at least
`min(p, |A| + |B| − 1)` elements. -/
abbrev statement : Prop :=
  ∀ p : ℕ, p.Prime → ∀ A B : Finset (ZMod p), A.Nonempty → B.Nonempty →
    min p (A.card + B.card - 1) ≤ (A + B).card

end Tau.cauchy_davenport
