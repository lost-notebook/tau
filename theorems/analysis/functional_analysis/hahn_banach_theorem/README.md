# Hahn–Banach theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Functional analysis](../../../../categories/functional_analysis.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

A bounded linear functional on a subspace of a real or complex normed space extends to the whole space without increasing its norm:

$$
f : M \to \mathbb{K} \text{ linear and bounded}, \ M \subseteq E \quad \Longrightarrow \quad \text{there is } g : E \to \mathbb{K} \text{ linear with } g = f \text{ on } M \text{ and } \|g\| = \|f\|,
$$

where $\mathbb{K}$ is $\mathbb{R}$ or $\mathbb{C}$.

## What it means

A **normed space** $E$ is a vector space with a length $\|x\|$ for each vector (for example $\mathbb{R}^n$ with the usual length, or spaces of functions with $\|h\| = \max |h|$). A **linear functional** is a linear map $f$ from a subspace $M$ to the scalars. It is **bounded** if $|f(x)| \le C \|x\|$ for some constant $C$ and all $x \in M$; the smallest such $C$ is the **norm** $\|f\|$. Bounded is the same as continuous for linear maps.

Extending $f$ linearly to all of $E$ is easy with a basis; the difficulty is to keep the bound. The theorem says the bound can always be kept, with the same constant.

**Example.** Take $E = \mathbb{R}^2$ with the norm $\|(x, y)\| = |x| + |y|$, the subspace $M$ = the $x$-axis, and $f(x, 0) = x$, so $\|f\| = 1$. Every linear extension has the form $g(x, y) = x + c y$. Its norm is $\max(1, |c|)$ (the largest value of $|g|$ on the unit ball, the diamond with corners $(\pm 1, 0)$ and $(0, \pm 1)$, is reached at a corner). So every $c$ with $|c| \le 1$ gives a norm-preserving extension, and the extension is not unique. In the figure, each such $g$ is drawn through its line $g = 1$, which touches the diamond at $(1, 0)$ without entering it. With the usual Euclidean length instead, only $c = 0$ works, because $|x + cy| \le \sqrt{x^2 + y^2}$ for all $(x, y)$ forces $1 + c^2 \le 1$.

![The unit ball of the norm |x| + |y| (a diamond), the x-axis M, and the lines x + c·y = 1 for c between −1 and 1, all touching the diamond at (1, 0).](figures/extensions.svg)

## Why it matters

The Hahn–Banach theorem guarantees that a normed space has many bounded linear functionals: enough to separate its points, and, for each vector $x$, one of norm $1$ that takes the value $\|x\|$ at $x$. This is the basis of duality in functional analysis (the dual space, weak topologies, reflexivity). In geometric form it separates disjoint convex sets by hyperplanes, which is used throughout convex geometry and optimization. Eduard Helly proved the first version in 1912 and Marcel Riesz a related extension theorem in 1923; Hans Hahn (1927) and Stefan Banach (1929) proved the general theorem independently.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Dominated extensions and Zorn's lemma](proofs/dominated_extension/) | Extend one dimension at a time while keeping $\lvert g(x) \rvert \le \|f\| \, \|x\|$; Zorn's lemma gives an extension to the whole space; the complex case reduces to real parts | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (𝕜 : Type) [RCLike 𝕜] (E : Type) [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) (f : p →L[𝕜] 𝕜),
    ∃ g : E →L[𝕜] 𝕜, (∀ x : p, g x = f x) ∧ ‖g‖ = ‖f‖
```

Read in plain English:

- `∀ (𝕜 : Type) [RCLike 𝕜]` "for $\mathbb{K} = \mathbb{R}$ or $\mathbb{C}$" (Mathlib's class `RCLike` covers exactly these two fields),
- `(E : Type) [NormedAddCommGroup E] [NormedSpace 𝕜 E]` "for every normed space $E$ over $\mathbb{K}$",
- `(p : Submodule 𝕜 E)` "every subspace $M$ of $E$" (a subspace is a submodule over a field),
- `(f : p →L[𝕜] 𝕜)` "every continuous linear functional $f$ on $M$" (`→L` means continuous and linear),
- `∃ g : E →L[𝕜] 𝕜,` "there is a continuous linear functional $g$ on $E$",
- `(∀ x : p, g x = f x)` "that agrees with $f$ on $M$",
- `‖g‖ = ‖f‖` "and has the same norm". For continuous linear maps Mathlib's `‖·‖` is the operator norm, the smallest $C$ with $|g(x)| \le C \|x\|$.

The subspace need not be closed, and $E$ need not be complete. Mathlib's version is `exists_extension_norm_eq` (for fields that behave like $\mathbb{R}$ or $\mathbb{C}$, and seminormed spaces). The more general "dominated extension" form, with a sublinear function in place of $\|f\| \, \|x\|$, is listed under "wanted".

<!-- BEGIN GENERATED: connections -->
## Connections

- **Wanted (not in the library yet):** Hahn–Banach dominated extension theorem: a linear functional on a subspace dominated by a sublinear function extends to the whole space, still dominated
- **Wanted (not in the library yet):** Hahn–Banach separation theorem: two disjoint convex sets, one of them open, are separated by a closed hyperplane
- **Wanted (not in the library yet):** For every x in a normed space there is a functional g with ‖g‖ ≤ 1 and g(x) = ‖x‖
- **Wanted (not in the library yet):** Zorn's lemma: a partial order in which every chain has an upper bound has a maximal element
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Hahn–Banach theorem](https://en.wikipedia.org/wiki/Hahn%E2%80%93Banach_theorem): the norm-preserving and dominated versions, the one-dimensional extension lemma and Zorn's lemma, the complex case, separation theorems, history
- [ProofWiki: Hahn-Banach Theorem](https://proofwiki.org/wiki/Hahn-Banach_Theorem): the dominated extension theorem over $\mathbb{R}$ and $\mathbb{C}$, history
