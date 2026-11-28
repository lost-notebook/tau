module

public import Mathlib

@[expose] public section

namespace Tau.liouville_theorem

/-- Liouville's theorem: a function `f : ℂ → ℂ` that is complex differentiable at every point of
the plane (an entire function) and bounded (`|f(z)| ≤ M` for all `z`) is constant: it takes the
same value at any two points. -/
abbrev statement : Prop :=
  ∀ f : ℂ → ℂ, Differentiable ℂ f → (∃ M : ℝ, ∀ z, ‖f z‖ ≤ M) → ∀ a b : ℂ, f a = f b

end Tau.liouville_theorem
