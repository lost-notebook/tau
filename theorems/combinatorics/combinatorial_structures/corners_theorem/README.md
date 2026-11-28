# Corners theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [7 · Research](../../../../levels/level-7.md) · **Areas:** [Combinatorial structures](../../../../categories/combinatorial_structures.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Every set containing a fixed positive fraction of the points of a large square grid contains three points of the form $(x, y)$, $(x + d, y)$, $(x, y + d)$ with $d \ne 0$.

$$
\forall \delta > 0\ \exists N_0\ \forall N \ge N_0:\quad A \subseteq \{0, \ldots, N-1\}^2,\ |A| \ge \delta N^2 \ \Longrightarrow\ \exists\, x, y, d \ (d \ne 0):\ (x, y),\ (x + d, y),\ (x, y + d) \in A.
$$

## What it means

A **corner** is a set of three grid points $(x, y)$, $(x + d, y)$, $(x, y + d)$: a point, the point $d$ steps to its right, and the point $d$ steps above it. Together they form an isosceles right triangle with its legs parallel to the axes. The number $d$ may be negative (then the corner points left and down), but not $0$.

The theorem is about **density**. Fix a fraction $\delta$, say $\delta = 1\%$. Once the grid is large enough (at least $N_0 \times N_0$, where $N_0$ depends only on $\delta$), every set $A$ that contains at least $\delta N^2$ of its $N^2$ points has a corner. How the points are arranged does not matter, only how many there are.

![A set of 20 points in the 8 × 8 grid containing the corner (2, 1), (5, 1), (2, 4) with d = 3; the vertical, horizontal and diagonal lines through it meet in pairs at points of A.](figures/corner.svg)

Small grids can avoid corners with many points. For example, in the $2 \times 2$ grid, the three points $(0, 0)$, $(1, 0)$, $(1, 1)$ (three quarters of the grid) contain no corner. Only $d = \pm 1$ fit in the grid, and every candidate corner needs a point that is missing: from $(0, 0)$ with $d = 1$ the point $(0, 1)$; from $(1, 1)$ with $d = -1$ again $(0, 1)$; from $(1, 0)$ the point $(2, 0)$ or $(1, -1)$; the other choices leave the grid. The theorem says that such sets necessarily become a vanishing fraction of the grid as $N$ grows, but very slowly: the best known upper bound for corner-free sets is about $N^2 / (\log \log N)^{0.0137}$.

## Why it matters

Miklós Ajtai and Endre Szemerédi proved the theorem in 1974. In 2003 József Solymosi found a short proof with the **triangle removal lemma**, which itself comes from [Szemerédi's regularity lemma](../../graph_theory/szemeredi_regularity_lemma/). The corners theorem is a two-dimensional version of Roth's theorem on arithmetic progressions, which follows from it directly, and its higher-dimensional forms give the multidimensional Szemerédi theorem.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Triangle removal](proofs/triangle_removal/) | Solymosi: turn a corner-free set into a graph in which every edge lies in exactly one triangle; the triangle removal lemma shows such a graph has few edges | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ δ : ℝ, 0 < δ → ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
    ∀ A : Finset (ℤ × ℤ), A ⊆ Finset.Ico (0 : ℤ) N ×ˢ Finset.Ico (0 : ℤ) N →
      δ * N ^ 2 ≤ A.card →
        ∃ x y d : ℤ, d ≠ 0 ∧ (x, y) ∈ A ∧ (x + d, y) ∈ A ∧ (x, y + d) ∈ A
```

Read in plain English:

- `∀ δ : ℝ, 0 < δ → ∃ N₀ : ℕ,` "for every density $\delta > 0$ there is a threshold $N_0$" (depending only on $\delta$),
- `∀ N : ℕ, N₀ ≤ N →` "such that for every grid size $N \ge N_0$",
- `∀ A : Finset (ℤ × ℤ), A ⊆ Finset.Ico (0 : ℤ) N ×ˢ Finset.Ico (0 : ℤ) N →` "and every finite set $A$ of integer points inside the grid $\{0, \ldots, N - 1\} \times \{0, \ldots, N - 1\}$" (`Finset.Ico 0 N` is $\{0, 1, \ldots, N - 1\}$ and `×ˢ` is the product of sets),
- `δ * N ^ 2 ≤ A.card →` "with at least $\delta N^2$ points",
- `∃ x y d : ℤ, d ≠ 0 ∧ (x, y) ∈ A ∧ (x + d, y) ∈ A ∧ (x, y + d) ∈ A` "contains a corner".

The grid starts at 0 instead of 1, which only shifts every point by $(1, 1)$ and does not change which sets contain corners. Allowing $d < 0$ follows Wikipedia's statement; the version with $d > 0$ only is also true but needs an extra argument (it is listed under "wanted"). Mathlib's own statement (`corners_theorem_nat`) is for subsets of $\mathbb{N} \times \mathbb{N}$, writes a corner as $(x_1, y_1), (x_1, y_2), (x_2, y_1)$ with $x_1 + y_2 = x_2 + y_1$ and $x_1 \ne x_2$, and gives an explicit (astronomically large) $N_0$; the Lean proof translates it into this form.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Used by:** [Roth's theorem on arithmetic progressions](../roth_theorem_3ap/README.md)
- **Related:** [Szemerédi's regularity lemma](../../graph_theory/szemeredi_regularity_lemma/README.md)
- **Wanted (not in the library yet):** Triangle removal lemma: for every ε > 0 there is δ > 0 such that a graph on n vertices with fewer than δn³ triangles can be made triangle-free by removing at most εn² edges
- **Wanted (not in the library yet):** Multidimensional corners theorem and multidimensional Szemerédi theorem (via the hypergraph removal lemma)
- **Wanted (not in the library yet):** Corners theorem with d > 0 only
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Corners theorem](https://en.wikipedia.org/wiki/Corners_theorem): the statement, the history (Ajtai–Szemerédi, Solymosi), Solymosi's proof, the bounds, and the link to Roth's theorem
- [Wikipedia: Graph removal lemma](https://en.wikipedia.org/wiki/Graph_removal_lemma): the triangle removal lemma and its proof from the regularity lemma
- [Mathlib: `Combinatorics/Additive/Corner/Roth.lean`](https://github.com/leanprover-community/mathlib4/blob/master/Mathlib/Combinatorics/Additive/Corner/Roth.lean): the version formalized in Mathlib and its proof
