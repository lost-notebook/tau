module

public import theorems.analysis.sequences_and_series.sum_first_n_naturals.Statement

public section

namespace Tau.sum_first_n_naturals

/-- Gauss's pairing proof: write the sum forwards and backwards and add the two
term by term. Each of the `n + 1` pairs adds up to `n`. -/
theorem pairing : statement := by
  intro n
  -- Step 1: the same sum written backwards, n + (n - 1) + ⋯ + 0, has the same value.
  have backwards : ∑ i ∈ Finset.range (n + 1), (n - i) = ∑ i ∈ Finset.range (n + 1), i := by
    simpa using Finset.sum_range_reflect (fun i => i) (n + 1)
  calc 2 * ∑ i ∈ Finset.range (n + 1), i
      -- Step 2: twice the sum is the sum forwards plus the sum backwards.
      = ∑ i ∈ Finset.range (n + 1), i + ∑ i ∈ Finset.range (n + 1), (n - i) := by
        rw [two_mul, backwards]
      -- Step 3: add the two sums term by term: pair i with n - i.
    _ = ∑ i ∈ Finset.range (n + 1), (i + (n - i)) := Finset.sum_add_distrib.symm
      -- Step 4: every pair adds up to n (here i ≤ n, so n - i is ordinary subtraction).
    _ = ∑ _i ∈ Finset.range (n + 1), n := by
        refine Finset.sum_congr rfl fun i hi => ?_
        exact Nat.add_sub_cancel' (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi))
      -- Step 5: there are n + 1 pairs, each equal to n.
    _ = n * (n + 1) := by
        rw [Finset.sum_const, Finset.card_range, smul_eq_mul, mul_comm]

end Tau.sum_first_n_naturals
