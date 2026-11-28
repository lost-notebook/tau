# The Pythagorean identity

<!-- BEGIN GENERATED: badges -->
**Level:** [3 · Pre-university](../../../../levels/level-3.md) · **Areas:** [Trigonometry](../../../../categories/trigonometry.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For every angle $x$:

$$
\sin^2 x + \cos^2 x = 1
$$

Here $\sin^2 x$ means $(\sin x)^2$, and likewise for $\cos^2 x$.

## What it means

Take the circle of radius 1 around the origin, the **unit circle**. Turn from the positive horizontal axis by the angle $x$ (counter-clockwise). You arrive at a point $P$ on the circle, and its coordinates are, by definition, $(\cos x, \sin x)$.

![The unit circle with the point P = (cos x, sin x) and the right triangle with legs cos x and sin x and hypotenuse 1.](figures/unit_circle.svg)

Drop a vertical line from $P$ to the horizontal axis. This makes a right triangle with legs $\cos x$ and $\sin x$ and hypotenuse 1 (the radius). By the [Pythagorean theorem](../../euclidean_geometry/pythagorean_theorem/), $\cos^2 x + \sin^2 x = 1^2 = 1$. That is why the identity carries Pythagoras's name. (When $P$ lies in another quarter of the circle, some coordinates are negative, but squaring removes the signs, and the same picture works.)

Examples:

| $x$ | $\sin x$ | $\cos x$ | $\sin^2 x + \cos^2 x$ |
|---|---|---|---|
| $0°$ | $0$ | $1$ | $0 + 1 = 1$ |
| $30°$ | $\frac12$ | $\frac{\sqrt3}{2}$ | $\frac14 + \frac34 = 1$ |
| $45°$ | $\frac{\sqrt2}{2}$ | $\frac{\sqrt2}{2}$ | $\frac12 + \frac12 = 1$ |
| $90°$ | $1$ | $0$ | $1 + 0 = 1$ |

In practice: if you know $\sin x = \frac35$, then $\cos^2 x = 1 - \frac{9}{25} = \frac{16}{25}$, so $\cos x = \pm\frac45$.

## Why it matters

It is the most used identity in trigonometry. It converts between sine and cosine, simplifies expressions, and lies behind many other identities, such as $1 + \tan^2 x = \sec^2 x$ and the double angle formula $\cos 2x = 2\cos^2 x - 1$. It says that the point $(\cos x, \sin x)$ always lies on the unit circle, which is how circles are described with coordinates and how rotations are written in physics and computer graphics. It is also used to prove the [law of cosines](../../euclidean_geometry/law_of_cosines/) with coordinates.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Cosine of a difference](proofs/cosine_of_difference/) | Apply $\cos(x - y) = \cos x \cos y + \sin x \sin y$ with $y = x$: the left side is $\cos 0 = 1$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ x : ℝ, Real.sin x ^ 2 + Real.cos x ^ 2 = 1
```

Read in plain English:

- `∀ x : ℝ,` "for every real number `x`" (an angle, measured in radians: $180° = \pi$),
- `Real.sin x ^ 2 + Real.cos x ^ 2` "$(\sin x)^2 + (\cos x)^2$",
- `= 1` "equals 1".

**How Mathlib defines sine and cosine.** Mathlib does not define $\sin$ and $\cos$ with the unit circle. It defines them by infinite sums (power series), $\sin x = x - \frac{x^3}{3!} + \frac{x^5}{5!} - \cdots$ and $\cos x = 1 - \frac{x^2}{2!} + \frac{x^4}{4!} - \cdots$, through the complex exponential function. These are the same functions as the ones from the circle, but the Lean proof can't use the circle picture above. It uses an algebraic fact instead (see [Proofs](#proofs)).

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Law of cosines](../../euclidean_geometry/law_of_cosines/README.md) · [Pythagorean theorem](../../euclidean_geometry/pythagorean_theorem/README.md)
- **Wanted (not in the library yet):** Angle addition formulas: sin(x + y) = sin x cos y + cos x sin y and cos(x + y) = cos x cos y − sin x sin y
- **Wanted (not in the library yet):** Double angle formulas: sin 2x = 2 sin x cos x and cos 2x = cos² x − sin² x
- **Wanted (not in the library yet):** 1 + tan² x = sec² x (when cos x ≠ 0)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Sum of Squares of Sine and Cosine](https://proofwiki.org/wiki/Sum_of_Squares_of_Sine_and_Cosine): statement, the algebraic proof from $\cos(x - x)$, the unit circle proof
- [Wikipedia: Pythagorean trigonometric identity](https://en.wikipedia.org/wiki/Pythagorean_trigonometric_identity): statement, the proofs with right triangles and the unit circle, the power series definitions
