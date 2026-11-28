module

public import theorems.number_theory.elementary_number_theory.e_irrational.Statement

public section

namespace Tau.e_irrational

open Finset Nat

/-- Fourier's proof: if `e = p/q`, multiply the gap between `e` and the partial sum
`1/0! + 1/1! + ⋯ + 1/q!` by `q!`. The result is a whole number, but it lies strictly between
`0` and `1`. -/
theorem fourier : statement := by
  -- Step 1: suppose `e = r` for a rational number `r = p/q` with `q ≥ 1`.
  rintro ⟨r, hr⟩
  set n := r.den with hn
  have hn0 : 0 < n := r.den_pos
  -- `S` is the partial sum `1/0! + 1/1! + ⋯ + 1/n!` of the series for `e`.
  set S : ℝ := ∑ m ∈ range (n + 1), (1 : ℝ) ^ m / (m ! : ℝ) with hS
  have hfac : (0 : ℝ) < (n ! : ℝ) := by exact_mod_cast Nat.factorial_pos n
  -- Step 2: the gap `e - S` is positive: the next term `1/(n+1)!` alone is positive.
  have hlow : 0 < Real.exp 1 - S := by
    have h := Real.sum_le_exp_of_nonneg (x := 1) zero_le_one (n + 2)
    rw [sum_range_succ] at h
    have : (0 : ℝ) < (1 : ℝ) ^ (n + 1) / ((n + 1)! : ℝ) := by
      have : (0 : ℝ) < ((n + 1)! : ℝ) := by exact_mod_cast Nat.factorial_pos _
      positivity
    linarith
  -- Step 3: the gap is at most `(n + 2) / ((n + 1)! · (n + 1))` (the tail of the series is
  -- smaller than a geometric series).
  have hup : Real.exp 1 - S ≤ ((n + 1 : ℕ) + 1 : ℝ) / (((n + 1)! : ℝ) * ((n + 1 : ℕ) : ℝ)) := by
    have h := Real.exp_bound (x := 1) (by simp) (n := n + 1) (Nat.succ_pos n)
    rw [abs_of_pos (by simpa [hS] using hlow)] at h
    simpa [hS] using h
  -- Step 4: so `n! · (e - S)` lies strictly between `0` and `1`.
  have hpos : 0 < (n ! : ℝ) * (Real.exp 1 - S) := mul_pos hfac hlow
  have hlt1 : (n ! : ℝ) * (Real.exp 1 - S) < 1 := by
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn0
    have hfs : ((n + 1)! : ℝ) = ((n : ℝ) + 1) * (n ! : ℝ) := by
      push_cast [Nat.factorial_succ]; ring
    calc (n ! : ℝ) * (Real.exp 1 - S)
        ≤ (n ! : ℝ) * (((n + 1 : ℕ) + 1 : ℝ) / (((n + 1)! : ℝ) * ((n + 1 : ℕ) : ℝ))) :=
          mul_le_mul_of_nonneg_left hup hfac.le
      _ = ((n : ℝ) + 2) / (((n : ℝ) + 1) * ((n : ℝ) + 1)) := by
          rw [hfs]; push_cast; field_simp; ring
      _ < 1 := by
          rw [div_lt_one (by positivity)]
          nlinarith
  -- Step 5: but `n! · (e - S)` is a whole number.
  -- `n! · e = p · (n!/q)`, because `q = n` divides `n!`.
  have hq : (n : ℕ) ∣ n ! := Nat.dvd_factorial hn0 le_rfl
  have he : (n ! : ℝ) * Real.exp 1 = (r.num : ℝ) * ((n ! / n : ℕ) : ℝ) := by
    have hn0' : (n : ℝ) ≠ 0 := by exact_mod_cast hn0.ne'
    rw [← hr, Nat.cast_div hq hn0', Rat.cast_def, ← hn]
    field_simp
  -- `n! · S = n!/0! + n!/1! + ⋯ + n!/n!`, and each `n!/m!` is a whole number.
  have hSint : (n ! : ℝ) * S = ((∑ m ∈ range (n + 1), n ! / m ! : ℕ) : ℝ) := by
    rw [hS, mul_sum]
    push_cast
    apply sum_congr rfl
    intro m hm
    have hmn : m ≤ n := Nat.lt_succ_iff.mp (mem_range.mp hm)
    rw [Nat.cast_div (Nat.factorial_dvd_factorial hmn) (by positivity), one_pow]
    ring
  set k : ℤ := r.num * ((n ! / n : ℕ) : ℤ) - ((∑ m ∈ range (n + 1), n ! / m ! : ℕ) : ℤ)
    with hk
  have hkeq : (k : ℝ) = (n ! : ℝ) * (Real.exp 1 - S) := by
    rw [mul_sub, he, hSint, hk]
    simp only [Int.cast_sub, Int.cast_mul, Int.cast_natCast]
  -- Step 6: no whole number lies strictly between `0` and `1`.
  rw [← hkeq] at hpos hlt1
  have h0 : (0 : ℤ) < k := by exact_mod_cast hpos
  have h1 : k < 1 := by exact_mod_cast hlt1
  omega

end Tau.e_irrational
