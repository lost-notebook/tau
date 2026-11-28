# Basel problem

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Sequences and series](../../../../categories/sequences_and_series.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

The sum of the reciprocals of the squares of the positive integers is $\pi^2 / 6$.

$$
1 + \frac{1}{2^2} + \frac{1}{3^2} + \frac{1}{4^2} + \cdots = \frac{\pi^2}{6}
$$

## What it means

The terms $1, \frac{1}{4}, \frac{1}{9}, \frac{1}{16}, \ldots$ get small quickly, and their running totals (the **partial sums**) settle down:

| Number of terms $N$ | $1 + \frac{1}{4} + \cdots + \frac{1}{N^2}$ |
|---|---|
| 1 | 1 |
| 2 | 1.25 |
| 3 | 1.3611… |
| 10 | 1.5497… |
| 100 | 1.6349… |
| 1000 | 1.6439… |

The theorem says that they tend to $\frac{\pi^2}{6} = 1.6449\ldots$. The approach is slow: after $N$ terms the remaining tail is about $\frac{1}{N}$.

That the series **converges** at all is the easy part. Each term $\frac{1}{n^2}$ with $n \ge 2$ is less than $\frac{1}{(n-1)n} = \frac{1}{n-1} - \frac{1}{n}$, and those differences telescope, so every partial sum is less than $1 + 1 = 2$. Compare the [harmonic series](../harmonic_series_diverges/) $1 + \frac{1}{2} + \frac{1}{3} + \cdots$, whose partial sums grow without bound: squaring the denominators makes the difference.

The hard part, and the surprise, is the exact value. The number $\pi$ comes from circles, and nothing about the squares of whole numbers mentions circles. In the proof explained here, $\pi$ enters through the angles $\frac{k\pi}{2m+1}$:

![The partial sums of 1/k², squeezed between a lower and an upper bound that both tend to π²/6.](figures/squeeze.svg)

## Why it matters

The problem was posed by Pietro Mengoli in 1650 and resisted the best mathematicians of the time, including the Bernoullis of Basel, until Leonhard Euler found the value in 1734. His method gave the sums of $\frac{1}{n^4}$, $\frac{1}{n^6}$, … as well. Bernhard Riemann later studied the function $\zeta(s) = 1 + \frac{1}{2^s} + \frac{1}{3^s} + \cdots$ for complex $s$, and the **Riemann zeta function** became the central tool for studying prime numbers. The Basel problem says $\zeta(2) = \frac{\pi^2}{6}$. A well-known consequence: the probability that two randomly chosen whole numbers have no common factor is $\frac{6}{\pi^2} \approx 61\%$.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Cauchy's proof with cotangent bounds](proofs/cotangent_bounds/) | Compute the sum of $\cot^2 \frac{k\pi}{2m+1}$ exactly, then trap the partial sums between two bounds that tend to $\frac{\pi^2}{6}$ | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  HasSum (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2) (Real.pi ^ 2 / 6)
```

Read in plain English:

- `fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2` "the sequence whose term number `n` is $\frac{1}{(n+1)^2}$", for `n = 0, 1, 2, …`; so its terms are $1, \frac{1}{4}, \frac{1}{9}, \ldots$. The `(n : ℝ)` turns the natural number `n` into a real number, so that the division is real division,
- `Real.pi ^ 2 / 6` "the real number $\frac{\pi^2}{6}$",
- `HasSum f s` "the series with terms `f n` converges, and its sum is `s`".

**Why `HasSum`.** Mathlib's `HasSum f s` says that the sums of `f` over larger and larger finite sets of indices tend to `s`. When all terms are positive, as here, this is the same as the usual meaning: the partial sums $1 + \frac{1}{4} + \cdots + \frac{1}{N^2}$ tend to $s$. The statement deliberately does not use Mathlib's `tsum` (written `∑'`), because `tsum` is defined to be 0 for a series that does not converge; an equation `∑' n, f n = π² / 6` would still say the right thing here, but `HasSum` states the convergence explicitly.

**Why $n + 1$.** Lean's natural numbers start at 0, and in Lean $\frac{1}{0} = 0$. Writing the terms as $\frac{1}{(n+1)^2}$ for $n \ge 0$ gives exactly $1, \frac{1}{4}, \frac{1}{9}, \ldots$, with no zero term.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [The harmonic series diverges](../harmonic_series_diverges/README.md) · [Riemann hypothesis](../../../number_theory/analytic_number_theory/riemann_hypothesis/README.md)
- **Wanted (not in the library yet):** 1 + 1/2⁴ + 1/3⁴ + ⋯ = π⁴/90
- **Wanted (not in the library yet):** The series 1 + 1/2ᵖ + 1/3ᵖ + ⋯ converges exactly when p > 1
- **Wanted (not in the library yet):** Euler's product for the sine: sin(πx) = πx (1 − x²)(1 − x²/4)(1 − x²/9) ⋯
- **Wanted (not in the library yet):** Leibniz's formula: 1 − 1/3 + 1/5 − 1/7 + ⋯ = π/4
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Basel Problem](https://proofwiki.org/wiki/Basel_Problem): statement and several proofs, including the cotangent proof explained here
- [Wikipedia: Basel problem](https://en.wikipedia.org/wiki/Basel_problem): statement, numerical value, history (Mengoli, Euler, Riemann), Cauchy's proof
