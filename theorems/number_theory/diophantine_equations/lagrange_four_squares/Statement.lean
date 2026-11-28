module

public import Mathlib

@[expose] public section

namespace Tau.lagrange_four_squares

/-- Lagrange's four-square theorem: every natural number is a sum of four squares of natural
numbers, `n = a² + b² + c² + d²`. -/
abbrev statement : Prop :=
  ∀ n : ℕ, ∃ a b c d : ℕ, a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 = n

end Tau.lagrange_four_squares
