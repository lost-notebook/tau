module

public import Mathlib

@[expose] public section

namespace Tau.infinitely_many_primes

/-- There are infinitely many prime numbers: the set of primes is infinite. -/
abbrev statement : Prop :=
  {p : ℕ | p.Prime}.Infinite

end Tau.infinitely_many_primes
