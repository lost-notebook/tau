# Fundamental theorem of calculus

<!-- BEGIN GENERATED: badges -->
**Level:** [4 · Undergraduate core](../../../../levels/level-4.md) · **Areas:** [Real analysis and calculus](../../../../categories/real_analysis.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

To integrate a derivative, take the difference of the function's values at the two ends: if $f'$ is continuous on $[a, b]$, then

$$
\int_a^b f'(x)\, dx = f(b) - f(a).
$$

## What it means

The **integral** $\int_a^b g(x)\,dx$ is the (signed) area between the graph of $g$ and the $x$-axis, from $x = a$ to $x = b$. The **derivative** $f'$ is the rate of change of $f$. The theorem says that adding up a rate of change over an interval gives the total change.

Example: $f(x) = x^2$, so $f'(x) = 2x$. The area under $y = 2x$ from 1 to 3 is a trapezoid with parallel sides 2 and 6 and width 2, so its area is $\frac{2 + 6}{2} \cdot 2 = 8$. And indeed $f(3) - f(1) = 9 - 1 = 8$.

![The region under y = 2x from 1 to 3, of area 8 = f(3) − f(1); the part from 1 to 2 has area 3 = f(2) − f(1).](figures/area.svg)

Everyday version: if $v(t)$ is your speed and $s(t)$ your position, then $s' = v$, and the area under the speed graph is the distance travelled, $s(\text{end}) - s(\text{start})$.

The theorem is usually stated in **two parts**:

1. **First part.** If $g$ is continuous, the **area function** $G(x) = \int_a^x g(t)\,dt$ has derivative $G'(x) = g(x)$. So integrating and then differentiating gets you back where you started.
2. **Second part.** If $F' = g$, then $\int_a^b g(x)\,dx = F(b) - F(a)$. So areas can be computed from an **antiderivative** $F$.

This entry states the **second part**, with $F = f$ and $g = f'$. The first part appears as a step of the proof.

## Why it matters

It joins the two halves of calculus. Before it, areas were computed with long limits of sums; after it, finding an area means finding an antiderivative, e.g. $\int_0^1 x^2\,dx = \frac{1^3}{3} - \frac{0^3}{3} = \frac{1}{3}$. It was found in the 17th century: a first geometric form by James Gregory and Isaac Barrow, and its general use by Newton and Leibniz, which is why it is also called the Newton–Leibniz theorem.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Area function and mean value theorem](proofs/antiderivative_difference/) | The area function $G$ has $G' = f'$, so $f - G$ has derivative 0 and, by the [mean value theorem](../mean_value_theorem/), takes the same value at $a$ and $b$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (f f' : ℝ → ℝ) (a b : ℝ), a ≤ b → ContinuousOn f (Set.Icc a b) →
    (∀ x ∈ Set.Ioo a b, HasDerivAt f (f' x) x) → ContinuousOn f' (Set.Icc a b) →
    ∫ x in a..b, f' x = f b - f a
```

Read in plain English:

- `∀ (f f' : ℝ → ℝ) (a b : ℝ),` "for all functions `f` and `f'` from the real numbers to the real numbers, and all real numbers `a`, `b`" (`f'` is just a name: nothing yet says it is the derivative of `f`),
- `a ≤ b →` "if `a` is at most `b`",
- `ContinuousOn f (Set.Icc a b) →` "and `f` is continuous on the closed interval $[a, b]$",
- `(∀ x ∈ Set.Ioo a b, HasDerivAt f (f' x) x) →` "and at every `x` with `a < x < b`, `f` has derivative `f' x`" (this is what makes `f'` the derivative of `f`),
- `ContinuousOn f' (Set.Icc a b) →` "and `f'` is continuous on $[a, b]$",
- `∫ x in a..b, f' x = f b - f a` "then the integral of `f'` from `a` to `b` equals $f(b) - f(a)$".

**Hypotheses compared with textbooks.** Textbooks often say "$f$ is continuously differentiable on $[a, b]$". This statement asks for slightly less: a derivative only **inside** $(a, b)$, with $f$ merely continuous at the end points, and $f'$ continuous on the closed interval (so that it has a value at $a$ and $b$ and is integrable). Some textbooks only ask $f'$ to be Riemann integrable instead of continuous; that more general version is not covered here.

**Why continuity matters.** Without the hypotheses about continuity, the formula can fail, or the integral may not exist. In Lean the integral of a function that is not integrable is defined to be 0, so the hypothesis that `f'` is continuous also ensures `∫` means a real integral.

**Why `a ≤ b`.** For `a = b` both sides are 0. Lean's `∫ x in a..b` also makes sense for `a > b` (it is minus the integral from `b` to `a`), but this statement keeps to the textbook case `a ≤ b`.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [Mean value theorem](../mean_value_theorem/README.md)
- **Wanted (not in the library yet):** First part of the fundamental theorem of calculus as a theorem of its own: for continuous f, x ↦ ∫ₐˣ f has derivative f(x)
- **Wanted (not in the library yet):** The fundamental theorem for a Riemann integrable f' that need not be continuous
- **Wanted (not in the library yet):** Integration by parts: ∫ f g' = f g − ∫ f' g (from the product rule)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Fundamental Theorem of Calculus](https://proofwiki.org/wiki/Fundamental_Theorem_of_Calculus): statement of both parts
- [Wikipedia: Fundamental theorem of calculus](https://en.wikipedia.org/wiki/Fundamental_theorem_of_calculus): both parts, the proof via the area function and the mean value theorem, history
