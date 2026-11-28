module

public import theorems.number_theory.elementary_number_theory.chinese_remainder_theorem.Statement
public import theorems.number_theory.elementary_number_theory.bezout_identity.proofs.euclidean_algorithm.Proof

public section

namespace Tau.chinese_remainder_theorem

/-- Proof with Bézout's identity: from `m u + n v = 1`, the number `x = a n v + b m u` solves
both congruences, and a number divisible by both `m` and `n` is divisible by `m n`. -/
theorem bezout : statement := by
  intro m n hmn a b
  -- Step 1: Bézout's identity gives integers `u`, `v` with `1 = m u + n v`.
  obtain ⟨u, v, huv⟩ := Tau.bezout_identity.euclidean_algorithm (m : ℤ) (n : ℤ)
  have h1 : (1 : ℤ) = m * u + n * v := by
    rw [← huv, Int.gcd_natCast_natCast, Nat.Coprime.gcd_eq_one hmn, Nat.cast_one]
  constructor
  · -- Step 2: `x = a n v + b m u` works: `n v ≡ 1 (mod m)` and `m u ≡ 1 (mod n)`.
    refine ⟨a * n * v + b * m * u, ?_, ?_⟩
    · -- `a − x = m · u (a − b)`
      rw [Int.modEq_iff_dvd]
      exact ⟨u * (a - b), by linear_combination a * h1⟩
    · -- `b − x = n · v (b − a)`
      rw [Int.modEq_iff_dvd]
      exact ⟨v * (b - a), by linear_combination b * h1⟩
  · -- Step 3: two solutions differ by a multiple of `m` and of `n`, hence of `m n`.
    intro x y hxa hxb hya hyb
    obtain ⟨s, hs⟩ : (m : ℤ) ∣ y - x := Int.modEq_iff_dvd.mp (hxa.trans hya.symm)
    obtain ⟨t, ht⟩ : (n : ℤ) ∣ y - x := Int.modEq_iff_dvd.mp (hxb.trans hyb.symm)
    rw [Int.modEq_iff_dvd]
    -- `y − x = (y − x)(m u + n v) = (n t) m u + (m s) n v = m n (t u + s v)`
    exact ⟨t * u + s * v, by linear_combination (y - x) * h1 + (m * u) * ht + (n * v) * hs⟩

end Tau.chinese_remainder_theorem
