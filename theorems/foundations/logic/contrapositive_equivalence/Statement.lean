module

public import Mathlib

@[expose] public section

namespace LeanBook.contrapositive_equivalence

/-- For any two statements `p` and `q`, "if p then q" is equivalent to
"if not q then not p" (its contrapositive). -/
abbrev statement : Prop :=
  ∀ p q : Prop, (p → q) ↔ (¬q → ¬p)

end LeanBook.contrapositive_equivalence
