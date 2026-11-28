module

public import Mathlib

@[expose] public section

namespace Tau.product_rule

/-- The product rule: if the real functions `f` and `g` have derivatives `f'` and `g'`
at the point `x`, then their product `f · g` has derivative `f' · g(x) + f(x) · g'` at `x`. -/
abbrev statement : Prop :=
  ∀ (f g : ℝ → ℝ) (f' g' x : ℝ), HasDerivAt f f' x → HasDerivAt g g' x →
    HasDerivAt (fun y => f y * g y) (f' * g x + f x * g') x

end Tau.product_rule
