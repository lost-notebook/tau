module

public import theorems.combinatorics.combinatorial_structures.cauchy_davenport.Statement

public section

open scoped Pointwise

namespace Tau.cauchy_davenport

open Finset

/-- Step 3: if adding a nonzero `b` maps `A` into itself, then `A` is everything. -/
private lemma eq_univ_of_add_subset {p : ℕ} [Fact p.Prime] {A : Finset (ZMod p)} {b : ZMod p}
    (hb : b ≠ 0) (hA : A.Nonempty) (h : ∀ a ∈ A, a + b ∈ A) : A = univ := by
  obtain ⟨a, ha⟩ := hA
  -- `a + k b ∈ A` for every natural number `k`.
  have hk : ∀ k : ℕ, a + k * b ∈ A := by
    intro k
    induction k with
    | zero => simpa using ha
    | succ k ih =>
      have := h _ ih
      rwa [Nat.cast_succ, add_one_mul, ← add_assoc]
  -- Every `x` is `a + k b` with `k = (x - a) / b`.
  refine eq_univ_of_forall fun x => ?_
  have := hk ((x - a) / b).val
  rwa [ZMod.natCast_zmod_val, div_mul_cancel₀ _ hb, add_sub_cancel] at this

/-- The theorem, by strong induction on `|B|`. -/
private lemma main {p : ℕ} [Fact p.Prime] (n : ℕ) :
    ∀ A B : Finset (ZMod p), B.card = n → A.Nonempty → B.Nonempty →
      min p (A.card + B.card - 1) ≤ (A + B).card := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro A B hn hA hB
  -- Step 1: if `A + B` is everything, we are done.
  by_cases hfull : A + B = univ
  · rw [hfull, card_univ, ZMod.card]; exact min_le_left _ _
  -- Step 2: `|B| = 1`.
  obtain ⟨b₀, hb₀⟩ := hB
  by_cases h1 : B.card ≤ 1
  · have hB1 : B = {b₀} := eq_singleton_iff_unique_mem.mpr
      ⟨hb₀, fun x hx => card_le_one.mp h1 x hx b₀ hb₀⟩
    subst hB1
    rw [card_add_singleton, card_singleton, Nat.add_sub_cancel]
    exact min_le_right _ _
  -- Step 3: there are `e ∈ A` and `b ∈ B` with `b + (e - b₀) ∉ A`.
  have hex : ∃ e ∈ A, ∃ b ∈ B, b + (e - b₀) ∉ A := by
    by_contra hno
    push Not at hno
    obtain ⟨b, hb, hbb₀⟩ := exists_mem_ne (by omega : 1 < B.card) b₀
    have hAuniv : A = univ := eq_univ_of_add_subset (sub_ne_zero.mpr hbb₀) hA fun a ha => by
      have := hno a ha b hb
      rwa [show b + (a - b₀) = a + (b - b₀) by ring] at this
    apply hfull
    rw [eq_univ_iff_forall]
    intro x
    rw [mem_add]
    exact ⟨x - b₀, by rw [hAuniv]; exact mem_univ _, b₀, hb₀, by ring⟩
  obtain ⟨e, he, b, hb, hbe⟩ := hex
  -- Step 4: the transform `A' = A ∪ (B + c)`, `B' = {b ∈ B | b + c ∈ A}` with `c = e - b₀`.
  set c := e - b₀ with hc
  set A' := A ∪ B.image (· + c) with hA'
  set B' := B.filter (fun x => x + c ∈ A) with hB'
  have hb₀' : b₀ ∈ B' := mem_filter.mpr ⟨hb₀, by rw [hc]; simpa using he⟩
  have hB'lt : B'.card < B.card :=
    card_lt_card ⟨filter_subset _ _, fun h => hbe (mem_filter.mp (h hb)).2⟩
  -- The sizes add up to the same total: `|A'| + |B'| = |A| + |B|`.
  have hinter : A ∩ B.image (· + c) = B'.image (· + c) := by
    ext x; simp only [mem_inter, mem_image, mem_filter, hB']; constructor
    · rintro ⟨hx, y, hy, rfl⟩; exact ⟨y, ⟨hy, hx⟩, rfl⟩
    · rintro ⟨y, ⟨hy, hyA⟩, rfl⟩; exact ⟨hyA, y, hy, rfl⟩
  have hsum : A'.card + B'.card = A.card + B.card := by
    have h := card_union_add_card_inter A (B.image (· + c))
    rw [hinter, card_image_of_injective _ (add_left_injective c),
      card_image_of_injective _ (add_left_injective c)] at h
    omega
  -- Step 5: `A' + B' ⊆ A + B`.
  have hsub : A' + B' ⊆ A + B := by
    intro x hx
    obtain ⟨a', ha', b', hb', rfl⟩ := mem_add.mp hx
    obtain ⟨hb'B, hb'A⟩ := mem_filter.mp hb'
    rcases mem_union.mp ha' with ha' | ha'
    · exact add_mem_add ha' hb'B
    · obtain ⟨y, hy, rfl⟩ := mem_image.mp ha'
      rw [show y + c + b' = (b' + c) + y by ring]
      exact add_mem_add hb'A hy
  -- Step 6: apply the induction hypothesis to the smaller `B'`.
  have := ih _ (hn ▸ hB'lt) A' B' rfl (hA.mono subset_union_left) ⟨b₀, hb₀'⟩
  rw [hsum] at this
  exact this.trans (card_le_card hsub)

/-- Davenport's proof: induction on `|B|` with the Davenport transform. -/
theorem davenport_transform : statement := by
  intro p hp A B hA hB
  have : Fact p.Prime := ⟨hp⟩
  exact main _ A B rfl hA hB

end Tau.cauchy_davenport
