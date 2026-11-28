module

public import Mathlib

@[expose] public section

namespace Tau.divisibility_transitive

/-- For integers `a`, `b`, `c`: if `a` divides `b` and `b` divides `c`, then `a` divides `c`. -/
abbrev statement : Prop :=
  ∀ a b c : ℤ, a ∣ b → b ∣ c → a ∣ c

end Tau.divisibility_transitive
