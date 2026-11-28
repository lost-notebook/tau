module

public import Mathlib

@[expose] public section

namespace Tau.fundamental_theorem_of_arithmetic

/-- Fundamental theorem of arithmetic: every natural number `n ≥ 1` is a product of
primes in exactly one way, up to the order of the factors. Formally: there is exactly one
multiset (a list where order doesn't matter) of primes whose product is `n`.
For `n = 1` it is the empty multiset, whose product is 1. -/
abbrev statement : Prop :=
  ∀ n : ℕ, n ≠ 0 →
    ∃! f : Multiset ℕ, (∀ p ∈ f, p.Prime) ∧ f.prod = n

end Tau.fundamental_theorem_of_arithmetic
