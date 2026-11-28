module

public import Mathlib

@[expose] public section

namespace Tau.reals_uncountable

/-- The real numbers are uncountable: the set of all real numbers is not countable, that is,
there is no way to list all real numbers as a sequence `x₀, x₁, x₂, …`. -/
abbrev statement : Prop :=
  ¬ Set.Countable (Set.univ : Set ℝ)

end Tau.reals_uncountable
