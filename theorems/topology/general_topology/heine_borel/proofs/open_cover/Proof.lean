module

public import theorems.topology.general_topology.heine_borel.Statement

public section

namespace Tau.heine_borel

/-- Proof with open covers: given an open cover of `[a, b]`, let `c` be the least upper bound
of the points `x` such that `[a, x]` is covered by finitely many of the sets. An open set of
the cover around `c` shows that `c` is `b` and that `[a, b]` itself is finitely covered. -/
theorem open_cover : statement := by
  intro a b
  -- An empty interval is compact.
  rcases lt_or_ge b a with hba | hab
  · rw [Set.Icc_eq_empty_of_lt hba]
    exact isCompact_empty
  -- Step 1: take any cover of `[a, b]` by open sets `U i`.
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcover
  classical
  -- Step 2: the set `S` of "good" points `x` of `[a, b]`: `[a, x]` is covered by finitely many
  -- of the `U i`.
  set S : Set ℝ :=
    {x | x ∈ Set.Icc a b ∧ ∃ t : Finset ι, Set.Icc a x ⊆ ⋃ i ∈ t, U i}
  have haS : a ∈ S := by
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp (hcover ⟨le_rfl, hab⟩)
    refine ⟨⟨le_rfl, hab⟩, {i}, ?_⟩
    intro z hz
    have hza : z = a := le_antisymm hz.2 hz.1
    rw [hza]
    simpa using hi
  have hSne : S.Nonempty := ⟨a, haS⟩
  have hSbdd : BddAbove S := ⟨b, fun x hx => hx.1.2⟩
  -- Step 3: its least upper bound `c` lies in `[a, b]`.
  set c := sSup S
  have hac : a ≤ c := le_csSup hSbdd haS
  have hcb : c ≤ b := csSup_le hSne fun x hx => hx.1.2
  -- Step 4: `c` lies in some open `U j`, which contains all points closer than `ε` to `c`.
  obtain ⟨j, hj⟩ := Set.mem_iUnion.mp (hcover ⟨hac, hcb⟩)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hU j) c hj
  -- Step 5: a good point `x` with `c - ε < x`, and finitely many sets `t` covering `[a, x]`.
  obtain ⟨x, hxS, hcx⟩ := exists_lt_of_lt_csSup hSne (show c - ε < c by linarith)
  obtain ⟨t, ht⟩ := hxS.2
  have hxc : x ≤ c := le_csSup hSbdd hxS
  -- Step 6: adding `U j` to them covers `[a, y]` with `y = min b (c + ε / 2)`.
  set y := min b (c + ε / 2)
  have hcover_y : Set.Icc a y ⊆ ⋃ i ∈ insert j t, U i := by
    intro z hz
    simp only [Set.mem_iUnion, Finset.mem_insert, exists_prop]
    by_cases hzx : z ≤ x
    · obtain ⟨i, hi, hzi⟩ := Set.mem_iUnion₂.mp (ht ⟨hz.1, hzx⟩)
      exact ⟨i, Or.inr hi, hzi⟩
    · push Not at hzx
      refine ⟨j, Or.inl rfl, hball ?_⟩
      have hzy : z ≤ c + ε / 2 := hz.2.trans (min_le_right _ _)
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith
  have hya : a ≤ y := le_min hab (by linarith)
  have hyS : y ∈ S := ⟨⟨hya, min_le_left _ _⟩, insert j t, hcover_y⟩
  -- Step 7: so `y` is good and `y ≤ c`; this forces `c = b` and `y = b`.
  have hyc : y ≤ c := le_csSup hSbdd hyS
  have hcb' : c = b := by
    by_contra hne
    have hlt : c < b := lt_of_le_of_ne hcb hne
    have : c < y := lt_min hlt (by linarith)
    linarith
  have hyb : y = b := by
    show min b (c + ε / 2) = b
    rw [hcb']
    exact min_eq_left (by linarith)
  -- Step 8: `[a, b] = [a, y]` is covered by the finitely many sets `insert j t`.
  exact ⟨insert j t, hyb ▸ hcover_y⟩

end Tau.heine_borel
