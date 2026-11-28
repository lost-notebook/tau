module

public import theorems.analysis.real_analysis.mean_value_theorem.Statement

public section

namespace Tau.mean_value_theorem

/-- Proof from Rolle's theorem: subtract the secant line from `f`. The new function has equal
values at `a` and `b`, so by Rolle's theorem its derivative is `0` somewhere in `(a, b)`. -/
theorem rolle : statement := by
  intro f a b hab hcont hdiff
  -- Step 1: the slope of the secant line, and `g = f - (secant line through (a, f a))`.
  set m := (f b - f a) / (b - a) with hm
  set g : ℝ → ℝ := fun x => f x - m * (x - a) with hg
  -- Step 2: `g a = g b`.
  have hba : b - a ≠ 0 := sub_ne_zero.mpr hab.ne'
  have hgab : g a = g b := by
    simp only [hg, hm]
    field_simp
    ring
  -- Step 3: `g` is continuous on `[a, b]`.
  have hgcont : ContinuousOn g (Set.Icc a b) :=
    hcont.sub ((continuous_const.mul (continuous_id.sub continuous_const)).continuousOn)
  -- Step 4: Rolle's theorem gives `c` in `(a, b)` with `g'(c) = 0`.
  obtain ⟨c, hc, hgc⟩ := exists_deriv_eq_zero hab hgcont hgab
  refine ⟨c, hc, ?_⟩
  -- Step 5: `g'(c) = f'(c) - m`, so `f'(c) = m`.
  have hfc : DifferentiableAt ℝ f c := hdiff.differentiableAt (isOpen_Ioo.mem_nhds hc)
  have hline : HasDerivAt (fun x => m * (x - a)) m c := by
    simpa using ((hasDerivAt_id c).sub_const a).const_mul m
  have hgd : HasDerivAt g (deriv f c - m) c := hfc.hasDerivAt.sub hline
  rw [hgd.deriv] at hgc
  linarith

end Tau.mean_value_theorem
