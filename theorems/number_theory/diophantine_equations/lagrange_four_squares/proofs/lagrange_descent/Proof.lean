module

public import theorems.number_theory.diophantine_equations.lagrange_four_squares.Statement

public section

namespace Tau.lagrange_four_squares

/-- Step 1: Euler's four-square identity, written so that `(x, y, z, w) = (a, b, c, d)` gives
`(a² + b² + c² + d², 0, 0, 0)`. -/
private lemma euler_identity {R : Type*} [CommRing R] (a b c d x y z w : R) :
    (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2) * (x ^ 2 + y ^ 2 + z ^ 2 + w ^ 2) =
      (a * x + b * y + c * z + d * w) ^ 2 + (a * y - b * x + c * w - d * z) ^ 2 +
        (a * z - b * w - c * x + d * y) ^ 2 + (a * w + b * z - c * y - d * x) ^ 2 := by
  ring

/-- A square has the same parity as the number. -/
private lemma sq_emod_two (a : ℤ) : a ^ 2 % 2 = a % 2 := by
  rcases Int.even_or_odd' a with ⟨k, rfl | rfl⟩
  · ring_nf; omega
  · ring_nf; omega

/-- If `a ≡ b` and `c ≡ d (mod 2)`, then half of `a² + b² + c² + d²` is a sum of four squares. -/
private lemma half_of_pairs {a b c d k : ℤ} (h : a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = 2 * k)
    (hab : 2 ∣ a - b) (hcd : 2 ∣ c - d) :
    ∃ e f g h : ℤ, e ^ 2 + f ^ 2 + g ^ 2 + h ^ 2 = k := by
  obtain ⟨r, hr⟩ := hab
  obtain ⟨s, hs⟩ := hcd
  refine ⟨r, r + b, s, s + d, ?_⟩
  have ha : a = 2 * r + b := by linarith
  have hc : c = 2 * s + d := by linarith
  subst ha hc
  linarith

/-- Step 4 (even case): if `2k` is a sum of four squares, so is `k`. -/
private lemma half {a b c d k : ℤ} (h : a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = 2 * k) :
    ∃ e f g h : ℤ, e ^ 2 + f ^ 2 + g ^ 2 + h ^ 2 = k := by
  have h2 := sq_emod_two a; have h3 := sq_emod_two b
  have h4 := sq_emod_two c; have h5 := sq_emod_two d
  by_cases hab : 2 ∣ a - b
  · exact half_of_pairs h hab (by omega)
  by_cases hac : 2 ∣ a - c
  · exact half_of_pairs (a := a) (b := c) (c := b) (d := d) (by linarith) hac (by omega)
  · exact half_of_pairs (a := a) (b := d) (c := b) (d := c) (by linarith) (by omega) (by omega)

