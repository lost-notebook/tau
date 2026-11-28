# AM–GM inequality for two numbers: square is non-negative proof

[← Back to the theorem](../../)

## Idea

The square of any real number is at least 0. Apply this to $\sqrt{a} - \sqrt{b}$ and multiply out: $(\sqrt{a} - \sqrt{b})^2 = a - 2\sqrt{ab} + b$. So $a - 2\sqrt{ab} + b \geq 0$, which rearranges to the inequality.

## Proof

Let $a \geq 0$ and $b \geq 0$.

1. **Take square roots.** Since $a$ and $b$ are not negative, they have real square roots. Write $x = \sqrt{a}$ and $y = \sqrt{b}$. Then $x^2 = a$, $y^2 = b$, and $xy = \sqrt{a}\sqrt{b} = \sqrt{ab}$.
2. **A square is never negative.** $(x - y)^2 \geq 0$, because a real number times itself is never negative.
3. **Multiply out.** $(x - y)^2 = x^2 - 2xy + y^2 = a - 2\sqrt{ab} + b$. So
   $$a - 2\sqrt{ab} + b \geq 0.$$
4. **Rearrange.** Add $2\sqrt{ab}$ to both sides and divide by 2:
   $$\sqrt{ab} \leq \frac{a + b}{2}. \quad \blacksquare$$

Example, $a = 4$, $b = 1$: $x = 2$, $y = 1$, $(2 - 1)^2 = 1 = 4 - 2 \cdot 2 + 1$. So $4 + 1 - 2 \cdot 2 \geq 0$, that is $2 \leq 2.5$.

Step 2 also shows when the two means are equal: exactly when $(x - y)^2 = 0$, that is, when $a = b$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `set x := Real.sqrt a`, `set y := Real.sqrt b`; `hx : x ^ 2 = a`, `hy : y ^ 2 = b`, `hxy : √(a * b) = x * y` | `Real.sq_sqrt`, `Real.sqrt_mul` |
| 2 | `h0 : 0 ≤ (x - y) ^ 2` | `sq_nonneg` |
| 3 | `expand : (x - y) ^ 2 = a - 2 * √(a * b) + b`: rewrite with `hxy`, `hx`, `hy`, then `ring` multiplies out | `ring` |
| 4 | `rw [expand] at h0`, then `linarith` rearranges the inequality | `linarith` |

Step 3 multiplies out the square of a *difference*. The library's [square of a sum](../../../../../algebra/elementary_algebra/square_of_sum/) is the same kind of identity, but the Lean proof checks this one directly with `ring` instead of importing it.

Mathlib has a more general weighted version, `Real.geom_mean_le_arith_mean2_weighted`.

[View the Lean proof](Proof.lean)
