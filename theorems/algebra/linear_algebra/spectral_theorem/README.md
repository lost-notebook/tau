# Spectral theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Linear algebra](../../../../categories/linear_algebra.md) · [Functional analysis](../../../../categories/functional_analysis.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

A self-adjoint linear map $T$ on a finite-dimensional real or complex inner product space has an orthonormal basis of eigenvectors, and its eigenvalues are real:

$$
T b_i = \mu_i b_i \quad (i = 1, \ldots, n), \qquad \langle b_i, b_j \rangle = \begin{cases} 1 & i = j \\ 0 & i \ne j \end{cases}, \qquad \mu_i \in \mathbb{R}.
$$

For matrices: every real symmetric matrix can be written $A = Q D Q^{\mathsf T}$, with $Q$ orthogonal (its columns are the $b_i$) and $D$ diagonal (with the $\mu_i$ on the diagonal).

## What it means

An **inner product space** is a vector space with an inner product $\langle x, y \rangle$, like the dot product on $\mathbb{R}^n$ or $\langle x, y \rangle = \sum x_i \overline{y_i}$ on $\mathbb{C}^n$; it gives lengths $\|x\| = \sqrt{\langle x, x \rangle}$ and right angles ($\langle x, y \rangle = 0$). A linear map $T$ is **self-adjoint** (or **symmetric**) if

$$\langle T x, y \rangle = \langle x, T y \rangle \quad \text{for all } x, y.$$

On $\mathbb{R}^n$ with the dot product, these are the maps given by symmetric matrices ($A^{\mathsf T} = A$); on $\mathbb{C}^n$, by Hermitian matrices ($\overline{A}^{\mathsf T} = A$). An **eigenvector** of $T$ is a nonzero $v$ with $T v = \mu v$; the number $\mu$ is its **eigenvalue**. An **orthonormal basis** is a basis of unit vectors at right angles to each other.

The theorem says that a symmetric map is, in well-chosen perpendicular coordinates, just a stretch along each axis by a real factor. Example: the matrix $A = \begin{pmatrix} 2 & 1 \\ 1 & 2 \end{pmatrix}$ is symmetric. For $b_1 = \frac{1}{\sqrt 2}(1, 1)$ and $b_2 = \frac{1}{\sqrt 2}(1, -1)$,

$$A b_1 = \tfrac{1}{\sqrt 2}(3, 3) = 3 b_1, \qquad A b_2 = \tfrac{1}{\sqrt 2}(1, -1) = 1 \cdot b_2,$$

and $b_1 \cdot b_2 = \frac{1}{2}(1 - 1) = 0$. So $A$ stretches the plane by 3 along $b_1$ and leaves the perpendicular direction $b_2$ alone; it turns the unit circle into an ellipse with axes along $b_1$ and $b_2$.

![The symmetric matrix with rows (2, 1) and (1, 2) maps the unit circle to an ellipse whose axes point along the perpendicular eigenvectors b1 and b2, stretched by the eigenvalues 3 and 1.](figures/ellipse.svg)

Symmetry matters. The rotation by 90°, $\begin{pmatrix} 0 & -1 \\ 1 & 0 \end{pmatrix}$, has no real eigenvector at all, and the shear $\begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$ has only one direction of eigenvectors; neither matrix is symmetric.

## Why it matters

It makes symmetric matrices easy to compute with: in the basis of eigenvectors the matrix becomes diagonal, so for example $A^k = Q D^k Q^{\mathsf T}$ needs only the powers $\mu_i^k$. It also simplifies quadratic forms by a rotation of the axes: with $x = (u + v)/\sqrt 2$ and $y = (u - v)/\sqrt 2$ (coordinates along $b_1$ and $b_2$), the form $2x^2 + 2xy + 2y^2$ of the matrix above becomes $3u^2 + v^2$, an ellipse in standard position. Cauchy proved the theorem for real symmetric matrices; John von Neumann's generalization to self-adjoint operators on infinite-dimensional Hilbert spaces is a central result of operator theory and functional analysis.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Orthogonal eigenspaces](proofs/eigenspaces/) | Eigenvalues are real and eigenspaces are perpendicular; a symmetric map always has an eigenvector (a maximum of $\langle T x, x \rangle$ on the unit sphere), so the eigenspaces fill the whole space | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (𝕜 E : Type) [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [FiniteDimensional 𝕜 E] (T : E →ₗ[𝕜] E), T.IsSymmetric →
    ∃ (b : OrthonormalBasis (Fin (Module.finrank 𝕜 E)) 𝕜 E)
      (μ : Fin (Module.finrank 𝕜 E) → ℝ), ∀ i, T (b i) = (μ i : 𝕜) • b i
```

Read in plain English:

- `∀ (𝕜 E : Type) [RCLike 𝕜]` "for $\mathbb{K} = \mathbb{R}$ or $\mathbb{C}$" (`RCLike` is Mathlib's class for these two fields),
- `[NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]` "and every finite-dimensional inner product space $E$ over $\mathbb{K}$",
- `(T : E →ₗ[𝕜] E), T.IsSymmetric →` "and every linear map $T : E \to E$ with $\langle T x, y \rangle = \langle x, T y \rangle$ for all $x, y$",
- `∃ (b : OrthonormalBasis (Fin (Module.finrank 𝕜 E)) 𝕜 E)` "there is an orthonormal basis $b_0, \ldots, b_{n-1}$ of $E$, where $n$ = `Module.finrank 𝕜 E` is the dimension of $E$",
- `(μ : Fin (Module.finrank 𝕜 E) → ℝ)` "and real numbers $\mu_0, \ldots, \mu_{n-1}$",
- `∀ i, T (b i) = (μ i : 𝕜) • b i` "such that $T b_i = \mu_i b_i$ for every $i$"; `(μ i : 𝕜)` views the real number $\mu_i$ as an element of $\mathbb{K}$, and `•` is multiplication of a vector by a number.

The statement is about linear maps rather than matrices; the matrix form is the case $E = \mathbb{R}^n$ (or $\mathbb{C}^n$) with the standard inner product, with $Q$ the matrix whose columns are the $b_i$. That the eigenvalues are real is part of the statement, because the $\mu_i$ have type `ℝ`.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Cayley–Hamilton theorem](../cayley_hamilton/README.md)
- **Wanted (not in the library yet):** Spectral theorem for normal operators: a complex linear map that commutes with its adjoint has an orthonormal basis of eigenvectors
- **Wanted (not in the library yet):** Spectral theorem for compact self-adjoint operators on Hilbert spaces
- **Wanted (not in the library yet):** Courant–Fischer min-max theorem for the eigenvalues of a symmetric matrix
- **Wanted (not in the library yet):** A real symmetric matrix is positive definite exactly when all its eigenvalues are positive
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Spectral theorem](https://en.wikipedia.org/wiki/Spectral_theorem): the statement, the proof, the existence of an eigenvector by maximization, generalizations, history
- [ProofWiki: Spectral Theorem for Real Symmetric Matrices](https://proofwiki.org/wiki/Spectral_Theorem_for_Real_Symmetric_Matrices): the matrix form $A = U D U^{\mathsf T}$
