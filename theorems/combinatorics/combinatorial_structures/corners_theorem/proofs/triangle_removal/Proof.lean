module

public import theorems.combinatorics.combinatorial_structures.corners_theorem.Statement

public section

namespace Tau.corners_theorem

open Finset

/-- Moving a set of grid points with nonnegative integer coordinates to `ℕ × ℕ`. -/
private def toNatPts (A : Finset (ℤ × ℤ)) : Finset (ℕ × ℕ) :=
  A.image fun p => (p.1.toNat, p.2.toNat)

private lemma mem_toNatPts {A : Finset (ℤ × ℤ)} {N : ℕ}
    (hA : A ⊆ Finset.Ico (0 : ℤ) N ×ˢ Finset.Ico (0 : ℤ) N) (a b : ℕ) :
    (a, b) ∈ toNatPts A ↔ ((a : ℤ), (b : ℤ)) ∈ A := by
  constructor
  · intro h
    obtain ⟨⟨u, v⟩, hp, huv⟩ := mem_image.mp h
    have := hA hp
    simp only [mem_product, mem_Ico] at this
    simp only [Prod.mk.injEq] at huv
    obtain ⟨rfl, rfl⟩ := huv
    rwa [Int.toNat_of_nonneg this.1.1, Int.toNat_of_nonneg this.2.1]
  · intro h
    exact mem_image.mpr ⟨_, h, by simp⟩

/-- Uses Mathlib's `corners_theorem_nat`, proved with the triangle removal lemma (and so with the
regularity lemma). Mathlib states it for sets in `ℕ × ℕ` and with an explicit threshold
`cornersTheoremBound (δ / 9)`; the proof moves `A` from `ℤ × ℤ` to `ℕ × ℕ` and turns Mathlib's
corner `(x₁, y₁), (x₁, y₂), (x₂, y₁)` with `x₁ + y₂ = x₂ + y₁`, `x₁ ≠ x₂` into
`(x, y), (x, y + d), (x + d, y)` with `d = x₂ - x₁`. -/
theorem triangle_removal : statement := by
  intro δ hδ
  refine ⟨cornersTheoremBound (δ / 9), fun N hN A hA hcard => ?_⟩
  have hinj : Set.InjOn (fun p : ℤ × ℤ => (p.1.toNat, p.2.toNat)) A := by
    intro p hp q hq hpq
    have h1 := hA hp
    have h2 := hA hq
    simp only [mem_product, mem_Ico] at h1 h2
    simp only [Prod.mk.injEq] at hpq
    ext
    · rw [← Int.toNat_of_nonneg h1.1.1, ← Int.toNat_of_nonneg h2.1.1, hpq.1]
    · rw [← Int.toNat_of_nonneg h1.2.1, ← Int.toNat_of_nonneg h2.2.1, hpq.2]
  have hcard' : (toNatPts A).card = A.card := card_image_of_injOn hinj
  have hsub : toNatPts A ⊆ range N ×ˢ range N := by
    intro q hq
    obtain ⟨p, hp, rfl⟩ := mem_image.mp hq
    have := hA hp
    simp only [mem_product, mem_Ico] at this
    simp only [mem_product, mem_range]
    omega
  have hnot := corners_theorem_nat hδ hN (toNatPts A) hsub (by rw [hcard']; exact hcard)
  simp only [IsCornerFree, not_forall] at hnot
  obtain ⟨x₁, y₁, x₂, y₂, hc, hne⟩ := hnot
  refine ⟨x₁, y₁, (x₂ : ℤ) - x₁, by omega, ?_, ?_, ?_⟩
  · exact (mem_toNatPts hA _ _).mp hc.fst_fst_mem
  · have := (mem_toNatPts hA _ _).mp hc.snd_fst_mem
    simpa using this
  · have := (mem_toNatPts hA _ _).mp hc.fst_snd_mem
    have h := hc.add_eq_add
    convert this using 2
    omega

end Tau.corners_theorem
