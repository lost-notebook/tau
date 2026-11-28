module

public import theorems.number_theory.diophantine_equations.fermat_last_theorem_four.Statement

public section

namespace Tau.fermat_last_theorem_four

/-- Steps 5–9 (the descent step). From a solution of `x⁴ + y⁴ = z²` with `x` and `y` coprime,
`y ≠ 0`, `x` odd and `z > 0`, build another solution `j⁴ + k⁴ = i²` with `j, k ≠ 0` and
`|i| < z`. -/
private lemma descent_step {x y z : ℤ} (hy : y ≠ 0) (hxy : Int.gcd x y = 1)
    (hodd : x % 2 = 1) (hz : 0 < z) (h : x ^ 4 + y ^ 4 = z ^ 2) :
    ∃ i j k : ℤ, j ≠ 0 ∧ k ≠ 0 ∧ j ^ 4 + k ^ 4 = i ^ 2 ∧ i.natAbs < z.natAbs := by
  -- Step 5: `(x², y², z)` is a primitive Pythagorean triple.
  have ht : PythagoreanTriple (x ^ 2) (y ^ 2) z := by
    unfold PythagoreanTriple; linear_combination h
  have hxy2 : Int.gcd (x ^ 2) (y ^ 2) = 1 :=
    Int.isCoprime_iff_gcd_eq_one.mp (Int.isCoprime_iff_gcd_eq_one.mpr hxy).pow
  have hodd2 : x ^ 2 % 2 = 1 := by rw [sq, Int.mul_emod, hodd]; decide
  obtain ⟨m, n, hx2, hy2, hzmn, hmn, -, hm0⟩ := ht.coprime_classification' hxy2 hodd2 hz
  have hn : n ≠ 0 := by rintro rfl; exact pow_ne_zero 2 hy (by simpa using hy2)
  have hm : 0 < m := by
    rcases hm0.lt_or_eq with hm | rfl
    · exact hm
    · exact absurd (by simpa using hy2) (pow_ne_zero 2 hy)
  -- Step 6: `(x, n, m)` is again a primitive Pythagorean triple.
  have ht' : PythagoreanTriple x n m := by
    unfold PythagoreanTriple; linear_combination hx2
  have hxn : Int.gcd x n = 1 := by
    apply Int.isCoprime_iff_gcd_eq_one.mp
    apply @IsCoprime.of_mul_left_left _ _ _ x
    rw [← sq, hx2, (by ring : m ^ 2 - n ^ 2 = m ^ 2 + -n * n)]
    exact (Int.isCoprime_iff_gcd_eq_one.mpr hmn).pow_left.add_mul_right_left (-n)
  obtain ⟨r, s, -, hnrs, hmrs, hrs, -, -⟩ := ht'.coprime_classification' hxn hodd hm
  -- Step 7: `y` is even, `y = 2w`, and `w² = m · (r s)`.
  have h2y : (2 : ℤ) ∣ y := by
    apply Int.Prime.dvd_pow' (k := 2) Nat.prime_two
    rw [hy2, mul_assoc]; exact dvd_mul_right 2 (m * n)
  obtain ⟨w, rfl⟩ := h2y
  have hw : w ^ 2 = m * (r * s) := by
    have : (4 : ℤ) * w ^ 2 = 4 * (m * (r * s)) := by linear_combination hy2 + 2 * m * hnrs
    linarith
  -- Step 8: `m` and `r s` are coprime, so both are squares (up to sign); same for `r` and `s`.
  have hmrs' : Int.gcd m (r * s) = 1 := by
    apply Int.isCoprime_iff_gcd_eq_one.mp
    have hrs' : IsCoprime r s := Int.isCoprime_iff_gcd_eq_one.mpr hrs
    rw [hmrs]
    refine IsCoprime.mul_right ?_ ?_
    · rw [sq, sq]; exact (hrs'.symm.mul_left hrs'.symm).mul_add_left_left r
    · rw [sq, sq, add_comm]; exact (hrs'.mul_left hrs').mul_add_left_left s
  obtain ⟨i, hi | hi⟩ := Int.sq_of_gcd_eq_one hmrs' hw.symm
  swap
  · nlinarith [sq_nonneg i]
  have hrs0 : 0 ≤ r * s := by
    by_contra hneg
    nlinarith [sq_nonneg w, not_le.mp hneg]
  rw [Int.gcd_comm] at hmrs'
  obtain ⟨d, hd | hd⟩ := Int.sq_of_gcd_eq_one hmrs' (by rw [hw]; ring)
  swap
  · -- `r s = -d²` with `r s ≥ 0` forces `r s = 0`, so `n = 0`.
    exfalso; apply hn
    have : r * s = 0 := by nlinarith [sq_nonneg d]
    rw [hnrs, mul_assoc, this, mul_zero]
  obtain ⟨j, hj⟩ := Int.sq_of_gcd_eq_one hrs hd
  rw [Int.gcd_comm] at hrs
  obtain ⟨k, hk⟩ := Int.sq_of_gcd_eq_one hrs (by rw [mul_comm]; exact hd)
  have hr0 : r ≠ 0 := by rintro rfl; exact hn (by simp [hnrs])
  have hs0 : s ≠ 0 := by rintro rfl; exact hn (by simp [hnrs])
  have hj0 : j ≠ 0 := by rintro rfl; rcases hj with hj | hj <;> simp [hj] at hr0
  have hk0 : k ≠ 0 := by rintro rfl; rcases hk with hk | hk <;> simp [hk] at hs0
  have hr2 : r ^ 2 = j ^ 4 := by rcases hj with hj | hj <;> rw [hj] <;> ring
  have hs2 : s ^ 2 = k ^ 4 := by rcases hk with hk | hk <;> rw [hk] <;> ring
  -- Step 9: the new solution `j⁴ + k⁴ = i²`, and it is smaller: `|i| ≤ i² = m < m² + n² = z`.
  refine ⟨i, j, k, hj0, hk0, by rw [← hr2, ← hs2, ← hmrs, hi], ?_⟩
  have h1 : (i.natAbs : ℤ) ≤ i ^ 2 := Int.natAbs_le_self_sq i
  have h2 : m < z := by
    rw [hzmn]; nlinarith [sq_nonneg n, pow_pos (abs_pos.mpr hn) 2, sq_abs n]
  have : (i.natAbs : ℤ) < z.natAbs := by
    rw [Int.natAbs_of_nonneg hz.le]; linarith
  exact_mod_cast this

