# Difference of two squares: distributive law proof

[← Back to the theorem](../../)

## Idea

Start from the right-hand side, $(a + b)(a - b)$, and multiply it out with the **distributive law**, $x \cdot (y + z) = x y + x z$ (and the same with $-$). Four products appear. The two middle ones, $-ab$ and $+ba$, cancel, leaving $a^2 - b^2$.

## Proof

Let $a$ and $b$ be real numbers.

1. **Distribute the first bracket.** Treat $a - b$ as one number:
   $$(a + b)(a - b) = a\,(a - b) + b\,(a - b).$$
2. **Distribute again.** $a\,(a - b) = a a - a b$ and $b\,(a - b) = b a - b b$, so
   $$(a + b)(a - b) = (a a - a b) + (b a - b b).$$
3. **The middle terms cancel.** Multiplication doesn't depend on order, so $b a = a b$, and $-ab + ab = 0$:
   $$(a + b)(a - b) = a a - b b.$$
4. **Write the squares.** $a a = a^2$ and $b b = b^2$, so $(a + b)(a - b) = a^2 - b^2$. ∎

Check with $a = 7$, $b = 3$: $(7 + 3)(7 - 3) = 7 \cdot 7 - 7 \cdot 3 + 3 \cdot 7 - 3 \cdot 3 = 49 - 21 + 21 - 9 = 40 = 49 - 9$. ✓

## How the Lean proof follows it

The statement has $a^2 - b^2$ on the left, so the proof first flips the equation (`symm`) and then works from $(a + b)(a - b)$ in a chain of equalities (`calc`), one line per step.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| — | `symm`: prove `(a + b) * (a - b) = a ^ 2 - b ^ 2` instead | `symm` |
| 1 | `(a + b) * (a - b) = a * (a - b) + b * (a - b)` | `add_mul` (distributive law) |
| 2 | `_ = (a * a - a * b) + (b * a - b * b)` | `mul_sub` (distributive law over subtraction), used twice |
| 3 | `_ = a * a - b * b`: turn `b * a` into `a * b`, then $(x - y) + (y - z) = x - z$ | `mul_comm`, `sub_add_sub_cancel` |
| 4 | `_ = a ^ 2 - b ^ 2` | `sq` |

Mathlib's own version is `sq_sub_sq`.

[View the Lean proof](Proof.lean)
