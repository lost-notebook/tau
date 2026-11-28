module

public import theorems.analysis.inequalities.am_gm_two.Statement

public section

namespace Tau.am_gm_two

/-- Proof from `(√a − √b)² ≥ 0`: expanding the square gives `a − 2√(ab) + b ≥ 0`. -/
theorem square_nonnegative : statement := by
  intro a b ha hb
  -- Step 1: write x = √a and y = √b. Then x² = a, y² = b and √(ab) = x · y.
  set x := Real.sqrt a with hx_def
  set y := Real.sqrt b with hy_def
  have hx : x ^ 2 = a := Real.sq_sqrt ha
  have hy : y ^ 2 = b := Real.sq_sqrt hb
  have hxy : Real.sqrt (a * b) = x * y := Real.sqrt_mul ha b
  -- Step 2: a square is never negative: (x − y)² ≥ 0.
  have h0 : 0 ≤ (x - y) ^ 2 := sq_nonneg (x - y)
  -- Step 3: expand: (x − y)² = x² − 2xy + y² = a − 2√(ab) + b.
  have expand : (x - y) ^ 2 = a - 2 * Real.sqrt (a * b) + b := by
    rw [hxy, ← hx, ← hy]
    ring
  -- Step 4: so 2√(ab) ≤ a + b; divide by 2.
  rw [expand] at h0
  linarith

end Tau.am_gm_two
