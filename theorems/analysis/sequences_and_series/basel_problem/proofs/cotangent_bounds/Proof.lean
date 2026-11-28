module

public import theorems.analysis.sequences_and_series.basel_problem.Statement

public section

namespace Tau.basel_problem

/-- Uses Mathlib's `hasSum_zeta_two`, which is proved with Fourier series of Bernoulli
polynomials, not with the cotangent bounds explained in the README. Mathlib sums
`1 / n²` from `n = 0`, where Lean's convention `1 / 0 = 0` makes the first term `0`; shifting
the index by one gives the series `1 / (n + 1)²` of the statement. -/
theorem cotangent_bounds : statement := by
  -- Mathlib: `∑ 1 / n² = π² / 6`, summed over all natural numbers `n` (the `n = 0` term is 0).
  have h : HasSum (fun n : ℕ => (1 : ℝ) / (n : ℝ) ^ 2) (Real.pi ^ 2 / 6) := hasSum_zeta_two
  -- Drop the first term: the sum of the terms from `n = 1` on is `π² / 6 - 0`.
  have hshift := (hasSum_nat_add_iff' 1).mpr h
  show HasSum (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2) (Real.pi ^ 2 / 6)
  simpa using hshift

end Tau.basel_problem
