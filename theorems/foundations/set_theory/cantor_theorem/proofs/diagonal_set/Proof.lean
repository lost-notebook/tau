module

public import theorems.foundations.set_theory.cantor_theorem.Statement

public section

namespace Tau.cantor_theorem

/-- Proof with Cantor's diagonal set: the set `D` of all `x` with `x ∉ f x` differs from every
value `f a`, because `a` belongs to exactly one of `D` and `f a`. -/
theorem diagonal_set : statement := by
  intro α f hf
  -- Step 1: the diagonal set of the elements that are not in their own set.
  let D : Set α := {x | x ∉ f x}
  -- Step 2: if `f` were onto, `D` would be `f a` for some `a`.
  obtain ⟨a, ha⟩ := hf D
  -- Step 3: by the definition of `D`, `a ∈ D` holds exactly when `a ∉ f a`,
  -- and `f a = D`, so `a ∈ D` would hold exactly when `a ∉ D`.
  have hmem : a ∈ D ↔ a ∉ f a := Iff.rfl
  rw [ha] at hmem
  -- Step 4: no statement is equivalent to its own negation.
  exact iff_not_self hmem

end Tau.cantor_theorem
