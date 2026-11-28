module

public import Mathlib

@[expose] public section

namespace Tau.picard_lindelof

open Set Metric

/-- The Picard–Lindelöf theorem: let `E` be a Banach space (for example `ℝⁿ`), `I` the time
interval `[t₀ - ε, t₀ + ε]` and `B` the closed ball of radius `a` around `x₀`. Let the vector
field `f : ℝ → E → E` be continuous in `t`, `K`-Lipschitz in `x`, and bounded by `L` on `I × B`,
with `L * ε ≤ a`. Then the initial value problem `x' = f(t, x)`, `x(t₀) = x₀` has a solution on
`I` with values in `B`, and any two such solutions agree on `I`. -/
abbrev statement : Prop :=
  ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    (f : ℝ → E → E) (t₀ : ℝ) (x₀ : E) (ε a L K : ℝ),
    0 < ε → 0 ≤ a → 0 ≤ K →
    (∀ t ∈ Icc (t₀ - ε) (t₀ + ε), ∀ x ∈ closedBall x₀ a, ∀ y ∈ closedBall x₀ a,
      ‖f t x - f t y‖ ≤ K * ‖x - y‖) →
    (∀ x ∈ closedBall x₀ a, ContinuousOn (fun t => f t x) (Icc (t₀ - ε) (t₀ + ε))) →
    (∀ t ∈ Icc (t₀ - ε) (t₀ + ε), ∀ x ∈ closedBall x₀ a, ‖f t x‖ ≤ L) →
    L * ε ≤ a →
    ∃ α : ℝ → E, α t₀ = x₀ ∧
      (∀ t ∈ Icc (t₀ - ε) (t₀ + ε), α t ∈ closedBall x₀ a ∧
        HasDerivWithinAt α (f t (α t)) (Icc (t₀ - ε) (t₀ + ε)) t) ∧
      ∀ β : ℝ → E, β t₀ = x₀ →
        (∀ t ∈ Icc (t₀ - ε) (t₀ + ε), β t ∈ closedBall x₀ a ∧
          HasDerivWithinAt β (f t (β t)) (Icc (t₀ - ε) (t₀ + ε)) t) →
        ∀ t ∈ Icc (t₀ - ε) (t₀ + ε), β t = α t

end Tau.picard_lindelof
