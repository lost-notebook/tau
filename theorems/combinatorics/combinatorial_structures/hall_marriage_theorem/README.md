# Hall's marriage theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Combinatorial structures](../../../../categories/combinatorial_structures.md) · [Graph theory](../../../../categories/graph_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Finitely many finite sets $A_1, \ldots, A_n$ have a **system of distinct representatives** (one element chosen from each set, all different) if and only if every $k$ of the sets together contain at least $k$ elements:

$$
\exists\, x_1 \in A_1, \ldots, x_n \in A_n \text{ all different} \quad \iff \quad \Big| \bigcup_{i \in S} A_i \Big| \ge |S| \text{ for every } S \subseteq \{1, \ldots, n\}.
$$

The condition on the right is **Hall's condition**.

## What it means

The traditional story: each of $n$ people has a list of acceptable partners, $A_i$ for person $i$. Can everyone be paired with an acceptable partner, with no partner used twice? An obvious obstacle is a group of $k$ people whose lists together name fewer than $k$ partners: they cannot all be served, by the [pigeonhole principle](../../enumerative_combinatorics/pigeonhole_principle/). Hall's theorem says that this is the **only** obstacle.

Example: $A_1 = \{1, 2\}$, $A_2 = \{1\}$, $A_3 = \{2, 3, 4\}$, $A_4 = \{3, 4\}$. Any $k$ of these sets have at least $k$ elements together (for instance $A_1 \cup A_2 = \{1, 2\}$, and $A_2 \cup A_4 = \{1, 3, 4\}$), and indeed $2, 1, 3, 4$ is a choice of distinct representatives:

![The sets A1 = {1, 2}, A2 = {1}, A3 = {2, 3, 4}, A4 = {3, 4} joined to their elements; thick lines show the choice A1 → 2, A2 → 1, A3 → 3, A4 → 4.](figures/representatives.svg)

If instead $A_4 = \{1\}$, then $A_2 \cup A_4 = \{1\}$: two sets with one element between them, so Hall's condition fails, and no choice is possible.

In the language of graphs: draw the sets on one side and the elements on the other, and join each set to its elements. A choice of distinct representatives is a **matching** that covers every set, and Hall's condition says that every group $W$ of sets has at least $|W|$ neighbours.

## Why it matters

It turns an existence question (is there a matching?) into a condition that can be checked set by set, and when a matching does not exist, it names a reason. It is the basic tool for matching problems in combinatorics and in the theory of bipartite graphs, and is closely tied to König's theorem on matchings and covers and to Dilworth's theorem on chains in partial orders. A classic application: deal an ordinary deck of 52 cards into 13 piles of 4; then one card can be picked from each pile so that the 13 picked cards contain each rank (ace, 2, …, king) exactly once. Philip Hall proved the theorem in 1935; the name "marriage theorem" comes from Halmos and Vaughan (1950).

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Shrinking the sets](proofs/shrinking_sets/) | Remove elements from the sets one at a time while keeping Hall's condition, until every set has a single element; a counting argument shows that one of two possible removals always works | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (ι α : Type) [Fintype ι] [DecidableEq α] (t : ι → Finset α),
    (∀ s : Finset ι, s.card ≤ (s.biUnion t).card) ↔
      ∃ f : ι → α, Function.Injective f ∧ ∀ i, f i ∈ t i
```

Read in plain English:

- `∀ (ι α : Type) [Fintype ι]` "for every finite set of indices $\iota$ (the people) and every type $\alpha$ (the partners)". `[DecidableEq α]` only says that we can test whether two elements of $\alpha$ are equal, which Lean needs to form unions of finite sets,
- `(t : ι → Finset α)` "and every family of finite sets $t_i \subseteq \alpha$, one for each index $i$",
- `∀ s : Finset ι, s.card ≤ (s.biUnion t).card` is Hall's condition: "for every set $s$ of indices, $|s| \le \big| \bigcup_{i \in s} t_i \big|$". `s.biUnion t` is the union of the sets $t_i$ for $i \in s$,
- `↔` "exactly when",
- `∃ f : ι → α, Function.Injective f ∧ ∀ i, f i ∈ t i`: "there is a function $f$ choosing an element $f(i) \in t_i$ for each $i$, with different indices getting different elements".

The family may contain the same set more than once (as $t_i = t_j$ for $i \ne j$), as in the textbook version for indexed families. The index set must be finite; the sets $t_i$ are finite by their type.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [The pigeonhole principle](../../enumerative_combinatorics/pigeonhole_principle/README.md)
- **Wanted (not in the library yet):** Hall's marriage theorem for infinite families of finite sets (proved by compactness)
- **Wanted (not in the library yet):** König's theorem: in a bipartite graph, the largest matching has the size of the smallest vertex cover
- **Wanted (not in the library yet):** Every regular bipartite graph with at least one edge has a perfect matching
- **Wanted (not in the library yet):** Dilworth's theorem: a finite partial order can be covered by as many chains as the size of its largest antichain
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Hall's marriage theorem](https://en.wikipedia.org/wiki/Hall%27s_marriage_theorem): the statement in set and graph form, examples, applications, related theorems, history
- [ProofWiki: Hall's Marriage Theorem/Finite Set](https://proofwiki.org/wiki/Hall%27s_Marriage_Theorem/Finite_Set): the statement for finite indexed families, and a different proof (induction on the number of sets)
