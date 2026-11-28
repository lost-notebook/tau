module

public import Mathlib

@[expose] public section

namespace Tau.infinitely_many_primes_3_mod_4

/-- There are infinitely many primes of the form `4k + 3`: the set of primes `p` that leave
remainder 3 when divided by 4 is infinite. -/
abbrev statement : Prop :=
  {p : ℕ | p.Prime ∧ p % 4 = 3}.Infinite

end Tau.infinitely_many_primes_3_mod_4
