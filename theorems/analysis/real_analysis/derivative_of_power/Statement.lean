module

public import Mathlib

@[expose] public section

namespace Tau.derivative_of_power

/-- The power rule: for every natural number `n` and every real number `x`, the function
`y ↦ yⁿ` has derivative `n · xⁿ⁻¹` at `x`. Here `n - 1` is natural-number subtraction, so for
`n = 0` it is `0`; the derivative is then `0 · x⁰ = 0`, which is still correct. -/
abbrev statement : Prop :=
  ∀ (n : ℕ) (x : ℝ), HasDerivAt (fun y : ℝ => y ^ n) ((n : ℝ) * x ^ (n - 1)) x

end Tau.derivative_of_power
