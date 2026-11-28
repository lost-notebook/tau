module

public import theorems.algebra.group_theory.first_isomorphism_theorem.Statement

public section

namespace Tau.first_isomorphism_theorem

/-- Proof with the induced map `gK ↦ φ(g)`: it is well defined, a homomorphism, one-to-one, and
its values are exactly the image of `φ`. -/
theorem induced_map : statement := by
  intro G H _ _ φ
  -- Step 1: `ψ(gK) = φ(g)` does not depend on the chosen `g`, because every element of the
  -- kernel `K` is sent to `1`; it respects products because `φ` does.
  let ψ : G ⧸ φ.ker →* H := QuotientGroup.lift φ.ker φ (fun _ hg => hg)
  have hψ : ∀ g : G, ψ (g : G ⧸ φ.ker) = φ g := fun g => QuotientGroup.lift_mk _ _ g
  -- Step 2: `ψ` is one-to-one: if `φ(x) = φ(y)`, then `x⁻¹ y` is in the kernel, so `xK = yK`.
  have hinj : Function.Injective ψ := by
    intro a b hab
    induction a using QuotientGroup.induction_on with | H x => ?_
    induction b using QuotientGroup.induction_on with | H y => ?_
    rw [hψ, hψ] at hab
    apply QuotientGroup.eq.mpr
    rw [MonoidHom.mem_ker, map_mul, map_inv, hab, inv_mul_cancel]
  -- Step 3: the values of `ψ` are the values of `φ`, so `ψ` maps onto the image of `φ`.
  let ψ' : G ⧸ φ.ker →* φ.range :=
    ψ.codRestrict φ.range (fun a => by
      induction a using QuotientGroup.induction_on with | H x => ?_
      rw [hψ]
      exact ⟨x, rfl⟩)
  have hinj' : Function.Injective ψ' := by
    intro a b hab
    exact hinj (congrArg Subtype.val hab)
  have hsurj' : Function.Surjective ψ' := by
    rintro ⟨h, x, rfl⟩
    exact ⟨(x : G ⧸ φ.ker), Subtype.ext (hψ x)⟩
  -- Step 4: a homomorphism that is one-to-one and onto is an isomorphism.
  exact ⟨MulEquiv.ofBijective ψ' ⟨hinj', hsurj'⟩⟩

end Tau.first_isomorphism_theorem
