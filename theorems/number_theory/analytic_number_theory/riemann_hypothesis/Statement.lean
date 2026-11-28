module

public import Mathlib

@[expose] public section

namespace Tau.riemann_hypothesis

/-- The Riemann hypothesis: every zero of the Riemann zeta function, other than the trivial
zeros `-2, -4, -6, …`, has real part `1/2`. Mathlib's `riemannZeta` is defined on all of `ℂ`
(at the pole `s = 1` it is given a value, which is not `0`), so `s = 1` is excluded explicitly.
This is Mathlib's `RiemannHypothesis`, written out. -/
abbrev statement : Prop :=
  ∀ s : ℂ, riemannZeta s = 0 → (¬∃ n : ℕ, s = -2 * (n + 1)) → s ≠ 1 → s.re = 1 / 2

end Tau.riemann_hypothesis
