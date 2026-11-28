module

public import theorems.number_theory.elementary_number_theory.bezout_identity.Statement

public section

namespace Tau.bezout_identity

/-- Bézout's identity for natural numbers, following Euclid's algorithm:
`gcd(m, n) = gcd(n mod m, m)`, and a combination for the smaller pair gives one
for the larger pair. -/
private theorem nat_case (m n : ℕ) : ∃ x y : ℤ, (Nat.gcd m n : ℤ) = m * x + n * y := by
  induction m, n using Nat.gcd.induction with
  | H0 n =>
    -- Step 1: gcd(0, n) = n = 0 · 0 + n · 1.
    exact ⟨0, 1, by simp⟩
  | H1 m n hm ih =>
    -- Step 2: by induction, gcd(n mod m, m) = (n mod m) · x + m · y.
    obtain ⟨x, y, h⟩ := ih
    -- Step 3: substitute n mod m = n - m · (n / m) and regroup.
    refine ⟨y - (n / m : ℕ) * x, x, ?_⟩
    rw [Nat.gcd_rec, h]
    have hmod : ((n % m : ℕ) : ℤ) = n - m * (n / m : ℕ) := by
      have := Nat.mod_add_div n m
      zify at this
      push_cast
      linarith
    rw [hmod]
    ring

/-- Proof by Euclid's algorithm, then adjusting signs for negative numbers. -/
theorem euclidean_algorithm : statement := by
  intro a b
  -- Step 4: apply the natural-number case to |a| and |b|.
  obtain ⟨x, y, h⟩ := nat_case a.natAbs b.natAbs
  -- Step 5: |a| = a · sign(a), so flip the sign of x (and y) when a (or b) is negative.
  refine ⟨x * a.sign, y * b.sign, ?_⟩
  have ha : (a.natAbs : ℤ) = a * a.sign := (Int.mul_sign_self a).symm
  have hb : (b.natAbs : ℤ) = b * b.sign := (Int.mul_sign_self b).symm
  calc (Int.gcd a b : ℤ) = (Nat.gcd a.natAbs b.natAbs : ℤ) := rfl
    _ = a.natAbs * x + b.natAbs * y := h
    _ = a * (x * a.sign) + b * (y * b.sign) := by rw [ha, hb]; ring

end Tau.bezout_identity
