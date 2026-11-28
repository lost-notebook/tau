module

public import theorems.algebra.field_theory.fundamental_theorem_of_galois_theory.Statement

public section

namespace Tau.fundamental_theorem_of_galois_theory

/-- Uses Mathlib's Galois correspondence (`Mathlib/FieldTheory/Galois/Basic.lean`), which rests
on Artin's lemma `[E : E^H] = |H|` and on `|Gal(E/K)| = [E : K]` for Galois extensions; the
order reversal and the normality criterion are assembled here from Mathlib's lemmas. -/
theorem artin_lemma : statement := by
  intro F E _ _ _ _ _
  refine ⟨fun K => IsGalois.fixedField_fixingSubgroup K,
    fun H => IntermediateField.fixingSubgroup_fixedField H, fun K L => ?_,
    fun K => IsGalois.card_fixingSubgroup_eq_finrank K, fun K => ?_,
    fun H _ => ⟨IsGalois.normalAutEquivQuotient H⟩⟩
  · -- Step 4: inclusions are reversed. One direction is immediate; for the other, take fixed
    -- fields and use Step 2 (`fixedField (fixingSubgroup K) = K`).
    constructor
    · exact fun h => IntermediateField.fixingSubgroup_le h
    · intro h
      have hfix := IntermediateField.fixedField_le h
      rwa [IsGalois.fixedField_fixingSubgroup, IsGalois.fixedField_fixingSubgroup] at hfix
  · -- Step 5: normal subgroups correspond to Galois subextensions.
    constructor
    · intro _
      have hgal := IsGalois.of_fixedField_normal_subgroup K.fixingSubgroup
      rw [IsGalois.fixedField_fixingSubgroup] at hgal
      exact hgal
    · intro _
      exact IsGalois.fixingSubgroup_normal_of_isGalois K

end Tau.fundamental_theorem_of_galois_theory
