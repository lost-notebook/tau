# Triangle inequality for real numbers

<!-- BEGIN GENERATED: badges -->
**Level:** [2 · School mathematics](../../../../levels/level-2.md) · **Areas:** [Inequalities](../../../../categories/inequalities.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For all real numbers $a$ and $b$, the absolute value of the sum is at most the sum of the absolute values.

$$
|a + b| \leq |a| + |b|
$$

## What it means

The **absolute value** $|x|$ is the distance from $x$ to $0$ on the number line: $|3| = 3$, $|-5| = 5$, $|0| = 0$. It is $x$ if $x \geq 0$, and $-x$ if $x < 0$.

Think of $a$ and $b$ as two steps along the number line: start at 0, step by $a$, then step by $b$. You end at $a + b$. The total distance walked is $|a| + |b|$, and the distance from the start is $|a + b|$. You can't end up further away than the distance you walked:

![On a number line: a blue step from 0 to 3, then an orange step from 3 back to −2. The walk ends 2 away from 0 after walking 8 in total.](figures/number_line.svg)

| $a$ | $b$ | $\lvert a + b \rvert$ | $\lvert a \rvert + \lvert b \rvert$ | |
|---|---|---|---|---|
| 3 | 5 | 8 | 8 | equal: same sign |
| 3 | −5 | 2 | 8 | smaller: the steps partly cancel |
| −4 | −1 | 5 | 5 | equal: same sign |
| 7 | −7 | 0 | 14 | smaller: the steps cancel completely |

Equality holds exactly when $a$ and $b$ don't have opposite signs; otherwise some of the walking is undone.

## Why it matters

The name comes from geometry: in a triangle, one side is never longer than the other two together. This is the same idea on a line. The inequality is used constantly in analysis to estimate errors: if two approximations are each off by at most $0.01$, their sum is off by at most $0.02$. It is also one of the three rules that define a **distance** (a metric) in general, and the same inequality holds for vectors, complex numbers and many other kinds of "size".

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Two-sided bound](proofs/two_sided_bound/) | Add $-\lvert a \rvert \leq a \leq \lvert a \rvert$ and $-\lvert b \rvert \leq b \leq \lvert b \rvert$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ a b : ℝ, |a + b| ≤ |a| + |b|
```

Read in plain English:

- `∀ a b : ℝ,` "for all real numbers `a` and `b`",
- `|a + b|` "the absolute value of $a + b$",
- `≤ |a| + |b|` "is at most $|a| + |b|$".

<!-- BEGIN GENERATED: connections -->
## Connections

- **Wanted (not in the library yet):** Reverse triangle inequality: ||a| − |b|| ≤ |a − b|
- **Wanted (not in the library yet):** Triangle inequality for vectors and in the plane: one side of a triangle is at most the sum of the other two
- **Wanted (not in the library yet):** Triangle inequality for sums of n real numbers
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Triangle Inequality for Real Numbers](https://proofwiki.org/wiki/Triangle_Inequality_for_Real_Numbers): statement and several proofs
- [Wikipedia: Triangle inequality](https://en.wikipedia.org/wiki/Triangle_inequality): the real-line case and the proof by adding two-sided bounds
