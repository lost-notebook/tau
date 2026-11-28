module

public import Mathlib

@[expose] public section

namespace Tau.chinese_remainder_theorem

/-- The Chinese remainder theorem: if the moduli `m` and `n` have no common factor, then for
all integers `a` and `b` the two congruences `x ≡ a (mod m)` and `x ≡ b (mod n)` have a common
solution `x`, and any two solutions are congruent modulo `m · n`. -/
abbrev statement : Prop :=
  ∀ m n : ℕ, Nat.Coprime m n → ∀ a b : ℤ,
    (∃ x : ℤ, x ≡ a [ZMOD m] ∧ x ≡ b [ZMOD n]) ∧
    ∀ x y : ℤ, x ≡ a [ZMOD m] → x ≡ b [ZMOD n] → y ≡ a [ZMOD m] → y ≡ b [ZMOD n] →
      x ≡ y [ZMOD m * n]

end Tau.chinese_remainder_theorem
