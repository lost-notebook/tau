# The product rule for derivatives

<!-- BEGIN GENERATED: badges -->
**Level:** [4 · Undergraduate core](../../../../levels/level-4.md) · **Areas:** [Real analysis and calculus](../../../../categories/real_analysis.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If $f$ and $g$ are differentiable at $x$, then so is their product, and its derivative is "derivative of the first times the second, plus the first times derivative of the second".

$$
(f \cdot g)'(x) = f'(x)\, g(x) + f(x)\, g'(x)
$$

## What it means

The **derivative** $f'(x)$ is the rate at which $f$ changes at $x$: the limit of the difference quotient $\frac{f(x+h) - f(x)}{h}$ as $h$ goes to $0$. The rule says how fast a product changes, using only how fast each factor changes.

Example: $f(x) = x^2$ and $g(x) = x^3$, so $f'(x) = 2x$ and $g'(x) = 3x^2$. The rule gives

$$
(x^2 \cdot x^3)' = 2x \cdot x^3 + x^2 \cdot 3x^2 = 2x^4 + 3x^4 = 5x^4,
$$

which matches the derivative of $x^5$ computed directly. Note that the derivative of a product is **not** the product of the derivatives: $2x \cdot 3x^2 = 6x^3$ is wrong.

A picture explains the formula. Think of $f(x) \cdot g(x)$ as the area of a rectangle with sides $f(x)$ and $g(x)$. When $x$ moves a little to $x + h$, the sides change by $\Delta f$ and $\Delta g$, and the area grows by two strips and a small corner:

![A rectangle with sides f(x) and g(x) grows by a strip Δf · g(x), a strip f(x) · Δg and a small corner Δf · Δg.](figures/area_model.svg)

After dividing by $h$, the two strips become $f'(x)\,g(x)$ and $f(x)\,g'(x)$. The corner $\Delta f \cdot \Delta g$ is "small times small", and it disappears in the limit.

## Why it matters

It is one of the basic rules of differentiation, along with the sum rule and the chain rule. With it, polynomials and many other functions can be differentiated by hand; for example the power rule $(x^n)' = n x^{n-1}$ follows from it by induction. Read backwards, it gives **integration by parts**, one of the main tools for computing integrals. It was found by Leibniz in the 1670s.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Limit of difference quotients](proofs/limit_of_difference_quotient/) | Split the change in $f \cdot g$ into a change in $f$ and a change in $g$, then take limits | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (f g : ℝ → ℝ) (f' g' x : ℝ), HasDerivAt f f' x → HasDerivAt g g' x →
    HasDerivAt (fun y => f y * g y) (f' * g x + f x * g') x
```

Read in plain English:

- `∀ (f g : ℝ → ℝ)` "for all functions `f` and `g` from the real numbers to the real numbers",
- `(f' g' x : ℝ),` "and all real numbers `f'`, `g'` and `x`" (here `f'` and `g'` are just numbers, the values of the two derivatives at `x`),
- `HasDerivAt f f' x →` "if `f` has derivative `f'` at the point `x`" (that is, $\frac{f(y) - f(x)}{y - x}$ tends to `f'` as `y` tends to `x`),
- `HasDerivAt g g' x →` "and `g` has derivative `g'` at `x`, then",
- `HasDerivAt (fun y => f y * g y) (f' * g x + f x * g') x` "the function $y \mapsto f(y)\,g(y)$ has derivative $f' \cdot g(x) + f(x) \cdot g'$ at `x`".

`HasDerivAt` says two things at once: the derivative **exists**, and it **equals** the given number. So the statement also says that the product is differentiable at `x`. The functions only need to be differentiable at the one point `x`, not everywhere.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Used by:** [The derivative of xⁿ is nxⁿ⁻¹](../derivative_of_power/README.md)
- **Wanted (not in the library yet):** A function that is differentiable at a point is continuous there
- **Wanted (not in the library yet):** The quotient rule: (f/g)' = (f'g − fg')/g² where g ≠ 0
- **Wanted (not in the library yet):** The general Leibniz rule for the n-th derivative of a product
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Product Rule for Derivatives](https://proofwiki.org/wiki/Product_Rule_for_Derivatives): statement at a point, proof from the definition of the derivative
- [Wikipedia: Product rule](https://en.wikipedia.org/wiki/Product_rule): statement, history (Leibniz), proof from the limit definition
