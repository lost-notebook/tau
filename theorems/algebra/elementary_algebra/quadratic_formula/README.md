# The quadratic formula

<!-- BEGIN GENERATED: badges -->
**Level:** [2 · School mathematics](../../../../levels/level-2.md) · **Areas:** [Elementary algebra](../../../../categories/elementary_algebra.md) · [Polynomials](../../../../categories/polynomials.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Let $a, b, c$ be real numbers with $a \neq 0$ and $b^2 - 4ac \geq 0$. Then the solutions of $a x^2 + b x + c = 0$ are exactly

$$
x = \frac{-b + \sqrt{b^2 - 4ac}}{2a} \quad \text{and} \quad x = \frac{-b - \sqrt{b^2 - 4ac}}{2a}.
$$

## What it means

An equation $a x^2 + b x + c = 0$ with $a \neq 0$ is a **quadratic equation**. Its solutions are also called its **roots**. The formula gives them directly from the three numbers $a$, $b$, $c$, usually written in one line with $\pm$ ("plus or minus"):

$$
x = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}
$$

Example: $x^2 - 2x - 3 = 0$, so $a = 1$, $b = -2$, $c = -3$. Then $b^2 - 4ac = 4 + 12 = 16$, $\sqrt{16} = 4$, and
$$x = \frac{2 + 4}{2} = 3 \quad \text{or} \quad x = \frac{2 - 4}{2} = -1.$$
Check: $3^2 - 2 \cdot 3 - 3 = 0$ and $(-1)^2 + 2 - 3 = 0$. ✓

The roots are where the graph $y = a x^2 + b x + c$, a **parabola**, crosses the $x$-axis:

![The parabola y = x² − 2x − 3, crossing the x-axis at −1 and 3.](figures/parabola.svg)

The number $b^2 - 4ac$ is called the **discriminant**. It decides how many real roots there are:

| $b^2 - 4ac$ | real roots | example |
|---|---|---|
| positive | two different ones | $x^2 - 2x - 3$: roots $3$ and $-1$ |
| zero | one (the two formulas agree) | $x^2 - 2x + 1 = (x-1)^2$: root $1$ |
| negative | none ($\sqrt{\ }$ of a negative number is not real) | $x^2 + 1$: no real root |

This theorem covers the first two rows. That is why it assumes $b^2 - 4ac \geq 0$.

## Why it matters

Quadratic equations come up everywhere: the path of a thrown ball, areas, break-even points, the intersection of a line and a circle. The formula solves all of them at once. Its proof, **completing the square**, is a technique used far beyond quadratics. Historically, the search for similar formulas for equations of degree 3, 4 and 5 drove a large part of algebra, ending with the discovery that no such formula exists for degree 5.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Completing the square](proofs/completing_the_square/) | Rewrite the equation as $(2ax + b)^2 = b^2 - 4ac$ and take square roots | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ a b c x : ℝ, a ≠ 0 → 0 ≤ b ^ 2 - 4 * a * c →
    (a * x ^ 2 + b * x + c = 0 ↔
      x = (-b + Real.sqrt (b ^ 2 - 4 * a * c)) / (2 * a) ∨
      x = (-b - Real.sqrt (b ^ 2 - 4 * a * c)) / (2 * a))
```

Read in plain English:

- `∀ a b c x : ℝ,` "for all real numbers `a`, `b`, `c` and `x`",
- `a ≠ 0 →` "if `a` is not zero" (otherwise the equation isn't quadratic, and the formula would divide by zero),
- `0 ≤ b ^ 2 - 4 * a * c →` "and the discriminant $b^2 - 4ac$ is at least 0",
- `(a * x ^ 2 + b * x + c = 0 ↔ …)` "then $a x^2 + b x + c = 0$ holds **if and only if** …" (`↔`: each side implies the other),
- `x = (-b + Real.sqrt (b ^ 2 - 4 * a * c)) / (2 * a) ∨ x = (-b - …) / (2 * a)` "$x$ equals the first formula **or** the second". `Real.sqrt` is the square root that is never negative.

The "if and only if" says two things: both formulas really are roots, and there are **no other** roots.

Both hypotheses are needed, because of how Lean handles impossible operations:

- In Lean, dividing by zero gives 0. Without `a ≠ 0`, the statement would talk about $\frac{\cdots}{0} = 0$, which has nothing to do with the equation.
- In Lean, `Real.sqrt` of a negative number is 0. Without `0 ≤ b ^ 2 - 4 * a * c`, the formulas would produce $\frac{-b}{2a}$ even when there is no real root, and the statement would be false (e.g. for $x^2 + 1$).

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [Square of a sum](../square_of_sum/README.md)
- **Related:** [Fundamental theorem of algebra](../../../analysis/complex_analysis/fundamental_theorem_of_algebra/README.md) · [Galois's criterion for solvability by radicals](../../field_theory/galois_solvability_criterion/README.md)
- **Wanted (not in the library yet):** A real quadratic with negative discriminant has no real roots
- **Wanted (not in the library yet):** The quadratic formula over the complex numbers (every quadratic has two complex roots)
- **Wanted (not in the library yet):** Vieta's formulas: the roots of ax² + bx + c add up to −b/a and multiply to c/a
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Quadratic Formula](https://proofwiki.org/wiki/Quadratic_Formula): statement, the cases for real coefficients, proof by completing the square
- [Wikipedia: Quadratic formula](https://en.wikipedia.org/wiki/Quadratic_formula): statement, discriminant, derivation by completing the square
