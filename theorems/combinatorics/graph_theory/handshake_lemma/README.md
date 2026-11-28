# Handshake lemma

<!-- BEGIN GENERATED: badges -->
**Level:** [4 · Undergraduate core](../../../../levels/level-4.md) · **Areas:** [Graph theory](../../../../categories/graph_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

In every finite graph, the degrees of all the vertices add up to twice the number of edges, so their sum is even.

$$
\sum_{v \in V} \deg(v) = 2\,|E|
$$

## What it means

A **graph** is a set of **vertices** (dots) and **edges** (lines joining two different vertices). A **simple** graph has at most one edge between any two vertices and no edge from a vertex to itself. The **degree** $\deg(v)$ of a vertex is the number of edges that touch it.

Example: in the graph below, the degrees are $2, 3, 3, 3, 1$. They add up to $12$, and the graph has $6$ edges: $12 = 2 \times 6$.

![A graph with vertices A to E and six edges; degrees 2, 3, 3, 3, 1 add up to 12 = 2 × 6.](figures/degrees.svg)

The name comes from a party. Each guest counts how many hands they shook. Adding up everyone's count gives twice the number of handshakes, because every handshake involves two hands. So the total is always even.

A consequence: the number of people who shook an **odd** number of hands is even. (A sum of numbers is even only if an even number of them are odd.) In the picture, four vertices have odd degree: $B$, $C$, $D$, $E$.

## Why it matters

It is usually the first theorem in a graph theory course, and a quick test of whether a graph can exist: there is no graph with degrees $3, 3, 3$, because $9$ is odd. Euler used it in 1736 in his solution of the Königsberg bridges problem, the start of graph theory, and it reappears in proofs about walks through every edge, in Sperner's lemma, and in algorithms for the travelling salesperson problem. Its proof is the standard first example of **double counting**: counting one collection in two different ways.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Double counting](proofs/double_counting/) | Count the pairs (vertex, edge at that vertex) once by vertex and once by edge | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj],
    ∑ v, G.degree v = 2 * G.edgeFinset.card ∧ Even (∑ v, G.degree v)
```

Read in plain English:

- `∀ (V : Type) [Fintype V]` "for every set of vertices `V` that is finite",
- `(G : SimpleGraph V)` "and every simple graph `G` on these vertices" (in Mathlib, a simple graph is given by its **adjacency** relation `G.Adj v w`, "`v` and `w` are joined by an edge"; it is symmetric and no vertex is adjacent to itself),
- `[DecidableRel G.Adj]` "where we can decide, for any two vertices, whether they are adjacent" (a technical condition so that degrees can be counted; for a finite graph it is always possible),
- `∑ v, G.degree v` "the sum of the degrees of all vertices",
- `= 2 * G.edgeFinset.card` "equals 2 times the number of edges" (`G.edgeFinset` is the finite set of edges, `.card` its size),
- `∧ Even (∑ v, G.degree v)` "and that sum is even".

The second part follows directly from the first, but it is included because "the sum of the degrees is even" is the form usually quoted.

**Simple graphs only.** The statement is about simple graphs. The same formula holds for graphs with several edges between two vertices, if a loop at a vertex counts twice towards its degree, but that version isn't covered here.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Wanted (not in the library yet):** Every finite graph has an even number of vertices of odd degree
- **Wanted (not in the library yet):** Euler's theorem: a connected graph has a closed walk using every edge exactly once if and only if every vertex has even degree
- **Wanted (not in the library yet):** The degree sum formula for multigraphs with loops
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Handshake Lemma](https://proofwiki.org/wiki/Handshake_Lemma): statement and the proof that every edge is counted twice
- [Wikipedia: Handshaking lemma](https://en.wikipedia.org/wiki/Handshaking_lemma): statement, the odd-degree consequence, handshake interpretation, Euler and Königsberg, applications
