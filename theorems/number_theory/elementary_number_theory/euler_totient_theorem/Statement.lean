module

public import Mathlib

@[expose] public section

namespace Tau.euler_totient_theorem

/-- Euler's theorem: if the natural numbers `a` and `n` have no common factor, then
`a ^ φ(n) ≡ 1 (mod n)`, where `φ(n)` (Euler's totient) counts the numbers in `0, 1, …, n - 1`
that have no common factor with `n`. -/
abbrev statement : Prop :=
  ∀ n a : ℕ, Nat.Coprime a n → a ^ Nat.totient n ≡ 1 [MOD n]

end Tau.euler_totient_theorem
