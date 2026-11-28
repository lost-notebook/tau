module

public import theorems.combinatorics.combinatorial_structures.roth_theorem_3ap.Statement
public import theorems.combinatorics.combinatorial_structures.corners_theorem.proofs.triangle_removal.Proof

public section

namespace Tau.roth_theorem_3ap

open Finset

/-- Step 1: the points `(t + a, t)` for `a ∈ A` and `0 ≤ t < N`, as a set of integer points. -/
private def cornerSet (A : Finset ℕ) (N : ℕ) : Finset (ℤ × ℤ) :=
  (A ×ˢ range N).image fun p => ((p.2 : ℤ) + p.1, (p.2 : ℤ))

/-- A point `(u, v)` of `cornerSet A N` lies on the diagonal line `u - v = a` of some `a ∈ A`. -/
private lemma exists_of_mem_cornerSet {A : Finset ℕ} {N : ℕ} {u v : ℤ}
    (h : (u, v) ∈ cornerSet A N) : ∃ a ∈ A, u = v + a := by
  obtain ⟨⟨a, t⟩, hat, heq⟩ := mem_image.mp h
  simp only [Prod.mk.injEq] at heq
  exact ⟨a, (mem_product.mp hat).1, by omega⟩

/-- Roth's theorem from the corners theorem: a corner in `cornerSet A N` is an arithmetic
progression of length 3 in `A`. -/
theorem from_corners : statement := by
  intro δ hδ
  -- Apply the corners theorem with density `δ / 4`.
  obtain ⟨N₀, hN₀⟩ := Tau.corners_theorem.triangle_removal (δ / 4) (by positivity)
  refine ⟨N₀, fun N hN A hA hcard => ?_⟩
  -- Step 1: the set `B = cornerSet A N` lies in the grid of side `2N`.
  have hsub : cornerSet A N ⊆
      Finset.Ico (0 : ℤ) (2 * N : ℕ) ×ˢ Finset.Ico (0 : ℤ) (2 * N : ℕ) := by
    intro q hq
    obtain ⟨⟨a, t⟩, hat, rfl⟩ := mem_image.mp hq
    obtain ⟨ha, ht⟩ := mem_product.mp hat
    have ha' := mem_range.mp (hA ha)
    have ht' := mem_range.mp ht
    simp only [mem_product, mem_Ico]
    push_cast
    omega
  -- Step 2: `|B| = N |A|`, so `B` has density at least `δ / 4` in the grid of side `2N`.
  have hinj : Set.InjOn (fun p : ℕ × ℕ => ((p.2 : ℤ) + p.1, (p.2 : ℤ))) ↑(A ×ˢ range N) := by
    rintro ⟨a, t⟩ - ⟨a', t'⟩ - h
    simp only [Prod.mk.injEq] at h ⊢
    omega
  have hcardB : ((cornerSet A N).card : ℝ) = A.card * N := by
    rw [cornerSet, card_image_of_injOn hinj, card_product, card_range]
    push_cast; ring
  have hdense : δ / 4 * ((2 * N : ℕ) : ℝ) ^ 2 ≤ (cornerSet A N).card := by
    rw [hcardB]
    push_cast
    nlinarith [hcard, (Nat.cast_nonneg N : (0 : ℝ) ≤ N)]
  -- Step 3: the corners theorem gives a corner `(x, y), (x + d, y), (x, y + d)` in `B`.
  obtain ⟨x, y, d, hd, h1, h2, h3⟩ :=
    hN₀ (2 * N) (by omega) (cornerSet A N) hsub hdense
  -- Step 4: the three points lie on the lines `u - v = a₁, a₂, a₃` with `a₃, a₁, a₂` in
  -- arithmetic progression with difference `d`.
  obtain ⟨a₁, ha₁, e₁⟩ := exists_of_mem_cornerSet h1
  obtain ⟨a₂, ha₂, e₂⟩ := exists_of_mem_cornerSet h2
  obtain ⟨a₃, ha₃, e₃⟩ := exists_of_mem_cornerSet h3
  -- Step 5: if `d > 0` the progression is `a₃, a₁, a₂`; if `d < 0` it is `a₂, a₁, a₃`.
  rcases hd.lt_or_gt with hneg | hpos
  · refine ⟨a₂, (-d).toNat, by omega, ha₂, ?_, ?_⟩
    · convert ha₁ using 1; omega
    · convert ha₃ using 1; omega
  · refine ⟨a₃, d.toNat, by omega, ha₃, ?_, ?_⟩
    · convert ha₁ using 1; omega
    · convert ha₂ using 1; omega

end Tau.roth_theorem_3ap
