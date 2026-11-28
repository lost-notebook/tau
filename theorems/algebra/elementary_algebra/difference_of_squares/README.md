# Difference of two squares

<!-- BEGIN GENERATED: badges -->
**Level:** [2 · School mathematics](../../../../levels/level-2.md) · **Areas:** [Elementary algebra](../../../../categories/elementary_algebra.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For all real numbers $a$ and $b$, the difference of their squares equals their sum times their difference.

$$
a^2 - b^2 = (a + b)(a - b)
$$

## What it means

A subtraction of two squares can always be turned into a multiplication.

Example: $a = 7$, $b = 3$. Then $7^2 - 3^2 = 49 - 9 = 40$, and $(7 + 3)(7 - 3) = 10 \cdot 4 = 40$. ✓

It makes some products easy to do in your head. To compute $21 \cdot 19$, write it as $(20 + 1)(20 - 1) = 20^2 - 1^2 = 400 - 1 = 399$.

For $a > b > 0$ there is a picture. Take a square of side $a$ and cut a square of side $b$ out of its corner. What is left has area $a^2 - b^2$. Cut it into two rectangles and move one of them: together they form a single rectangle with sides $a + b$ and $a - b$.

![Left: a square of side a with a square of side b removed from its corner, leaving two rectangles. Right: the two rectangles placed side by side form a rectangle with sides a + b and a − b.](figures/cut_and_move.svg)

The identity holds for all real numbers, including negative ones and zero, where the picture no longer applies.

## Why it matters

Factoring is how equations get solved: $x^2 - 9 = 0$ becomes $(x + 3)(x - 3) = 0$, so $x = 3$ or $x = -3$. The identity is also used to simplify fractions with square roots, e.g. $\frac{1}{\sqrt{2} + 1} = \sqrt{2} - 1$, because $(\sqrt{2} + 1)(\sqrt{2} - 1) = 2 - 1 = 1$. In number theory it shows, for example, that $n^2 - 1 = (n + 1)(n - 1)$ is never prime when $n > 2$.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Distributive law proof](proofs/distributive_law/) | Multiply out $(a + b)(a - b)$; the middle terms cancel | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ a b : ℝ, a ^ 2 - b ^ 2 = (a + b) * (a - b)
```

Read in plain English:

- `∀ a b : ℝ,` "for all real numbers `a` and `b`",
- `a ^ 2 - b ^ 2` "$a^2 - b^2$",
- `= (a + b) * (a - b)` "equals $a + b$ times $a - b$".

The numbers are real numbers, so subtraction is the usual one. (In Lean's natural numbers, `2 - 5` would be cut off to `0`; that problem doesn't arise here.)

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Square of a sum](../square_of_sum/README.md)
- **Wanted (not in the library yet):** Difference of two n-th powers: aⁿ − bⁿ = (a − b)(aⁿ⁻¹ + aⁿ⁻²b + … + bⁿ⁻¹)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Difference of Two Squares](https://proofwiki.org/wiki/Difference_of_Two_Squares): statement and algebraic proof
- [Wikipedia: Difference of two squares](https://en.wikipedia.org/wiki/Difference_of_two_squares): statement, algebraic and geometric proofs, uses
