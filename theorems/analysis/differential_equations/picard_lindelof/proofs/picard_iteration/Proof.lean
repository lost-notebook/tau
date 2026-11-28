module

public import theorems.analysis.differential_equations.picard_lindelof.Statement
public import theorems.topology.general_topology.banach_fixed_point_theorem.proofs.iteration.Proof

public section

namespace Tau.picard_lindelof

open Set Metric ODE
open scoped NNReal

/-- Proof by Picard iteration: solutions are the fixed points of the Picard map
`T γ (t) = x₀ + ∫_{t₀}^t f(s, γ(s)) ds` on a complete space of curves. Some iterate `Tⁿ` is a
contraction, so the library's Banach fixed-point theorem gives a unique fixed point of `Tⁿ`, which
is also fixed by `T`; it solves the equation. Uniqueness comes from Gronwall's inequality. -/
theorem picard_iteration : statement := by
  intro E _ _ _ f t₀ x₀ ε a L K hε ha hK hlip hcont hbound hLε
  have ht₀ : t₀ ∈ Icc (t₀ - ε) (t₀ + ε) := ⟨by linarith, by linarith⟩
  have hL : 0 ≤ L := (norm_nonneg _).trans (hbound t₀ ht₀ x₀ (mem_closedBall_self ha))
  -- Mathlib's structures use non-negative reals for `a`, `K` and `L`.
  lift a to ℝ≥0 using ha
  lift K to ℝ≥0 using hK
  lift L to ℝ≥0 using hL
  -- Step 1: the hypotheses, in Mathlib's form `IsPicardLindelof` (with initial radius `0`:
  -- we start exactly at `x₀`).
  have hf : IsPicardLindelof f (tmin := t₀ - ε) (tmax := t₀ + ε) ⟨t₀, ht₀⟩ x₀ a 0 L K :=
    { lipschitzOnWith := fun t ht => LipschitzOnWith.of_dist_le_mul fun x hx y hy => by
        simpa [dist_eq_norm] using hlip t ht x hx y hy
      continuousOn := fun x hx => hcont x hx
      norm_le := fun t ht x hx => hbound t ht x hx
      mul_max_le := by
        have : max (t₀ + ε - t₀) (t₀ - (t₀ - ε)) = ε := by
          rw [show t₀ + ε - t₀ = ε by ring, show t₀ - (t₀ - ε) = ε by ring, max_self]
        simp only [NNReal.coe_zero, sub_zero]
        rw [this]
        exact hLε }
  have hx0 : x₀ ∈ closedBall x₀ ((0 : ℝ≥0) : ℝ) := mem_closedBall_self le_rfl
  -- Step 2: the space `FunSpace` of `L`-Lipschitz curves on `I` starting at `x₀` (a complete
  -- metric space with the sup distance), and the Picard map `T` on it.
  set T := FunSpace.next hf hx0
  -- Step 3: some iterate `Tⁿ` is a contraction, with constant `C < 1`.
  obtain ⟨n, C, hC⟩ := FunSpace.exists_contractingWith_iterate_next hf
  have hTn := hC x₀ hx0
  -- Step 4: the library's Banach fixed-point theorem gives a unique fixed point `α` of `Tⁿ`.
  obtain ⟨α, hα, huniq, -⟩ := Tau.banach_fixed_point_theorem.iteration _ (T^[n]) C C.2 hTn.1
    (fun x y => hTn.2.dist_le_mul x y)
  -- Step 5: `T α` is also fixed by `Tⁿ`, since `Tⁿ (T α) = T (Tⁿ α) = T α`; so `T α = α`.
  have hTα : T α = α := by
    apply huniq
    rw [← Function.iterate_succ_apply T n α, Function.iterate_succ_apply', hα]
  -- Step 6: the fixed point, extended to all of `ℝ` (`compProj`), solves the problem: it stays
  -- in the ball, it starts at `x₀`, and by the fundamental theorem of calculus its derivative
  -- is `f t (α t)`.
  set I := Icc (t₀ - ε) (t₀ + ε) with hI
  have hsol : ∀ t ∈ I, α.compProj t ∈ closedBall x₀ a ∧
      HasDerivWithinAt α.compProj (f t (α.compProj t)) I t := by
    intro t ht
    refine ⟨α.compProj_mem_closedBall hf.mul_max_le, ?_⟩
    apply hasDerivWithinAt_picard_Icc ht₀ hf.continuousOn_uncurry
      α.continuous_compProj.continuousOn (fun _ _ ↦ α.compProj_mem_closedBall hf.mul_max_le)
      x₀ ht |>.congr_of_mem _ ht
    intro t' ht'
    nth_rw 1 [← hTα]
    rw [FunSpace.compProj_of_mem ht', FunSpace.next_apply]
  have hinit : α.compProj t₀ = x₀ := by
    have h := FunSpace.compProj_val (α := α) (t := (⟨t₀, ht₀⟩ : I))
    simp only at h
    rw [h, ← hTα, FunSpace.next_apply₀]
  -- Step 7: uniqueness. A solution on `I` is continuous, and has one-sided derivatives inside
  -- `I`; Gronwall's inequality (Mathlib) on `[t₀, t₀ + ε]` and on `[t₀ - ε, t₀]` shows that two
  -- solutions in the ball with the same initial value agree.
  have key : ∀ γ : ℝ → E, (∀ t ∈ I, γ t ∈ closedBall x₀ a ∧
      HasDerivWithinAt γ (f t (γ t)) I t) →
      ContinuousOn γ I ∧
      (∀ t ∈ Ico (t₀ - ε) (t₀ + ε), HasDerivWithinAt γ (f t (γ t)) (Ici t) t) ∧
      (∀ t ∈ Ioc (t₀ - ε) (t₀ + ε), HasDerivWithinAt γ (f t (γ t)) (Iic t) t) := by
    intro γ hγ
    refine ⟨HasDerivWithinAt.continuousOn fun t ht => (hγ t ht).2, fun t ht => ?_,
      fun t ht => ?_⟩
    · exact (hγ t (Ico_subset_Icc_self ht)).2.mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht)
    · exact (hγ t (Ioc_subset_Icc_self ht)).2.mono_of_mem_nhdsWithin (Icc_mem_nhdsLE_of_mem ht)
  refine ⟨α.compProj, hinit, hsol, fun β hβ0 hβ t ht => ?_⟩
  obtain ⟨hβc, hβr, hβl⟩ := key β hβ
  obtain ⟨hαc, hαr, hαl⟩ := key α.compProj hsol
  have hlipI : ∀ t ∈ I, LipschitzOnWith K (f t) (closedBall x₀ a) := hf.lipschitzOnWith
  rcases le_total t₀ t with h | h
  · -- To the right of `t₀`.
    have hsub : Icc t₀ (t₀ + ε) ⊆ I := Icc_subset_Icc_left (by linarith)
    have hsub' : Ico t₀ (t₀ + ε) ⊆ Ico (t₀ - ε) (t₀ + ε) := Ico_subset_Ico_left (by linarith)
    exact ODE_solution_unique_of_mem_Icc_right (s := fun _ => closedBall x₀ a)
      (fun t ht => hlipI t (Ico_subset_Icc_self (hsub' ht)))
      (hβc.mono hsub) (fun t ht => hβr t (hsub' ht))
      (fun t ht => (hβ t (Ico_subset_Icc_self (hsub' ht))).1)
      (hαc.mono hsub) (fun t ht => hαr t (hsub' ht))
      (fun t ht => (hsol t (Ico_subset_Icc_self (hsub' ht))).1)
      (by rw [hβ0, hinit]) ⟨h, ht.2⟩
  · -- To the left of `t₀`.
    have hsub : Icc (t₀ - ε) t₀ ⊆ I := Icc_subset_Icc_right (by linarith)
    have hsub' : Ioc (t₀ - ε) t₀ ⊆ Ioc (t₀ - ε) (t₀ + ε) := Ioc_subset_Ioc_right (by linarith)
    exact ODE_solution_unique_of_mem_Icc_left (s := fun _ => closedBall x₀ a)
      (fun t ht => hlipI t (Ioc_subset_Icc_self (hsub' ht)))
      (hβc.mono hsub) (fun t ht => hβl t (hsub' ht))
      (fun t ht => (hβ t (Ioc_subset_Icc_self (hsub' ht))).1)
      (hαc.mono hsub) (fun t ht => hαl t (hsub' ht))
      (fun t ht => (hsol t (Ioc_subset_Icc_self (hsub' ht))).1)
      (by rw [hβ0, hinit]) ⟨ht.1, h⟩

end Tau.picard_lindelof
