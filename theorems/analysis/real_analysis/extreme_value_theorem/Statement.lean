module

public import Mathlib

@[expose] public section

namespace Tau.extreme_value_theorem

/-- The extreme value theorem: if `a ≤ b` and the real function `f` is continuous on the
closed interval `[a, b]`, then `f` has a largest value and a smallest value on `[a, b]`:
there are points `c` and `d` in `[a, b]` with `f x ≤ f c` and `f d ≤ f x` for every `x` in
`[a, b]`. -/
abbrev statement : Prop :=
  ∀ (f : ℝ → ℝ) (a b : ℝ), a ≤ b → ContinuousOn f (Set.Icc a b) →
    (∃ c ∈ Set.Icc a b, ∀ x ∈ Set.Icc a b, f x ≤ f c) ∧
    (∃ d ∈ Set.Icc a b, ∀ x ∈ Set.Icc a b, f d ≤ f x)

end Tau.extreme_value_theorem
