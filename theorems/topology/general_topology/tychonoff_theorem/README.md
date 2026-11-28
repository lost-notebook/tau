# Tychonoff's theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [General topology](../../../../categories/general_topology.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Any product of compact spaces is compact:

$$
X_i \text{ compact for every } i \in I \quad \Longrightarrow \quad \prod_{i \in I} X_i \text{ compact (in the product topology)},
$$

however many factors there are: finitely many, countably many or uncountably many.

## What it means

A topological space is **compact** if every cover of it by open sets has a finite subcover (see [Heine–Borel](../heine_borel/), which shows that $[a, b]$ is compact). The **product** $\prod_{i \in I} X_i$ consists of all families $x = (x_i)_{i \in I}$ with $x_i \in X_i$; for $I = \{1, 2\}$ these are pairs, for $I = \mathbb{N}$ sequences, and for $I = \mathbb{R}$ functions from $\mathbb{R}$ to the $X_i$.

The **product topology** is the coarsest one that makes every coordinate map $x \mapsto x_i$ continuous. Its basic open sets restrict **finitely many** coordinates and leave the rest free:

$$
\{ y : y_{i_1} \in V_1, \ldots, y_{i_k} \in V_k \}, \qquad V_j \text{ open in } X_{i_j}.
$$

Examples:

- The unit square $[0, 1] \times [0, 1]$ is compact, and so is the cube $[0, 1]^n$.
- The **Hilbert cube** $[0, 1]^{\mathbb{N}}$, all sequences with terms in $[0, 1]$, is compact. A sequence of such sequences has a subsequence that converges term by term.
- The set $\{0, 1\}^{\mathbb{N}}$ of all infinite 0–1 sequences is compact (a copy of the Cantor set).
- $[0, 1]^{\mathbb{R}}$, all functions from $\mathbb{R}$ to $[0, 1]$, is compact in the topology of pointwise convergence. This space is too large for sequences to describe its topology, which is why the proof needs more than sequences.

The "finitely many coordinates" in the product topology is essential. With the **box topology**, where every coordinate may be restricted, $\{0, 1\}^{\mathbb{N}}$ becomes an infinite discrete space, and the cover by single points has no finite subcover.

![The Hilbert cube in parallel coordinates: a point x is one value on each axis; a basic neighbourhood restricts the first three axes (orange intervals) and leaves the others free.](figures/product_neighbourhood.svg)

## Why it matters

Tychonoff's theorem is one of the most used results of general topology. It gives the compactness of the closed unit ball of a dual space in the weak-* topology (the Banach–Alaoglu theorem), the existence of the Stone–Čech compactification, and, in logic, the compactness theorem (a set of sentences has a model if every finite subset has one). For infinitely many factors it is equivalent to the axiom of choice (John Kelley, 1950). Andrey Tychonoff proved it for powers of $[0, 1]$ in 1930 and stated the general case in 1935; the short proof with ultrafilters comes from the theory of filters of Henri Cartan and Bourbaki.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Ultrafilters](proofs/ultrafilters/) | A space is compact when every ultrafilter on it converges; the projections of an ultrafilter on the product converge in each factor, and then the ultrafilter converges in the product | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (ι : Type) (X : ι → Type) [∀ i, TopologicalSpace (X i)] [∀ i, CompactSpace (X i)],
    CompactSpace ((i : ι) → X i)
```

Read in plain English:

- `∀ (ι : Type) (X : ι → Type)` "for every index set $\iota$ and every family of sets $X_i$, one for each $i \in \iota$",
- `[∀ i, TopologicalSpace (X i)]` "each $X_i$ is a topological space",
- `[∀ i, CompactSpace (X i)]` "each $X_i$ is compact",
- `CompactSpace ((i : ι) → X i)` "the product $\prod_i X_i$ is compact". In Lean an element of the product is a function that sends each $i$ to an element of $X_i$, and Mathlib gives this type the product topology.

**Which definition of compact.** Mathlib's `CompactSpace Y` says that `Y` as a whole is `IsCompact`, and `IsCompact` is defined with filters. Mathlib proves that it agrees with the open cover definition (`isCompact_iff_finite_subcover`) and with "every ultrafilter converges" (`isCompact_iff_ultrafilter_le_nhds`); the proof uses the second form.

The index set is arbitrary; it may be finite, countable or uncountable. If some $X_i$ is empty, the product is empty and trivially compact. Mathlib's own version is the instance `Pi.compactSpace` (from `isCompact_univ_pi`).

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Heine–Borel theorem](../heine_borel/README.md)
- **Wanted (not in the library yet):** A topological space is compact if and only if every ultrafilter on it converges
- **Wanted (not in the library yet):** Tychonoff's theorem implies the axiom of choice (Kelley, 1950)
- **Wanted (not in the library yet):** Banach–Alaoglu theorem: the closed unit ball of the dual of a normed space is weak-* compact
- **Wanted (not in the library yet):** Heine–Borel theorem in ℝⁿ: a subset of ℝⁿ is compact if and only if it is closed and bounded
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Tychonoff's theorem](https://en.wikipedia.org/wiki/Tychonoff%27s_theorem): statement, the ultrafilter proof and the uses of the axiom of choice, the equivalence with the axiom of choice, applications, history
- [ProofWiki: Tychonoff's Theorem](https://proofwiki.org/wiki/Tychonoff%27s_Theorem): statement and the ultrafilter proof
