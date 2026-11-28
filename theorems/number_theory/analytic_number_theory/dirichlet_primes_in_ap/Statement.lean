module

public import Mathlib

@[expose] public section

namespace Tau.dirichlet_primes_in_ap

/-- Dirichlet's theorem on primes in arithmetic progressions: if `d ≥ 1` and `a` have no common
factor (`gcd(a, d) = 1`), then there are infinitely many primes `p` with `p ≡ a (mod d)`, that is,
infinitely many primes in the progression `a, a + d, a + 2d, …`. -/
abbrev statement : Prop :=
  ∀ a d : ℕ, 1 ≤ d → Nat.Coprime a d → {p : ℕ | p.Prime ∧ p % d = a % d}.Infinite

end Tau.dirichlet_primes_in_ap
