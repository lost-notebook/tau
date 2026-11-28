# Square of a sum: distributive law proof

[← Back to the theorem](../../)

## Idea

$(a + b)^2$ means $(a + b) \cdot (a + b)$. Multiply it out with the **distributive law**, $x \cdot (y + z) = x y + x z$: every term of the first bracket meets every term of the second. That gives four products, $a a$, $a b$, $b a$ and $b b$, and the two middle ones are equal.

## Proof

Let $a$ and $b$ be real numbers.

1. **Squaring is multiplying by itself.** $(a + b)^2 = (a + b) \cdot (a + b)$.
2. **Distribute the first bracket.** Treat the second bracket as one number. Then
   $$(a + b) \cdot (a + b) = a \cdot (a + b) + b \cdot (a + b).$$
3. **Distribute again.** $a \cdot (a + b) = a a + a b$ and $b \cdot (a + b) = b a + b b$, so
   $$(a + b)^2 = a a + a b + b a + b b.$$
4. **The middle terms are equal.** Multiplication doesn't depend on order, so $b a = a b$, and $a b + a b = 2 a b$:
   $$(a + b)^2 = a a + 2 a b + b b.$$
5. **Write the squares.** $a a = a^2$ and $b b = b^2$, so $(a + b)^2 = a^2 + 2ab + b^2$. ∎

The four products of Step 3 are the four pieces of the cut square on the [theorem page](../../): $aa$ and $bb$ are the two squares, and $ab$ and $ba$ are the two rectangles.

![A square of side a + b cut into a², b² and two rectangles ab.](../../figures/area_model.svg)

## How the Lean proof follows it

The Lean proof is a chain of equalities (`calc`), one line per step.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `(a + b) ^ 2 = (a + b) * (a + b)` | `sq` (definition of squaring) |
| 2 | `_ = a * (a + b) + b * (a + b)` | `add_mul` (distributive law, sum on the left) |
| 3 | `_ = a * a + a * b + (b * a + b * b)` | `mul_add` (distributive law, sum on the right), used twice |
| 4 | `_ = a * a + 2 * (a * b) + b * b`: first `b * a` becomes `a * b`, then `ring` only regroups the sum and adds $ab + ab$ | `mul_comm`, `ring` |
| 5 | `_ = a ^ 2 + 2 * a * b + b ^ 2` | `sq`, `mul_assoc` |

Mathlib's own version is `add_sq`.

[View the Lean proof](Proof.lean)
