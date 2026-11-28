module

public import theorems.number_theory.elementary_number_theory.infinitely_many_primes_3_mod_4.Statement
public import theorems.number_theory.elementary_number_theory.exists_prime_factor.proofs.strong_induction.Proof

public section

namespace Tau.infinitely_many_primes_3_mod_4

/-- Step 2: every number of the form `4k + 3` has a prime factor of the form `4k + 3`.
Otherwise all its prime factors would be of the form `4k + 1`, and so would their product. -/
private lemma exists_prime_factor_mod_four_eq_three :
    ∀ n : ℕ, n % 4 = 3 → ∃ p : ℕ, p.Prime ∧ p % 4 = 3 ∧ p ∣ n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn
    -- `n ≥ 2`, so it has a prime factor `p`.
    obtain ⟨p, hp, hpn⟩ := Tau.exists_prime_factor.strong_induction n (by omega)
    -- `n` is odd, so `p ≠ 2`, and `p` leaves remainder 1 or 3 when divided by 4.
    have hp2 : p ≠ 2 := by
      rintro rfl
      omega
    have hpodd : p % 2 = 1 := hp.eq_two_or_odd.resolve_left hp2
    rcases (by omega : p % 4 = 1 ∨ p % 4 = 3) with h1 | h3
    · -- Case `p = 4k + 1`: write `n = p · m`; then `m` is again of the form `4k + 3`,
      -- and smaller than `n`, so it has a prime factor of the form `4k + 3`.
      obtain ⟨m, rfl⟩ := hpn
      have hm : m % 4 = 3 := by
        rw [Nat.mul_mod, h1, one_mul, Nat.mod_mod] at hn
        exact hn
      have hlt : m < p * m := by
        have := hp.two_le
        have : 0 < m := by omega
        nlinarith
      obtain ⟨q, hq, hq3, hqm⟩ := ih m hlt hm
      exact ⟨q, hq, hq3, hqm.mul_left p⟩
    · -- Case `p = 4k + 3`: done.
      exact ⟨p, hp, h3, hpn⟩

/-- Proof in Euclid's style with `4 · N! − 1`: a prime factor of the form `4k + 3` of this
number is larger than `N`. -/
theorem factorial : statement := by
  -- Step 1: it is enough to show that no number `N` is an upper bound for these primes.
  apply Set.infinite_of_not_bddAbove
  rintro ⟨N, hN⟩
  -- Step 2: `M = 4 · N! − 1` leaves remainder 3 when divided by 4, so it has a prime factor
  -- `q` with `q % 4 = 3`.
  have hfact := Nat.factorial_pos N
  have hM : (4 * N.factorial - 1) % 4 = 3 := by omega
  obtain ⟨q, hq, hq3, hqM⟩ := exists_prime_factor_mod_four_eq_three _ hM
  -- Step 3: `q ≤ N`, so `q` divides `N!` and hence `4 · N!`.
  have hqN : q ≤ N := hN ⟨hq, hq3⟩
  have h4 : q ∣ 4 * N.factorial := (Nat.dvd_factorial hq.pos hqN).mul_left 4
  -- Step 4: `q` divides `4 · N!` and `4 · N! − 1`, so it divides their difference 1.
  have h1 : q ∣ 4 * N.factorial - (4 * N.factorial - 1) := Nat.dvd_sub h4 hqM
  rw [show 4 * N.factorial - (4 * N.factorial - 1) = 1 by omega] at h1
  exact hq.one_lt.ne' (Nat.dvd_one.mp h1)

end Tau.infinitely_many_primes_3_mod_4
