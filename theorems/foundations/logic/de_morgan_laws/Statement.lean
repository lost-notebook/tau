module

public import Mathlib

@[expose] public section

namespace LeanBook.de_morgan_laws

/-- De Morgan's laws. For any two statements `p` and `q`:
1. "not (p and q)" is equivalent to "(not p) or (not q)", and
2. "not (p or q)" is equivalent to "(not p) and (not q)". -/
abbrev statement : Prop :=
  ∀ p q : Prop, (¬(p ∧ q) ↔ (¬p ∨ ¬q)) ∧ (¬(p ∨ q) ↔ (¬p ∧ ¬q))

end LeanBook.de_morgan_laws
