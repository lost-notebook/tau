module

public import theorems.algebra.group_theory.lagrange_theorem.Statement

public section

namespace Tau.lagrange_theorem

/-- Step 2: the left coset `gH` of a subgroup `H`, seen as the set of elements whose coset is
`q = gH`, has exactly as many elements as `H`: the map `h ↦ g * h` is a bijection from `H` onto
it, with inverse `x ↦ g⁻¹ * x`. Here `g` is any chosen element of the coset `q`. -/
private noncomputable def cosetEquiv {G : Type} [Group G] (H : Subgroup G) (q : G ⧸ H) :
    H ≃ {x : G // (x : G ⧸ H) = q} where
  toFun h := ⟨q.out * h, by
    rw [← QuotientGroup.out_eq' q]
    exact (QuotientGroup.eq.mpr (by simp)).symm⟩
  invFun x := ⟨q.out⁻¹ * x, by
    have hx : ((q.out : G) : G ⧸ H) = (x : G) := by rw [QuotientGroup.out_eq', x.2]
    exact QuotientGroup.eq.mp hx⟩
  left_inv h := by simp
  right_inv x := by simp

/-- Proof by cosets: the left cosets of `H` split `G` into pieces of `|H|` elements each, so
`|G| = (number of cosets) · |H|`. -/
theorem cosets : statement := by
  intro G _ _ H
  -- Step 1: every element lies in exactly one coset, so `G` is the disjoint union of the
  -- cosets `{x | xH = q}`, one for each `q` in `G ⧸ H`.
  have hsplit : G ≃ Σ q : G ⧸ H, {x : G // (x : G ⧸ H) = q} :=
    (Equiv.sigmaFiberEquiv (fun x : G => (x : G ⧸ H))).symm
  -- Step 2: each coset is in bijection with `H` (`cosetEquiv`).
  -- Step 3: count. `|G|` is the sum of the sizes of the cosets, each equal to `|H|`.
  have hcount : Nat.card G = Nat.card (G ⧸ H) * Nat.card H := by
    have : Fintype (G ⧸ H) := Fintype.ofFinite _
    rw [Nat.card_congr hsplit, Nat.card_sigma]
    simp_rw [← Nat.card_congr (cosetEquiv H _)]
    rw [Finset.sum_const, Finset.card_univ, smul_eq_mul, ← Nat.card_eq_fintype_card]
  exact ⟨Nat.card (G ⧸ H), by rw [hcount, mul_comm]⟩

end Tau.lagrange_theorem
