module

public import theorems.combinatorics.combinatorial_structures.hall_marriage_theorem.Statement

public section

namespace Tau.hall_marriage_theorem

open Finset

variable {ι α : Type} [DecidableEq ι] [DecidableEq α]

/-- Step 3, first part: suppose the family `t` satisfies Hall's condition, and the family obtained
by replacing the set `t i₀` with `X` violates it on the index set `A`. Then `i₀ ∈ A`, and the sets
`t i` for `i ∈ A ∖ {i₀}`, together with `X`, have fewer than `|A|` elements in all. -/
private lemma violation {t : ι → Finset α} (ht : ∀ s : Finset ι, #s ≤ #(s.biUnion t)) {i₀ : ι}
    {X : Finset α} {A : Finset ι} (hA : #(A.biUnion (Function.update t i₀ X)) < #A) :
    i₀ ∈ A ∧ #((A.erase i₀).biUnion t ∪ X) < #A := by
  have hsub : ∀ i ∈ A, i ≠ i₀ → Function.update t i₀ X i = t i := fun i _ hi =>
    Function.update_of_ne hi _ _
  by_cases hi₀ : i₀ ∈ A
  · refine ⟨hi₀, lt_of_le_of_lt (card_le_card ?_) hA⟩
    intro a ha
    rw [mem_union, mem_biUnion] at ha
    rw [mem_biUnion]
    rcases ha with ⟨i, hi, hai⟩ | ha
    · exact ⟨i, mem_of_mem_erase hi, by rwa [hsub i (mem_of_mem_erase hi) (ne_of_mem_erase hi)]⟩
    · exact ⟨i₀, hi₀, by rwa [Function.update_self]⟩
  · exfalso
    have heq : A.biUnion (Function.update t i₀ X) = A.biUnion t :=
      biUnion_congr rfl fun i hi => hsub i hi (fun h => hi₀ (h ▸ hi))
    have hle := ht A
    rw [heq] at hA
    omega

/-- Step 3: if `t` satisfies Hall's condition and `a₁ ≠ a₂`, then removing `a₁` from `t i₀`, or
removing `a₂` from it, keeps Hall's condition. -/
private lemma shrink {t : ι → Finset α} (ht : ∀ s : Finset ι, #s ≤ #(s.biUnion t)) {i₀ : ι}
    {a₁ a₂ : α} (hne : a₁ ≠ a₂) :
    (∀ s : Finset ι, #s ≤ #(s.biUnion (Function.update t i₀ ((t i₀).erase a₁)))) ∨
      (∀ s : Finset ι, #s ≤ #(s.biUnion (Function.update t i₀ ((t i₀).erase a₂)))) := by
  -- Suppose both removals break Hall's condition, on index sets `A₁` and `A₂`.
  by_contra! h
  obtain ⟨⟨A₁, hA₁⟩, ⟨A₂, hA₂⟩⟩ := h
  obtain ⟨hi₁, hU₁⟩ := violation ht hA₁
  obtain ⟨hi₂, hU₂⟩ := violation ht hA₂
  set B₁ := A₁.erase i₀
  set B₂ := A₂.erase i₀
  set U₁ := B₁.biUnion t ∪ (t i₀).erase a₁
  set U₂ := B₂.biUnion t ∪ (t i₀).erase a₂
  have hB₁ : #A₁ = #B₁ + 1 := (card_erase_add_one hi₁).symm
  have hB₂ : #A₂ = #B₂ + 1 := (card_erase_add_one hi₂).symm
  -- The union `U₁ ∪ U₂` contains all the sets of `B₁ ∪ B₂` and all of `t i₀`.
  have hunion : (insert i₀ (B₁ ∪ B₂)).biUnion t ⊆ U₁ ∪ U₂ := by
    intro a ha
    simp only [biUnion_insert, mem_union, union_biUnion] at ha
    simp only [U₁, U₂, mem_union, mem_erase]
    rcases ha with ha | ha | ha
    · by_cases h : a = a₁
      · exact Or.inr (Or.inr ⟨h ▸ hne, ha⟩)
      · exact Or.inl (Or.inr ⟨h, ha⟩)
    · exact Or.inl (Or.inl ha)
    · exact Or.inr (Or.inl ha)
  -- The intersection `U₁ ∩ U₂` contains all the sets of `B₁ ∩ B₂`.
  have hinter : (B₁ ∩ B₂).biUnion t ⊆ U₁ ∩ U₂ := by
    intro a ha
    rw [mem_biUnion] at ha
    obtain ⟨i, hi, hai⟩ := ha
    rw [mem_inter] at hi
    simp only [U₁, U₂, mem_inter, mem_union, mem_biUnion]
    exact ⟨Or.inl ⟨i, hi.1, hai⟩, Or.inl ⟨i, hi.2, hai⟩⟩
  -- Count: Hall's condition for `{i₀} ∪ B₁ ∪ B₂` and for `B₁ ∩ B₂`, and
  -- `|U₁ ∪ U₂| + |U₁ ∩ U₂| = |U₁| + |U₂|`, contradict `|U₁| ≤ |B₁|` and `|U₂| ≤ |B₂|`.
  have hi₀ : i₀ ∉ B₁ ∪ B₂ := by simp [B₁, B₂]
  have h1 := ht (insert i₀ (B₁ ∪ B₂))
  rw [card_insert_of_notMem hi₀] at h1
  have h2 := ht (B₁ ∩ B₂)
  have h3 := card_le_card hunion
  have h4 := card_le_card hinter
  have h5 := card_union_add_card_inter U₁ U₂
  have h6 := card_union_add_card_inter B₁ B₂
  omega

/-- Steps 2–4: Hall's condition gives a one-to-one choice of representatives, by strong induction
on the total size `n = ∑ |t i|` of the sets. -/
private lemma exists_of_hall [Fintype ι] :
    ∀ (n : ℕ) (t : ι → Finset α), ∑ i, #(t i) = n → (∀ s : Finset ι, #s ≤ #(s.biUnion t)) →
      ∃ f : ι → α, Function.Injective f ∧ ∀ i, f i ∈ t i := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro t hn ht
  by_cases hsmall : ∀ i, #(t i) ≤ 1
  · -- Step 2: no set has two elements. By Hall's condition for `{i}`, each set has exactly
    -- one element, and by Hall's condition for `{i, j}` these elements are all different.
    have hone : ∀ i, ∃ a, t i = {a} := fun i => by
      have := ht {i}
      rw [singleton_biUnion, card_singleton] at this
      exact card_eq_one.mp (le_antisymm (hsmall i) this)
    choose f hf using hone
    refine ⟨f, fun i j hij => ?_, fun i => by rw [hf i]; exact mem_singleton_self _⟩
    by_contra hne
    have h := ht {i, j}
    rw [card_pair hne, biUnion_insert, singleton_biUnion, hf i, hf j, hij, union_self,
      card_singleton] at h
    omega
  · -- Step 3: some set `t i₀` has two different elements `a₁ ≠ a₂`; one of them can be dropped.
    push Not at hsmall
    obtain ⟨i₀, hi₀⟩ := hsmall
    obtain ⟨a₁, h₁, a₂, h₂, hne⟩ := one_lt_card.mp hi₀
    have key : ∀ a ∈ t i₀, (∀ s : Finset ι,
        #s ≤ #(s.biUnion (Function.update t i₀ ((t i₀).erase a)))) →
        ∃ f : ι → α, Function.Injective f ∧ ∀ i, f i ∈ t i := by
      intro a ha hall
      -- Step 4: the smaller family has a smaller total size, so induction gives representatives
      -- for it; they also work for `t`, since the new sets are inside the old ones.
      have hlt : ∑ i, #(Function.update t i₀ ((t i₀).erase a) i) < n := by
        rw [← hn]
        apply sum_lt_sum
        · intro i _
          rcases eq_or_ne i i₀ with rfl | h
          · rw [Function.update_self]; exact card_erase_le
          · rw [Function.update_of_ne h]
        · exact ⟨i₀, mem_univ _, by rw [Function.update_self, card_erase_of_mem ha]; omega⟩
      obtain ⟨f, hf, hft⟩ := ih _ hlt _ rfl hall
      refine ⟨f, hf, fun i => ?_⟩
      have := hft i
      rcases eq_or_ne i i₀ with rfl | h
      · rw [Function.update_self] at this; exact mem_of_mem_erase this
      · rwa [Function.update_of_ne h] at this
    rcases shrink ht hne with h | h
    · exact key a₁ h₁ h
    · exact key a₂ h₂ h

/-- Proof by shrinking the sets one element at a time, keeping Hall's condition, until every set
has a single element. -/
theorem shrinking_sets : statement := by
  intro ι α _ _ t
  classical
  constructor
  · -- Steps 2–4: Hall's condition is enough.
    exact exists_of_hall _ t rfl
  · -- Step 1: Hall's condition is necessary: `f` maps `s` one-to-one into the union.
    rintro ⟨f, hf, hft⟩ s
    calc #s = #(s.image f) := (card_image_of_injective s hf).symm
      _ ≤ #(s.biUnion t) := card_le_card fun a ha => by
          obtain ⟨i, hi, rfl⟩ := mem_image.mp ha
          exact mem_biUnion.mpr ⟨i, hi, hft i⟩

end Tau.hall_marriage_theorem
