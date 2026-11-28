# Sum of a geometric series

<!-- BEGIN GENERATED: badges -->
**Level:** [3 · Pre-university](../../../../levels/level-3.md) · **Areas:** [Sequences and series](../../../../categories/sequences_and_series.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For every real number $r \neq 1$ and every natural number $n$, the sum of the first $n$ powers of $r$ is

$$
1 + r + r^2 + \cdots + r^{n-1} = \frac{r^n - 1}{r - 1}.
$$

## What it means

A **geometric series** is a sum in which each term is the previous one multiplied by the same number $r$, called the **ratio**. The formula adds up $n$ such terms in one step, without adding them one by one.

Example with $r = 2$ and $n = 5$: $1 + 2 + 4 + 8 + 16 = 31$, and the formula gives $\frac{2^5 - 1}{2 - 1} = \frac{31}{1} = 31$. ✓

Example with $r = \frac12$ and $n = 4$: $1 + \frac12 + \frac14 + \frac18 = \frac{15}{8}$, and the formula gives $\frac{(1/2)^4 - 1}{1/2 - 1} = \frac{-15/16}{-1/2} = \frac{15}{8}$. ✓ Each new piece fills half of the gap that is left before 2, so the sum creeps up towards 2 without reaching it:

![A bar of length 2 filled by pieces of length 1, 1/2, 1/4 and 1/8; a piece of length 1/8 is still missing.](figures/halves.svg)

| $r$ | $n$ | $1 + r + \cdots + r^{n-1}$ | $\frac{r^n - 1}{r - 1}$ |
|---|---|---|---|
| 2 | 5 | $1 + 2 + 4 + 8 + 16 = 31$ | $\frac{32 - 1}{1} = 31$ |
| 3 | 4 | $1 + 3 + 9 + 27 = 40$ | $\frac{81 - 1}{2} = 40$ |
| $\frac12$ | 4 | $\frac{15}{8}$ | $\frac{1/16 - 1}{-1/2} = \frac{15}{8}$ |
| $-1$ | 3 | $1 - 1 + 1 = 1$ | $\frac{-1 - 1}{-2} = 1$ |

The case $r = 1$ is left out because the formula would divide by zero. There the sum is simply $1 + 1 + \cdots + 1 = n$.

## Why it matters

Geometric series appear whenever something grows or shrinks by a fixed factor: compound interest, loan repayments, population growth, radioactive decay. Letting $n$ grow without bound gives the infinite series $1 + r + r^2 + \cdots = \frac{1}{1 - r}$ for $|r| < 1$, which settles Zeno's ancient paradox of the runner who must first cover half the distance, then half of what is left, and so on. Together with the [sum of the first n natural numbers](../sum_first_n_naturals/) (an arithmetic series), it is one of the two basic sums with a closed form.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Telescoping](proofs/telescoping/) | Multiply the sum by $r - 1$; neighbouring terms cancel and only $r^n - 1$ is left | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (r : ℝ) (n : ℕ), r ≠ 1 → ∑ i ∈ Finset.range n, r ^ i = (r ^ n - 1) / (r - 1)
```

Read in plain English:

- `∀ (r : ℝ) (n : ℕ),` "for every real number `r` and every natural number `n`",
- `r ≠ 1 →` "if `r` is not 1",
- `∑ i ∈ Finset.range n, r ^ i` "the sum of $r^i$ for $i$ in `Finset.range n`", that is, for $i = 0, 1, \ldots, n - 1$: the sum $1 + r + \cdots + r^{n-1}$ with exactly $n$ terms,
- `= (r ^ n - 1) / (r - 1)` "equals $r^n - 1$ divided by $r - 1$".

The hypothesis `r ≠ 1` matters. In Lean, dividing by zero gives 0, so for $r = 1$ the right side would be $0$, while the sum is $n$. The statement would be false for every $n \geq 1$.

For $n = 0$ the sum has no terms, so it is $0$; the right side is $\frac{1 - 1}{r - 1} = 0$ as well. So this case is included, and true.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Sum of the first n natural numbers](../sum_first_n_naturals/README.md)
- **Wanted (not in the library yet):** Sum of an infinite geometric series: 1 + r + r² + ⋯ = 1/(1 − r) when |r| < 1
- **Wanted (not in the library yet):** Factorization xⁿ − yⁿ = (x − y)(xⁿ⁻¹ + xⁿ⁻²y + ⋯ + yⁿ⁻¹)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Sum of Geometric Sequence](https://proofwiki.org/wiki/Sum_of_Geometric_Sequence): statement, and the proof that multiplies the sum by $x - 1$
- [Wikipedia: Geometric series](https://en.wikipedia.org/wiki/Geometric_series): the finite sum formula and its derivation, Zeno's paradox, applications
