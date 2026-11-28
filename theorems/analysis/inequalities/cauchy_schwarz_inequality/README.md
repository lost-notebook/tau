# Cauchy–Schwarz inequality

<!-- BEGIN GENERATED: badges -->
**Level:** [3 · Pre-university](../../../../levels/level-3.md) · **Areas:** [Inequalities](../../../../categories/inequalities.md) · [Linear algebra](../../../../categories/linear_algebra.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For all real numbers $a_1, \ldots, a_n$ and $b_1, \ldots, b_n$:

$$
(a_1 b_1 + a_2 b_2 + \cdots + a_n b_n)^2 \leq (a_1^2 + a_2^2 + \cdots + a_n^2)\,(b_1^2 + b_2^2 + \cdots + b_n^2)
$$

## What it means

Multiply two lists of numbers entry by entry and add: that is the left side, squared. Square each list's entries and add, then multiply the two totals: that is the right side. The left side can never be bigger.

Example: $a = (1, 2, 3)$ and $b = (4, 5, 6)$. Left: $(4 + 10 + 18)^2 = 32^2 = 1024$. Right: $(1 + 4 + 9)(16 + 25 + 36) = 14 \cdot 77 = 1078$. And $1024 \leq 1078$. ✓

Equality happens when one list is a multiple of the other. With $a = (1, 2, 3)$ and $b = (2, 4, 6)$: left $(2 + 8 + 18)^2 = 784$, right $14 \cdot 56 = 784$.

**The picture.** Think of $a$ and $b$ as arrows (vectors) in $n$-dimensional space. The sum $a_1 b_1 + \cdots + a_n b_n$ is their **dot product** $a \cdot b$, and $a_1^2 + \cdots + a_n^2$ is the squared length $\lVert a \rVert^2$. In the plane and in space, $a \cdot b = \lVert a \rVert\,\lVert b \rVert \cos\theta$, where $\theta$ is the angle between the arrows. Since $\cos\theta$ is between $-1$ and $1$, squaring gives $(a \cdot b)^2 \leq \lVert a \rVert^2 \lVert b \rVert^2$: exactly the inequality.

![Two arrows a and b with angle θ between them; the shadow of b on a has length ‖b‖ cos θ.](figures/projection.svg)

In higher dimensions there is no picture to rely on, and the theorem works the other way round: Cauchy–Schwarz guarantees that $\frac{a \cdot b}{\lVert a \rVert\,\lVert b \rVert}$ lies between $-1$ and $1$, so it can be *used* to define the angle between two vectors.

## Why it matters

It is one of the most used inequalities in mathematics. It gives the triangle inequality for vectors, $\lVert a + b \rVert \leq \lVert a \rVert + \lVert b \rVert$, and so the fact that distances in $n$-dimensional space behave as they should. It makes angles between vectors meaningful, as above. The same inequality holds for integrals of functions and for any "inner product", which makes it a basic tool in analysis, probability (correlations are always between $-1$ and $1$) and physics. In olympiad problems it is, with [AM–GM](../am_gm_two/), the first inequality to try.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Lagrange's identity](proofs/lagrange_identity/) | The difference between the two sides is half the sum of the squares $(a_i b_j - a_j b_i)^2$, so it is never negative | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (n : ℕ) (a b : Fin n → ℝ), (∑ i, a i * b i) ^ 2 ≤ (∑ i, a i ^ 2) * (∑ i, b i ^ 2)
```

Read in plain English:

- `∀ (n : ℕ)` "for every natural number `n`" (the length of the lists),
- `(a b : Fin n → ℝ)` "and any two lists `a`, `b` of `n` real numbers": `Fin n` is the set of indices $0, 1, \ldots, n - 1$, and `a i` is the entry of `a` at index `i`,
- `(∑ i, a i * b i) ^ 2` "the square of $a_0 b_0 + a_1 b_1 + \cdots$", the sum running over all indices,
- `≤ (∑ i, a i ^ 2) * (∑ i, b i ^ 2)` "is at most $(a_0^2 + a_1^2 + \cdots)(b_0^2 + b_1^2 + \cdots)$".

The indices start at 0 instead of 1; that only renames the entries. For $n = 0$ both lists are empty, all sums are 0, and the statement says $0 \leq 0$.

This is the version for lists of real numbers, sometimes called Cauchy's inequality. The general Cauchy–Schwarz inequality, for vectors in any inner product space, is listed under "wanted" below.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [AM–GM inequality for two numbers](../am_gm_two/README.md)
- **Wanted (not in the library yet):** Cauchy–Schwarz inequality in inner product spaces: |⟨u, v⟩|² ≤ ⟨u, u⟩⟨v, v⟩
- **Wanted (not in the library yet):** Equality in Cauchy–Schwarz holds exactly when one list is a multiple of the other
- **Wanted (not in the library yet):** Triangle inequality for vectors: ‖u + v‖ ≤ ‖u‖ + ‖v‖ (follows from Cauchy–Schwarz)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Cauchy's Inequality](https://proofwiki.org/wiki/Cauchy%27s_Inequality): statement for real numbers, and a proof with the discriminant of a quadratic
- [Wikipedia: Lagrange's identity](https://en.wikipedia.org/wiki/Lagrange%27s_identity): the identity used in the proof, and how it implies the inequality
- [Wikipedia: Cauchy–Schwarz inequality](https://en.wikipedia.org/wiki/Cauchy%E2%80%93Schwarz_inequality): the general statement, history, applications
