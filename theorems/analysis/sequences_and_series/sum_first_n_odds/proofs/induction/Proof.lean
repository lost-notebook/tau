module

public import theorems.analysis.sequences_and_series.sum_first_n_odds.Statement

public section

namespace Tau.sum_first_n_odds

/-- Proof by induction on `n`: adding the next odd number `2k + 1` to a `k × k`
square gives a `(k + 1) × (k + 1)` square. -/
theorem induction : statement := by
  intro n
  induction n with
  | zero =>
    -- Step 1: the sum of no odd numbers is 0, and 0² = 0.
    simp
  | succ k ih =>
    -- Step 2: split off the last odd number, 2k + 1; the rest adds up to k² by induction.
    rw [Finset.sum_range_succ, ih]
    -- Step 3: k² + (2k + 1) = (k + 1)².
    ring

end Tau.sum_first_n_odds
