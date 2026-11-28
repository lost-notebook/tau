# Mean value theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [4 · Undergraduate core](../../../../levels/level-4.md) · **Areas:** [Real analysis and calculus](../../../../categories/real_analysis.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If $f$ is continuous on $[a, b]$ and differentiable on $(a, b)$, with $a < b$, then at some point $c$ strictly between $a$ and $b$, the slope of $f$ equals its average slope over the whole interval.

$$
f'(c) = \frac{f(b) - f(a)}{b - a} \quad \text{for some } c \text{ with } a < c < b
$$

## What it means

The fraction $\frac{f(b) - f(a)}{b - a}$ is the slope of the **secant**: the straight line through the two end points $(a, f(a))$ and $(b, f(b))$ of the graph. The theorem says that somewhere in between, the **tangent** line is parallel to the secant.

![A curve between a and b, the secant through its end points, and two points c and c′ where the tangent is parallel to the secant.](figures/secant_tangent.svg)

Everyday version: if you drive 120 km in 2 hours, your average speed is 60 km/h, so at some moment your speedometer showed exactly 60 km/h.

Example: $f(x) = x^2$ on $[1, 3]$. The average slope is $\frac{9 - 1}{3 - 1} = 4$. Since $f'(x) = 2x$, the slope is $4$ at $c = 2$, which lies between 1 and 3. ✓

The theorem only says such a $c$ **exists**. It doesn't say where it is, and there may be several (the picture shows two).

Both conditions matter:

- **Continuous on $[a, b]$, including the ends.** Take $f(x) = 0$ for $x < 1$ and $f(1) = 1$, on $[0, 1]$. Its average slope is $1$, but its slope inside $(0, 1)$ is always $0$. The jump at the end point breaks the theorem.
- **Differentiable inside.** $f(x) = |x|$ on $[-1, 1]$ has average slope $0$, but its slope is $-1$ or $1$ everywhere except at $0$, where there is a corner and no derivative.

## Why it matters

It is the bridge from information about $f'$ to information about $f$. For example: a function with derivative $0$ on an interval is constant; a function with positive derivative is increasing; and $|f(b) - f(a)| \le M\,|b - a|$ when $|f'| \le M$. Those facts underlie error estimates, Taylor's theorem and the fundamental theorem of calculus. Its special case with $f(a) = f(b)$ is **Rolle's theorem**. The general form is due to Lagrange (1797).

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Proof from Rolle's theorem](proofs/rolle/) | Subtract the secant line from $f$; the result has equal values at $a$ and $b$, so Rolle's theorem gives a point with slope 0 | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (f : ℝ → ℝ) (a b : ℝ), a < b → ContinuousOn f (Set.Icc a b) →
    DifferentiableOn ℝ f (Set.Ioo a b) →
    ∃ c ∈ Set.Ioo a b, deriv f c = (f b - f a) / (b - a)
```

Read in plain English:

- `∀ (f : ℝ → ℝ) (a b : ℝ),` "for every function `f` from the real numbers to the real numbers, and all real numbers `a`, `b`",
- `a < b →` "if `a` is less than `b`",
- `ContinuousOn f (Set.Icc a b) →` "and `f` is continuous on the closed interval $[a, b]$" (`Set.Icc a b` is the set of `x` with `a ≤ x ≤ b`; **I**nterval, **c**losed–**c**losed),
- `DifferentiableOn ℝ f (Set.Ioo a b) →` "and `f` is differentiable on the open interval $(a, b)$" (`Set.Ioo a b`: `a < x < b`, open–open; since this interval is open, it means `f` has a derivative at each of its points),
- `∃ c ∈ Set.Ioo a b,` "then there is a `c` with `a < c < b`",
- `deriv f c = (f b - f a) / (b - a)` "such that the derivative of `f` at `c` equals $\frac{f(b) - f(a)}{b - a}$".

**Division is safe.** Since `a < b`, `b - a` is not zero, so the fraction is a real division (in Lean, dividing by zero would give 0).

**`deriv`.** `deriv f c` is Lean's derivative of `f` at `c`. Lean gives it the value 0 where `f` has no derivative, but that can't happen here: `c` lies in `(a, b)`, where `f` is differentiable.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Used by:** [Fundamental theorem of calculus](../fundamental_theorem_of_calculus/README.md)
- **Wanted (not in the library yet):** Rolle's theorem: if f is continuous on [a, b], differentiable on (a, b) and f(a) = f(b), then f'(c) = 0 for some c in (a, b) (a special case of this theorem, used in its proof)
- **Wanted (not in the library yet):** Extreme value theorem: a continuous function on [a, b] has a largest and a smallest value
- **Wanted (not in the library yet):** Cauchy's mean value theorem, for two functions f and g
- **Wanted (not in the library yet):** A function with derivative 0 everywhere on an interval is constant
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Mean Value Theorem](https://proofwiki.org/wiki/Mean_Value_Theorem): statement and proof via Rolle's theorem
- [Wikipedia: Mean value theorem](https://en.wikipedia.org/wiki/Mean_value_theorem): statement, the secant–tangent picture, history, proof via Rolle's theorem
