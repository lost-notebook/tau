module

public import Mathlib

@[expose] public section

namespace Tau.fundamental_theorem_of_calculus

/-- The fundamental theorem of calculus (second part, evaluating an integral with an
antiderivative): let `a ≤ b`, let `f` be continuous on `[a, b]` with derivative `f' x` at
every point `x` of `(a, b)`, and let `f'` be continuous on `[a, b]`. Then the integral of `f'`
from `a` to `b` equals `f b - f a`. -/
abbrev statement : Prop :=
  ∀ (f f' : ℝ → ℝ) (a b : ℝ), a ≤ b → ContinuousOn f (Set.Icc a b) →
    (∀ x ∈ Set.Ioo a b, HasDerivAt f (f' x) x) → ContinuousOn f' (Set.Icc a b) →
    ∫ x in a..b, f' x = f b - f a

end Tau.fundamental_theorem_of_calculus
