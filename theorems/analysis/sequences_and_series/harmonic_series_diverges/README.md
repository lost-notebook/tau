# The harmonic series diverges

<!-- BEGIN GENERATED: badges -->
**Level:** [4 · Undergraduate core](../../../../levels/level-4.md) · **Areas:** [Sequences and series](../../../../categories/sequences_and_series.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

The sums $1 + \frac{1}{2} + \frac{1}{3} + \cdots + \frac{1}{n}$ grow without bound as $n$ grows: the harmonic series has no finite sum.

$$
\sum_{k=1}^{\infty} \frac{1}{k} = 1 + \frac{1}{2} + \frac{1}{3} + \frac{1}{4} + \cdots = \infty
$$

## What it means

The terms $\frac{1}{k}$ get smaller and smaller and tend to 0. Still, adding them up never settles down to a number: the **partial sums** $H_n = 1 + \frac{1}{2} + \cdots + \frac{1}{n}$ eventually pass 10, then 100, then any bound you name.

| $n$ | $H_n$ (rounded) |
|---|---|
| 1 | 1 |
| 2 | 1.5 |
| 4 | 2.083 |
| 10 | 2.929 |
| 100 | 5.187 |
| 1 000 000 | 14.39 |

The growth is very slow (about like $\ln n$): it takes more than $10^{43}$ terms to pass 100. But it never stops.

So "the terms tend to 0" is **not enough** for a series to converge. Compare $1 + \frac{1}{2} + \frac{1}{4} + \frac{1}{8} + \cdots$, whose terms shrink much faster, and whose sums never pass 2.

The classic argument groups the terms in blocks of length 1, 2, 4, 8, …, and each block adds up to at least $\frac{1}{2}$:

![Bars of heights 1, 1/2, …, 1/16, grouped into blocks; each block, with every term replaced by its smallest, adds up to 1/2.](figures/grouping.svg)

## Why it matters

It is the standard example showing that terms going to 0 doesn't make a series converge, and the boundary case for the series $\sum \frac{1}{k^p}$, which converge exactly when $p > 1$. Its slow, logarithmic growth comes up in the analysis of algorithms (e.g. the average cost of quicksort) and in puzzles such as stacking overhanging blocks. The grouping proof, by Nicole Oresme around 1350, is one of the earliest arguments about infinite series.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Oresme's grouping](proofs/oresme_grouping/) | Group the terms in blocks of 1, 2, 4, 8, … terms; each block is at least $\frac{1}{2}$, so $H_{2^k} \ge 1 + \frac{k}{2}$ | explanatory |

## The Lean statement

```lean
open Filter

abbrev statement : Prop :=
  Tendsto (fun n : ℕ => ∑ i ∈ Finset.range n, (1 : ℝ) / ((i : ℝ) + 1)) atTop atTop
```

Read in plain English:

- `fun n : ℕ => ∑ i ∈ Finset.range n, (1 : ℝ) / ((i : ℝ) + 1)` "the sequence whose `n`-th term is the sum of $\frac{1}{i + 1}$ over $i = 0, 1, \ldots, n - 1$". `Finset.range n` is the set $\{0, 1, \ldots, n - 1\}$, so this sum is $\frac{1}{1} + \frac{1}{2} + \cdots + \frac{1}{n} = H_n$ (and $0$ for $n = 0$). The numbers are real numbers (`ℝ`), so `1 / (i + 1)` is a true fraction, not rounded-down integer division,
- `Tendsto … atTop atTop` "tends to $+\infty$ as $n \to \infty$": for every bound $B$, all terms from some point on are at least $B$.

**Why $\frac{1}{i+1}$.** Writing $\frac{1}{i+1}$ for $i$ from $0$ avoids the term $\frac{1}{0}$, which Lean would quietly treat as $0$.

**Diverging to $+\infty$.** "Diverges" in general just means "has no finite sum". Here the statement says more: the partial sums go to $+\infty$. For a series of positive terms the two say the same thing.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Wanted (not in the library yet):** The partial sums of the harmonic series grow like ln n: 1 + 1/2 + ⋯ + 1/n − ln n tends to the Euler–Mascheroni constant
- **Wanted (not in the library yet):** The series 1 + 1/2² + 1/3² + ⋯ converges (to π²/6)
- **Wanted (not in the library yet):** The sum of the reciprocals of the primes diverges
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Harmonic Series is Divergent](https://proofwiki.org/wiki/Harmonic_Series_is_Divergent): statement, the grouping proof
- [Wikipedia: Harmonic series (mathematics)](https://en.wikipedia.org/wiki/Harmonic_series_(mathematics)): statement, Oresme's proof and its history, growth like ln n
