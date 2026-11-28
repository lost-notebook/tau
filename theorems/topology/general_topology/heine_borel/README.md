# Heine–Borel theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [General topology](../../../../categories/general_topology.md) · [Real analysis and calculus](../../../../categories/real_analysis.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

A closed bounded interval $[a, b]$ is compact: whenever open sets cover it, finitely many of them already cover it.

$$
[a, b] \subseteq \bigcup_{i} U_i,\ \text{all } U_i \text{ open} \quad \Longrightarrow \quad [a, b] \subseteq U_{i_1} \cup U_{i_2} \cup \cdots \cup U_{i_n} \text{ for some } i_1, \ldots, i_n
$$

## What it means

A set $U$ of real numbers is **open** if around each of its points it contains a small interval: for each $x \in U$ there is an $\varepsilon > 0$ with $(x - \varepsilon, x + \varepsilon) \subseteq U$. Open intervals $(p, q)$ are the typical example. An **open cover** of a set $K$ is a collection of open sets whose union contains $K$; the collection may be infinite. $K$ is **compact** if every open cover of $K$ has a **finite subcover**: finitely many of the sets already cover $K$.

Example: cover $[0, 1]$ by the intervals $(-0.1, 0.1)$ and $\left(\frac{1}{n+2}, 2\right)$ for $n = 0, 1, 2, \ldots$. This is infinitely many sets, but two of them are enough: $(-0.1, 0.1)$ together with $\left(\frac{1}{12}, 2\right)$ (the one with $n = 10$) already covers $[0, 1]$.

The theorem fails for intervals that are not closed or not bounded:

- **Not closed.** The open interval $(0, 1)$ is covered by the intervals $\left(\frac{1}{n+2}, 1\right)$, but any finite number of them only covers $\left(\frac{1}{N}, 1\right)$ for some $N$, which misses the numbers close to 0.
- **Not bounded.** $[0, \infty)$ is covered by the intervals $(-1, n)$, but finitely many of them only reach up to their largest $n$.

![The good points (blue), their least upper bound c, and an open set U_j around c that would make a point y beyond c good.](figures/open_cover.svg)

## Why it matters

Compactness turns "near each point" into "uniformly everywhere": a property that holds on a small interval around each point of $[a, b]$ holds, with a single bound, on all of $[a, b]$, because finitely many of those small intervals suffice. This is how one shows that a continuous function on $[a, b]$ is bounded, attains its maximum (the [extreme value theorem](../../../analysis/real_analysis/extreme_value_theorem/)) and is uniformly continuous, which in turn makes continuous functions integrable. The open cover definition of compactness, which came out of this theorem, is one of the central notions of topology. Dirichlet used the idea in his 1852 lectures; Émile Borel stated it in 1895 for countable covers, and Pierre Cousin and Henri Lebesgue extended it to all covers.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Least upper bound proof with open covers](proofs/open_cover/) | Let $c$ be the least upper bound of the points $x$ for which $[a, x]$ is finitely covered; an open set around $c$ shows that $c = b$ and that $[a, b]$ is finitely covered | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ a b : ℝ, IsCompact (Set.Icc a b)
```

Read in plain English:

- `∀ a b : ℝ,` "for all real numbers `a` and `b`",
- `Set.Icc a b` "the closed interval $[a, b]$", the set of `x` with `a ≤ x ≤ b`,
- `IsCompact …` "is compact".

**Which definition of compact.** Mathlib defines `IsCompact` with *filters*, a general tool for talking about limits, rather than with open covers. It proves that the two definitions agree (`isCompact_iff_finite_subcover`): a set is `IsCompact` exactly when every family of open sets `U i` (indexed by any type) whose union contains the set has a finite collection of indices whose sets already contain it. The proof here starts by switching to this open cover form, so the argument is the classical one.

The statement covers all `a` and `b`. If `a > b`, the interval is empty, and the empty set is compact (no sets at all are needed to cover it). The statement is about closed intervals only; the general Heine–Borel theorem (a set of real numbers, or of points in $\mathbb{R}^n$, is compact exactly when it is closed and bounded) is listed under "wanted".

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Bolzano–Weierstrass theorem](../../../analysis/real_analysis/bolzano_weierstrass/README.md) · [Tychonoff's theorem](../tychonoff_theorem/README.md)
- **Wanted (not in the library yet):** Heine–Borel theorem in ℝⁿ: a subset of ℝⁿ is compact if and only if it is closed and bounded
- **Wanted (not in the library yet):** A compact subset of a metric space is closed and bounded
- **Wanted (not in the library yet):** The continuous image of a compact set is compact
- **Wanted (not in the library yet):** Lebesgue's number lemma
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Closed Bounded Subset of Real Numbers is Compact](https://proofwiki.org/wiki/Closed_Bounded_Subset_of_Real_Numbers_is_Compact): statement for $[a, b]$, and the proof with the supremum of the "good" points
- [Wikipedia: Heine–Borel theorem](https://en.wikipedia.org/wiki/Heine%E2%80%93Borel_theorem): statement in $\mathbb{R}^n$, the supremum proof for $[0, 1]$, the link to Bolzano–Weierstrass, history
