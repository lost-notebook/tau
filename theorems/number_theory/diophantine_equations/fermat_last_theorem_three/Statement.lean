module

public import Mathlib

@[expose] public section

namespace Tau.fermat_last_theorem_three

/-- Fermat's Last Theorem for the exponent 3: there are no positive whole numbers `a`, `b`, `c`
with `a³ + b³ = c³`. Stated for natural numbers that are all nonzero. -/
abbrev statement : Prop :=
  ∀ a b c : ℕ, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ^ 3 + b ^ 3 ≠ c ^ 3

end Tau.fermat_last_theorem_three
