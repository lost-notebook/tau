module

public import theorems.combinatorics.enumerative_combinatorics.pigeonhole_principle.Statement

public section

namespace Tau.pigeonhole_principle

/-- Proof by contradiction: if no two pigeons shared a hole, the occupied holes would be as
many as the pigeons, but there are fewer holes than pigeons. -/
theorem counting_images : statement := by
  intro α β _ _ f hcard
  classical
  -- Step 1: suppose, for contradiction, that no two different pigeons share a hole.
  by_contra hno
  -- Step 2: then f is one-to-one: if f x = f y, then x = y.
  have injective : Function.Injective f := by
    intro x y hxy
    by_contra hne
    exact hno ⟨x, y, hne, hxy⟩
  -- Step 3: so the set of occupied holes has exactly as many elements as there are pigeons.
  have occupied : (Finset.univ.image f).card = Fintype.card α :=
    Finset.card_image_of_injective Finset.univ injective
  -- Step 4: but the occupied holes are some of the holes, so there are at most |β| of them.
  have at_most : (Finset.univ.image f).card ≤ Fintype.card β := Finset.card_le_univ _
  -- Step 5: |α| ≤ |β| contradicts |β| < |α|.
  omega

end Tau.pigeonhole_principle
