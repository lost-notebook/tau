module

public import theorems.foundations.set_theory.card_powerset.Statement

public section

namespace LeanBook.card_powerset

/-- Proof by induction on the set: adding one new element doubles the
number of subsets. -/
theorem add_one_element : statement := by
  intro α s
  classical
  induction s using Finset.induction_on with
  | empty =>
    -- Step 1: the empty set has exactly one subset (itself), and 2 ^ 0 = 1.
    simp
  | insert a s ha ih =>
    -- Step 2: every subset of s ∪ {a} either leaves a out (it is a subset of s)
    -- or contains a (it is a subset of s with a added).
    rw [Finset.powerset_insert]
    -- Step 3: no subset is in both groups: those in the second group contain a,
    -- those in the first don't (a is not in s).
    have disjoint : Disjoint s.powerset (s.powerset.image (insert a)) := by
      rw [Finset.disjoint_left]
      intro t ht ht'
      obtain ⟨u, -, rfl⟩ := Finset.mem_image.mp ht'
      exact ha (Finset.mem_powerset.mp ht (Finset.mem_insert_self a u))
    -- Step 4: adding a to different subsets of s gives different results,
    -- so the second group has as many subsets as the first.
    have one_to_one : Set.InjOn (insert a) (s.powerset : Set (Finset α)) := by
      intro u hu v hv huv
      have hau : a ∉ u := fun h => ha (Finset.mem_powerset.mp hu h)
      have hav : a ∉ v := fun h => ha (Finset.mem_powerset.mp hv h)
      rw [← Finset.erase_insert hau, ← Finset.erase_insert hav]
      exact congrArg (fun w => w.erase a) huv
    -- Step 5: count. Both groups have 2 ^ |s| subsets, and s ∪ {a} has |s| + 1
    -- elements, so the total is 2 ^ |s| + 2 ^ |s| = 2 ^ (|s| + 1).
    rw [Finset.card_union_of_disjoint disjoint, Finset.card_image_of_injOn one_to_one, ih,
      Finset.card_insert_of_notMem ha, pow_succ]
    ring

end LeanBook.card_powerset
