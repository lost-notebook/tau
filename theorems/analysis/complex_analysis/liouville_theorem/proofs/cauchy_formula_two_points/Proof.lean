module

public import theorems.analysis.complex_analysis.liouville_theorem.Statement
public import theorems.analysis.complex_analysis.cauchy_integral_formula.proofs.difference_quotient.Proof

public section

namespace Tau.liouville_theorem

open Complex Metric Set

/-- Proof with Cauchy's integral formula at two points: on a huge circle `|z| = R`,
`f(a) - f(b) = (1 / 2πi) ∮ f(z) (a - b) / ((z - a)(z - b)) dz`, whose size is at most
`4 M |a - b| / R`. Letting `R` grow forces `f(a) = f(b)`. -/
theorem cauchy_formula_two_points : statement := by
  intro f hf ⟨M, hM⟩ a b
  -- Suppose `f a ≠ f b`, and let `d = |f a - f b| > 0`.
  by_contra hne
  set d := ‖f a - f b‖ with hd_def
  have hd : 0 < d := norm_pos_iff.2 (sub_ne_zero.2 hne)
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM 0)
  -- Step 1: a radius `R` with `|a|, |b| ≤ R / 2` and `4 M |a - b| / R < d`.
  set R : ℝ := 2 * max ‖a‖ ‖b‖ + 1 + 4 * M * ‖a - b‖ / d with hR_def
  have hmax : 0 ≤ max ‖a‖ ‖b‖ := (norm_nonneg a).trans (le_max_left _ _)
  have hq : 0 ≤ 4 * M * ‖a - b‖ / d := by positivity
  have hR : 0 < R := by positivity
  have haR : 2 * ‖a‖ ≤ R := by
    have := le_max_left ‖a‖ ‖b‖
    linarith
  have hbR : 2 * ‖b‖ ≤ R := by
    have := le_max_right ‖a‖ ‖b‖
    linarith
  have ha : a ∈ ball (0 : ℂ) R := by
    rw [mem_ball_zero_iff]
    linarith [norm_nonneg a]
  have hb : b ∈ ball (0 : ℂ) R := by
    rw [mem_ball_zero_iff]
    linarith [norm_nonneg b]
  -- Step 2: Cauchy's integral formula (from the library) at `a` and at `b`.
  have hcont : ContinuousOn f (closedBall 0 R) := hf.continuous.continuousOn
  have hdiff : DifferentiableOn ℂ f (ball 0 R) := hf.differentiableOn
  have h1 := Tau.cauchy_integral_formula.difference_quotient f 0 a R hcont hdiff ha
  have h2 := Tau.cauchy_integral_formula.difference_quotient f 0 b R hcont hdiff hb
  -- Step 3: subtract the two formulas.
  have hne_a : ∀ z ∈ sphere (0 : ℂ) R, z - a ≠ 0 := fun z hz => sub_ne_zero.2 fun h => by
    rw [h, mem_sphere_zero_iff_norm] at hz
    linarith [norm_nonneg a]
  have hne_b : ∀ z ∈ sphere (0 : ℂ) R, z - b ≠ 0 := fun z hz => sub_ne_zero.2 fun h => by
    rw [h, mem_sphere_zero_iff_norm] at hz
    linarith [norm_nonneg b]
  have hia : CircleIntegrable (fun z => f z / (z - a)) 0 R :=
    (hf.continuous.continuousOn.div (continuousOn_id.sub continuousOn_const)
      hne_a).circleIntegrable hR.le
  have hib : CircleIntegrable (fun z => f z / (z - b)) 0 R :=
    (hf.continuous.continuousOn.div (continuousOn_id.sub continuousOn_const)
      hne_b).circleIntegrable hR.le
  have hsub : (∮ z in C(0, R), (f z / (z - a) - f z / (z - b))) =
      2 * Real.pi * I * (f a - f b) := by
    rw [circleIntegral.integral_sub hia hib, h1, h2]
    ring
  -- Step 4: on the circle, `|z - a|, |z - b| ≥ R / 2`, so the integrand
  -- `f z (a - b) / ((z - a)(z - b))` has size at most `M |a - b| / (R / 2)²`.
  have hbound : ∀ z ∈ sphere (0 : ℂ) R,
      ‖f z / (z - a) - f z / (z - b)‖ ≤ M * ‖a - b‖ / ((R / 2) * (R / 2)) := by
    intro z hz
    have hz' : ‖z‖ = R := mem_sphere_zero_iff_norm.1 hz
    have hza : R / 2 ≤ ‖z - a‖ := by
      have := norm_sub_norm_le z a
      linarith
    have hzb : R / 2 ≤ ‖z - b‖ := by
      have := norm_sub_norm_le z b
      linarith
    have heq : f z / (z - a) - f z / (z - b) = f z * (a - b) / ((z - a) * (z - b)) := by
      field_simp [hne_a z hz, hne_b z hz]
      ring
    rw [heq, norm_div, norm_mul, norm_mul]
    gcongr
    exact hM z
  -- Step 5: the integral has size at most (length of the circle) × (bound), so
  -- `2π d ≤ 2πR · M |a - b| / (R / 2)²`, that is `d ≤ 4 M |a - b| / R`.
  have hest := circleIntegral.norm_integral_le_of_norm_le_const hR.le hbound
  rw [hsub] at hest
  have hnorm : ‖2 * (Real.pi : ℂ) * I * (f a - f b)‖ = 2 * Real.pi * d := by
    simp [hd_def]
  rw [hnorm] at hest
  have hkey : d ≤ 4 * M * ‖a - b‖ / R := by
    have hpi : 0 < 2 * Real.pi := by positivity
    have : 2 * Real.pi * d ≤ 2 * Real.pi * (4 * M * ‖a - b‖ / R) := by
      calc 2 * Real.pi * d ≤ 2 * Real.pi * R * (M * ‖a - b‖ / ((R / 2) * (R / 2))) := hest
        _ = 2 * Real.pi * (4 * M * ‖a - b‖ / R) := by
          field_simp
          ring
    exact le_of_mul_le_mul_left this hpi
  -- Step 6: but `R` was chosen so large that `4 M |a - b| / R < d`: a contradiction.
  have hlt : 4 * M * ‖a - b‖ / R < d := by
    rw [div_lt_iff₀ hR]
    have : 4 * M * ‖a - b‖ / d < R := by linarith
    rw [div_lt_iff₀ hd] at this
    linarith
  linarith

end Tau.liouville_theorem
