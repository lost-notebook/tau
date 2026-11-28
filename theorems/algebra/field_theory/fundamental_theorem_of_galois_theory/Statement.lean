module

public import Mathlib

@[expose] public section

namespace Tau.fundamental_theorem_of_galois_theory

/-- The fundamental theorem of Galois theory. Let `E / F` be a finite Galois extension of fields,
with Galois group `Gal(E/F) = E ≃ₐ[F] E`. Send an intermediate field `K` to the subgroup
`K.fixingSubgroup` of automorphisms fixing every element of `K`, and a subgroup `H` to its fixed
field `fixedField H`. Then:
1. the two maps are inverse to each other (a bijection between intermediate fields and
   subgroups);
2. they reverse inclusions: `K ≤ L` exactly when `Gal(E/L) ≤ Gal(E/K)`;
3. the subgroup of `K` has `[E : K]` elements;
4. `K / F` is Galois exactly when the subgroup of `K` is normal;
5. for a normal subgroup `H`, `Gal(E/F) / H ≅ Gal(E^H / F)`. -/
abbrev statement : Prop :=
  ∀ (F E : Type) [Field F] [Field E] [Algebra F E] [FiniteDimensional F E] [IsGalois F E],
    (∀ K : IntermediateField F E, IntermediateField.fixedField K.fixingSubgroup = K) ∧
    (∀ H : Subgroup (E ≃ₐ[F] E), (IntermediateField.fixedField H).fixingSubgroup = H) ∧
    (∀ K L : IntermediateField F E, K ≤ L ↔ L.fixingSubgroup ≤ K.fixingSubgroup) ∧
    (∀ K : IntermediateField F E, Nat.card K.fixingSubgroup = Module.finrank K E) ∧
    (∀ K : IntermediateField F E, K.fixingSubgroup.Normal ↔ IsGalois F K) ∧
    (∀ (H : Subgroup (E ≃ₐ[F] E)) [H.Normal],
      Nonempty ((E ≃ₐ[F] E) ⧸ H ≃*
        (IntermediateField.fixedField H ≃ₐ[F] IntermediateField.fixedField H)))

end Tau.fundamental_theorem_of_galois_theory
