module

public import theorems.combinatorics.enumerative_combinatorics.pascal_rule.Statement

public section

namespace Tau.pascal_rule

/-- Proof by splitting the `(k+1)`-element subsets of `{0, …, n}` into those that leave out
the newest element `n` and those that contain it. -/
theorem split_by_new_element : statement := by
  intro n k
  -- Step 1: {0, …, n} is {0, …, n−1} with the new element n added, and n is not in it.
  have hn : n ∉ Finset.range n := Finset.notMem_range_self
  rw [Finset.range_add_one]
  -- Step 2: a (k+1)-element subset either leaves n out (it is a (k+1)-element subset of
  -- {0, …, n−1}) or contains n (it is a k-element subset of {0, …, n−1} with n added).
  rw [Finset.powersetCard_succ_insert hn]
  -- Step 3: no subset is in both groups: those in the second group contain n,
  -- those in the first don't.
  have disjoint : Disjoint ((Finset.range n).powersetCard (k + 1))
      (((Finset.range n).powersetCard k).image (insert n)) := by
    rw [Finset.disjoint_left]
    intro t ht ht'
    obtain ⟨u, -, rfl⟩ := Finset.mem_image.mp ht'
    exact hn ((Finset.mem_powersetCard.mp ht).1 (Finset.mem_insert_self n u))
  -- Step 4: adding n to different k-element subsets gives different results, so the second
  -- group has as many subsets as there are k-element subsets of {0, …, n−1}.
  have one_to_one :
      Set.InjOn (insert n) (((Finset.range n).powersetCard k : Finset (Finset ℕ)) :
        Set (Finset ℕ)) := by
    intro u hu v hv huv
    have hnu : n ∉ u := fun h => hn ((Finset.mem_powersetCard.mp hu).1 h)
    have hnv : n ∉ v := fun h => hn ((Finset.mem_powersetCard.mp hv).1 h)
    rw [← Finset.erase_insert hnu, ← Finset.erase_insert hnv]
    exact congrArg (fun w => w.erase n) huv
  -- Step 5: count the two groups and add.
  rw [Finset.card_union_of_disjoint disjoint, Finset.card_image_of_injOn one_to_one,
    add_comm]

end Tau.pascal_rule
