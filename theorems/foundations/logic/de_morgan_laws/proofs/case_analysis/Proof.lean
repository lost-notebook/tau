module

public import theorems.foundations.logic.de_morgan_laws.Statement

public section

namespace LeanBook.de_morgan_laws

/-- Proof of both laws by checking what follows from each assumption,
splitting into the cases "p is true" and "p is false" where needed. -/
theorem case_analysis : statement := by
  intro p q
  constructor
  · -- Law 1: ¬(p ∧ q) ↔ ¬p ∨ ¬q
    constructor
    · -- Step 1: from "not both", get "at least one is false", by cases on p.
      intro h
      by_cases hp : p
      · -- Case p is true: then q must be false, otherwise both would hold.
        right
        intro hq
        exact h ⟨hp, hq⟩
      · -- Case p is false: done.
        left
        exact hp
    · -- Step 2: if one of them is false, they can't both be true.
      rintro (hnp | hnq) ⟨hp, hq⟩
      · exact hnp hp
      · exact hnq hq
  · -- Law 2: ¬(p ∨ q) ↔ ¬p ∧ ¬q
    constructor
    · -- Step 3: if "p or q" is false, then p is false and q is false.
      intro h
      exact ⟨fun hp => h (Or.inl hp), fun hq => h (Or.inr hq)⟩
    · -- Step 4: if both are false, "p or q" can't be true.
      rintro ⟨hnp, hnq⟩ (hp | hq)
      · exact hnp hp
      · exact hnq hq

end LeanBook.de_morgan_laws
