module

public import Mathlib

@[expose] public section

namespace Tau.cauchy_schwarz_inequality

/-- The Cauchy–Schwarz inequality for sums: for real numbers `a₁, …, aₙ` and `b₁, …, bₙ`,
`(a₁b₁ + ⋯ + aₙbₙ)² ≤ (a₁² + ⋯ + aₙ²)(b₁² + ⋯ + bₙ²)`. -/
abbrev statement : Prop :=
  ∀ (n : ℕ) (a b : Fin n → ℝ), (∑ i, a i * b i) ^ 2 ≤ (∑ i, a i ^ 2) * (∑ i, b i ^ 2)

end Tau.cauchy_schwarz_inequality
