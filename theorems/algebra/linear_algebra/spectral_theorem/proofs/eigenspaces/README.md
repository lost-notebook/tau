# Spectral theorem: proof with orthogonal eigenspaces

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The Lean proof applies Mathlib's `LinearMap.IsSymmetric.eigenvectorBasis` (with `eigenvalues` and `apply_eigenvectorBasis`), which is the whole theorem. The human proof below follows the same plan as Mathlib's proof; for Step 3 Mathlib uses a different argument at the maximum (Lagrange multipliers), noted in the table.

## Idea

Two facts make symmetric maps special: their eigenvalues are real, and eigenvectors for different eigenvalues are perpendicular. So the eigenspaces sit at right angles to each other. If together they missed some direction, the part of the space perpendicular to all of them would be mapped into itself, and a symmetric map on a nonzero space always has an eigenvector, found at the maximum of $\langle T x, x \rangle$ on the unit sphere. That would be a new eigenvector outside all eigenspaces, which is impossible. So the eigenspaces fill the space, and orthonormal bases of them, put together, form the basis we want.

![The symmetric matrix with rows (2, 1) and (1, 2) stretches the plane by 3 and by 1 along two perpendicular eigenvectors.](../../figures/ellipse.svg)

## Proof

Let $T$ be symmetric on a finite-dimensional inner product space $E$ over $\mathbb{K} = \mathbb{R}$ or $\mathbb{C}$. The inner product is linear in the first slot and satisfies $\langle y, x \rangle = \overline{\langle x, y \rangle}$.

1. **Eigenvalues are real.** If $T v = \mu v$ with $v \ne 0$, then
   $$\mu \|v\|^2 = \langle T v, v \rangle = \langle v, T v \rangle = \overline{\mu}\, \|v\|^2,$$
   so $\mu = \overline{\mu}$ is real. In the same way $\langle T x, x \rangle = \langle x, T x \rangle = \overline{\langle T x, x \rangle}$ is real for every $x$.
2. **Eigenspaces are perpendicular.** If $T v = \mu v$ and $T w = \lambda w$ with real $\mu \ne \lambda$, then $\mu \langle v, w \rangle = \langle T v, w \rangle = \langle v, T w \rangle = \lambda \langle v, w \rangle$, so $\langle v, w \rangle = 0$.
3. **An eigenvector exists** (if $E \ne \{0\}$). The function $x \mapsto \langle T x, x \rangle$ is real and continuous, and the unit sphere $\{ \|x\| = 1 \}$ of a finite-dimensional space is closed and bounded, hence compact. So the function has a largest value $M$ on the sphere, at some $x_0$. Then $S = M \cdot \mathrm{id} - T$ is symmetric with $\langle S x, x \rangle \ge 0$ for every $x$ (scale $x$ to the sphere) and $\langle S x_0, x_0 \rangle = 0$. For such an $S$, the Cauchy–Schwarz inequality for $\langle S x, y \rangle$ gives
   $$|\langle S x_0, y \rangle|^2 \le \langle S x_0, x_0 \rangle \, \langle S y, y \rangle = 0 \quad \text{for every } y.$$
   Taking $y = S x_0$ gives $S x_0 = 0$, that is, $T x_0 = M x_0$.
4. **The eigenspaces fill $E$.** Let $U$ be the subspace spanned by all eigenvectors of $T$, and $W = U^\perp$ the vectors perpendicular to $U$.
   - $W$ is mapped into itself: if $w \in W$ and $v$ is an eigenvector, $T v = \mu v$, then $\langle T w, v \rangle = \langle w, T v \rangle = \mu \langle w, v \rangle = 0$.
   - So $T$ restricts to a symmetric map of $W$. If $W \ne \{0\}$, Step 3 gives an eigenvector $w \in W$. But $w$ is then an eigenvector of $T$, so $w \in U$, and $w \perp w$ forces $w = 0$: a contradiction. Hence $W = \{0\}$ and $U = E$.
5. **Put the bases together.** Choose an orthonormal basis of each eigenspace (Gram–Schmidt). By Step 2, vectors from different eigenspaces are perpendicular, so all of them together are orthonormal, hence linearly independent; by Step 4 they span $E$. So they form an orthonormal basis of eigenvectors, with $n = \dim E$ elements, which we number $b_0, \ldots, b_{n-1}$. Their eigenvalues are real by Step 1. ∎

Example: for $A = \begin{pmatrix} 2 & 1 \\ 1 & 2 \end{pmatrix}$, $\langle A x, x \rangle = 2x_1^2 + 2x_1 x_2 + 2x_2^2$ is largest on the unit circle at $x_0 = \frac{1}{\sqrt 2}(1, 1)$, with value $M = 3$ (Step 3). The perpendicular line $W$ is spanned by $\frac{1}{\sqrt 2}(1, -1)$, which $A$ maps into itself with eigenvalue 1 (Step 4).

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Whole proof | The basis `hT.eigenvectorBasis rfl`, the real numbers `hT.eigenvalues rfl`, and the equations `hT.apply_eigenvectorBasis rfl` (`rfl` says that the dimension is `Module.finrank 𝕜 E`) | `LinearMap.IsSymmetric.eigenvectorBasis`, `LinearMap.IsSymmetric.eigenvalues`, `LinearMap.IsSymmetric.apply_eigenvectorBasis` |
| 1 | Inside Mathlib | `LinearMap.IsSymmetric.conj_eigenvalue_eq_self` |
| 2 | Inside Mathlib | `LinearMap.IsSymmetric.orthogonalFamily_eigenspaces` |
| 3 | Inside Mathlib: the maximum of the Rayleigh quotient $\langle T x, x \rangle / \|x\|^2$ is an eigenvalue. Mathlib shows that the maximum point is an eigenvector with Lagrange multipliers instead of the Cauchy–Schwarz argument of Step 3 | `LinearMap.IsSymmetric.hasEigenvalue_iSup_of_finiteDimensional`, `IsSelfAdjoint.hasEigenvector_of_isMaxOn` |
| 4 | Inside Mathlib | `LinearMap.IsSymmetric.orthogonalComplement_iSup_eigenspaces_invariant`, `LinearMap.IsSymmetric.orthogonalComplement_iSup_eigenspaces_eq_bot` |
| 5 | Inside Mathlib: orthonormal bases of the eigenspaces are collected and renumbered by `Fin n` (sorted by decreasing eigenvalue) | `DirectSum.IsInternal.subordinateOrthonormalBasis`, `LinearMap.IsSymmetric.direct_sum_isInternal` |

None of Steps 1–5 is written out in `Proof.lean`.

[View the Lean proof](Proof.lean)
