module

public import Mathlib

@[expose] public section

namespace Tau.twin_prime_conjecture

/-- The twin prime conjecture: there are infinitely many primes `p` such that `p + 2` is also
prime. Written as: the set of such `p` is infinite. -/
abbrev statement : Prop :=
  {p : ℕ | p.Prime ∧ (p + 2).Prime}.Infinite

end Tau.twin_prime_conjecture
