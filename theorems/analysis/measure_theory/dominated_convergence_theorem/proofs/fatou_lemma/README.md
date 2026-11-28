# Dominated convergence theorem: proof with Fatou's lemma

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The human proof below is the standard one with Fatou's lemma. The Lean proof does not carry it out step by step: it applies Mathlib's `MeasureTheory.tendsto_integral_of_dominated_convergence`, which Mathlib proves from Fatou's lemma and its reverse form for nonnegative functions. The Lean file proves Step 1 itself, takes $\int f_n \to \int f$ from Mathlib, and gets $\int |f_n - f| \to 0$ by applying Mathlib's theorem a second time, to $|f_n - f|$ with the bound $2g$.

## Idea

**Fatou's lemma** says that for nonnegative measurable functions $h_n$,

$$
\int \liminf_{n \to \infty} h_n \, d\mu \le \liminf_{n \to \infty} \int h_n \, d\mu:
$$

mass can be lost in the limit, never gained. Apply it to $h_n = 2g - |f_n - f|$, which is nonnegative because $f_n$ and $f$ both lie under $g$, and tends to $2g$. Fatou's lemma then says that the integrals of $|f_n - f|$ cannot stay away from $0$.

![The bound g = 1 holds the functions xⁿ down; the spikes n on (0, 1/n] have no integrable bound.](../../figures/dominated.svg)

## Proof

Let $f_n \to f$ almost everywhere and $|f_n| \le g$ almost everywhere, with $g$ integrable. Throwing away a set of measure $0$ (the union of countably many null sets is null), we may assume that these hold at every point.

1. **The limit is integrable.** $f$ is a pointwise limit of measurable functions, so it is measurable. Letting $n \to \infty$ in $|f_n(x)| \le g(x)$ gives $|f(x)| \le g(x)$. So $\int |f| \le \int g < \infty$: $f$ is integrable. Each $f_n$ is integrable for the same reason.
2. **Nonnegative functions.** By the triangle inequality, $|f_n - f| \le |f_n| + |f| \le 2g$. So $h_n = 2g - |f_n - f|$ is nonnegative and measurable, and $h_n(x) \to 2g(x)$ at every $x$, because $|f_n(x) - f(x)| \to 0$.
3. **Fatou's lemma.** Since $h_n \to 2g$, $\liminf h_n = 2g$, and Fatou's lemma gives
   $$\int 2g \, d\mu \le \liminf_{n \to \infty} \int \bigl( 2g - |f_n - f| \bigr) d\mu = \int 2g \, d\mu - \limsup_{n \to \infty} \int |f_n - f| \, d\mu.$$
   (All integrals here are finite, so they can be subtracted.)
4. **$L^1$ convergence.** Cancelling $\int 2g$, which is finite, gives $\limsup \int |f_n - f| \, d\mu \le 0$. The integrals are $\ge 0$, so $\int |f_n - f| \, d\mu \to 0$.
5. **Convergence of the integrals.** $\left| \int f_n \, d\mu - \int f \, d\mu \right| = \left| \int (f_n - f) \, d\mu \right| \le \int |f_n - f| \, d\mu \to 0$. ∎

Where the bound is used: in Step 2, to make $h_n$ nonnegative, and in Step 4, to cancel a finite $\int 2g$. For the spikes $f_n = n$ on $(0, \frac{1}{n}]$ there is no integrable $g$, and indeed $\int |f_n - 0| = 1$ for every $n$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Set-up | `hFm`: measurable functions are a.e. strongly measurable (Mathlib's measurability notion for integrals); `hbound'`: the bound in terms of the norm $\lVert \cdot \rVert = \lvert \cdot \rvert$ | `Measurable.aestronglyMeasurable`, `Real.norm_eq_abs` |
| 1 | `hfm`: the a.e. limit is a.e. strongly measurable; `hfg`: $\lvert f \rvert \le g$ a.e., by passing to the limit in the bound; `hfi`: $f$ is integrable | `aestronglyMeasurable_of_tendsto_ae`, `le_of_tendsto'`, `Integrable.mono'` |
| 2–5 | `tendsto_integral_of_dominated_convergence g …` gives $\int F_n \to \int f$. Mathlib proves it through `tendsto_lintegral_norm_of_dominated_convergence` ($\int \lVert F_n - f \rVert \to 0$, with the bound $2g$ as in Step 2), which comes from the dominated convergence theorem for nonnegative functions, proved with Fatou's lemma (`lintegral_liminf_le`) and its reverse form (`limsup_lintegral_le`) | `MeasureTheory.tendsto_integral_of_dominated_convergence` |
| 4 | `h0`: Mathlib's theorem again, applied to $\lvert F_n - f \rvert$ with the bound $2g$ (checked with the triangle inequality, as in Step 2) and the limit $0$; `∫ 0 = 0` | `abs_sub`, `Integrable.const_mul`, `Tendsto.sub_const`, `Tendsto.abs` |

[View the Lean proof](Proof.lean)
