# The derivative of xⁿ is nxⁿ⁻¹

<!-- BEGIN GENERATED: badges -->
**Level:** [4 · Undergraduate core](../../../../levels/level-4.md) · **Areas:** [Real analysis and calculus](../../../../categories/real_analysis.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For every natural number $n$, the derivative of $x^n$ is $n x^{n-1}$: bring the exponent down in front, and lower it by one.

$$
\frac{d}{dx}\, x^n = n\, x^{n-1}
$$

## What it means

The **derivative** of a function at $x$ is the slope of its graph there: the slope of the **tangent line**, the line that touches the graph at that point. The power rule gives this slope for every power of $x$ at once.

| $f(x)$ | $f'(x)$ | slope at $x = 1$ | slope at $x = 2$ |
|---|---|---|---|
| $x^0 = 1$ | $0$ | $0$ | $0$ |
| $x^1 = x$ | $1$ | $1$ | $1$ |
| $x^2$ | $2x$ | $2$ | $4$ |
| $x^3$ | $3x^2$ | $3$ | $12$ |
| $x^{10}$ | $10x^9$ | $10$ | $5120$ |

So $x^2$ and $x^3$ both pass through $(1, 1)$, but $x^3$ is steeper there: slope $3$ against slope $2$.

![The graphs of y = x² and y = x³ through (1, 1), with their tangent lines of slope 2 and 3.](figures/tangents.svg)

A quick check for $x^2$ straight from the definition: $\frac{(x+h)^2 - x^2}{h} = \frac{2xh + h^2}{h} = 2x + h$, which tends to $2x$ as $h \to 0$.

## Why it matters

Together with the sum rule and constant multiples, it lets you differentiate every polynomial by hand: $(3x^4 - 5x + 7)' = 12x^3 - 5$. It is the first rule taught in calculus, and the same pattern holds for negative and fractional exponents (e.g. $(\sqrt{x})' = \frac{1}{2} x^{-1/2}$), which this entry does not cover.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Induction with the product rule](proofs/induction/) | $x^{k+1} = x^k \cdot x$, so the [product rule](../product_rule/) gets each power's derivative from the previous one | explanatory |

Another classic proof expands $(x + h)^n$ with the binomial theorem and keeps only the term with $h^1$. It is explained in the sources but not formalized here.

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (n : ℕ) (x : ℝ), HasDerivAt (fun y : ℝ => y ^ n) ((n : ℝ) * x ^ (n - 1)) x
```

Read in plain English:

- `∀ (n : ℕ) (x : ℝ),` "for every natural number `n` (0, 1, 2, …) and every real number `x`",
- `HasDerivAt (fun y : ℝ => y ^ n) … x` "the function $y \mapsto y^n$ has, at the point `x`, the derivative …" (and in particular the derivative exists),
- `((n : ℝ) * x ^ (n - 1))` "$n \cdot x^{n-1}$", where `(n : ℝ)` is `n` viewed as a real number.

**The case $n = 0$.** In Lean, `n - 1` for a natural number `n` is natural-number subtraction, which stops at 0: `0 - 1 = 0`. So for $n = 0$ the formula reads $0 \cdot x^0 = 0 \cdot 1 = 0$. That is the right answer: $x^0 = 1$ is constant, and a constant has derivative 0. For $n \ge 1$, `n - 1` is the usual $n - 1$. So the cut-off subtraction never gives a wrong result here: the only time it differs from ordinary subtraction, it is multiplied by $n = 0$.

**Only natural exponents.** Exponents like $-1$ or $\frac{1}{2}$ are not covered: `y ^ n` with `n : ℕ` is repeated multiplication.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [The product rule for derivatives](../product_rule/README.md)
- **Related:** [The binomial theorem](../../../combinatorics/enumerative_combinatorics/binomial_theorem/README.md)
- **Wanted (not in the library yet):** Proof of the power rule from the binomial theorem: (x + h)ⁿ = xⁿ + n·xⁿ⁻¹·h + (terms with h², h³, …) (needs binomial_theorem)
- **Wanted (not in the library yet):** The power rule for negative integer exponents: (x⁻ⁿ)' = −n·x⁻ⁿ⁻¹ for x ≠ 0
- **Wanted (not in the library yet):** The power rule for real exponents: (xʳ)' = r·xʳ⁻¹ for x > 0
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Power Rule for Derivatives](https://proofwiki.org/wiki/Power_Rule_for_Derivatives): statement, proof for natural exponents with the binomial theorem
- [Wikipedia: Power rule](https://en.wikipedia.org/wiki/Power_rule): statement, proof by induction with the product rule
