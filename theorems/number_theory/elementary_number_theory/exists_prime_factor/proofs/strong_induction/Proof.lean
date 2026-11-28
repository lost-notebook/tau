module

public import theorems.number_theory.elementary_number_theory.exists_prime_factor.Statement

public section

namespace Tau.exists_prime_factor

/-- Proof by strong induction: if `n` isn't prime, it has a smaller factor,
which has a prime factor by induction. -/
theorem strong_induction : statement := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn
    by_cases hp : n.Prime
    · -- Case 1: n is prime, so n is its own prime factor.
      exact ⟨n, hp, dvd_refl n⟩
    · -- Case 2: n is not prime, so it has a factor m with 2 ≤ m < n.
      obtain ⟨m, hmn, hm2, hmlt⟩ := Nat.exists_dvd_of_not_prime2 hn hp
      -- Step 3: m is smaller than n, so by induction m has a prime factor p.
      obtain ⟨p, hpp, hpm⟩ := ih m hmlt hm2
      -- Step 4: p divides m and m divides n, so p divides n.
      exact ⟨p, hpp, dvd_trans hpm hmn⟩

end Tau.exists_prime_factor
