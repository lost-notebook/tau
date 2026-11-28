module

public import theorems.topology.general_topology.banach_fixed_point_theorem.Statement

public section

namespace Tau.banach_fixed_point_theorem

open Filter Topology

/-- Step 1: consecutive iterates get closer geometrically:
`dist (Tⁿ x₀) (Tⁿ⁺¹ x₀) ≤ dist x₀ (T x₀) * Kⁿ`. -/
theorem dist_iterate_succ_le {X : Type} [MetricSpace X] (T : X → X) (K : ℝ) (hK0 : 0 ≤ K)
    (hT : ∀ x y, dist (T x) (T y) ≤ K * dist x y) (x₀ : X) (n : ℕ) :
    dist (T^[n] x₀) (T^[n + 1] x₀) ≤ dist x₀ (T x₀) * K ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply' T (n + 1)]
    calc dist (T (T^[n] x₀)) (T (T^[n + 1] x₀)) ≤ K * dist (T^[n] x₀) (T^[n + 1] x₀) := hT _ _
      _ ≤ K * (dist x₀ (T x₀) * K ^ n) := by gcongr
      _ = dist x₀ (T x₀) * K ^ (n + 1) := by ring

/-- Steps 2–4: from any starting point `x₀`, the iterates form a Cauchy sequence, converge (the
space is complete), and their limit is a fixed point (`T` is continuous). -/
theorem exists_fixed_tendsto {X : Type} [MetricSpace X] [CompleteSpace X] (T : X → X) (K : ℝ)
    (hK0 : 0 ≤ K) (hK1 : K < 1) (hT : ∀ x y, dist (T x) (T y) ≤ K * dist x y) (x₀ : X) :
    ∃ p, T p = p ∧ Tendsto (fun n => T^[n] x₀) atTop (𝓝 p) := by
  -- Step 2: the iterates form a Cauchy sequence, by the geometric bound of Step 1.
  have hcauchy : CauchySeq (fun n => T^[n] x₀) :=
    cauchySeq_of_le_geometric K (dist x₀ (T x₀)) hK1 fun n => by
      simpa using dist_iterate_succ_le T K hK0 hT x₀ n
  -- Step 3: the space is complete, so they converge to some `p`.
  obtain ⟨p, hp⟩ := cauchySeq_tendsto_of_complete hcauchy
  refine ⟨p, ?_, hp⟩
  -- Step 4: `T` is continuous, so `T (Tⁿ x₀) → T p`; but `T (Tⁿ x₀) = Tⁿ⁺¹ x₀ → p`.
  have hTc : Continuous T :=
    (LipschitzWith.of_dist_le_mul (K := ⟨K, hK0⟩) fun x y => hT x y).continuous
  have h1 : Tendsto (fun n => T (T^[n] x₀)) atTop (𝓝 (T p)) := (hTc.tendsto p).comp hp
  have h2 : Tendsto (fun n => T (T^[n] x₀)) atTop (𝓝 p) := by
    refine (hp.comp (tendsto_add_atTop_nat 1)).congr fun n => ?_
    simp [Function.comp, Function.iterate_succ_apply']
  exact tendsto_nhds_unique h1 h2

/-- Proof by iteration: the iterates `Tⁿ x₀` form a Cauchy sequence, whose limit is a fixed point;
two fixed points `p`, `q` satisfy `dist p q ≤ K * dist p q`, so they are equal. -/
theorem iteration : statement := by
  intro X _ _ _ T K hK0 hK1 hT
  -- Step 5: uniqueness: `dist q p = dist (T q) (T p) ≤ K * dist q p` forces `dist q p = 0`.
  have huniq : ∀ p q, T p = p → T q = q → q = p := by
    intro p q hp hq
    have h := hT q p
    rw [hp, hq] at h
    have hd : dist q p ≤ 0 := by nlinarith [dist_nonneg (x := q) (y := p)]
    exact dist_le_zero.1 hd
  -- Existence: start the iteration at any point of the nonempty space.
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨p, hp, -⟩ := exists_fixed_tendsto T K hK0 hK1 hT x₀
  refine ⟨p, hp, fun q hq => huniq p q hp hq, fun y₀ => ?_⟩
  -- Step 6: from any other start `y₀` the iterates converge to a fixed point, which is `p`.
  obtain ⟨p', hp', hlim⟩ := exists_fixed_tendsto T K hK0 hK1 hT y₀
  rwa [huniq p p' hp hp'] at hlim

end Tau.banach_fixed_point_theorem
