# e is irrational

<!-- BEGIN GENERATED: badges -->
**Level:** [4 · Undergraduate core](../../../../levels/level-4.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · [Real analysis and calculus](../../../../categories/real_analysis.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Euler's number $e \approx 2.71828$ is not a fraction of two integers.

$$
e = \sum_{k=0}^{\infty} \frac{1}{k!} = 1 + 1 + \frac{1}{2} + \frac{1}{6} + \frac{1}{24} + \cdots \notin \mathbb{Q}
$$

## What it means

The number $e$ is the base of the natural logarithm and the value of the exponential function at 1: $e = \exp(1)$. It is also the sum of the series $\frac{1}{0!} + \frac{1}{1!} + \frac{1}{2!} + \cdots$, where $k! = 1 \cdot 2 \cdots k$ (and $0! = 1$). The **partial sums** $S_n = \frac{1}{0!} + \cdots + \frac{1}{n!}$ approach $e$ very quickly:

| $n$ | $S_n$ | $e - S_n$ |
|---|---|---|
| 0 | 1 | 1.718… |
| 1 | 2 | 0.718… |
| 2 | 2.5 | 0.218… |
| 3 | 2.6666… | 0.0516… |
| 4 | 2.7083… | 0.0099… |
| 10 | 2.71828180… | 0.000000027… |

![The partial sums S₀ = 1, S₁ = 2, S₂ = 2.5, S₃ ≈ 2.667, S₄ ≈ 2.708 approach e ≈ 2.71828 from below.](figures/partial_sums.svg)

**Irrational** means: there are no integers $p$ and $q \neq 0$ with $e = \frac{p}{q}$. Its decimal expansion never ends and never repeats. Fractions such as $\frac{19}{7} = 2.714\ldots$ and $\frac{2721}{1001} = 2.71828\ldots$ come close, but none is exactly equal.

The reason, in one line: the series for $e$ converges **too fast** for $e$ to be a fraction. If $e = \frac{p}{q}$, then multiplying the tiny gap $e - S_q$ by $q!$ gives a whole number, but that whole number is strictly between 0 and 1.

## Why it matters

Together with [√2 is irrational](../sqrt_two_irrational/), it is one of the classic irrationality proofs, and the idea, that a number approximated too well by fractions cannot itself be a fraction, leads to much deeper results: Hermite proved in 1873 that $e$ is even **transcendental** (not a root of any polynomial with integer coefficients). Euler first proved that $e$ is irrational in 1737; the short proof here is due to Fourier.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Fourier's proof](proofs/fourier/) | If $e = \frac{p}{q}$, then $q!\,(e - S_q)$ is a whole number strictly between 0 and 1 | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  Irrational (Real.exp 1)
```

Read in plain English:

- `Real.exp 1` "the exponential function at 1", that is $e^1 = e$. Mathlib defines the exponential function by the series $\exp(x) = \sum_k \frac{x^k}{k!}$, so this is the series for $e$ above,
- `Irrational x` "`x` is irrational": `x` is not equal to any rational number (any fraction $\frac{p}{q}$ with $p, q$ integers, $q \ne 0$).

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [√2 is irrational](../sqrt_two_irrational/README.md)
- **Wanted (not in the library yet):** e is transcendental (Hermite, 1873)
- **Wanted (not in the library yet):** π is irrational
- **Wanted (not in the library yet):** e² and every eʳ for rational r ≠ 0 are irrational
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Euler's Number is Irrational](https://proofwiki.org/wiki/Euler%27s_Number_is_Irrational): statement and the proof by multiplying by $n!$
- [Wikipedia: Proof that e is irrational](https://en.wikipedia.org/wiki/Proof_that_e_is_irrational): statement, Fourier's proof, history
