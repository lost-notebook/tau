# Fundamental theorem of calculus: proof through the area function

[← Back to the theorem](../../)

## Idea

Let $G(x) = \int_a^x f'(t)\,dt$ be the area under $f'$ from $a$ to $x$. By the first part of the theorem, $G$ also has derivative $f'$. So $f$ and $G$ change at the same rate, and their difference $f - G$ has derivative 0. By the [mean value theorem](../../../mean_value_theorem/), a function with derivative 0 takes the same value at $a$ and at $b$. Reading off that equation gives the formula.

![The area under f′ from a to x is G(x).](../../figures/area.svg)

## Proof

Let $a \le b$, $f$ continuous on $[a, b]$ with derivative $f'(x)$ at every $x$ in $(a, b)$, and $f'$ continuous on $[a, b]$. If $a = b$, both sides are $0$. So assume $a < b$.

1. **The area function.** Let $G(x) = \int_a^x f'(t)\,dt$. It is defined because $f'$ is continuous, hence integrable, on $[a, b]$.
2. **$G$ is continuous on $[a, b]$.** Moving $x$ a little changes the area by a thin strip, which is small because $f'$ is bounded.
3. **First part of the theorem: $G'(x) = f'(x)$ for $a < x < b$.** For small $h$, $G(x + h) - G(x) = \int_x^{x+h} f'(t)\,dt$, a strip of width $h$ whose height is close to $f'(x)$ because $f'$ is continuous at $x$. So $\frac{G(x + h) - G(x)}{h} \to f'(x)$.
4. **$f - G$ has derivative 0.** Let $h(x) = f(x) - G(x)$. For $a < x < b$, $h'(x) = f'(x) - f'(x) = 0$. Also $h$ is continuous on $[a, b]$.
5. **Mean value theorem.** There is $c$ in $(a, b)$ with $h'(c) = \frac{h(b) - h(a)}{b - a}$. The left side is 0, and $b - a \neq 0$, so $h(b) = h(a)$.
6. **Read off the formula.** $G(a) = \int_a^a f' = 0$, so $h(a) = f(a)$, and $h(b) = f(b) - G(b)$. From $h(b) = h(a)$:
   $$f(b) - \int_a^b f'(t)\,dt = f(a), \quad\text{that is,}\quad \int_a^b f'(t)\,dt = f(b) - f(a). \quad \blacksquare$$

Example: $f(x) = x^2$ on $[1, 3]$. Then $G(x) = \int_1^x 2t\,dt = x^2 - 1$ (the area of a trapezoid), and $h(x) = x^2 - (x^2 - 1) = 1$ is indeed constant. So $\int_1^3 2t\,dt = G(3) = 8 = f(3) - f(1)$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| — | `rcases hab.eq_or_lt with rfl \| hlt`: the case `a = b` is closed by `simp` | `intervalIntegral.integral_same` |
| 1 | `set G := fun x => ∫ t in a..x, f' t`; `hint`: `f'` is integrable on `[a, b]` | `ContinuousOn.integrableOn_Icc` |
| 2 | `hGcont` | `intervalIntegral.continuousOn_primitive_interval` |
| 3 | `hGderiv`: at each `x` in `(a, b)`, `G` has derivative `f' x`, from integrability, measurability near `x`, and continuity of `f'` at `x` | `intervalIntegral.integral_hasDerivAt_right`, `ContinuousOn.stronglyMeasurableAtFilter`, `ContinuousOn.continuousAt` |
| 4 | `set h := fun x => f x - G x`; `hhderiv`: derivative `f' x - f' x = 0` | `HasDerivAt.sub`, `sub_self` |
| 5 | `Tau.mean_value_theorem.rolle h a b hlt …` gives `c`; `hslope` becomes `0 = (h b - h a) / (b - a)`; `div_eq_zero_iff` gives `h b = h a` | [Mean value theorem](../../../mean_value_theorem/), `div_eq_zero_iff` |
| 6 | `G a = 0` by `intervalIntegral.integral_same`; `linarith` | `linarith` |

Step 3, the first part of the theorem, is taken from Mathlib (`intervalIntegral.integral_hasDerivAt_right`); its proof is sketched above. Mathlib's own version of the whole statement is `intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le`.

[View the Lean proof](Proof.lean)