/-- Step 5 (odd case): if `1 < m < p`, `m` is odd and `m p` is a sum of four squares, then so is
`r p` for some `0 < r < m`. -/
private lemma descent_odd {p m : ℕ} (hp : p.Prime) (hm1 : 1 < m) (hmp : m < p) (hodd : ¬ 2 ∣ m)
    {x₁ x₂ x₃ x₄ : ℤ} (hx : x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2 + x₄ ^ 2 = m * p) :
    ∃ r : ℕ, 0 < r ∧ r < m ∧
      ∃ a b c d : ℤ, a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = r * p := by
  have : NeZero m := ⟨by omega⟩
  have hm0 : (0 : ℤ) < m := by exact_mod_cast (show 0 < m by omega)
  -- Choose `yᵢ ≡ xᵢ (mod m)` with `|yᵢ| < m / 2`.
  have hy : ∀ x : ℤ, ∃ y : ℤ, ((y : ZMod m) = x) ∧ 4 * y ^ 2 < (m : ℤ) ^ 2 := by
    intro x
    refine ⟨(x : ZMod m).valMinAbs, ZMod.coe_valMinAbs _, ?_⟩
    have h1 := ZMod.natAbs_valMinAbs_le (x : ZMod m)
    have h2 : 2 * (m / 2) < m := Nat.mul_div_lt_iff_not_dvd.mpr hodd
    have h3 : 2 * (x : ZMod m).valMinAbs.natAbs < m := by omega
    have h4 : (2 * |(x : ZMod m).valMinAbs|) < m := by
      rw [Int.abs_eq_natAbs]; exact_mod_cast h3
    nlinarith [abs_nonneg (x : ZMod m).valMinAbs, sq_abs (x : ZMod m).valMinAbs]
  obtain ⟨y₁, hy₁, hb₁⟩ := hy x₁
  obtain ⟨y₂, hy₂, hb₂⟩ := hy x₂
  obtain ⟨y₃, hy₃, hb₃⟩ := hy x₃
  obtain ⟨y₄, hy₄, hb₄⟩ := hy x₄
  -- `m` divides `x₁² + ⋯ + x₄² = m p`, hence also `y₁² + ⋯ + y₄²`.
  have hxm : ((x₁ ^ 2 + x₂ ^ 2 + x₃ ^ 2 + x₄ ^ 2 : ℤ) : ZMod m) = 0 := by
    rw [hx]; push_cast; rw [ZMod.natCast_self, zero_mul]
  obtain ⟨r, hr⟩ : (m : ℤ) ∣ y₁ ^ 2 + y₂ ^ 2 + y₃ ^ 2 + y₄ ^ 2 := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
    push_cast at hxm ⊢
    rw [hy₁, hy₂, hy₃, hy₄]; exact hxm
  -- `0 ≤ r < m`.
  have hr0 : 0 ≤ r := by
    by_contra hneg
    have : (m : ℤ) * r < 0 := mul_neg_of_pos_of_neg hm0 (by omega)
    nlinarith [sq_nonneg y₁, sq_nonneg y₂, sq_nonneg y₃, sq_nonneg y₄]
  have hrm : r < m := by nlinarith
  -- `r ≠ 0`: otherwise every `xᵢ ≡ 0 (mod m)`, so `m²` divides `m p` and `m` divides `p`.
  have hrpos : 0 < r := by
    rcases hr0.lt_or_eq with h | h
    · exact h
    exfalso
    rw [← h, mul_zero] at hr
    have hz : y₁ = 0 ∧ y₂ = 0 ∧ y₃ = 0 ∧ y₄ = 0 := by
      refine ⟨?_, ?_, ?_, ?_⟩ <;> nlinarith [sq_nonneg y₁, sq_nonneg y₂, sq_nonneg y₃, sq_nonneg y₄]
    obtain ⟨rfl, rfl, rfl, rfl⟩ := hz
    have hd : ∀ x : ℤ, ((0 : ℤ) : ZMod m) = x → (m : ℤ) ∣ x := fun x h => by
      rw [← ZMod.intCast_zmod_eq_zero_iff_dvd, ← h]; simp
    obtain ⟨e₁, rfl⟩ := hd x₁ hy₁
    obtain ⟨e₂, rfl⟩ := hd x₂ hy₂
    obtain ⟨e₃, rfl⟩ := hd x₃ hy₃
    obtain ⟨e₄, rfl⟩ := hd x₄ hy₄
    have hmp' : (m : ℤ) * (e₁ ^ 2 + e₂ ^ 2 + e₃ ^ 2 + e₄ ^ 2) = p := by
      have := hx
      have hm' : (m : ℤ) ≠ 0 := hm0.ne'
      apply mul_left_cancel₀ hm'
      linear_combination this
    have hdvd : m ∣ p := by
      have : (m : ℤ) ∣ p := ⟨_, hmp'.symm⟩
      exact_mod_cast this
    rcases (Nat.dvd_prime hp).mp hdvd with h1 | h1 <;> omega
  -- Step 5: Euler's identity; every term is divisible by `m`.
  have heul := euler_identity x₁ x₂ x₃ x₄ y₁ y₂ y₃ y₄
  have hdiv : ∀ z : ℤ, (z : ZMod m) = 0 → ∃ w, z = m * w := fun z h =>
    (ZMod.intCast_zmod_eq_zero_iff_dvd z m).mp h
  obtain ⟨w₁, hw₁⟩ := hdiv (x₁ * y₁ + x₂ * y₂ + x₃ * y₃ + x₄ * y₄)
    (by push_cast at hxm ⊢; rw [hy₁, hy₂, hy₃, hy₄]; linear_combination hxm)
  obtain ⟨w₂, hw₂⟩ := hdiv (x₁ * y₂ - x₂ * y₁ + x₃ * y₄ - x₄ * y₃)
    (by push_cast; rw [hy₁, hy₂, hy₃, hy₄]; ring)
  obtain ⟨w₃, hw₃⟩ := hdiv (x₁ * y₃ - x₂ * y₄ - x₃ * y₁ + x₄ * y₂)
    (by push_cast; rw [hy₁, hy₂, hy₃, hy₄]; ring)
  obtain ⟨w₄, hw₄⟩ := hdiv (x₁ * y₄ + x₂ * y₃ - x₃ * y₂ - x₄ * y₁)
    (by push_cast; rw [hy₁, hy₂, hy₃, hy₄]; ring)
  refine ⟨r.toNat, by omega, by omega, w₁, w₂, w₃, w₄, ?_⟩
  rw [hx, hr, hw₁, hw₂, hw₃, hw₄] at heul
  have hm2 : ((m : ℤ) ^ 2) ≠ 0 := pow_ne_zero 2 hm0.ne'
  apply mul_left_cancel₀ hm2
  rw [Int.toNat_of_nonneg hr0]
  linear_combination -heul

