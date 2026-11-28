module

public import Mathlib

@[expose] public section

namespace Tau.harmonic_series_diverges

open Filter

/-- The harmonic series diverges: the partial sums `1 + 1/2 + ⋯ + 1/n` grow without bound.
The `n`-th partial sum is written as `∑_{i < n} 1/(i + 1)`, and the statement says it tends to
`+∞` as `n → ∞`. -/
abbrev statement : Prop :=
  Tendsto (fun n : ℕ => ∑ i ∈ Finset.range n, (1 : ℝ) / ((i : ℝ) + 1)) atTop atTop

end Tau.harmonic_series_diverges
