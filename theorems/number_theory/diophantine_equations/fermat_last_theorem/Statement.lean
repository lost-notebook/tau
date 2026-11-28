module

public import Mathlib

@[expose] public section

namespace Tau.fermat_last_theorem

/-- Fermat's Last Theorem: for every exponent `n ≥ 3` there are no positive whole numbers `a`,
`b`, `c` with `aⁿ + bⁿ = cⁿ`. Stated for natural numbers that are all nonzero. This is Mathlib's
`FermatLastTheorem`, written out. -/
abbrev statement : Prop :=
  ∀ n : ℕ, 3 ≤ n → ∀ a b c : ℕ, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ^ n + b ^ n ≠ c ^ n

end Tau.fermat_last_theorem
