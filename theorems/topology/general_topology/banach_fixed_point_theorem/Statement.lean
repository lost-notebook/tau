module

public import Mathlib

@[expose] public section

namespace Tau.banach_fixed_point_theorem

open Filter Topology

/-- The Banach fixed-point theorem: let `X` be a nonempty complete metric space and `T : X → X` a
contraction, `dist (T x) (T y) ≤ K * dist x y` with a constant `0 ≤ K < 1`. Then `T` has exactly
one fixed point `p`, and the iterates `x₀, T x₀, T (T x₀), …` of every starting point converge
to `p`. -/
abbrev statement : Prop :=
  ∀ (X : Type) [MetricSpace X] [CompleteSpace X] [Nonempty X] (T : X → X) (K : ℝ),
    0 ≤ K → K < 1 → (∀ x y, dist (T x) (T y) ≤ K * dist x y) →
    ∃ p, T p = p ∧ (∀ q, T q = q → q = p) ∧
      ∀ x₀, Tendsto (fun n => T^[n] x₀) atTop (𝓝 p)

end Tau.banach_fixed_point_theorem
