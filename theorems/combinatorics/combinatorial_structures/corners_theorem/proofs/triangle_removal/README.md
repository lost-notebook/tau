# Corners theorem: Solymosi's proof with the triangle removal lemma

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The Lean proof applies Mathlib's theorem `corners_theorem_nat` and translates it into the form of the statement (a corner in $\mathbb{N} \times \mathbb{N}$ written with $x_1 + y_2 = x_2 + y_1$ becomes $(x, y), (x + d, y), (x, y + d)$ in $\mathbb{Z} \times \mathbb{Z}$). Mathlib proves the corners theorem as below, with the triangle removal lemma, which it proves from the regularity lemma. Steps 1–4 are complete; the triangle removal lemma (Step 0) is stated and its proof only outlined. The library's [regularity lemma](../../../../graph_theory/szemeredi_regularity_lemma/) is related, but the Lean proof does not import it: Mathlib's triangle removal lemma uses Mathlib's own version.

## Idea

Make a graph whose vertices are the vertical, horizontal and diagonal lines of the grid, joining two lines when they cross at a point of $A$. Each point of $A$ gives a triangle (the three lines through it), and a corner is exactly a triangle made of three different points. In a corner-free set, the only triangles are the $|A|$ "trivial" ones, one per point, and they share no edges. The triangle removal lemma says that a graph with so few triangles can be made triangle-free by removing few edges; but here one must remove an edge from each of the $|A|$ disjoint triangles. So $|A|$ is small.

![The corner (2, 1), (5, 1), (2, 4): the vertical, horizontal and diagonal lines through it meet in pairs at its three points.](../../figures/corner.svg)

## Proof

0. **Triangle removal lemma.** For every $\varepsilon > 0$ there is $c > 0$ such that every graph on $n$ vertices from which one must remove at least $\varepsilon n^2$ edges to destroy all triangles has at least $c\, n^3$ triangles. *(Outline: take an $\varepsilon/4$-uniform partition from the regularity lemma, and delete the edges inside parts, between non-uniform pairs and between pairs of density below $\varepsilon/2$. Fewer than $\varepsilon n^2$ edges are deleted, so a triangle survives; its three parts are pairwise uniform and dense, and the counting lemma then gives at least $c\, n^3$ triangles, where $c$ depends only on $\varepsilon$ through the bound $M$ of the regularity lemma.)*

Now let $A \subseteq \{0, \ldots, N - 1\}^2$ have at least $\delta N^2$ points, and suppose it has no corner.

1. **The graph.** Take one vertex for each vertical line $x = i$ ($N$ of them), each horizontal line $y = j$ ($N$), and each diagonal line $x + y = k$ ($2N - 1$). Join two vertices of different kinds when the two lines meet at a point of $A$. The graph has $n = 4N - 1$ vertices.
2. **Triangles are trivial.** A triangle consists of lines $x = i$, $y = j$, $x + y = k$ meeting pairwise in $A$: the points $(i, j)$, $(i, k - i)$ and $(k - j, j)$ are in $A$. With $d = k - i - j$ these are $(i, j)$, $(i, j + d)$, $(i + d, j)$: a corner unless $d = 0$. Since $A$ has no corner, $d = 0$, and the three lines all pass through the single point $(i, j)$. So the triangles are exactly the $|A|$ triangles "the three lines through a point of $A$".
3. **They are edge-disjoint.** Two lines of different kinds meet in at most one point, so each edge belongs to the triangle of exactly one point. To destroy all $|A|$ triangles one must remove at least one edge from each, that is at least $|A| \ge \delta N^2 \ge \frac{\delta}{16} n^2$ edges.
4. **Contradiction for large $N$.** By Step 0 with $\varepsilon = \delta/16$, the graph has at least $c\, n^3$ triangles. But it has only $|A| \le N^2 < n^2$ triangles. So $c\, n^3 < n^2$, that is $n < 1/c$. For $N \ge N_0$ with $4N_0 - 1 \ge 1/c$ this is impossible: $A$ must contain a corner. ∎

Mathlib carries this out in a finite abelian group $G$ (the corners theorem for $G \times G$, with lines $x$, $y$ and $x + y$ in $G$), and then embeds $\{0, \ldots, N - 1\}$ into the integers modulo $2N + 1$, where sums of two coordinates never wrap around, so corners in the group are corners in the grid.

## How the Lean proof follows it

| Step | In `Proof.lean` | Mathlib result used |
|---|---|---|
| Threshold | `N₀ = cornersTheoremBound (δ / 9)` | `cornersTheoremBound` (built from `SimpleGraph.triangleRemovalBound`) |
| 0–4 | `hnot`: Mathlib's theorem, applied to the copy `toNatPts A` of $A$ in $\mathbb{N} \times \mathbb{N}$, says that this copy is not corner-free | `corners_theorem_nat`, which uses `corners_theorem` and `SimpleGraph.FarFromTriangleFree.le_card_cliqueFinset` |
| Translation | `toNatPts`, `mem_toNatPts`: points with nonnegative coordinates move between $\mathbb{Z}^2$ and $\mathbb{N}^2$ without change; `hinj`, `hcard'`: the copy has the same size; `hsub`: it lies in `range N ×ˢ range N` | `Int.toNat_of_nonneg`, `Finset.card_image_of_injOn` |
| The corner | From `IsCorner` with $x_1 \ne x_2$, take $x = x_1$, $y = y_1$, $d = x_2 - x_1$; then $y + d = y_2$ by $x_1 + y_2 = x_2 + y_1$ | `IsCorner.fst_fst_mem`, `IsCorner.snd_fst_mem`, `IsCorner.fst_snd_mem`, `IsCorner.add_eq_add` |

Steps 0–4 are not written out in `Proof.lean`; the file applies Mathlib's theorem and translates its statement.

[View the Lean proof](Proof.lean)
