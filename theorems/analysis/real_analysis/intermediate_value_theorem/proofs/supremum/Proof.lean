module

public import theorems.analysis.real_analysis.intermediate_value_theorem.Statement

public section

namespace Tau.intermediate_value_theorem

/-- The increasing case, `f a ≤ y ≤ f b`, by the supremum argument: `c` is the least upper bound
of the set of points of `[a, b]` where `f` is at most `y`. -/
theorem exists_eq_of_le_of_le (f : ℝ → ℝ) (a b y : ℝ) (hab : a ≤ b)
    (hf : ContinuousOn f (Set.Icc a b)) (ha : f a ≤ y) (hb : y ≤ f b) :
    ∃ c ∈ Set.Icc a b, f c = y := by
  -- Step 1: the set `S` of points of `[a, b]` where `f` is at most `y`.
  set S : Set ℝ := {x | x ∈ Set.Icc a b ∧ f x ≤ y}
  have haS : a ∈ S := ⟨⟨le_rfl, hab⟩, ha⟩
  have hSne : S.Nonempty := ⟨a, haS⟩
  have hSbdd : BddAbove S := ⟨b, fun x hx => hx.1.2⟩
  -- Step 2: its least upper bound `c` exists (completeness) and lies in `[a, b]`.
  set c := sSup S
  have hac : a ≤ c := le_csSup hSbdd haS
  have hcb : c ≤ b := csSup_le hSne (fun x hx => hx.1.2)
  have hc : c ∈ Set.Icc a b := ⟨hac, hcb⟩
  -- `f` is continuous at `c`, written with `ε` and `δ`.
  have hcont := Metric.continuousWithinAt_iff.mp (hf c hc)
  refine ⟨c, hc, le_antisymm ?_ ?_⟩
  · -- Step 3: `f c ≤ y`. Otherwise `f > y` near `c`, but `S` has points just left of `c`.
    by_contra h
    rw [not_le] at h
    obtain ⟨δ, hδ, hδf⟩ := hcont (f c - y) (by linarith)
    obtain ⟨x, hxS, hx⟩ := exists_lt_of_lt_csSup hSne (show c - δ < c by linarith)
    have hxc : x ≤ c := le_csSup hSbdd hxS
    have hdist : dist x c < δ := by
      rw [Real.dist_eq, abs_lt]
      constructor <;> linarith
    have hfx := hδf hxS.1 hdist
    rw [Real.dist_eq, abs_lt] at hfx
    linarith [hxS.2, hfx.1]
  · -- Step 4: `y ≤ f c`. Otherwise `c < b` and `f < y` just right of `c`,
    -- which puts a point bigger than `c` into `S`.
    by_contra h
    rw [not_le] at h
    have hcb' : c < b := by
      rcases hcb.lt_or_eq with h' | h'
      · exact h'
      · rw [h'] at h
        linarith
    obtain ⟨δ, hδ, hδf⟩ := hcont (y - f c) (by linarith)
    set x := min b (c + δ / 2)
    have hcx : c < x := lt_min hcb' (by linarith)
    have hxc : x ≤ c + δ / 2 := min_le_right _ _
    have hx : x ∈ Set.Icc a b := ⟨by linarith, min_le_left _ _⟩
    have hdist : dist x c < δ := by
      rw [Real.dist_eq, abs_lt]
      constructor <;> linarith
    have hfx := hδf hx hdist
    rw [Real.dist_eq, abs_lt] at hfx
    have hxS : x ∈ S := ⟨hx, by linarith [hfx.2]⟩
    have hxc' : x ≤ c := le_csSup hSbdd hxS
    linarith

/-- Proof via the least upper bound: the increasing case is
`exists_eq_of_le_of_le`; the decreasing case follows by applying it to `-f` and `-y`. -/
theorem supremum : statement := by
  intro f a b y hab hf hy
  rcases hy with ⟨ha, hb⟩ | ⟨hb, ha⟩
  · exact exists_eq_of_le_of_le f a b y hab hf ha hb
  · -- Step 5: if `f b ≤ y ≤ f a`, then `-f a ≤ -y ≤ -f b`.
    obtain ⟨c, hc, hfc⟩ :=
      exists_eq_of_le_of_le (fun x => -f x) a b (-y) hab hf.neg (by linarith) (by linarith)
    exact ⟨c, hc, by simpa using hfc⟩

end Tau.intermediate_value_theorem
