module

public import Mathlib

@[expose] public section

namespace Tau.fermat_last_theorem_four

/-- Fermat's Last Theorem for the exponent 4: there are no positive whole numbers `a`, `b`, `c`
with `a⁴ + b⁴ = c⁴`. Stated for natural numbers that are all nonzero. -/
abbrev statement : Prop :=
  ∀ a b c : ℕ, a ≠ 0 → b ≠ 0 → c ≠ 0 → a ^ 4 + b ^ 4 ≠ c ^ 4

end Tau.fermat_last_theorem_four
