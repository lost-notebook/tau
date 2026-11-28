module

public import theorems.analysis.functional_analysis.hahn_banach_theorem.Statement

public section

namespace Tau.hahn_banach_theorem

/-- Uses Mathlib's dominated extension theorem `Module.Dual.exists_extension_of_le_seminorm`
(proved, for real scalars, by one-dimensional extensions and Zorn's lemma, and for complex scalars
through real parts). Applied to the seminorm `N(x) = ‖f‖ ‖x‖`, it gives a linear extension `g` with
`|g x| ≤ ‖f‖ ‖x‖`, which is continuous with `‖g‖ = ‖f‖`. -/
theorem dominated_extension : statement := by
  intro 𝕜 _ E _ _ p f
  -- Step 1: `f` is dominated on `p` by the seminorm `N(x) = ‖f‖ ‖x‖` on `E`.
  set N : Seminorm 𝕜 E := ‖f‖₊ • normSeminorm 𝕜 E with hN
  have hNx : ∀ x, N x = ‖f‖ * ‖x‖ := fun x => by simp [hN, NNReal.smul_def]
  have hfN : ∀ x : p, ‖(f : p →ₗ[𝕜] 𝕜) x‖ ≤ N x := fun x => by
    rw [hNx]
    exact f.le_opNorm x
  -- Steps 2–4: the dominated extension theorem (Mathlib) gives a linear `g : E → 𝕜` that
  -- agrees with `f` on `p` and satisfies `‖g x‖ ≤ N x`.
  obtain ⟨g, hg, hgN⟩ := Module.Dual.exists_extension_of_le_seminorm p (f : p →ₗ[𝕜] 𝕜) hfN
  have hbound : ∀ x, ‖g x‖ ≤ ‖f‖ * ‖x‖ := fun x => (hgN x).trans (hNx x).le
  -- Step 5: the bound makes `g` continuous with `‖g‖ ≤ ‖f‖`; and `‖f‖ ≤ ‖g‖` because `g`
  -- extends `f`.
  refine ⟨g.mkContinuous ‖f‖ hbound, fun x => hg x, le_antisymm ?_ ?_⟩
  · exact LinearMap.mkContinuous_norm_le _ (norm_nonneg f) _
  · refine f.opNorm_le_bound (norm_nonneg _) fun x => ?_
    have := (g.mkContinuous ‖f‖ hbound).le_opNorm (x : E)
    rw [LinearMap.mkContinuous_apply, hg x] at this
    simpa using this

end Tau.hahn_banach_theorem
