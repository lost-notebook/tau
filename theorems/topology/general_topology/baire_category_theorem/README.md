# Baire category theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [General topology](../../../../categories/general_topology.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

In a complete metric space, the intersection of countably many open dense sets is still dense:

$$
U_1, U_2, U_3, \ldots \text{ open and dense in } X, \ X \text{ complete} \quad \Longrightarrow \quad \bigcap_{n} U_n \text{ is dense in } X.
$$

## What it means

A set $D$ in a metric space $X$ is **dense** if it comes arbitrarily close to every point: every ball $B(x, \varepsilon) = \{ y : d(x, y) < \varepsilon \}$ contains a point of $D$. The rational numbers are dense in $\mathbb{R}$, and so are the irrational numbers. A set is **open** if around each of its points it contains a small ball. **Complete** means that every Cauchy sequence converges (see the [Banach fixed-point theorem](../banach_fixed_point_theorem/)).

An open dense set is "almost everything" in a robust way. In the plane, removing a line leaves an open dense set; so does removing a circle, or finitely many points. The theorem says that even countably many such sets still have a large common part: it is not just non-empty, it is dense.

**Example.** List the rational numbers as $q_1, q_2, q_3, \ldots$ and let $U_n = \mathbb{R} \setminus \{ q_n \}$, the real line with one point removed. Each $U_n$ is open and dense, and $\bigcap_n U_n$ is the set of irrational numbers, which is indeed dense.

**Completeness is needed.** Do the same inside the rational numbers $\mathbb{Q}$ with the usual distance, which is not complete: $U_n = \mathbb{Q} \setminus \{ q_n \}$ is open and dense in $\mathbb{Q}$, but $\bigcap_n U_n$ is empty.

![Inside the ball of radius ε around x, the dense open sets are the plane minus the lines L₁, L₂, L₃. Closed balls B₁ ⊇ B₂ ⊇ B₃ ⊇ ⋯ each avoid the next line; their centres converge to a point z in every Uₙ.](figures/nested_balls.svg)

## Why it matters

The theorem is mostly used in its contrapositive form: a complete metric space is not a countable union of "thin" (nowhere dense) closed sets. That is how one proves that a non-empty complete metric space without isolated points is uncountable (so, once more, that the [real numbers are uncountable](../../../foundations/set_theory/reals_uncountable/)), and it is the basis of three pillars of functional analysis: the uniform boundedness principle, the open mapping theorem and the closed graph theorem. It also shows that a Hamel basis of an infinite-dimensional Banach space must be uncountable. William Osgood proved the case of the real line in 1897 and René Baire the case of $\mathbb{R}^n$ in 1899; Felix Hausdorff proved it for complete metric spaces in 1914.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Nested closed balls](proofs/nested_balls/) | Inside any ball, choose closed balls $B_1 \supseteq B_2 \supseteq \cdots$ with $B_{n+1} \subseteq U_n$ and radii at least halving; their centres converge to a point of every $U_n$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (X : Type) [MetricSpace X] [CompleteSpace X] (U : ℕ → Set X),
    (∀ n, IsOpen (U n)) → (∀ n, Dense (U n)) → Dense (⋂ n, U n)
```

Read in plain English:

- `∀ (X : Type) [MetricSpace X] [CompleteSpace X]` "for every complete metric space $X$",
- `(U : ℕ → Set X)` "and every sequence $U_0, U_1, U_2, \ldots$ of subsets of $X$" (countably many sets, indexed by the natural numbers),
- `(∀ n, IsOpen (U n))` "if every $U_n$ is open",
- `(∀ n, Dense (U n))` "and every $U_n$ is dense" (Mathlib's `Dense s` says that the closure of $s$ is all of $X$, which is the same as meeting every ball),
- `Dense (⋂ n, U n)` "then the intersection of all the $U_n$ is dense".

Mathlib states the theorem for its class `BaireSpace` (`dense_iInter_of_isOpen`), with an instance saying that complete (pseudo-e)metric spaces are Baire spaces. The statement here is the textbook form for complete metric spaces. The other form of the theorem, for locally compact Hausdorff spaces, is listed under "wanted".

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [The real numbers are uncountable](../../../foundations/set_theory/reals_uncountable/README.md)
- **Wanted (not in the library yet):** A non-empty complete metric space without isolated points is uncountable
- **Wanted (not in the library yet):** Baire category theorem for locally compact Hausdorff spaces
- **Wanted (not in the library yet):** Uniform boundedness principle (Banach–Steinhaus theorem)
- **Wanted (not in the library yet):** Open mapping theorem for Banach spaces
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Baire category theorem](https://en.wikipedia.org/wiki/Baire_category_theorem): statement, proof with nested closed balls, the role of dependent choice, uses, history
- [ProofWiki: Baire Category Theorem/Complete Metric Space](https://proofwiki.org/wiki/Baire_Category_Theorem/Complete_Metric_Space): statement and the nested-ball proof
- [ProofWiki: Baire Category Theorem](https://proofwiki.org/wiki/Baire_Category_Theorem): the two forms, the Hamel basis application
