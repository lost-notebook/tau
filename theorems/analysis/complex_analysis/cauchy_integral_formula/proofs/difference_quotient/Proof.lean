module

public import theorems.analysis.complex_analysis.cauchy_integral_formula.Statement

public section

namespace Tau.cauchy_integral_formula

open Complex Metric Set

/-- Proof with the difference quotient: `g(z) = (f(z) - f(w)) / (z - w)`, with `g(w) = f'(w)`, is
continuous on the closed disc and complex differentiable away from `w`, so its integral around the
circle is `0` by Cauchy's integral theorem. On the circle, `g(z) = f(z) / (z - w) - f(w) / (z - w)`,
and the integral of `1 / (z - w)` is `2πi`. -/
theorem difference_quotient : statement := by
  intro f c w R hc hd hw
  have hR : 0 < R := pos_of_mem_ball hw
  -- Step 1: the difference quotient `g = dslope f w`: `g z = (f z - f w) / (z - w)` for `z ≠ w`,
  -- and `g w = f' w`. It is continuous on the closed disc (at `w` because `f` is differentiable
  -- there) and differentiable at every other point of the open disc.
  set g : ℂ → ℂ := dslope f w
  have hdw : DifferentiableAt ℂ f w := hd.differentiableAt (isOpen_ball.mem_nhds hw)
  have hcg : ContinuousOn g (closedBall c R) :=
    (continuousOn_dslope (closedBall_mem_nhds_of_mem hw)).2 ⟨hc, hdw⟩
  have hdg : ∀ z ∈ ball c R \ {w}, DifferentiableAt ℂ g z := fun z hz =>
    (differentiableAt_dslope_of_ne hz.2).2 (hd.differentiableAt (isOpen_ball.mem_nhds hz.1))
  -- Step 2: Cauchy's integral theorem for the disc, with the one exceptional point `w`.
  have h0 : (∮ z in C(c, R), g z) = 0 :=
    circleIntegral_eq_zero_of_differentiable_on_off_countable hR.le
      (countable_singleton w) hcg hdg
  -- Step 3: on the circle `z ≠ w`, so `g z = f z / (z - w) - f w * (z - w)⁻¹`; split the
  -- integral (both parts are continuous on the circle, hence integrable).
  have hne : ∀ z ∈ sphere c R, z ≠ w := fun z hz => ne_of_mem_of_not_mem hz (ne_of_lt hw)
  have hgeq : EqOn g (fun z => f z / (z - w) - f w * (z - w)⁻¹) (sphere c R) := by
    intro z hz
    have hzw : z - w ≠ 0 := sub_ne_zero.2 (hne z hz)
    simp only [g, dslope_of_ne _ (hne z hz), slope_def_field]
    field_simp
  have hinv : ContinuousOn (fun z => (z - w)⁻¹) (sphere c R) :=
    (continuousOn_id.sub continuousOn_const).inv₀ fun z hz => sub_ne_zero.2 (hne z hz)
  have hi1 : CircleIntegrable (fun z => f z / (z - w)) c R := by
    simp only [div_eq_mul_inv]
    exact ((hc.mono sphere_subset_closedBall).mul hinv).circleIntegrable hR.le
  have hi2 : CircleIntegrable (fun z => f w * (z - w)⁻¹) c R :=
    (continuousOn_const.mul hinv).circleIntegrable hR.le
  -- Step 4: the integral of `1 / (z - w)` around the circle is `2πi`.
  have hI : (∮ z in C(c, R), (z - w)⁻¹) = 2 * Real.pi * I :=
    circleIntegral.integral_sub_inv_of_mem_ball hw
  -- Step 5: so `∮ f z / (z - w) - f w · 2πi = 0`.
  rw [circleIntegral.integral_congr hR.le hgeq, circleIntegral.integral_sub hi1 hi2,
    circleIntegral.integral_const_mul, hI, sub_eq_zero] at h0
  rw [h0]
  ring

end Tau.cauchy_integral_formula
