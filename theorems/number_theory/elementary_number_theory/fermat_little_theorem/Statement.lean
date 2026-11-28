module

public import Mathlib

@[expose] public section

namespace Tau.fermat_little_theorem

/-- Fermat's little theorem: for every prime `p` and every natural number `a`,
`aᵖ ≡ a (mod p)`, that is, `p` divides `aᵖ − a`. -/
abbrev statement : Prop :=
  ∀ p a : ℕ, p.Prime → a ^ p ≡ a [MOD p]

end Tau.fermat_little_theorem
