module

public import Mathlib

@[expose] public section

namespace Tau.dominated_convergence_theorem

open MeasureTheory Filter Topology

/-- Lebesgue's dominated convergence theorem: let `F n` be measurable real functions on a measure
space that converge almost everywhere to `f`, and suppose `|F n x| ≤ g x` almost everywhere, for
every `n`, with `g` integrable. Then `f` is integrable, `∫ |F n - f| → 0`, and
`∫ F n → ∫ f`. -/
abbrev statement : Prop :=
  ∀ (α : Type) [MeasurableSpace α] (μ : Measure α) (F : ℕ → α → ℝ) (f g : α → ℝ),
    (∀ n, Measurable (F n)) →
    (∀ᵐ x ∂μ, Tendsto (fun n => F n x) atTop (𝓝 (f x))) →
    Integrable g μ →
    (∀ n, ∀ᵐ x ∂μ, |F n x| ≤ g x) →
    Integrable f μ ∧
      Tendsto (fun n => ∫ x, |F n x - f x| ∂μ) atTop (𝓝 0) ∧
      Tendsto (fun n => ∫ x, F n x ∂μ) atTop (𝓝 (∫ x, f x ∂μ))

end Tau.dominated_convergence_theorem
