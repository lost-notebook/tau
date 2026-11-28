module

public import theorems.algebra.linear_algebra.spectral_theorem.Statement

public section

namespace Tau.spectral_theorem

/-- Uses Mathlib's `LinearMap.IsSymmetric.eigenvectorBasis` and its eigenvalues. Mathlib builds
the basis from orthonormal bases of the eigenspaces: eigenspaces for different eigenvalues are
orthogonal, and together they fill `E`, because a symmetric map always has an eigenvector. -/
theorem eigenspaces : statement := fun _ _ _ _ _ _ _ hT =>
  ⟨hT.eigenvectorBasis rfl, hT.eigenvalues rfl, hT.apply_eigenvectorBasis rfl⟩

end Tau.spectral_theorem
