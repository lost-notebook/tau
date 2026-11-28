module

public import theorems.analysis.complex_analysis.fundamental_theorem_of_algebra.Statement

public section

namespace Tau.fundamental_theorem_of_algebra

open Polynomial Filter Topology

/-- d'Alembert's lemma: if `p` is not constant and `p(z₀) ≠ 0`, then `|p|` takes a smaller value
somewhere near `z₀`. -/
theorem exists_norm_lt (p : ℂ[X]) (hp : 0 < p.natDegree) (z₀ : ℂ) (h0 : p.eval z₀ ≠ 0) :
    ∃ z : ℂ, ‖p.eval z‖ < ‖p.eval z₀‖ := by
  -- Step 3: expand around `z₀`: `p(z₀ + w) = a + w ^ k * s(w)` with `a = p(z₀)`, `k ≥ 1`
  -- and `b = s(0) ≠ 0`.
  set a := p.eval z₀ with ha
  set q := p.comp (X + C z₀) with hq_def
  have hq : ∀ w, q.eval w = p.eval (w + z₀) := by
    intro w
    simp [hq_def, eval_comp]
  have hq0 : q.eval 0 = a := by simp [hq, ha]
  have hqa : q - C a ≠ 0 := by
    intro h
    have hqC : q = C a := sub_eq_zero.mp h
    have hdeg : q.natDegree = p.natDegree := by
      simp [hq_def, natDegree_comp]
    rw [hqC, natDegree_C] at hdeg
    omega
  obtain ⟨s, hs, hsdvd⟩ := exists_eq_pow_rootMultiplicity_mul_and_not_dvd (q - C a) hqa 0
  set k := rootMultiplicity 0 (q - C a) with hk_def
  have hk : 0 < k := (rootMultiplicity_pos hqa).mpr (by simp [IsRoot, hq0])
  have hb : s.eval 0 ≠ 0 := fun h => hsdvd (dvd_iff_isRoot.mpr h)
  set b := s.eval 0 with hb_def
  have hformula : ∀ w, p.eval (w + z₀) = a + w ^ k * s.eval w := by
    intro w
    have h := congrArg (eval w) hs
    simp only [eval_sub, eval_C, eval_mul, eval_pow, eval_X, sub_zero, map_zero] at h
    rw [← hq w]
    linear_combination h
  -- Step 4: a direction `c` with `c ^ k = -a / b`, a `k`-th root (from the complex power
  -- function).
  set c : ℂ := (-a / b) ^ ((k : ℂ)⁻¹)
  have hc : c ^ k = -a / b := Complex.cpow_nat_inv_pow _ (by omega)
  -- Step 5: near `0`, `s(w)` stays within `|b| / 2` of `b`.
  have hcont : ContinuousAt (fun w => s.eval w) 0 := s.continuous.continuousAt
  have hb_pos : 0 < ‖b‖ := norm_pos_iff.mpr hb
  obtain ⟨δ, hδ, hδs⟩ := Metric.continuousAt_iff.mp hcont (‖b‖ / 2) (by positivity)
  -- Step 6: take `w = t * c` with a small real `t > 0`.
  set t : ℝ := min (1 / 2) (δ / (2 * (‖c‖ + 1))) with ht_def
  have hc1 : 0 < ‖c‖ + 1 := by positivity
  have ht0 : 0 < t := lt_min (by norm_num) (by positivity)
  have ht1 : t ≤ 1 / 2 := min_le_left _ _
  have htδ : t * (‖c‖ + 1) < δ := by
    have h1 : t ≤ δ / (2 * (‖c‖ + 1)) := min_le_right _ _
    have h2 : δ / (2 * (‖c‖ + 1)) * (‖c‖ + 1) = δ / 2 := by field_simp
    nlinarith
  set w : ℂ := (t : ℂ) * c with hw_def
  have hw : ‖w‖ < δ := by
    rw [hw_def, norm_mul, Complex.norm_real, Real.norm_of_nonneg ht0.le]
    nlinarith [norm_nonneg c]
  have hsw : ‖s.eval w - b‖ < ‖b‖ / 2 := by
    have := hδs (show dist w 0 < δ by simpa using hw)
    simpa [dist_eq_norm, hb_def] using this
  -- Then `p(z₀ + w) = a * ((1 - t ^ k) - t ^ k * (s(w) - b) / b)`.
  have htk0 : 0 < t ^ k := pow_pos ht0 k
  have htk1 : t ^ k < 1 := pow_lt_one₀ ht0.le (by linarith) (by omega)
  have key : p.eval (w + z₀) =
      a * (((1 - t ^ k : ℝ) : ℂ) - ((t ^ k : ℝ) : ℂ) * ((s.eval w - b) / b)) := by
    rw [hformula, hw_def, mul_pow, hc]
    push_cast
    field_simp
    ring
  -- Step 7: so `|p(z₀ + w)| ≤ |a| * ((1 - t ^ k) + t ^ k / 2) < |a|`.
  refine ⟨w + z₀, ?_⟩
  rw [key, norm_mul]
  have hnorm1 : ‖(((1 - t ^ k : ℝ) : ℂ))‖ = 1 - t ^ k := by
    rw [Complex.norm_real, Real.norm_of_nonneg (by linarith)]
  have hnorm2 : ‖((t ^ k : ℝ) : ℂ) * ((s.eval w - b) / b)‖ < t ^ k / 2 := by
    rw [norm_mul, norm_div, Complex.norm_real, Real.norm_of_nonneg htk0.le]
    have : ‖s.eval w - b‖ / ‖b‖ < 1 / 2 := by
      rw [div_lt_iff₀ hb_pos]
      linarith
    nlinarith
  have htri := norm_sub_le (((1 - t ^ k : ℝ) : ℂ)) (((t ^ k : ℝ) : ℂ) * ((s.eval w - b) / b))
  have ha_pos : 0 < ‖a‖ := norm_pos_iff.mpr h0
  have hlt : ‖(((1 - t ^ k : ℝ) : ℂ)) - ((t ^ k : ℝ) : ℂ) * ((s.eval w - b) / b)‖ < 1 := by
    linarith
  calc ‖a‖ * ‖(((1 - t ^ k : ℝ) : ℂ)) - ((t ^ k : ℝ) : ℂ) * ((s.eval w - b) / b)‖
      < ‖a‖ * 1 := by gcongr
    _ = ‖a‖ := mul_one _

/-- Proof with the minimum of `|p|` (d'Alembert's argument): `|p(z)|` grows without bound as
`|z|` grows, so it has a smallest value at some `z₀`; by d'Alembert's lemma that value must
be `0`. -/
theorem minimum_modulus : statement := by
  intro p hp
  have hnat : 0 < p.natDegree := natDegree_pos_iff_degree_pos.mpr hp
  -- Step 1: `|p(z)|` tends to infinity as `|z|` does.
  have htend : Tendsto (fun z => ‖p.eval z‖) (cocompact ℂ) atTop :=
    p.tendsto_norm_atTop hp tendsto_norm_cocompact_atTop
  -- Step 2: so `|p|` has a smallest value, at some `z₀`.
  obtain ⟨z₀, hz₀⟩ := p.continuous.norm.exists_forall_le htend
  -- Step 8: if `p(z₀) ≠ 0`, d'Alembert's lemma gives a smaller value. So `p(z₀) = 0`.
  refine ⟨z₀, ?_⟩
  by_contra h
  obtain ⟨z, hz⟩ := exists_norm_lt p hnat z₀ h
  exact absurd (hz₀ z) (not_le.mpr hz)

end Tau.fundamental_theorem_of_algebra
