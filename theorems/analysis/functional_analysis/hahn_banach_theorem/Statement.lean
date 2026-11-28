module

public import Mathlib

@[expose] public section

namespace Tau.hahn_banach_theorem

/-- The Hahn–Banach theorem for normed spaces: let `𝕜` be `ℝ` or `ℂ`, `E` a normed space over `𝕜`,
`p` a subspace of `E` and `f` a continuous linear functional on `p`. Then `f` extends to a
continuous linear functional `g` on all of `E` with the same norm, `‖g‖ = ‖f‖`. -/
abbrev statement : Prop :=
  ∀ (𝕜 : Type) [RCLike 𝕜] (E : Type) [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) (f : p →L[𝕜] 𝕜),
    ∃ g : E →L[𝕜] 𝕜, (∀ x : p, g x = f x) ∧ ‖g‖ = ‖f‖

end Tau.hahn_banach_theorem
