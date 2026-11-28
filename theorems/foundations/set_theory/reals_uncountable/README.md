# The real numbers are uncountable

<!-- BEGIN GENERATED: badges -->
**Level:** [4 · Undergraduate core](../../../../levels/level-4.md) · **Areas:** [Set theory](../../../../categories/set_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

There is no way to list all real numbers as a sequence $x_0, x_1, x_2, \ldots$: every such list misses some real number.

$$
\mathbb{R} \text{ is not countable}
$$

## What it means

A set is **countable** if its elements can be listed one after another, $x_0, x_1, x_2, \ldots$, so that each element appears somewhere in the list (finite sets count too). Many infinite sets are countable:

| Set | A list of all its elements |
|---|---|
| natural numbers | $0, 1, 2, 3, \ldots$ |
| integers | $0, 1, -1, 2, -2, 3, \ldots$ |
| positive fractions | $\frac{1}{1}, \frac{1}{2}, \frac{2}{1}, \frac{1}{3}, \frac{3}{1}, \frac{1}{4}, \frac{2}{3}, \ldots$ (by the sum of numerator and denominator) |

The theorem says the real numbers are different: however clever the list, some real number is missing. So there are "more" real numbers than natural numbers, even though both sets are infinite. Infinity comes in different sizes.

The classic proof is **Cantor's diagonal argument**. Write each number in the list as an infinite string of digits, one row per number. Then build a new string by changing the first digit of the first row, the second digit of the second row, and so on down the diagonal. The new string differs from every row, so it isn't in the list.

![A table of 0–1 sequences F 0, F 1, … with the diagonal highlighted; flipping the diagonal gives a sequence d that differs from row n at place n.](figures/diagonal.svg)

## Why it matters

It was a shock when Georg Cantor proved it (first in 1874, then with the diagonal argument in 1891): it showed that infinite sets can have different sizes, and it started set theory as a field. The diagonal trick itself became one of the most used ideas in mathematics and computer science: it is behind Cantor's theorem (a set is always smaller than the set of its subsets), Gödel's incompleteness theorems and Turing's proof that the halting problem cannot be solved. It also shows that "most" real numbers are irrational, even transcendental, because the rational and the algebraic numbers are only countable.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Cantor's diagonal argument](proofs/diagonal_argument/) | Flip the diagonal of a list of 0–1 sequences; turn 0–1 sequences into different real numbers | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ¬ Set.Countable (Set.univ : Set ℝ)
```

Read in plain English:

- `(Set.univ : Set ℝ)` "the set of all real numbers",
- `Set.Countable s` "the set `s` is countable". Mathlib defines this as: there is a one-to-one (injective) map from `s` into the natural numbers. For a nonempty set this is the same as being listable as a sequence, possibly with repeats,
- `¬ …` "it is not the case that …".

So the statement says: the set of all real numbers is not countable.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Baire category theorem](../../../topology/general_topology/baire_category_theorem/README.md) · [Cantor's theorem](../cantor_theorem/README.md)
- **Wanted (not in the library yet):** The rational numbers are countable
- **Wanted (not in the library yet):** The real numbers have the same size as the set of all subsets of the natural numbers
- **Wanted (not in the library yet):** Cantor's first uncountability proof, with nested intervals
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Real Numbers are Uncountable](https://proofwiki.org/wiki/Real_Numbers_are_Uncountable): statement, the diagonal argument and proofs with ternary digits
- [Wikipedia: Cantor's diagonal argument](https://en.wikipedia.org/wiki/Cantor%27s_diagonal_argument): the diagonal argument for binary sequences, the step to the real numbers, history
