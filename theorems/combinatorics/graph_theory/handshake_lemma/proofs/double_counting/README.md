# Handshake lemma: double counting proof

[← Back to the theorem](../../)

## Idea

Count the **ordered pairs** $(v, w)$ of vertices joined by an edge, in two ways. Grouped by their first vertex $v$, there are $\deg(v)$ of them for each $v$, so the total is the sum of the degrees. Grouped by the edge they lie on, each edge $\{v, w\}$ gives exactly two pairs, $(v, w)$ and $(w, v)$, so the total is twice the number of edges. Same collection, so same count.

![Each edge carries two small arrows, one from each end: 6 edges give 12 arrows, and counting the arrows by their starting vertex gives the degrees.](../../figures/degrees.svg)

In the picture, the ordered pair $(v, w)$ is drawn as a small arrow on the edge, pointing from $v$ towards $w$.

## Proof

Let $G$ be a finite simple graph with vertex set $V$ and edge set $E$.

1. **The collection.** Let $P$ be the set of ordered pairs $(v, w)$ such that $v$ and $w$ are joined by an edge.
2. **Count by first vertex.** For a fixed $v$, the pairs $(v, w)$ in $P$ correspond exactly to the neighbours $w$ of $v$. There are $\deg(v)$ of them. Adding over all $v$:
   $$|P| = \sum_{v \in V} \deg(v).$$
3. **Count by edge.** Each pair $(v, w)$ in $P$ lies on the edge $\{v, w\}$. For a fixed edge $\{a, b\}$, the pairs lying on it are exactly $(a, b)$ and $(b, a)$. These are two **different** pairs, because $a \neq b$ (a simple graph has no loops). Adding over all edges:
   $$|P| = 2\,|E|.$$
4. **Compare.** $\sum_{v} \deg(v) = |P| = 2\,|E|$, which is even. ∎

Example (the picture): the 6 edges give 12 arrows. Counting by starting vertex: 2 leave $A$, 3 leave $B$, 3 leave $C$, 3 leave $D$, 1 leaves $E$, and $2 + 3 + 3 + 3 + 1 = 12$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `P := univ.filter (fun p => G.Adj p.1 p.2)`, a finite set of pairs in `V × V` | `Finset.filter` |
| 2 | `hcount1`: split `P` by first coordinate; for each `v`, the part with first coordinate `v` is the set of neighbours of `v`, mapped by `w ↦ (v, w)`, so it has `deg v` elements | `Finset.card_eq_sum_card_fiberwise`, `Finset.card_map`, `SimpleGraph.card_neighborFinset_eq_degree` |
| 3 | `hcount2`: split `P` by the edge `s(v, w)`; for an edge `s(a, b)` the part is `{(a, b), (b, a)}`, which has 2 elements because `a ≠ b` | `Finset.card_eq_sum_card_fiberwise`, `Sym2.ind`, `Sym2.eq_iff`, `Finset.card_pair`, `SimpleGraph.Adj.ne` |
| 4 | `hsum` joins the two counts; `Even` is witnessed by the number of edges | `Even` |

`s(a, b)` is Mathlib's notation for the unordered pair $\{a, b\}$, which is how it represents an edge. Mathlib's own version is `SimpleGraph.sum_degrees_eq_twice_card_edges`, which counts "darts" (Mathlib's name for these ordered pairs) in the same way.

[View the Lean proof](Proof.lean)
