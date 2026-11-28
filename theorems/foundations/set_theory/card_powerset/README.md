# A set with n elements has 2ⁿ subsets

<!-- BEGIN GENERATED: badges -->
**Level:** [0 · Foundations](../../../../levels/level-0.md) · **Areas:** [Set theory](../../../../categories/set_theory.md) · [Counting](../../../../categories/enumerative_combinatorics.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

A finite set with $n$ elements has exactly $2^n$ subsets.

$$
|S| = n \implies |\mathcal{P}(S)| = 2^n
$$

Here $|S|$ means the number of elements of $S$, and $\mathcal{P}(S)$, the **power set** of $S$, is the set of all subsets of $S$.

## What it means

A **subset** of $S$ is any collection of its elements, including the empty set $\{\}$ (choose nothing) and $S$ itself (choose everything).

Example: $S = \{a, b, c\}$ has $n = 3$ elements and $2^3 = 8$ subsets:

$$
\{\},\ \{a\},\ \{b\},\ \{c\},\ \{a, b\},\ \{a, c\},\ \{b, c\},\ \{a, b, c\}
$$

One way to see why: to build a subset, go through the elements one by one and decide "in" or "out" for each. That is 2 choices, $n$ times, so $2 \times 2 \times \cdots \times 2 = 2^n$ possible subsets.

| $n$ | 0 | 1 | 2 | 3 | 4 | 10 |
|---|---|---|---|---|---|---|
| subsets | 1 | 2 | 4 | 8 | 16 | 1024 |

The number doubles with every new element, which is exactly the idea of the proof:

![The 8 subsets of {a, b, c} in two columns: the 4 subsets without c on the left, and the same 4 with c added on the right.](figures/doubling.svg)

## Why it matters

This is the first counting result most people meet, and it shows up everywhere: a set of $n$ yes/no switches has $2^n$ settings, an $n$-bit binary number has $2^n$ values, and a game with $n$ independent choices has $2^n$ outcomes. It is also why the power set is often written $2^S$.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Adding one element](proofs/add_one_element/) | Induction: adding one new element doubles the number of subsets | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (α : Type) (s : Finset α), s.powerset.card = 2 ^ s.card
```

Read in plain English:

- `∀ (α : Type)` "for any type `α`" (the kind of things the set contains),
- `(s : Finset α)` "and any finite set `s` of such things" (`Finset` is Mathlib's type of finite sets),
- `s.powerset` "the set of all subsets of `s`",
- `.card` "the number of elements of",
- `= 2 ^ s.card` "equals 2 to the power of the number of elements of `s`".

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Pascal's rule](../../../combinatorics/enumerative_combinatorics/pascal_rule/README.md)
- **Wanted (not in the library yet):** Sum of binomial coefficients: C(n,0) + C(n,1) + ... + C(n,n) = 2ⁿ (counts the same subsets by size)
- **Wanted (not in the library yet):** Cantor's theorem: every set has more subsets than elements
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Cardinality of Power Set of Finite Set](https://proofwiki.org/wiki/Cardinality_of_Power_Set_of_Finite_Set): statement and the proof by induction
- [Wikipedia: Power set](https://en.wikipedia.org/wiki/Power_set): definition and examples
