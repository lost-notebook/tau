module

public import theorems.topology.general_topology.baire_category_theorem.Statement

public section

namespace Tau.baire_category_theorem

open Filter Topology Metric Set

/-- Step 1: inside any open ball `B(c, r)` and any open dense set `V` there is a closed ball of
radius at most `r / 2` lying in `B(c, r) ∩ V`. -/
theorem exists_closedBall_subset {X : Type} [MetricSpace X] {V : Set X} (hVo : IsOpen V)
    (hVd : Dense V) (c : X) {r : ℝ} (hr : 0 < r) :
    ∃ c' r', 0 < r' ∧ r' ≤ r / 2 ∧ closedBall c' r' ⊆ ball c r ∩ V := by
  -- `V` is dense, so it meets the open ball at some `y`.
  obtain ⟨y, hy⟩ := hVd.inter_open_nonempty (ball c r) isOpen_ball ⟨c, mem_ball_self hr⟩
  -- `B(c, r) ∩ V` is open, so it contains a ball `B(y, δ)`.
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 (isOpen_ball.inter hVo) y hy
  -- The closed ball of radius `min (δ / 2) (r / 2)` around `y` fits.
  refine ⟨y, min (δ / 2) (r / 2), by positivity, min_le_right _ _, ?_⟩
  exact (closedBall_subset_ball (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hδ))).trans
    hball

/-- Proof with nested closed balls: inside a given ball around `x`, choose closed balls
`B₁ ⊇ B₂ ⊇ ⋯` with `Bₙ₊₁ ⊆ Uₙ` and radii at least halving. Their centres form a Cauchy sequence,
whose limit lies in every ball, hence near `x` and in every `Uₙ`. -/
theorem nested_balls : statement := by
  intro X _ _ U hUo hUd
  -- To show density: every ball `B(x, ε)` meets the intersection.
  rw [Metric.dense_iff]
  intro x ε hε
  -- Step 1, for every `n` and every (centre, radius) pair.
  have hstep : ∀ (n : ℕ) (p : X × ℝ), ∃ q : X × ℝ, 0 < p.2 →
      0 < q.2 ∧ q.2 ≤ p.2 / 2 ∧ closedBall q.1 q.2 ⊆ ball p.1 p.2 ∩ U n := by
    intro n p
    by_cases hp : 0 < p.2
    · obtain ⟨c', r', h1, h2, h3⟩ := exists_closedBall_subset (hUo n) (hUd n) p.1 hp
      exact ⟨(c', r'), fun _ => ⟨h1, h2, h3⟩⟩
    · exact ⟨p, fun h => absurd h hp⟩
  choose F hF using hstep
  -- Step 2: the sequence of balls: `s 0 = (x, ε / 2)` and `s (n + 1) = F n (s n)`.
  let s : ℕ → X × ℝ := fun n => Nat.rec (x, ε / 2) (fun k p => F k p) n
  have s_zero : s 0 = (x, ε / 2) := rfl
  have s_succ : ∀ n, s (n + 1) = F n (s n) := fun n => rfl
  have hpos : ∀ n, 0 < (s n).2 := by
    intro n
    induction n with
    | zero =>
      simp only [s_zero]
      positivity
    | succ n ih =>
      rw [s_succ]
      exact (hF n (s n) ih).1
  have hrad : ∀ n, (s n).2 ≤ ε / 2 * (1 / 2) ^ n := by
    intro n
    induction n with
    | zero => simp [s_zero]
    | succ n ih =>
      rw [s_succ]
      calc (F n (s n)).2 ≤ (s n).2 / 2 := (hF n (s n) (hpos n)).2.1
        _ ≤ ε / 2 * (1 / 2) ^ n / 2 := by gcongr
        _ = ε / 2 * (1 / 2) ^ (n + 1) := by ring
  have hsub : ∀ n, closedBall (s (n + 1)).1 (s (n + 1)).2 ⊆ ball (s n).1 (s n).2 ∩ U n :=
    fun n => by
      rw [s_succ]
      exact (hF n (s n) (hpos n)).2.2
  -- Step 3: the closed balls are nested, so later centres lie in earlier balls.
  have hnest : ∀ n m, n ≤ m → closedBall (s m).1 (s m).2 ⊆ closedBall (s n).1 (s n).2 := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact Subset.rfl
    | succ m _ ih =>
      exact ((hsub m).trans (inter_subset_left.trans ball_subset_closedBall)).trans ih
  have hmem : ∀ n m, n ≤ m → (s m).1 ∈ closedBall (s n).1 (s n).2 := fun n m h =>
    hnest n m h (mem_closedBall_self (hpos m).le)
  -- Step 4: the centres form a Cauchy sequence, so they converge to some `z`.
  have hcauchy : CauchySeq (fun n => (s n).1) := by
    refine cauchySeq_of_le_geometric (1 / 2) (ε / 2) (by norm_num) fun n => ?_
    have := hmem n (n + 1) (Nat.le_succ n)
    rw [mem_closedBall, dist_comm] at this
    exact this.trans (hrad n)
  obtain ⟨z, hz⟩ := cauchySeq_tendsto_of_complete hcauchy
  -- Step 5: closed balls are closed, so `z` lies in every ball `s n`.
  have hzball : ∀ n, z ∈ closedBall (s n).1 (s n).2 := fun n =>
    isClosed_closedBall.mem_of_tendsto hz (eventually_atTop.2 ⟨n, fun m hm => hmem n m hm⟩)
  -- Step 6: so `z` is within `ε / 2` of `x`, and in every `U n`.
  refine ⟨z, ?_, ?_⟩
  · have h0 := hzball 0
    rw [s_zero, mem_closedBall] at h0
    rw [mem_ball]
    linarith
  · rw [mem_iInter]
    intro n
    exact ((hsub n) (hzball (n + 1))).2

end Tau.baire_category_theorem
