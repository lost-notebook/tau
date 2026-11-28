module

public import Mathlib

@[expose] public section

namespace Tau.goldbach_conjecture

/-- Goldbach's conjecture: every even natural number greater than 2 is the sum of two prime
numbers. The two primes may be equal, as in `4 = 2 + 2`. -/
abbrev statement : Prop :=
  ∀ n : ℕ, 2 < n → Even n → ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = n

end Tau.goldbach_conjecture
