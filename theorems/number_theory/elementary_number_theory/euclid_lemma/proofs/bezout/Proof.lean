module

public import theorems.number_theory.elementary_number_theory.euclid_lemma.Statement
public import theorems.number_theory.elementary_number_theory.bezout_identity.proofs.euclidean_algorithm.Proof

public section

namespace Tau.euclid_lemma

/-- Proof with Bézout's identity: if `p` doesn't divide `a`, then `1 = p·x + a·y`,
so `b = p·(b·x) + (a·b)·y` is a sum of multiples of `p`. -/
theorem bezout : statement := by
  intro p a b hp hab
  -- Step 1: if p divides a, we are done.
  by_cases hpa : p ∣ a
  · exact Or.inl hpa
  right
  -- Step 2: p is prime and doesn't divide a, so gcd(p, a) = 1.
  have hcop : Nat.gcd p a = 1 := (Nat.Prime.coprime_iff_not_dvd hp).mpr hpa
  -- Step 3: by Bézout's identity, 1 = p · x + a · y for some integers x, y.
  obtain ⟨x, y, h⟩ := Tau.bezout_identity.euclidean_algorithm p a
  have h1 : (1 : ℤ) = p * x + a * y := by
    rw [← h, Int.gcd_natCast_natCast, hcop]
    rfl
  -- Step 4: multiply by b: b = p · (b · x) + (a · b) · y.
  have hb : (b : ℤ) = p * (b * x) + (a * b) * y := by linear_combination (b : ℤ) * h1
  -- Step 5: p divides both terms, so p divides b.
  have hab' : (p : ℤ) ∣ (a : ℤ) * b := by exact_mod_cast hab
  have : (p : ℤ) ∣ b := by
    rw [hb]
    exact dvd_add (dvd_mul_right _ _) (dvd_mul_of_dvd_left hab' _)
  exact_mod_cast this

end Tau.euclid_lemma
