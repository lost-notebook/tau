# Szemerédi's regularity lemma

<!-- BEGIN GENERATED: badges -->
**Level:** [7 · Research](../../../../levels/level-7.md) · **Areas:** [Graph theory](../../../../categories/graph_theory.md) · [Combinatorial structures](../../../../categories/combinatorial_structures.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For every $\varepsilon > 0$ and every $l$, there is a number $M$ such that the vertices of every finite graph with at least $l$ vertices can be split into between $l$ and $M$ parts of almost equal size, so that the edges between almost all pairs of parts look random up to an error $\varepsilon$.

$$
\forall \varepsilon > 0\ \forall l\ \exists M\ \forall G:\quad V(G) = V_1 \cup \cdots \cup V_k,\quad l \le k \le M,\quad \text{all but } \varepsilon k(k-1) \text{ pairs } (V_i, V_j) \text{ are } \varepsilon\text{-uniform}.
$$

## What it means

A **graph** is a set of vertices with edges between some pairs of them. For two disjoint sets of vertices $U$ and $W$, the **edge density** $d(U, W)$ is the fraction of the $|U| \cdot |W|$ possible edges between them that are present: a number between 0 and 1.

A pair $(U, W)$ is **$\varepsilon$-uniform** (also called $\varepsilon$-regular) if the edges between $U$ and $W$ are spread out evenly, as in a random graph: every large enough piece has about the same density. Precisely, for all $U' \subseteq U$ and $W' \subseteq W$ with $|U'| \ge \varepsilon |U|$ and $|W'| \ge \varepsilon |W|$,

$$
|d(U', W') - d(U, W)| < \varepsilon.
$$

For example, if $U$ and $W$ have 100 vertices each and every edge between them is present, every piece has density 1 and the pair is uniform. If instead the edges join the first 50 vertices of $U$ to all of $W$ and nothing else, the density is $\tfrac12$, but the piece made of the first 50 vertices of $U$ has density 1: for $\varepsilon \le \tfrac12$ the pair is not uniform.

The lemma says that **every** graph, however large and however complicated, can be cut into a bounded number of pieces such that almost every pair of pieces is uniform. The bound $M$ depends only on $\varepsilon$ and $l$, not on the graph. So a graph with a billion vertices and one with a trillion vertices are both described, up to an error $\varepsilon$, by a "picture" with at most $M$ parts and the densities between them.

![Five parts of equal size, with the edge density of each pair; one pair is not ε-uniform. On the right, the definition of an ε-uniform pair.](figures/uniform_partition.svg)

The price is the size of $M$. The proofs give a tower of exponentials $2^{2^{\cdot^{\cdot^{2}}}}$ of height about $\varepsilon^{-5}$, and W. T. Gowers showed in 1997 that a tower (of height a power of $1/\varepsilon$) is really needed for some graphs.

## Why it matters

Endre Szemerédi introduced a first version in 1975 to prove his theorem that dense sets of integers contain arbitrarily long arithmetic progressions, and proved the full lemma in 1978. Combined with the **counting lemma** (uniform pairs contain about the expected number of copies of a small graph), it gives the graph removal lemma, and from that Roth's theorem on three-term arithmetic progressions. It is a basic tool of extremal graph theory and additive combinatorics, and it was extended to hypergraphs by Rödl and his collaborators and by Gowers.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Energy increment](proofs/energy_increment/) | Measure a partition by its mean square density (energy, between 0 and 1); while the partition is not uniform, refine it along the witnesses of non-uniformity, which raises the energy by at least $\varepsilon^5/4$ | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ l : ℕ, ∃ M : ℕ,
    ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
      l ≤ Fintype.card V →
        ∃ P : Finpartition (Finset.univ : Finset V),
          P.IsEquipartition ∧ l ≤ P.parts.card ∧ P.parts.card ≤ M ∧ P.IsUniform G ε
```

Read in plain English:

- `∀ ε : ℝ, 0 < ε → ∀ l : ℕ, ∃ M : ℕ,` "for every real $\varepsilon > 0$ and every whole number $l$ there is a whole number $M$" — chosen **before** the graph, so it depends only on $\varepsilon$ and $l$,
- `∀ (V : Type) [Fintype V] … (G : SimpleGraph V) …` "such that for every finite set of vertices $V$ and every graph $G$ on it" (the bracketed conditions only say that $V$ is finite and that equality and adjacency can be decided),
- `l ≤ Fintype.card V →` "with at least $l$ vertices",
- `∃ P : Finpartition (Finset.univ : Finset V)` "there is a partition $P$ of all the vertices into nonempty parts",
- `P.IsEquipartition` "whose part sizes differ by at most 1",
- `l ≤ P.parts.card ∧ P.parts.card ≤ M` "with between $l$ and $M$ parts",
- `P.IsUniform G ε` "which is $\varepsilon$-uniform for $G$": among the $k(k - 1)$ ordered pairs $(U, W)$ of different parts, at most $\varepsilon \cdot k(k - 1)$ are not $\varepsilon$-uniform, with $\varepsilon$-uniform pairs defined as above (Mathlib's `SimpleGraph.IsUniform`).

**How this compares with the textbook statement.** Textbooks state the lemma in slightly different ways, all equivalent up to changing the constants. Wikipedia's version asks for "at least $M$ vertices" and measures the bad pairs by their total size, $\sum |V_i| |V_j| \le \varepsilon n^2$ over the non-uniform pairs. Here the lemma covers every graph with at least $l$ vertices, the parts must have equal sizes (up to 1), and the bad pairs are counted; for parts of equal size, counting pairs and weighting them by size are the same up to rounding. The pair of a part with itself is not considered. The strict inequality $< \varepsilon$ in the definition of a uniform pair is slightly stronger than $\le \varepsilon$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Corners theorem](../../combinatorial_structures/corners_theorem/README.md)
- **Wanted (not in the library yet):** Triangle removal lemma: a graph on n vertices with o(n³) triangles can be made triangle-free by removing o(n²) edges
- **Wanted (not in the library yet):** Graph counting lemma: in ε-regular pairs, the number of copies of a small graph is close to what the edge densities predict
- **Wanted (not in the library yet):** Szemerédi's theorem: every subset of the integers with positive upper density contains arbitrarily long arithmetic progressions
- **Wanted (not in the library yet):** Gowers's lower bound: the number of parts in the regularity lemma must sometimes grow like a tower of exponentials in 1/ε
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Szemerédi regularity lemma](https://en.wikipedia.org/wiki/Szemer%C3%A9di_regularity_lemma): the statement, the definitions, the energy increment proof, the equitable version, the tower bound and Gowers's lower bound, applications and history
- [Mathlib: `Combinatorics/SimpleGraph/Regularity/Lemma.lean`](https://github.com/leanprover-community/mathlib4/blob/master/Mathlib/Combinatorics/SimpleGraph/Regularity/Lemma.lean): the equipartition version proved here and the outline of its proof
