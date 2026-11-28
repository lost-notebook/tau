# Mean value theorem: proof from Rolle's theorem

[← Back to the theorem](../../)

## Idea

Tilt the picture so that the secant becomes horizontal. Concretely, subtract the secant line from $f$. The new function $g$ has the same value at both ends, so by **Rolle's theorem** its graph has a horizontal tangent somewhere in between. A horizontal tangent of $g$ is a tangent of $f$ parallel to the secant.

![The secant and a parallel tangent at c.](../../figures/secant_tangent.svg)

**Rolle's theorem** (used as a building block): if $g$ is continuous on $[a, b]$, differentiable on $(a, b)$, and $g(a) = g(b)$, then $g'(c) = 0$ for some $c$ in $(a, b)$. The reason: a continuous function on $[a, b]$ reaches a largest and a smallest value. If both are at the ends, $g$ is constant and every $c$ works. Otherwise one of them is at some $c$ inside, and at a highest or lowest point the tangent is horizontal.

## Proof

Let $a < b$, $f$ continuous on $[a, b]$ and differentiable on $(a, b)$.

1. **Subtract the secant.** Let $m = \frac{f(b) - f(a)}{b - a}$, the slope of the secant, and
   $$g(x) = f(x) - m\,(x - a).$$
2. **Equal values at the ends.** $g(a) = f(a)$, and $g(b) = f(b) - \frac{f(b) - f(a)}{b - a}\,(b - a) = f(b) - (f(b) - f(a)) = f(a)$. So $g(a) = g(b)$.
3. **$g$ is continuous on $[a, b]$.** It is $f$ minus a straight line, and both are continuous.
4. **Rolle's theorem.** So there is $c$ with $a < c < b$ and $g'(c) = 0$.
5. **Back to $f$.** $f$ is differentiable at $c$, and the line $m\,(x - a)$ has slope $m$, so $g'(c) = f'(c) - m$. From $g'(c) = 0$ we get $f'(c) = m = \frac{f(b) - f(a)}{b - a}$. ∎

Example: $f(x) = x^2$ on $[1, 3]$, $m = 4$. Then $g(x) = x^2 - 4(x - 1) = (x - 2)^2$, with $g(1) = g(3) = 1$, and $g'(x) = 2(x - 2) = 0$ at $c = 2$. Indeed $f'(2) = 4$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `set m := (f b - f a) / (b - a)` and `set g := fun x => f x - m * (x - a)` | `set` |
| 2 | `hgab : g a = g b`, by `field_simp` and `ring` (using `b - a ≠ 0`) | `field_simp`, `ring` |
| 3 | `hgcont`: `f` minus a continuous line | `ContinuousOn.sub` |
| 4 | `exists_deriv_eq_zero hab hgcont hgab` gives `c` in `(a, b)` with `deriv g c = 0` | `exists_deriv_eq_zero` (Rolle's theorem) |
| 5 | `hfc`: `f` is differentiable at `c` because `(a, b)` is open; `hgd`: `g` has derivative `deriv f c - m` at `c`; then `linarith` | `DifferentiableOn.differentiableAt`, `isOpen_Ioo`, `HasDerivAt.sub`, `HasDerivAt.deriv` |

Rolle's theorem itself is taken from Mathlib (`exists_deriv_eq_zero`). Mathlib's own version of the whole mean value theorem is `exists_deriv_eq_slope`.

[View the Lean proof](Proof.lean)