/-- Steps 2–4: `x⁴ + y⁴ = z²` has no solution in nonzero integers `x`, `y`. The proof is by
strong induction on `|z|` (infinite descent): every solution gives one with a smaller `|z|`. -/
private lemma no_solution (N : ℕ) :
    ∀ x y z : ℤ, z.natAbs = N → x ≠ 0 → y ≠ 0 → x ^ 4 + y ^ 4 ≠ z ^ 2 := by
  induction N using Nat.strong_induction_on with
  | _ N ih =>
  intro x y z hN hx hy h
  -- Step 2: `z ≠ 0`.
  have hz : z ≠ 0 := by
    rintro rfl
    nlinarith [pow_pos (sq_pos_of_ne_zero hx) 2, pow_pos (sq_pos_of_ne_zero hy) 2]
  by_cases hxy : Int.gcd x y = 1
  · -- Step 4: we may take `x` odd (swap if needed) and `z > 0` (change its sign if needed).
    have key : ∀ x y : ℤ, x ≠ 0 → y ≠ 0 → Int.gcd x y = 1 → x % 2 = 1 →
        x ^ 4 + y ^ 4 = z ^ 2 → False := by
      intro x y hx hy hxy hodd h
      rcases hz.lt_or_gt with hneg | hpos
      · obtain ⟨i, j, k, hj, hk, hijk, hlt⟩ :=
          descent_step hy hxy hodd (neg_pos.mpr hneg) (by rw [h]; ring)
        exact ih _ (by rw [← hN]; simpa using hlt) j k i rfl hj hk hijk
      · obtain ⟨i, j, k, hj, hk, hijk, hlt⟩ := descent_step hy hxy hodd hpos h
        exact ih _ (hN ▸ hlt) j k i rfl hj hk hijk
    rcases Int.emod_two_eq_zero_or_one x with hx2 | hx2
    · rcases Int.emod_two_eq_zero_or_one y with hy2 | hy2
      · -- Both even contradicts `gcd x y = 1`.
        have : (2 : ℤ) ∣ (Int.gcd x y : ℤ) :=
          Int.dvd_coe_gcd (Int.dvd_of_emod_eq_zero hx2) (Int.dvd_of_emod_eq_zero hy2)
        rw [hxy] at this; norm_num at this
      · exact key y x hy hx (by rw [Int.gcd_comm]; exact hxy) hy2 (by rw [← h]; ring)
    · exact key x y hx hy hxy hx2 h
  · -- Step 3: a common prime factor `p` of `x` and `y` gives the smaller solution
    -- `(x/p)⁴ + (y/p)⁴ = (z/p²)²`.
    obtain ⟨p, hp, hpx, hpy⟩ := Nat.Prime.not_coprime_iff_dvd.mp hxy
    obtain ⟨x', rfl⟩ := Int.natCast_dvd.mpr hpx
    obtain ⟨y', rfl⟩ := Int.natCast_dvd.mpr hpy
    have hp0 : (p : ℤ) ≠ 0 := by exact_mod_cast hp.ne_zero
    have hpz : (p : ℤ) ^ 2 ∣ z := by
      rw [← Int.pow_dvd_pow_iff two_ne_zero, ← h]
      exact ⟨x' ^ 4 + y' ^ 4, by ring⟩
    obtain ⟨z', rfl⟩ := hpz
    have h' : x' ^ 4 + y' ^ 4 = z' ^ 2 := by
      have : (p : ℤ) ^ 4 * (x' ^ 4 + y' ^ 4) = (p : ℤ) ^ 4 * z' ^ 2 := by linear_combination h
      exact mul_left_cancel₀ (pow_ne_zero 4 hp0) this
    have hz' : z' ≠ 0 := by rintro rfl; simp at hz
    have hlt : z'.natAbs < N := by
      rw [← hN, Int.natAbs_mul, Int.natAbs_pow, Int.natAbs_natCast]
      have : 1 < p ^ 2 := Nat.one_lt_pow two_ne_zero hp.one_lt
      have : 0 < z'.natAbs := Int.natAbs_pos.mpr hz'
      nlinarith
    exact ih _ hlt x' y' z' rfl (right_ne_zero_of_mul hx) (right_ne_zero_of_mul hy) h'

/-- Fermat's proof by infinite descent. -/
theorem infinite_descent : statement := by
  intro a b c ha hb hc h
  -- Step 1: `a⁴ + b⁴ = c⁴ = (c²)²` is a solution of `x⁴ + y⁴ = z²` in nonzero integers.
  apply no_solution _ (a : ℤ) (b : ℤ) ((c : ℤ) ^ 2) rfl
    (by exact_mod_cast ha) (by exact_mod_cast hb)
  rw [← pow_mul]; exact_mod_cast h

end Tau.fermat_last_theorem_four
