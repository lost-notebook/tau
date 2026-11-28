module

public import theorems.analysis.real_analysis.fundamental_theorem_of_calculus.Statement
public import theorems.analysis.real_analysis.mean_value_theorem.proofs.rolle.Proof

public section

namespace Tau.fundamental_theorem_of_calculus

open MeasureTheory Set

/-- Proof through the area function `G(x) = ∫ₐˣ f'`: by the first part of the theorem `G` is
an antiderivative of `f'`, so `f - G` has derivative `0` on `(a, b)`. By the mean value
theorem `f - G` takes the same value at `a` and at `b`, and that gives the formula. -/
theorem antiderivative_difference : statement := by
  intro f f' a b hab hf hderiv hf'
  -- The case `a = b`: both sides are `0`.
  rcases hab.eq_or_lt with rfl | hlt
  · simp
  -- Step 1: the area function `G(x) = ∫ₐˣ f'`.
  set G : ℝ → ℝ := fun x => ∫ t in a..x, f' t with hG
  have hint : IntegrableOn f' (uIcc a b) := by
    rw [uIcc_of_le hab]; exact hf'.integrableOn_Icc
  -- Step 2: `G` is continuous on `[a, b]`.
  have hGcont : ContinuousOn G (Icc a b) := by
    have := intervalIntegral.continuousOn_primitive_interval hint
    rwa [uIcc_of_le hab] at this
  -- Step 3 (first part of the theorem): `G' = f'` on `(a, b)`.
  have hGderiv : ∀ x ∈ Ioo a b, HasDerivAt G (f' x) x := by
    intro x hx
    have hsub : uIcc a x ⊆ Icc a b := by
      rw [uIcc_of_le hx.1.le]; exact Icc_subset_Icc_right hx.2.le
    exact intervalIntegral.integral_hasDerivAt_right
      ((hf'.mono hsub).intervalIntegrable)
      ((hf'.mono Ioo_subset_Icc_self).stronglyMeasurableAtFilter isOpen_Ioo x hx)
      (hf'.continuousAt (Icc_mem_nhds hx.1 hx.2))
  -- Step 4: `h = f - G` has derivative `f' x - f' x = 0` on `(a, b)`.
  set h : ℝ → ℝ := fun x => f x - G x with hh
  have hhderiv : ∀ x ∈ Ioo a b, HasDerivAt h 0 x := by
    intro x hx
    have := (hderiv x hx).sub (hGderiv x hx)
    rwa [sub_self] at this
  -- Step 5: by the mean value theorem, `h b = h a`.
  obtain ⟨c, hc, hslope⟩ := Tau.mean_value_theorem.rolle h a b hlt (hf.sub hGcont)
    (fun x hx => (hhderiv x hx).differentiableAt.differentiableWithinAt)
  rw [(hhderiv c hc).deriv] at hslope
  have hba : b - a ≠ 0 := sub_ne_zero.mpr hlt.ne'
  have hhab : h b = h a := by
    have := hslope.symm
    rw [div_eq_zero_iff] at this
    rcases this with h0 | h0
    · linarith
    · exact absurd h0 hba
  -- Step 6: `G a = 0`, so `f b - G b = f a`, that is `G b = f b - f a`.
  simp only [hh, hG, intervalIntegral.integral_same, sub_zero] at hhab
  linarith

end Tau.fundamental_theorem_of_calculus
