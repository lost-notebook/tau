module

public import Mathlib

@[expose] public section

namespace Tau.strong_law_of_large_numbers

open MeasureTheory ProbabilityTheory Filter Topology

/-- The strong law of large numbers (Etemadi's version): let `X 0, X 1, X 2, …` be real random
variables on a probability space that are identically distributed, pairwise independent, and
integrable. Then, with probability `1`, the averages `(X 0 + ⋯ + X (n - 1)) / n` converge to the
expected value `𝔼[X 0]`. -/
abbrev statement : Prop :=
  ∀ (Ω : Type) [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (X : ℕ → Ω → ℝ),
    Integrable (X 0) μ →
    (∀ i j, i ≠ j → IndepFun (X i) (X j) μ) →
    (∀ i, IdentDistrib (X i) (X 0) μ μ) →
    ∀ᵐ ω ∂μ, Tendsto (fun n : ℕ => (∑ i ∈ Finset.range n, X i ω) / n) atTop
      (𝓝 (∫ ω, X 0 ω ∂μ))

end Tau.strong_law_of_large_numbers
