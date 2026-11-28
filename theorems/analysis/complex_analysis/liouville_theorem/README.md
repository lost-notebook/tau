# Liouville's theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Complex analysis](../../../../categories/complex_analysis.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

A bounded function that is complex differentiable on the whole complex plane is constant:

$$
f : \mathbb{C} \to \mathbb{C} \text{ complex differentiable everywhere, } |f(z)| \le M \text{ for all } z \quad \Longrightarrow \quad f(a) = f(b) \text{ for all } a, b.
$$

## What it means

A function that is complex differentiable at every point of $\mathbb{C}$ is called **entire**. (Complex differentiable means that $f'(z) = \lim_{h \to 0} \frac{f(z + h) - f(z)}{h}$ exists with $h$ approaching $0$ from every direction; see [Cauchy's integral formula](../cauchy_integral_formula/).) Polynomials, $e^z$, $\sin z$ and $\cos z$ are entire.

The theorem says that an entire function cannot stay bounded unless it is constant. Some examples show how the familiar functions escape:

- A polynomial of degree $n \ge 1$ grows like $|z|^n$.
- $e^z$ is bounded along the imaginary axis ($|e^{iy}| = 1$), but $e^x$ grows without bound along the positive real axis.
- $\sin z$ is bounded on the real line, by $1$, but on the imaginary axis $\sin(iy) = i \sinh y$, and $|\sinh y|$ grows like $\frac{1}{2} e^{|y|}$.

Nothing like this holds for real functions: $\sin x$ and $\frac{1}{1 + x^2}$ are bounded and differentiable on all of $\mathbb{R}$ without being constant. The reason they don't extend to bounded entire functions is that complex differentiability ties the values of $f$ in the plane together, through Cauchy's integral formula.

![A huge circle |z| = R, two points a and b inside the circle of radius R/2, and a point z on the big circle at distance at least R/2 from both.](figures/two_points.svg)

## Why it matters

Liouville's theorem gives one of the shortest proofs of the [fundamental theorem of algebra](../fundamental_theorem_of_algebra/): if a non-constant polynomial $p$ had no root, $\frac{1}{p}$ would be entire, and bounded because $|p(z)| \to \infty$ as $|z| \to \infty$, hence constant, which is impossible. It also shows that the values of a non-constant entire function come arbitrarily close to every complex number, and it is the first step towards Picard's little theorem: a non-constant entire function takes every complex value with at most one exception. Despite the name, the theorem was first proved by Augustin-Louis Cauchy in 1844; Joseph Liouville proved the special case of elliptic functions in 1847.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Cauchy's integral formula at two points](proofs/cauchy_formula_two_points/) | Write $f(a) - f(b)$ as one integral around a huge circle with Cauchy's integral formula; it is at most $\frac{4M\lvert a - b\rvert}{R}$, which tends to $0$ as the radius $R$ grows | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ f : ℂ → ℂ, Differentiable ℂ f → (∃ M : ℝ, ∀ z, ‖f z‖ ≤ M) → ∀ a b : ℂ, f a = f b
```

Read in plain English:

- `∀ f : ℂ → ℂ,` "for every function $f$ from complex numbers to complex numbers",
- `Differentiable ℂ f →` "if $f$ is complex differentiable at every point of $\mathbb{C}$ ($f$ is entire)",
- `(∃ M : ℝ, ∀ z, ‖f z‖ ≤ M) →` "and there is a real number $M$ with $|f(z)| \le M$ for every $z$" (for a complex number, the norm `‖w‖` is the absolute value $|w|$),
- `∀ a b : ℂ, f a = f b` "then $f$ takes the same value at any two points $a$ and $b$", which is what "constant" means.

Mathlib's version, `Differentiable.apply_eq_apply_of_bounded`, allows $f$ to take values in any complex normed space and phrases boundedness as "the range of $f$ is a bounded set". The statement here keeps the textbook form with complex values and an explicit bound $M$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [Cauchy's integral formula](../cauchy_integral_formula/README.md)
- **Related:** [Fundamental theorem of algebra](../fundamental_theorem_of_algebra/README.md)
- **Wanted (not in the library yet):** Cauchy's estimates: |f⁽ⁿ⁾(c)| ≤ n! M / Rⁿ when |f| ≤ M on the circle |z − c| = R
- **Wanted (not in the library yet):** Little Picard theorem: a non-constant entire function takes every complex value with at most one exception
- **Wanted (not in the library yet):** The image of a non-constant entire function is dense in ℂ
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Liouville's theorem (complex analysis)](https://en.wikipedia.org/wiki/Liouville%27s_theorem_(complex_analysis)): statement, the proof by Cauchy's integral formula on circles of growing radius, the proof of the fundamental theorem of algebra, consequences, history
- [ProofWiki: Liouville's Theorem (Complex Analysis)](https://proofwiki.org/wiki/Liouville%27s_Theorem_(Complex_Analysis)): statement, and two proofs bounding $|f'(z)|$ by $\frac{M}{r}$ with the Cauchy integral formula on a circle of radius $r$
