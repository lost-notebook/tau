module

public import theorems.number_theory.elementary_number_theory.infinitely_many_primes.Statement
public import theorems.number_theory.elementary_number_theory.exists_prime_factor.proofs.strong_induction.Proof

public section

namespace Tau.infinitely_many_primes

/-- Euclid's proof: no number `n` can be bigger than every prime, because
`n! + 1` has a prime factor bigger than `n`. -/
theorem euclid : statement := by
  -- Step 1: it is enough to show no number n is an upper bound for all primes.
  apply Set.infinite_of_not_bddAbove
  rintro ⟨n, hn⟩
  -- Step 2: n! + 1 is at least 2, so it has a prime factor p.
  have hN : 2 ≤ n.factorial + 1 := by
    have := Nat.factorial_pos n
    omega
  obtain ⟨p, hp, hpN⟩ := Tau.exists_prime_factor.strong_induction (n.factorial + 1) hN
  -- Step 3: p is a prime, so p ≤ n, so p divides n! = 1 · 2 · ⋯ · n.
  have hpn : p ≤ n := hn hp
  have h1 : p ∣ n.factorial := Nat.dvd_factorial hp.pos hpn
  -- Step 4: p divides both n! + 1 and n!, so p divides 1. Impossible for a prime.
  have h2 : p ∣ 1 := (Nat.dvd_add_right h1).mp hpN
  exact hp.one_lt.ne' (Nat.dvd_one.mp h2)

end Tau.infinitely_many_primes
