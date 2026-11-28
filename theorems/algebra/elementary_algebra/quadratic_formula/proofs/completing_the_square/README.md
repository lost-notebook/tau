# The quadratic formula: completing the square proof

[← Back to the theorem](../../)

## Idea

Multiply the equation by $4a$ and add $b^2 - 4ac$ to both sides. The left side becomes a perfect square, $(2ax + b)^2$. So the equation says $(2ax + b)^2 = b^2 - 4ac$, which means $2ax + b$ is $+\sqrt{b^2 - 4ac}$ or $-\sqrt{b^2 - 4ac}$. Solving for $x$ gives the formula.

## Proof

Let $a, b, c$ be real numbers with $a \neq 0$, and write $D = b^2 - 4ac$ for the discriminant. Assume $D \geq 0$, so it has a real square root $s = \sqrt{D}$, with $s^2 = D$.

1. **Expand a square.** By the [square of a sum](../../../square_of_sum/), with $2ax$ and $b$ in place of $a$ and $b$:
   $$(2ax + b)^2 = 4a^2x^2 + 4abx + b^2.$$
   Regrouping the right side:
   $$(2ax + b)^2 = 4a\,(a x^2 + b x + c) + (b^2 - 4ac) = 4a\,(a x^2 + bx + c) + D.$$
2. **Complete the square.** By Step 1, $a x^2 + b x + c = 0$ exactly when $(2ax + b)^2 = D$:
   - if $a x^2 + bx + c = 0$, then $(2ax + b)^2 = 4a \cdot 0 + D = D$;
   - if $(2ax + b)^2 = D$, then $4a\,(a x^2 + bx + c) = 0$. A product is zero only if a factor is zero, and $4a \neq 0$, so $a x^2 + b x + c = 0$.

   Since $D = s^2$: $x$ is a root exactly when $(2ax + b)^2 = s^2$.
3. **Take square roots.** Two numbers have the same square exactly when they are equal or opposite. (If $u^2 = s^2$ then $(u - s)(u + s) = u^2 - s^2 = 0$, so $u = s$ or $u = -s$.) So $x$ is a root exactly when
   $$2ax + b = s \quad \text{or} \quad 2ax + b = -s.$$
4. **Solve for $x$.** $2ax + b = t$ means $x = \frac{-b + t}{2a}$ (subtract $b$, divide by $2a \neq 0$). With $t = s$ and $t = -s$:
   $$x = \frac{-b + \sqrt{D}}{2a} \quad \text{or} \quad x = \frac{-b - \sqrt{D}}{2a}. \quad \blacksquare$$

Example, $x^2 - 2x - 3 = 0$: here $4a = 4$ and $D = 16$, and $(2x - 2)^2 = 4(x^2 - 2x - 3) + 16$. So the equation says $(2x - 2)^2 = 16$, that is $2x - 2 = 4$ or $2x - 2 = -4$, so $x = 3$ or $x = -1$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Setup | `set D := b ^ 2 - 4 * a * c`, `set s := Real.sqrt D`, and `hs : s ^ 2 = D` | `Real.sq_sqrt` |
| 1 | `expand`: `Tau.square_of_sum.distributive_law (2 * a * x) b` expands the square; `ring` regroups | [Square of a sum](../../../square_of_sum/), `ring` |
| 2 | `complete`: root ↔ `(2 * a * x + b) ^ 2 = s ^ 2`; the backward direction uses `4 * a ≠ 0` | `mul_eq_zero`, `linarith` |
| 3 | `rw [complete, sq_eq_sq_iff_eq_or_eq_neg]` | `sq_eq_sq_iff_eq_or_eq_neg` |
| 4 | `solve`: `2 * a * x + b = t ↔ x = (-b + t) / (2 * a)`, used with `t = s` and `t = -s` | `eq_div_iff`, `linarith` |

Mathlib's own version is `quadratic_eq_zero_iff`, stated with `discrim a b c` for $b^2 - 4ac$.

[View the Lean proof](Proof.lean)
