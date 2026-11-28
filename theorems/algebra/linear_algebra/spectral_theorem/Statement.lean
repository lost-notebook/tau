module

public import Mathlib

@[expose] public section

namespace Tau.spectral_theorem

/-- The spectral theorem for self-adjoint operators in finite dimension: let `E` be a
finite-dimensional inner product space over `𝕜 = ℝ` or `ℂ`, and `T : E → E` a linear map that is
symmetric (self-adjoint): `⟪T x, y⟫ = ⟪x, T y⟫` for all `x, y`. Then `E` has an orthonormal basis
`b₀, …, bₙ₋₁` (`n = dim E`) of eigenvectors of `T`, whose eigenvalues `μ₀, …, μₙ₋₁` are real:
`T bᵢ = μᵢ bᵢ`. -/
abbrev statement : Prop :=
  ∀ (𝕜 E : Type) [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [FiniteDimensional 𝕜 E] (T : E →ₗ[𝕜] E), T.IsSymmetric →
    ∃ (b : OrthonormalBasis (Fin (Module.finrank 𝕜 E)) 𝕜 E)
      (μ : Fin (Module.finrank 𝕜 E) → ℝ), ∀ i, T (b i) = (μ i : 𝕜) • b i

end Tau.spectral_theorem
