module

public import theorems.analysis.inequalities.triangle_inequality_real.Statement

public section

namespace Tau.triangle_inequality_real

/-- Proof by bounding `a + b` from both sides: `−(|a| + |b|) ≤ a + b ≤ |a| + |b|`. -/
theorem two_sided_bound : statement := by
  intro a b
  -- Step 1: every number lies between minus its absolute value and its absolute value.
  have ha_low : -|a| ≤ a := neg_abs_le a
  have ha_high : a ≤ |a| := le_abs_self a
  have hb_low : -|b| ≤ b := neg_abs_le b
  have hb_high : b ≤ |b| := le_abs_self b
  -- Step 2: add the two bounds for a and b.
  have low : -(|a| + |b|) ≤ a + b := by linarith
  have high : a + b ≤ |a| + |b| := by linarith
  -- Step 3: a number between −c and c has absolute value at most c.
  exact abs_le.mpr ⟨low, high⟩

end Tau.triangle_inequality_real
