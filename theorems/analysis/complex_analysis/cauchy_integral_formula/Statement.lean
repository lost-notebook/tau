module

public import Mathlib

@[expose] public section

namespace Tau.cauchy_integral_formula

/-- Cauchy's integral formula for a disc: let `f : ℂ → ℂ` be continuous on the closed disc
`|z - c| ≤ R` and complex differentiable on the open disc `|z - c| < R`. Then for every `w` in the
open disc, the integral of `f(z) / (z - w)` once around the circle `|z - c| = R`
(counterclockwise) is `2πi · f(w)`. -/
abbrev statement : Prop :=
  ∀ (f : ℂ → ℂ) (c w : ℂ) (R : ℝ),
    ContinuousOn f (Metric.closedBall c R) →
    DifferentiableOn ℂ f (Metric.ball c R) →
    w ∈ Metric.ball c R →
    (∮ z in C(c, R), f z / (z - w)) = 2 * Real.pi * Complex.I * f w

end Tau.cauchy_integral_formula
