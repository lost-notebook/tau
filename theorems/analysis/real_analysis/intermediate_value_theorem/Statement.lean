module

public import Mathlib

@[expose] public section

namespace Tau.intermediate_value_theorem

/-- The intermediate value theorem: if `a ≤ b`, the real function `f` is continuous on the
closed interval `[a, b]`, and the real number `y` lies between `f a` and `f b` (in either
order), then `f c = y` for some `c` in `[a, b]`. -/
abbrev statement : Prop :=
  ∀ (f : ℝ → ℝ) (a b y : ℝ), a ≤ b → ContinuousOn f (Set.Icc a b) →
    (f a ≤ y ∧ y ≤ f b) ∨ (f b ≤ y ∧ y ≤ f a) →
    ∃ c ∈ Set.Icc a b, f c = y

end Tau.intermediate_value_theorem
