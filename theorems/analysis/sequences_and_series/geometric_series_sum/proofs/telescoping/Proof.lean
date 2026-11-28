module

public import theorems.analysis.sequences_and_series.geometric_series_sum.Statement

public section

namespace Tau.geometric_series_sum

/-- Proof by telescoping: multiplying the sum by `r − 1` turns each term `rⁱ` into
`rⁱ⁺¹ − rⁱ`, and in the sum of these differences everything cancels except `rⁿ − 1`. -/
theorem telescoping : statement := by
  intro r n hr
  -- Step 1: multiplying one term by r − 1 gives a difference of two neighbouring powers.
  have term : ∀ i : ℕ, (r - 1) * r ^ i = r ^ (i + 1) - r ^ i := by
    intro i
    rw [pow_succ]
    ring
  -- Step 2: so (r − 1) times the sum is a sum of differences, which telescopes:
  -- (r¹ − r⁰) + (r² − r¹) + ⋯ + (rⁿ − rⁿ⁻¹) = rⁿ − r⁰ = rⁿ − 1.
  have times : (r - 1) * ∑ i ∈ Finset.range n, r ^ i = r ^ n - 1 := by
    rw [Finset.mul_sum]
    simp_rw [term]
    rw [Finset.sum_range_sub (fun i => r ^ i) n, pow_zero]
  -- Step 3: r − 1 is not 0, so we can divide by it.
  have hr1 : r - 1 ≠ 0 := sub_ne_zero.mpr hr
  rw [eq_div_iff hr1, mul_comm, times]

end Tau.geometric_series_sum
