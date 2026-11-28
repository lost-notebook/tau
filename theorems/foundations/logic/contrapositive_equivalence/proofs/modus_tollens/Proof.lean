module

public import theorems.foundations.logic.contrapositive_equivalence.Statement

public section

namespace LeanBook.contrapositive_equivalence

/-- Step 1 as its own lemma (modus tollens): if `p → q` and `q` is false,
then `p` is false. -/
private theorem modus_tollens_step {p q : Prop} (h : p → q) : ¬q → ¬p := by
  intro hnq hp
  exact hnq (h hp)

/-- Proof using modus tollens in both directions, plus double negation. -/
theorem modus_tollens : statement := by
  intro p q
  constructor
  · -- Step 1: "if p then q" gives "if not q then not p".
    exact modus_tollens_step
  · -- Step 2: apply Step 1 to "if not q then not p", which gives
    -- "if not not p then not not q".
    intro h hp
    have h2 : ¬¬p → ¬¬q := modus_tollens_step h
    -- Step 3: remove the double negations: p is true, so "not not p" holds,
    -- hence "not not q" holds, hence q is true.
    exact not_not.mp (h2 (not_not.mpr hp))

end LeanBook.contrapositive_equivalence
