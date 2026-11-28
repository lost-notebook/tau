module

public import theorems.probability_statistics.probability.strong_law_of_large_numbers.Statement

public section

namespace Tau.strong_law_of_large_numbers

open MeasureTheory ProbabilityTheory Filter Topology

/-- Uses Mathlib's `ProbabilityTheory.strong_law_ae_real`, which follows Etemadi's proof:
reduce to nonnegative variables, truncate `X n` at level `n`, control the variance of the
truncated sums along the geometric subsequences `⌊cᵏ⌋` with the Borel–Cantelli lemma, and fill
the gaps using monotonicity of the partial sums. -/
theorem etemadi : statement := by
  intro Ω _ μ _ X hint hindep hident
  exact strong_law_ae_real X hint (fun i j hij => hindep i j hij) hident

end Tau.strong_law_of_large_numbers
