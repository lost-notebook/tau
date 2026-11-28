module

public import theorems.number_theory.elementary_number_theory.fermat_little_theorem.Statement
public import theorems.combinatorics.enumerative_combinatorics.binomial_theorem.proofs.induction.Proof
public import theorems.number_theory.elementary_number_theory.euclid_lemma.proofs.bezout.Proof

public section

namespace Tau.fermat_little_theorem

/-- A prime `p` divides the binomial coefficient `C(p, k)` when `0 < k < p`: `p` divides
`p! = C(p, k) · k! · (p − k)!`, but by Euclid's lemma it can't divide `k!` or `(p − k)!`,
whose factors are all smaller than `p`. -/
private lemma prime_dvd_choose {p k : ℕ} (hp : p.Prime) (hk0 : 0 < k) (hkp : k < p) :
    p ∣ p.choose k := by
  have hfact : p.choose k * (k.factorial * (p - k).factorial) = p.factorial := by
    rw [← mul_assoc]
    exact Nat.choose_mul_factorial_mul_factorial hkp.le
  have hp_fact : p ∣ p.factorial := Nat.dvd_factorial hp.pos le_rfl
  rw [← hfact] at hp_fact
  rcases Tau.euclid_lemma.bezout p _ _ hp hp_fact with h | h
  · exact h
  · exfalso
    -- p divides k! · (p − k)!, so by Euclid's lemma again it divides one of the two factors.
    rcases Tau.euclid_lemma.bezout p _ _ hp h with h1 | h2
    · have := hp.dvd_factorial.mp h1
      omega
    · have := hp.dvd_factorial.mp h2
      omega

/-- Step 2: `(a + 1)ᵖ ≡ aᵖ + 1 (mod p)`, because all the middle terms of the binomial
expansion are multiples of `p`. -/
private lemma pow_add_one {p : ℕ} (hp : p.Prime) (a : ℕ) :
    (a + 1) ^ p ≡ a ^ p + 1 [MOD p] := by
  -- The binomial theorem (stated over ℝ in the library), brought back to natural numbers.
  have hbin : (a + 1) ^ p = ∑ k ∈ Finset.range (p + 1), p.choose k * a ^ k * 1 ^ (p - k) := by
    have h := Tau.binomial_theorem.induction (a : ℝ) 1 p
    exact_mod_cast h
  -- Split off the last term (k = p, which is aᵖ) and the first term (k = 0, which is 1).
  obtain ⟨m, rfl⟩ : ∃ m, p = m + 1 := ⟨p - 1, by have := hp.two_le; omega⟩
  rw [hbin, Finset.sum_range_succ, Finset.sum_range_succ']
  -- The middle terms, for k + 1 = 1, …, p − 1, are each a multiple of p.
  set middle := ∑ k ∈ Finset.range m,
    (m + 1).choose (k + 1) * a ^ (k + 1) * 1 ^ (m + 1 - (k + 1)) with hmiddle
  have hdvd : m + 1 ∣ middle := by
    apply Finset.dvd_sum
    intro k hk
    rw [Finset.mem_range] at hk
    exact ((prime_dvd_choose hp (by omega) (by omega)).mul_right _).mul_right _
  have hzero : middle ≡ 0 [MOD m + 1] := Nat.modEq_zero_iff_dvd.mpr hdvd
  simp only [Nat.choose_self, Nat.choose_zero_right, one_pow, pow_zero, mul_one, one_mul]
  calc middle + 1 + a ^ (m + 1) ≡ 0 + 1 + a ^ (m + 1) [MOD m + 1] :=
        (hzero.add_right 1).add_right _
    _ = a ^ (m + 1) + 1 := by ring

/-- Proof by induction on `a`, using the binomial theorem: `(a + 1)ᵖ ≡ aᵖ + 1 ≡ a + 1`. -/
theorem binomial_induction : statement := by
  intro p a hp
  induction a with
  | zero =>
    -- Step 1: 0ᵖ = 0, because p ≠ 0.
    rw [zero_pow hp.ne_zero]
  | succ a ih =>
    -- Step 3: (a + 1)ᵖ ≡ aᵖ + 1 by Step 2, and aᵖ ≡ a by the induction hypothesis.
    exact (pow_add_one hp a).trans (ih.add_right 1)

end Tau.fermat_little_theorem
