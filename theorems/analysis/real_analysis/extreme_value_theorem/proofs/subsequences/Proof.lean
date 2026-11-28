module

public import theorems.analysis.real_analysis.extreme_value_theorem.Statement
public import theorems.analysis.real_analysis.bolzano_weierstrass.proofs.peak_points.Proof

public section

namespace Tau.extreme_value_theorem

open Filter Topology

/-- A sequence of points of `[a, b]` has a subsequence converging to a point of `[a, b]`, and
along it the values of a function continuous on `[a, b]` converge to the value at that point.
This is the library's Bolzano–Weierstrass theorem, plus the fact that `[a, b]` is closed. -/
theorem exists_subseq_tendsto (f : ℝ → ℝ) (a b : ℝ) (hf : ContinuousOn f (Set.Icc a b))
    (x : ℕ → ℝ) (hx : ∀ n, x n ∈ Set.Icc a b) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ p ∈ Set.Icc a b,
      Tendsto (fun k => f (x (φ k))) atTop (𝓝 (f p)) := by
  -- The sequence is bounded: `|x n| ≤ |a| + |b|`.
  have hbound : ∃ M : ℝ, ∀ n, |x n| ≤ M := by
    refine ⟨|a| + |b|, fun n => ?_⟩
    have h1 := (hx n).1
    have h2 := (hx n).2
    rw [abs_le]
    constructor
    · linarith [neg_abs_le a, abs_nonneg b]
    · linarith [le_abs_self b, abs_nonneg a]
  -- Bolzano–Weierstrass gives a convergent subsequence.
  obtain ⟨φ, hφ, p, hp⟩ := Tau.bolzano_weierstrass.peak_points x hbound
  -- Its limit lies in `[a, b]`, because `[a, b]` is closed.
  have hpI : p ∈ Set.Icc a b :=
    isClosed_Icc.mem_of_tendsto hp (Eventually.of_forall fun k => hx (φ k))
  refine ⟨φ, hφ, p, hpI, ?_⟩
  -- By continuity at `p`, the values converge to `f p`.
  have hwithin : Tendsto (x ∘ φ) atTop (𝓝[Set.Icc a b] p) :=
    tendsto_nhdsWithin_iff.mpr ⟨hp, Eventually.of_forall fun k => hx (φ k)⟩
  exact (hf p hpI).tendsto.comp hwithin

/-- Boundedness theorem: a function continuous on `[a, b]` is bounded above there. -/
theorem bddAbove_image (f : ℝ → ℝ) (a b : ℝ) (hf : ContinuousOn f (Set.Icc a b)) :
    BddAbove (f '' Set.Icc a b) := by
  -- Step 1: otherwise, for each `n` there is `x n` in `[a, b]` with `f (x n) > n`.
  by_contra hnot
  have hbig : ∀ n : ℕ, ∃ y ∈ Set.Icc a b, (n : ℝ) < f y := by
    intro n
    by_contra h
    push Not at h
    exact hnot ⟨n, by rintro _ ⟨y, hy, rfl⟩; exact h y hy⟩
  choose x hx hfx using hbig
  -- Step 2: along a subsequence `x (φ k)`, the values `f (x (φ k))` converge to some `f p`.
  obtain ⟨φ, hφ, p, -, hlim⟩ := exists_subseq_tendsto f a b hf x hx
  -- Step 3: but `f (x (φ k)) > φ k ≥ k`, so they grow beyond `f p + 1`. Contradiction.
  have h1 : ∀ᶠ k in atTop, f (x (φ k)) < f p + 1 := hlim.eventually_lt_const (by linarith)
  have h2 : ∀ᶠ k : ℕ in atTop, f p + 1 ≤ (k : ℝ) :=
    tendsto_natCast_atTop_atTop.eventually_ge_atTop _
  obtain ⟨k, hk1, hk2⟩ := (h1.and h2).exists
  have hk3 : (k : ℝ) ≤ φ k := by exact_mod_cast hφ.id_le k
  linarith [hfx (φ k)]

/-- A function continuous on `[a, b]`, with `a ≤ b`, has a largest value there. -/
theorem exists_max (f : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Set.Icc a b)) :
    ∃ c ∈ Set.Icc a b, ∀ x ∈ Set.Icc a b, f x ≤ f c := by
  -- Step 4: the least upper bound `s` of the values of `f` on `[a, b]`.
  have hne : (f '' Set.Icc a b).Nonempty := ⟨f a, a, ⟨le_rfl, hab⟩, rfl⟩
  have hbdd := bddAbove_image f a b hf
  set s := sSup (f '' Set.Icc a b)
  -- Step 5: points `x n` of `[a, b]` with `s - 1 / (n + 1) < f (x n) ≤ s`.
  have hclose : ∀ n : ℕ, ∃ y ∈ Set.Icc a b, s - 1 / ((n : ℝ) + 1) < f y := by
    intro n
    have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    obtain ⟨_, ⟨y, hy, rfl⟩, hlt⟩ := exists_lt_of_lt_csSup hne (show s - 1 / ((n : ℝ) + 1) < s
      by linarith)
    exact ⟨y, hy, hlt⟩
  choose x hx hfx using hclose
  have hle : ∀ n, f (x n) ≤ s := fun n => le_csSup hbdd ⟨x n, hx n, rfl⟩
  -- Step 6: a subsequence `x (φ k)` converges to a point `c` of `[a, b]`,
  -- and `f (x (φ k))` converges to `f c`.
  obtain ⟨φ, hφ, c, hc, hlim⟩ := exists_subseq_tendsto f a b hf x hx
  -- Step 7: `f (x (φ k))` also converges to `s`, squeezed between `s - 1 / (φ k + 1)` and `s`.
  have hlow : Tendsto (fun k => s - 1 / ((φ k : ℝ) + 1)) atTop (𝓝 s) := by
    have h0 : Tendsto (fun k => 1 / ((φ k : ℝ) + 1)) atTop (𝓝 0) :=
      tendsto_one_div_add_atTop_nhds_zero_nat.comp hφ.tendsto_atTop
    simpa using (tendsto_const_nhds (x := s)).sub h0
  have hlim_s : Tendsto (fun k => f (x (φ k))) atTop (𝓝 s) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le hlow tendsto_const_nhds
      (fun k => (hfx (φ k)).le) (fun k => hle (φ k))
  -- Step 8: limits are unique, so `f c = s`, and `s` is the largest value.
  have hfc : f c = s := tendsto_nhds_unique hlim hlim_s
  exact ⟨c, hc, fun y hy => hfc ▸ le_csSup hbdd ⟨y, hy, rfl⟩⟩

/-- Proof with sequences and the Bolzano–Weierstrass theorem: the maximum is the limit of a
subsequence of points where `f` comes closer and closer to its least upper bound; the minimum is
the maximum of `-f`. -/
theorem subsequences : statement := by
  intro f a b hab hf
  refine ⟨exists_max f a b hab hf, ?_⟩
  -- Step 9: the smallest value of `f` is the largest value of `-f`.
  obtain ⟨d, hd, hmax⟩ := exists_max (fun x => -f x) a b hab hf.neg
  exact ⟨d, hd, fun x hx => by linarith [hmax x hx]⟩

end Tau.extreme_value_theorem
