# Fundamental theorem of arithmetic

<!-- BEGIN GENERATED: badges -->
**Level:** [1 · Arithmetic](../../../../levels/level-1.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Every natural number $n \geq 1$ can be written as a product of primes, and this can be done in **only one way**, apart from the order of the factors.

$$
n = p_1 \cdot p_2 \cdots p_k \quad (p_i \text{ prime}), \text{ and the list } p_1, \ldots, p_k \text{ is unique up to order}
$$

## What it means

Two separate facts:

1. **Existence:** every number breaks down into primes, e.g. $60 = 2 \cdot 2 \cdot 3 \cdot 5$, $97 = 97$, $1024 = 2^{10}$.
2. **Uniqueness:** however you break it down, you end up with the same primes, the same number of times each.

For example, you can start breaking down 60 in different ways, but you always reach $2, 2, 3, 5$:

![Two factor trees of 60. Left: 60 = 6 × 10, then 6 = 2 × 3 and 10 = 2 × 5. Right: 60 = 4 × 15, then 4 = 2 × 2 and 15 = 3 × 5. Both end with 2, 2, 3, 5.](figures/factor_trees.svg)

The number 1 is the product of *no* primes (the **empty product**, which equals 1 by convention), and that is its unique factorization.

This is why 1 is not counted as a prime: if it were, $6 = 2 \cdot 3 = 1 \cdot 2 \cdot 3 = 1 \cdot 1 \cdot 2 \cdot 3$ would have many factorizations.

## Why it matters

It says the primes are the "atoms" of multiplication: every number is built from them in exactly one way. Many facts rely on it, for example:

- $\gcd$ and lowest common multiple can be read off from the prime factorizations,
- a number is a perfect square exactly when every prime appears an even number of times.

Uniqueness is not automatic. In some number systems it fails: with numbers of the form $a + b\sqrt{-5}$, $6 = 2 \cdot 3 = (1 + \sqrt{-5})(1 - \sqrt{-5})$ in two genuinely different ways. That surprise drove a large part of 19th-century algebra.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Prime-by-prime proof](proofs/prime_by_prime/) | Existence: split off prime factors one at a time. Uniqueness: match up and cancel equal primes using Euclid's lemma | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ n : ℕ, n ≠ 0 →
    ∃! f : Multiset ℕ, (∀ p ∈ f, p.Prime) ∧ f.prod = n
```

Read in plain English:

- `∀ n : ℕ, n ≠ 0 →` "for every natural number `n` other than 0",
- `∃! f : Multiset ℕ,` "there is exactly one multiset `f` of natural numbers". A **multiset** is a finite collection where order doesn't matter but repeats count, so $\{2, 2, 3, 5\}$ and $\{5, 2, 3, 2\}$ are the same multiset, but $\{2, 3, 5\}$ is different. This is how "unique up to order" is expressed,
- `(∀ p ∈ f, p.Prime)` "such that every element of `f` is prime",
- `∧ f.prod = n` "and the product of the elements of `f` is `n`".

Most sources state the theorem for $n > 1$. This version includes $n = 1$, whose factorization is the empty multiset; that matches the empty-product convention.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [Euclid's lemma](../euclid_lemma/README.md) · [Every number greater than 1 has a prime factor](../exists_prime_factor/README.md)
- **Wanted (not in the library yet):** Unique factorization of polynomials over a field
- **Wanted (not in the library yet):** Unique factorization fails in some number systems, e.g. 6 = 2 · 3 = (1 + √−5)(1 − √−5)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Fundamental Theorem of Arithmetic](https://proofwiki.org/wiki/Fundamental_Theorem_of_Arithmetic): statement and proof outline
- [Wikipedia: Fundamental theorem of arithmetic](https://en.wikipedia.org/wiki/Fundamental_theorem_of_arithmetic): statement, the empty-product convention, history and proof
