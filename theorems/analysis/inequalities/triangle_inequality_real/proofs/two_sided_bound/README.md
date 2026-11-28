# Triangle inequality for real numbers: two-sided bound proof

[← Back to the theorem](../../)

## Idea

Every number lies between minus its absolute value and its absolute value: $-|a| \leq a \leq |a|$. Do this for $a$ and for $b$ and add. Then $a + b$ lies between $-(|a| + |b|)$ and $|a| + |b|$, which says exactly that $|a + b| \leq |a| + |b|$. No splitting into cases by sign is needed.

## Proof

Let $a$ and $b$ be real numbers.

1. **Bound each number.** For any real $x$, $-|x| \leq x \leq |x|$. (If $x \geq 0$, then $|x| = x$ and $-|x| \leq 0 \leq x$. If $x < 0$, then $|x| = -x$, so $-|x| = x$ and $x < 0 < |x|$.) So
   $$-|a| \leq a \leq |a| \quad\text{and}\quad -|b| \leq b \leq |b|.$$
2. **Add the bounds.** Adding the left inequalities and the right inequalities:
   $$-(|a| + |b|) \leq a + b \leq |a| + |b|.$$
3. **Read off the absolute value.** For any $x$ and $c$: $|x| \leq c$ means exactly $-c \leq x \leq c$ ($x$ is within distance $c$ of 0). With $x = a + b$ and $c = |a| + |b|$, Step 2 gives
   $$|a + b| \leq |a| + |b|. \quad \blacksquare$$

Example, $a = 3$, $b = -5$: $-3 \leq 3 \leq 3$ and $-5 \leq -5 \leq 5$. Adding: $-8 \leq -2 \leq 8$, so $|-2| = 2 \leq 8$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `ha_low`, `ha_high`, `hb_low`, `hb_high`: the four bounds | `neg_abs_le`, `le_abs_self` |
| 2 | `low : -(\|a\| + \|b\|) ≤ a + b` and `high : a + b ≤ \|a\| + \|b\|`, each by adding bounds | `linarith` |
| 3 | `abs_le.mpr ⟨low, high⟩` | `abs_le` ($\lvert x \rvert \leq c \iff -c \leq x \le c$) |

Mathlib's own version is `abs_add_le`.

[View the Lean proof](Proof.lean)
