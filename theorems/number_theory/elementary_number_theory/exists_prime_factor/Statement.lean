module

public import Mathlib

@[expose] public section

namespace Tau.exists_prime_factor

/-- Every natural number `n ≥ 2` has a prime factor: a prime `p` that divides `n`. -/
abbrev statement : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∃ p : ℕ, p.Prime ∧ p ∣ n

end Tau.exists_prime_factor
