module

public import theorems.analysis.measure_theory.dominated_convergence_theorem.Statement

public section

namespace Tau.dominated_convergence_theorem

open MeasureTheory Filter Topology

/-- Uses Mathlib's dominated convergence theorem `tendsto_integral_of_dominated_convergence`,
which Mathlib proves from Fatou's lemma. The proof checks that the limit `f` is dominated by `g`,
hence integrable, and applies the theorem twice: to `F n`, and to `|F n - f|` with the bound
`2g`. -/
theorem fatou_lemma : statement := by
  intro α _ μ F f g hF hlim hg hbound
  have hFm : ∀ n, AEStronglyMeasurable (F n) μ := fun n => (hF n).aestronglyMeasurable
  have hbound' : ∀ n, ∀ᵐ x ∂μ, ‖F n x‖ ≤ g x := fun n =>
    (hbound n).mono fun x hx => by simpa [Real.norm_eq_abs] using hx
  -- Step 1: the limit `f` is measurable (almost everywhere) and `|f| ≤ g` almost everywhere,
  -- so `f` is integrable.
  have hfm : AEStronglyMeasurable f μ := aestronglyMeasurable_of_tendsto_ae _ hFm hlim
  have hfg : ∀ᵐ x ∂μ, |f x| ≤ g x := by
    filter_upwards [ae_all_iff.2 hbound, hlim] with x hx hx'
    exact le_of_tendsto' ((continuous_abs.tendsto _).comp hx') hx
  have hfi : Integrable f μ :=
    hg.mono' hfm (hfg.mono fun x hx => by simpa [Real.norm_eq_abs] using hx)
  -- Steps 2–4 (Fatou's lemma): Mathlib's dominated convergence theorem gives `∫ F n → ∫ f`.
  refine ⟨hfi, ?_, tendsto_integral_of_dominated_convergence g hFm hg hbound' hlim⟩
  -- Step 5: `|F n - f| → 0` almost everywhere with `|F n - f| ≤ 2g`, so its integral tends
  -- to `∫ 0 = 0`.
  have h0 : Tendsto (fun n => ∫ x, |F n x - f x| ∂μ) atTop (𝓝 (∫ x, (0 : ℝ) ∂μ)) := by
    refine tendsto_integral_of_dominated_convergence (fun x => 2 * g x)
      (fun n => ((hFm n).sub hfm).norm) (hg.const_mul 2) (fun n => ?_) ?_
    · filter_upwards [hbound n, hfg] with x hx hfx
      rw [Real.norm_eq_abs, abs_abs]
      calc |F n x - f x| ≤ |F n x| + |f x| := abs_sub _ _
        _ ≤ 2 * g x := by linarith
    · filter_upwards [hlim] with x hx
      simpa using (hx.sub_const (f x)).abs
  simpa using h0

end Tau.dominated_convergence_theorem
