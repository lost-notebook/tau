# AM–GM inequality for two numbers

<!-- BEGIN GENERATED: badges -->
**Level:** [2 · School mathematics](../../../../levels/level-2.md) · **Areas:** [Inequalities](../../../../categories/inequalities.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For any two non-negative real numbers $a$ and $b$, the geometric mean is at most the arithmetic mean.

$$
\sqrt{ab} \leq \frac{a + b}{2} \qquad (a, b \geq 0)
$$

## What it means

There are two natural ways to take the "middle" of two numbers:

- the **arithmetic mean** $\frac{a + b}{2}$, the usual average,
- the **geometric mean** $\sqrt{ab}$, the side of a square with the same area as an $a \times b$ rectangle.

The theorem says the geometric mean never exceeds the arithmetic mean. ("AM–GM" stands for "arithmetic mean – geometric mean".)

| $a$ | $b$ | $\sqrt{ab}$ | $\frac{a+b}{2}$ |
|---|---|---|---|
| 4 | 1 | 2 | 2.5 |
| 9 | 4 | 6 | 6.5 |
| 2 | 8 | 4 | 5 |
| 5 | 5 | 5 | 5 |
| 0 | 10 | 0 | 5 |

The two means are equal when $a = b$, and the further apart $a$ and $b$ are, the bigger the gap.

A picture: put segments of length $a$ and $b$ end to end and draw a semicircle on them. Its radius is $\frac{a+b}{2}$. The vertical segment from the meeting point up to the circle has length $\sqrt{ab}$ (a classical fact about circles, not proved here). A segment inside a semicircle can't be taller than the radius:

![A semicircle on a diameter split into pieces a = 4 and b = 1. The radius is 2.5 and the vertical segment at the split point is 2.](figures/semicircle.svg)

## Why it matters

AM–GM is the starting point of the theory of inequalities. It answers optimization questions directly. For example, among all rectangles with area 36, which has the smallest perimeter? The perimeter is $2(a + b) \geq 4\sqrt{ab} = 24$, and $24$ is reached when $a = b = 6$: the square. The same inequality holds for any number of values, $\frac{x_1 + \cdots + x_n}{n} \geq \sqrt[n]{x_1 \cdots x_n}$, and is a standard tool in competition mathematics.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Square is non-negative](proofs/square_nonnegative/) | Expand $(\sqrt{a} - \sqrt{b})^2 \geq 0$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → Real.sqrt (a * b) ≤ (a + b) / 2
```

Read in plain English:

- `∀ a b : ℝ,` "for all real numbers `a` and `b`",
- `0 ≤ a → 0 ≤ b →` "if $a \geq 0$ and $b \geq 0$, then",
- `Real.sqrt (a * b)` "the square root of $ab$" (`Real.sqrt` is the square root that is never negative),
- `≤ (a + b) / 2` "is at most $\frac{a + b}{2}$".

The hypotheses $a, b \geq 0$ matter. Without them the inequality can fail: for $a = b = -1$, $\sqrt{ab} = \sqrt{1} = 1$ but $\frac{a+b}{2} = -1$.

Some sources state the theorem for strictly positive numbers. This version also allows 0, where it still holds: if $a = 0$, it says $0 \leq \frac{b}{2}$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Cauchy–Schwarz inequality](../cauchy_schwarz_inequality/README.md) · [Square of a sum](../../../algebra/elementary_algebra/square_of_sum/README.md)
- **Wanted (not in the library yet):** AM–GM for n numbers: (x₁ + ⋯ + xₙ)/n ≥ (x₁ ⋯ xₙ)^(1/n)
- **Wanted (not in the library yet):** Equality case: √(ab) = (a + b)/2 exactly when a = b
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Cauchy's Mean Theorem](https://proofwiki.org/wiki/Cauchy%27s_Mean_Theorem): the two-number case and its proof from $(\sqrt{x_1} - \sqrt{x_2})^2 \geq 0$
- [Wikipedia: AM–GM inequality](https://en.wikipedia.org/wiki/AM%E2%80%93GM_inequality): statement for non-negative numbers, proof, the semicircle picture
