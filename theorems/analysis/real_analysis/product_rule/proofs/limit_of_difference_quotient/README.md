# The product rule: limit of difference quotients proof

[← Back to the theorem](../../)

## Idea

Write the change in $f \cdot g$ as a change in $f$ (with $g$ held at its new value) plus a change in $g$ (with $f$ held at its old value). Dividing by the step gives two difference quotients, one for $f$ and one for $g$, and each has a known limit.

![The rectangle f(x) · g(x) grows by two strips and a small corner.](../../figures/area_model.svg)

## Proof

Let $f$ have derivative $f'$ at $x$ and $g$ have derivative $g'$ at $x$. For $y \neq x$, the **difference quotient** (or **slope**) of a function $u$ between $x$ and $y$ is
$$\operatorname{slope}_u(y) = \frac{u(y) - u(x)}{y - x}.$$

1. **Derivatives are limits of slopes.** "$f$ has derivative $f'$ at $x$" means $\operatorname{slope}_f(y) \to f'$ as $y \to x$ (with $y \neq x$). The same holds for $g$ and $g'$. We must show $\operatorname{slope}_{fg}(y) \to f'\,g(x) + f(x)\,g'$.
2. **Split the slope of the product.** Add and subtract $f(x)\,g(y)$ in the numerator:
   $$f(y)g(y) - f(x)g(x) = \big(f(y) - f(x)\big)\,g(y) + f(x)\,\big(g(y) - g(x)\big).$$
   Dividing by $y - x$:
   $$\operatorname{slope}_{fg}(y) = \operatorname{slope}_f(y)\cdot g(y) + f(x)\cdot \operatorname{slope}_g(y).$$
   In the picture, the first term is the right strip together with the corner, the second the top strip.
3. **$g(y) \to g(x)$.** A function with a derivative at $x$ is continuous at $x$: $g(y) - g(x) = \operatorname{slope}_g(y)\cdot(y - x)$, and this tends to $g' \cdot 0 = 0$.
4. **Take limits.** As $y \to x$: $\operatorname{slope}_f(y) \to f'$, $g(y) \to g(x)$, $\operatorname{slope}_g(y) \to g'$, and $f(x)$ is a constant. Limits of products and sums are products and sums of limits, so
   $$\operatorname{slope}_{fg}(y) \to f'\,g(x) + f(x)\,g'. \quad \blacksquare$$

Example: $f(y) = y^2$, $g(y) = y^3$ at $x = 1$, with $y = 1.1$. Then $\operatorname{slope}_f = \frac{1.21 - 1}{0.1} = 2.1$, $g(y) = 1.331$, $\operatorname{slope}_g = \frac{1.331 - 1}{0.1} = 3.31$, and $2.1 \cdot 1.331 + 1 \cdot 3.31 = 6.1051$, which is exactly the slope of $y^5$: $\frac{1.1^5 - 1}{0.1} = \frac{1.61051 - 1}{0.1} = 6.1051$. As $y \to 1$, this tends to $2 \cdot 1 + 1 \cdot 3 = 5$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `rw [hasDerivAt_iff_tendsto_slope] at hf hg ⊢` turns all three derivative statements into limits of `slope` as `y → x`, `y ≠ x` (the filter `𝓝[≠] x`) | `hasDerivAt_iff_tendsto_slope` |
| 2 | `split`: for `y ≠ x`, `slope (f·g) x y = slope f x y * g y + f x * slope g x y`, by `field_simp` and `ring` (for `y = x` both sides are `0`) | `slope_def_field`, `field_simp`, `ring` |
| 3 | `hgc`: `g` has a derivative at `x`, so it is continuous there, so `g y → g x` | `HasDerivAt.continuousAt`, `nhdsWithin_le_nhds` |
| 4 | `(hf.mul hgc).add (tendsto_const_nhds.mul hg)`: limit of a product and of a sum | `Filter.Tendsto.mul`, `Filter.Tendsto.add`, `tendsto_const_nhds` |

Step 3 uses Mathlib's fact that differentiable functions are continuous; the README explains why it holds. Mathlib's own version of the whole theorem is `HasDerivAt.mul`.

[View the Lean proof](Proof.lean)
