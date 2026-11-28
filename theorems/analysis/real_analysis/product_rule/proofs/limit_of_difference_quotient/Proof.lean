module

public import theorems.analysis.real_analysis.product_rule.Statement

public section

namespace Tau.product_rule

open Filter Topology

/-- Proof from the limit of difference quotients: split the change in `f · g` into a change
in `f` (times `g`) and a change in `g` (times `f`), then take the limit of each part. -/
theorem limit_of_difference_quotient : statement := by
  intro f g f' g' x hf hg
  -- Step 1: derivatives as limits of difference quotients (slopes).
  rw [hasDerivAt_iff_tendsto_slope] at hf hg ⊢
  -- Step 2: split the difference quotient of the product into two parts.
  have split : ∀ y, slope (fun y => f y * g y) x y =
      slope f x y * g y + f x * slope g x y := by
    intro y
    by_cases hy : y = x
    · subst hy; simp
    · have hyx : y - x ≠ 0 := sub_ne_zero.mpr hy
      simp only [slope_def_field]
      field_simp
      ring
  rw [show slope (fun y => f y * g y) x = fun y => slope f x y * g y + f x * slope g x y
    from funext split]
  -- Step 3: `g` is continuous at `x`, so `g y → g x` as `y → x`.
  have hgc : Tendsto g (𝓝[≠] x) (𝓝 (g x)) := by
    have hcont : ContinuousAt g x :=
      (hasDerivAt_iff_tendsto_slope.mpr hg).continuousAt
    exact hcont.tendsto.mono_left nhdsWithin_le_nhds
  -- Step 4: take the limit of each part and add.
  exact (hf.mul hgc).add (tendsto_const_nhds.mul hg)

end Tau.product_rule
