module

public import Mathlib

@[expose] public section

namespace Tau.mean_value_theorem

/-- The mean value theorem (Lagrange): if `a < b` and the real function `f` is continuous on
the closed interval `[a, b]` and differentiable on the open interval `(a, b)`, then there is a
point `c` strictly between `a` and `b` where the derivative of `f` equals the slope
`(f b - f a) / (b - a)` of the line through `(a, f a)` and `(b, f b)`. -/
abbrev statement : Prop :=
  ∀ (f : ℝ → ℝ) (a b : ℝ), a < b → ContinuousOn f (Set.Icc a b) →
    DifferentiableOn ℝ f (Set.Ioo a b) →
    ∃ c ∈ Set.Ioo a b, deriv f c = (f b - f a) / (b - a)

end Tau.mean_value_theorem
