module

public import Mathlib

@[expose] public section

namespace Tau.euclid_lemma

/-- Euclid's lemma: if a prime `p` divides a product `a·b` of natural numbers,
then `p` divides `a` or `p` divides `b`. -/
abbrev statement : Prop :=
  ∀ p a b : ℕ, p.Prime → p ∣ a * b → p ∣ a ∨ p ∣ b

end Tau.euclid_lemma
