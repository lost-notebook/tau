module

public import theorems.number_theory.elementary_number_theory.sqrt_two_irrational.Statement
public import theorems.number_theory.elementary_number_theory.euclid_lemma.proofs.bezout.Proof

public section

namespace Tau.sqrt_two_irrational

/-- If 2 divides `n²`, then 2 divides `n`. This is Euclid's lemma with `p = 2`. -/
private theorem two_dvd_of_two_dvd_sq {n : ℕ} (h : 2 ∣ n ^ 2) : 2 ∣ n := by
  rw [sq] at h
  rcases Tau.euclid_lemma.bezout 2 n n Nat.prime_two h with h | h <;> exact h

/-- The classic proof: a fraction in lowest terms equal to √2 would have an even
numerator and an even denominator. -/
theorem lowest_terms : statement := by
  -- Step 1: suppose √2 equals a rational number r.
  rintro ⟨r, hr⟩
  -- Step 2: write r = a / b in lowest terms. Lean stores every rational this way:
  -- a is the numerator (here its absolute value) and b the denominator, with gcd(a, b) = 1.
  obtain ⟨a, ha⟩ : ∃ a : ℕ, a = r.num.natAbs := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b : ℕ, b = r.den := ⟨_, rfl⟩
  have hcop : Nat.gcd a b = 1 := by rw [ha, hb]; exact r.reduced
  -- Step 3: squaring r = √2 gives r² = 2, so a² = 2 · b².
  have hsq : (r : ℝ) ^ 2 = 2 := by rw [hr]; exact Real.sq_sqrt (by norm_num)
  have hq : r ^ 2 = 2 := by exact_mod_cast hsq
  have key : a ^ 2 = 2 * b ^ 2 := by
    have h1 : ((r.num : ℚ) / r.den) ^ 2 = 2 := by rw [Rat.num_div_den]; exact hq
    have hden : (r.den : ℚ) ≠ 0 := by exact_mod_cast r.den_nz
    rw [div_pow, div_eq_iff (pow_ne_zero 2 hden)] at h1
    have h2 : r.num ^ 2 = 2 * (r.den : ℤ) ^ 2 := by exact_mod_cast h1
    have h3 := congrArg Int.natAbs h2
    rw [ha, hb]
    simpa [Int.natAbs_pow, Int.natAbs_mul] using h3
  -- Step 4: a² is even, so a is even: a = 2k.
  obtain ⟨k, hk⟩ : 2 ∣ a := two_dvd_of_two_dvd_sq ⟨b ^ 2, key⟩
  -- Step 5: then 4k² = 2b², so b² = 2k², so b is even too.
  have hb2 : b ^ 2 = 2 * k ^ 2 := by
    have : 2 * b ^ 2 = 2 * (2 * k ^ 2) := by rw [← key, hk]; ring
    exact Nat.eq_of_mul_eq_mul_left (by norm_num) this
  have hb_even : 2 ∣ b := two_dvd_of_two_dvd_sq ⟨k ^ 2, hb2⟩
  -- Step 6: 2 divides both a and b, contradicting lowest terms.
  have : 2 ∣ Nat.gcd a b := Nat.dvd_gcd ⟨k, hk⟩ hb_even
  rw [hcop] at this
  norm_num at this

end Tau.sqrt_two_irrational