/-- Steps 3–5: every prime is a sum of four squares. -/
private lemma prime_sum_four_squares {p : ℕ} (hp : p.Prime) :
    ∃ a b c d : ℤ, a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = p := by
  rcases hp.eq_two_or_odd' with rfl | hodd
  · exact ⟨1, 1, 0, 0, by norm_num⟩
  have : Fact p.Prime := ⟨hp⟩
  -- Step 3: some multiple `k p` with `0 < k < p` is a sum of four squares.
  obtain ⟨a, b, k, hk0, hkp, hk⟩ := Int.exists_sq_add_sq_add_one_eq_mul p
  have hex : ∃ m : ℕ, 0 < m ∧ m < p ∧
      ∃ a b c d : ℤ, a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = m * p :=
    ⟨k, hk0, hkp, a, b, 1, 0, by
      have hkz := congrArg (Nat.cast : ℕ → ℤ) hk
      push_cast at hkz
      linear_combination hkz⟩
  -- Step 4: take the smallest such `m`; it is 1.
  classical
  have hspec := Nat.find_spec hex
  have hmin : ∀ r : ℕ, 0 < r → r < Nat.find hex →
      ¬ ∃ a b c d : ℤ, a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = r * p :=
    fun r hr hrm h => Nat.find_min hex hrm ⟨hr, by omega, h⟩
  generalize Nat.find hex = m at hspec hmin
  obtain ⟨hm0, hmp, x₁, x₂, x₃, x₄, hx⟩ := hspec
  rcases Nat.lt_or_ge 1 m with hm1 | hm1
  · exfalso
    by_cases h2 : 2 ∣ m
    · -- Even `m`: halve.
      obtain ⟨m', hm'⟩ := h2
      obtain ⟨e, f, g, h, hefgh⟩ := half (k := m' * p) (by rw [hx, hm']; push_cast; ring)
      exact hmin m' (by omega) (by omega) ⟨e, f, g, h, by rw [hefgh]⟩
    · -- Odd `m > 1`: descend.
      obtain ⟨r, hr0, hrm, hr⟩ := descent_odd hp hm1 hmp h2 hx
      exact hmin r hr0 hrm hr
  · have : m = 1 := by omega
    rw [this, Nat.cast_one, one_mul] at hx
    exact ⟨x₁, x₂, x₃, x₄, hx⟩

/-- Lagrange's descent: products of sums of four squares are sums of four squares (Euler's
identity), every prime is one (descent on the multiple `m p`), and every number is a product
of primes. -/
theorem lagrange_descent : statement := by
  -- Step 6: work with integers, then take absolute values.
  suffices h : ∀ n : ℕ, ∃ a b c d : ℤ, a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = n by
    intro n
    obtain ⟨a, b, c, d, h⟩ := h n
    refine ⟨a.natAbs, b.natAbs, c.natAbs, d.natAbs, ?_⟩
    zify
    simp only [sq_abs]
    exact h
  intro n
  induction n using Nat.recOnMul with
  | zero => exact ⟨0, 0, 0, 0, by norm_num⟩
  | one => exact ⟨1, 0, 0, 0, by norm_num⟩
  | prime p hp => exact prime_sum_four_squares hp
  | mul m n hm hn =>
    -- Step 2: Euler's identity.
    obtain ⟨a, b, c, d, hm⟩ := hm
    obtain ⟨x, y, z, w, hn⟩ := hn
    refine ⟨_, _, _, _, (euler_identity a b c d x y z w).symm.trans ?_⟩
    rw [hm, hn]; push_cast; ring

end Tau.lagrange_four_squares
