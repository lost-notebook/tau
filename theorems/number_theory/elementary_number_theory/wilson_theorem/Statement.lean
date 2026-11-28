module

public import Mathlib

@[expose] public section

namespace Tau.wilson_theorem

/-- Wilson's theorem: for every prime `p`, `(p − 1)! ≡ −1 (mod p)`, that is, `p` divides
`(p − 1)! + 1`. -/
abbrev statement : Prop :=
  ∀ p : ℕ, p.Prime → ((p - 1).factorial : ℤ) ≡ -1 [ZMOD p]

end Tau.wilson_theorem
