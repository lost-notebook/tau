module

public import Mathlib

@[expose] public section

namespace Tau.bolzano_weierstrass

open Filter Topology

/-- The Bolzano–Weierstrass theorem: every bounded sequence `u 0, u 1, u 2, …` of real numbers
has a convergent subsequence. That is, there are indices `φ 0 < φ 1 < φ 2 < ⋯` and a real
number `L` such that `u (φ 0), u (φ 1), u (φ 2), …` tends to `L`. -/
abbrev statement : Prop :=
  ∀ u : ℕ → ℝ, (∃ M : ℝ, ∀ n, |u n| ≤ M) →
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ L : ℝ, Tendsto (u ∘ φ) atTop (𝓝 L)

end Tau.bolzano_weierstrass
