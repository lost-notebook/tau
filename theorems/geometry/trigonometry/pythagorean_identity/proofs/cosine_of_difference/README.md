# The Pythagorean identity: cosine of a difference proof

[← Back to the theorem](../../)

## Idea

The subtraction formula for cosine says $\cos(x - y) = \cos x \cos y + \sin x \sin y$ for all angles $x$ and $y$. Put $y = x$. The right side becomes $\cos^2 x + \sin^2 x$, and the left side becomes $\cos 0$, which is 1.

This is a different argument from the [unit circle picture on the theorem page](../../#what-it-means). That picture uses the Pythagorean theorem; this proof uses only the subtraction formula, and it is the one the Lean proof follows.

## Background: the subtraction formula

For all real numbers $x$ and $y$:
$$\cos(x - y) = \cos x \cos y + \sin x \sin y.$$
Example: $\cos(90° - 30°) = \cos 90° \cos 30° + \sin 90° \sin 30° = 0 + 1 \cdot \frac12 = \frac12$, and indeed $\cos 60° = \frac12$.

In Mathlib this is `Real.cos_sub`. It is proved from the defining power series of $\sin$ and $\cos$, through the rule $e^{a + b} = e^a e^b$ for the exponential function, and it does not depend on the identity we are proving here, so the argument is not circular.

## Proof

Let $x$ be any real number.

1. **Use the formula with $y = x$.**
   $$\cos(x - x) = \cos x \cdot \cos x + \sin x \cdot \sin x.$$
2. **Simplify the left side.** $x - x = 0$, and $\cos 0 = 1$. So
   $$1 = \cos x \cdot \cos x + \sin x \cdot \sin x.$$
3. **Write the products as squares.** $\cos x \cdot \cos x = \cos^2 x$ and $\sin x \cdot \sin x = \sin^2 x$, so $1 = \cos^2 x + \sin^2 x$, which is the same as $\sin^2 x + \cos^2 x = 1$. ∎

Example, $x = 60°$: $\cos 0° = \cos 60° \cos 60° + \sin 60° \sin 60° = \frac14 + \frac34 = 1$. ✓

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Mathlib lemmas |
|---|---|---|
| 1 | `diff : Real.cos (x - x) = Real.cos x * Real.cos x + Real.sin x * Real.sin x` | `Real.cos_sub` |
| 2 | `rw [sub_self, Real.cos_zero] at diff` turns the left side into `1` | `sub_self`, `Real.cos_zero` |
| 3 | `rw [← sq, ← sq] at diff` writes the products as squares; `linarith` reorders the terms | `sq`, `linarith` |

Mathlib's own version is `Real.sin_sq_add_cos_sq`.

[View the Lean proof](Proof.lean)
