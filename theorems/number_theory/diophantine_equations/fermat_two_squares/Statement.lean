module

public import Mathlib

@[expose] public section

namespace Tau.fermat_two_squares

/-- Fermat's theorem on sums of two squares: a prime `p` is a sum of two squares `a² + b²` of
natural numbers if and only if `p` does not leave remainder 3 when divided by 4 (that is, `p = 2`
or `p ≡ 1 (mod 4)`). -/
abbrev statement : Prop :=
  ∀ p : ℕ, p.Prime → (p % 4 ≠ 3 ↔ ∃ a b : ℕ, a ^ 2 + b ^ 2 = p)

end Tau.fermat_two_squares
