# Dominated convergence theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Measure and integration](../../../../categories/measure_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If a sequence of measurable functions $f_n$ converges almost everywhere to $f$, and all of them lie under one integrable function $g$, then the integrals converge too:

$$
f_n \to f \text{ a.e.}, \quad |f_n| \le g \text{ a.e.}, \quad \int g \, d\mu < \infty \quad \Longrightarrow \quad \int |f_n - f| \, d\mu \to 0 \quad \text{and} \quad \int f_n \, d\mu \to \int f \, d\mu.
$$

## What it means

The theorem is about the **Lebesgue integral** $\int f \, d\mu$ of a function $f$ with respect to a **measure** $\mu$, a way of assigning a size to sets (length on the real line, area in the plane, probability on a probability space). A function is **measurable** if the sets where it takes values in an interval can be measured, and **integrable** if moreover $\int |f| \, d\mu$ is finite. Something holds **almost everywhere** (a.e.) if it fails only on a set of measure $0$.

The question is when "the limit of the integrals" equals "the integral of the limit". This can fail: the right half of the figure shows the spikes $f_n$ equal to $n$ on the interval $(0, \frac{1}{n}]$ and $0$ elsewhere on $[0, 1]$. Each spike has area $n \cdot \frac{1}{n} = 1$, but at every point $f_n(x) \to 0$ (for a fixed $x > 0$, $f_n(x) = 0$ as soon as $n > \frac{1}{x}$). So

$$
\lim_{n \to \infty} \int_0^1 f_n \, dx = 1 \ne 0 = \int_0^1 \lim_{n \to \infty} f_n \, dx.
$$

The mass escapes upwards into taller and thinner spikes. The theorem says this is the only thing that can go wrong: if one integrable $g$ lies above every $|f_n|$, there is no room for mass to escape. For the spikes no such $g$ exists, since any $g$ above all of them has an infinite integral.

On the left of the figure, $f_n(x) = x^n$ on $[0, 1]$ tends to $0$ at every $x < 1$ (and to $1$ at $x = 1$, a single point, of length $0$). All $f_n$ lie under $g = 1$, whose integral is $1$. The theorem predicts $\int_0^1 x^n \, dx \to 0$, and indeed $\int_0^1 x^n \, dx = \frac{1}{n + 1}$.

![Left: x, x², x⁵, x²⁰ under the bound g = 1, with integrals tending to 0. Right: the spikes n on (0, 1/n], each of area 1, tending to 0 at every point.](figures/dominated.svg)

## Why it matters

The dominated convergence theorem is one of the main reasons the Lebesgue integral replaced the Riemann integral in analysis and probability: it gives a simple, checkable condition for exchanging limits and integrals. It is used to differentiate under the integral sign, to show that integrals depending on a parameter are continuous, to prove that holomorphic functions are given by power series, and throughout probability, where it shows that expectations $\mathbb{E}[X_n]$ converge to $\mathbb{E}[X]$. It is due to Henri Lebesgue.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Fatou's lemma](proofs/fatou_lemma/) | Apply Fatou's lemma to the nonnegative functions $2g - \lvert f_n - f \rvert$ to get $\int \lvert f_n - f \rvert \to 0$ | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (α : Type) [MeasurableSpace α] (μ : Measure α) (F : ℕ → α → ℝ) (f g : α → ℝ),
    (∀ n, Measurable (F n)) →
    (∀ᵐ x ∂μ, Tendsto (fun n => F n x) atTop (𝓝 (f x))) →
    Integrable g μ →
    (∀ n, ∀ᵐ x ∂μ, |F n x| ≤ g x) →
    Integrable f μ ∧
      Tendsto (fun n => ∫ x, |F n x - f x| ∂μ) atTop (𝓝 0) ∧
      Tendsto (fun n => ∫ x, F n x ∂μ) atTop (𝓝 (∫ x, f x ∂μ))
```

Read in plain English:

- `∀ (α : Type) [MeasurableSpace α] (μ : Measure α)` "for every measure space: a set $\alpha$ with its measurable sets and a measure $\mu$",
- `(F : ℕ → α → ℝ) (f g : α → ℝ)` "a sequence of real functions $F_0, F_1, F_2, \ldots$ on $\alpha$, and two real functions $f$ and $g$",
- `∀ n, Measurable (F n)` "every $F_n$ is measurable",
- `∀ᵐ x ∂μ, Tendsto (fun n => F n x) atTop (𝓝 (f x))` "for almost every $x$, $F_n(x) \to f(x)$ as $n \to \infty$",
- `Integrable g μ` "$g$ is integrable",
- `∀ n, ∀ᵐ x ∂μ, |F n x| ≤ g x` "for every $n$, $|F_n(x)| \le g(x)$ for almost every $x$",
- the conclusion has three parts: "$f$ is integrable", "$\int |F_n - f| \, d\mu \to 0$", and "$\int F_n \, d\mu \to \int f \, d\mu$".

**Why the first conclusion matters.** In Mathlib, `∫ x, f x ∂μ` is defined to be $0$ when $f$ is not integrable. Without "$f$ is integrable" the last part could be true for the wrong reason; with it, $\int f \, d\mu$ is the honest integral. The integrals of the $F_n$ and of $|F_n - f|$ are honest too, since these functions are integrable by the same bound.

Nothing is assumed about $f$ except that it is the limit; its measurability follows. Mathlib's theorem allows the functions to take values in any real normed space and asks only for "almost everywhere strongly measurable" $F_n$; the statement here keeps the textbook setting of measurable real functions.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Wanted (not in the library yet):** Fatou's lemma: for nonnegative measurable fₙ, ∫ liminf fₙ ≤ liminf ∫ fₙ
- **Wanted (not in the library yet):** Monotone convergence theorem: for an increasing sequence of nonnegative measurable functions, ∫ lim fₙ = lim ∫ fₙ
- **Wanted (not in the library yet):** Bounded convergence theorem: on a finite measure space, uniformly bounded measurable functions converging almost everywhere have converging integrals
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Dominated convergence theorem](https://en.wikipedia.org/wiki/Dominated_convergence_theorem): statement, with $\int \lvert f_n - f \rvert \to 0$, the almost-everywhere version, the proof with Fatou's lemma, the counterexample $f_n = n$ on $(0, 1/n]$
- [ProofWiki: Lebesgue's Dominated Convergence Theorem](https://proofwiki.org/wiki/Lebesgue%27s_Dominated_Convergence_Theorem): statement with almost-everywhere convergence and domination
