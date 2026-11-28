module

public import Mathlib

@[expose] public section

namespace Tau.quadratic_reciprocity

/-- The law of quadratic reciprocity: for distinct odd primes `p` and `q`, the Legendre symbols
`(p / q)` and `(q / p)` satisfy `(p / q) · (q / p) = (−1) ^ ((p − 1)/2 · (q − 1)/2)`.
Here `legendreSym q p` is Mathlib's Legendre symbol `(p / q)`: `1` if `p` is a nonzero square
modulo `q`, `−1` if it is not a square modulo `q`, and `0` if `q` divides `p`. -/
abbrev statement : Prop :=
  ∀ (p q : ℕ) [Fact p.Prime] [Fact q.Prime], p ≠ 2 → q ≠ 2 → p ≠ q →
    legendreSym q p * legendreSym p q = (-1) ^ ((p - 1) / 2 * ((q - 1) / 2))

end Tau.quadratic_reciprocity
