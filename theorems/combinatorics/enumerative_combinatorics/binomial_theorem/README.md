# The binomial theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [3 · Pre-university](../../../../levels/level-3.md) · **Areas:** [Counting](../../../../categories/enumerative_combinatorics.md) · [Elementary algebra](../../../../categories/elementary_algebra.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For all real numbers $x$ and $y$ and every natural number $n$:

$$
(x + y)^n = \sum_{k=0}^{n} \binom{n}{k} x^k y^{n-k} = y^n + \binom{n}{1} x y^{n-1} + \binom{n}{2} x^2 y^{n-2} + \cdots + x^n
$$

Here $\binom{n}{k}$, "$n$ choose $k$", is the number of $k$-element subsets of a set with $n$ elements, and $\sum_{k=0}^{n}$ means "add up the terms for $k = 0, 1, \ldots, n$".

## What it means

The theorem tells you how to multiply out a power of a sum without doing it bracket by bracket.

Examples:

$$
\begin{aligned}
(x + y)^2 &= y^2 + 2xy + x^2 \\
(x + y)^3 &= y^3 + 3xy^2 + 3x^2y + x^3 \\
(x + y)^4 &= y^4 + 4xy^3 + 6x^2y^2 + 4x^3y + x^4
\end{aligned}
$$

The first line is the [square of a sum](../../../algebra/elementary_algebra/square_of_sum/), so the binomial theorem generalizes it from the exponent 2 to every exponent $n$. The coefficients $1, 2, 1$ and $1, 3, 3, 1$ and $1, 4, 6, 4, 1$ are the rows of Pascal's triangle.

**Why the coefficients count subsets.** Write $(x + y)^3 = (x + y)(x + y)(x + y)$. Multiplying out means picking $x$ or $y$ from each of the three brackets, in every possible way, and adding the results. A choice with $k$ $x$'s gives $x^k y^{3-k}$, and the number of such choices is the number of ways to pick which $k$ of the 3 brackets give an $x$, that is $\binom{3}{k}$:

![The eight ways to pick x or y from three brackets, grouped by the number of x's: 1, 3, 3, 1.](figures/choices.svg)

A numerical check: $11^4 = (10 + 1)^4 = 1 + 4 \cdot 10 + 6 \cdot 100 + 4 \cdot 1000 + 10000 = 14641$. ✓

## Why it matters

The binomial theorem is used throughout algebra, combinatorics, probability and calculus. Putting $x = y = 1$ gives $\binom{n}{0} + \binom{n}{1} + \cdots + \binom{n}{n} = 2^n$, another way to see that [a set with n elements has 2ⁿ subsets](../../../foundations/set_theory/card_powerset/). In probability it gives the binomial distribution, the chance of $k$ successes in $n$ independent tries. In calculus it is the first step in finding the derivative of $x^n$. In number theory it gives a short proof of Fermat's little theorem.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Induction](proofs/induction/) | Multiply the expansion of $(x + y)^n$ by $x + y$ and combine neighbouring terms with [Pascal's rule](../pascal_rule/) | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (x y : ℝ) (n : ℕ),
    (x + y) ^ n = ∑ k ∈ Finset.range (n + 1), (n.choose k : ℝ) * x ^ k * y ^ (n - k)
```

Read in plain English:

- `∀ (x y : ℝ) (n : ℕ),` "for all real numbers `x`, `y` and every natural number `n`",
- `(x + y) ^ n =` "$(x + y)^n$ equals",
- `∑ k ∈ Finset.range (n + 1), …` "the sum over $k = 0, 1, \ldots, n$ of …" (`Finset.range (n + 1)` is the set $\{0, 1, \ldots, n\}$),
- `(n.choose k : ℝ)` "the binomial coefficient $\binom{n}{k}$", a natural number, turned into a real number so it can be multiplied with `x` and `y`,
- `* x ^ k * y ^ (n - k)` "times $x^k y^{n-k}$".

The exponent `n - k` is a subtraction of natural numbers, which in Lean gives 0 when the result would be negative. Here that never happens: every $k$ in the sum is at most $n$.

**What `n.choose k` means.** Mathlib defines `Nat.choose` by Pascal's recursion: $\binom{n}{0} = 1$, $\binom{0}{k+1} = 0$, $\binom{n+1}{k+1} = \binom{n}{k} + \binom{n}{k+1}$. Mathlib also proves that `n.choose k` is the number of $k$-element subsets of an $n$-element set (`Finset.card_powersetCard`), so it is the same number as in the statement above.

Some sources write the sum the other way round, as $\sum_k \binom{n}{k} x^{n-k} y^k$. That is the same sum: swap the roles of $x$ and $y$, or use $\binom{n}{k} = \binom{n}{n-k}$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [Pascal's rule](../pascal_rule/README.md)
- **Used by:** [Fermat's little theorem](../../../number_theory/elementary_number_theory/fermat_little_theorem/README.md)
- **Generalizes:** [Square of a sum](../../../algebra/elementary_algebra/square_of_sum/README.md)
- **Related:** [The derivative of xⁿ is nxⁿ⁻¹](../../../analysis/real_analysis/derivative_of_power/README.md)
- **Wanted (not in the library yet):** Sum of binomial coefficients: C(n, 0) + C(n, 1) + ⋯ + C(n, n) = 2ⁿ (put x = y = 1)
- **Wanted (not in the library yet):** The binomial theorem in any commutative ring
- **Wanted (not in the library yet):** Newton's generalized binomial theorem: (1 + x)^α as an infinite series for |x| < 1
- **Wanted (not in the library yet):** The multinomial theorem
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Binomial Theorem](https://proofwiki.org/wiki/Binomial_Theorem): statement for real (and other) numbers and every $n \geq 0$
- [Wikipedia: Binomial theorem](https://en.wikipedia.org/wiki/Binomial_theorem): statement, the meaning of the coefficients as choices, the proof by induction, history
