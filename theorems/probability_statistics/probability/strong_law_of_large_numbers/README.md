# Strong law of large numbers

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Probability](../../../../categories/probability.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If $X_1, X_2, X_3, \ldots$ are independent random variables with the same distribution and a finite expected value $\mu$, then with probability $1$ their running averages converge to $\mu$:

$$
\mathbb{P}\left( \lim_{n \to \infty} \frac{X_1 + X_2 + \cdots + X_n}{n} = \mu \right) = 1.
$$

## What it means

A **random variable** $X$ is a numerical outcome of a random experiment, such as the number shown by a die. Its **expected value** $\mathbb{E}[X]$ is its probability-weighted average; for a fair die it is $\frac{1 + 2 + 3 + 4 + 5 + 6}{6} = 3.5$. Random variables are **identically distributed** if they have the same probabilities for every range of values, and **independent** if knowing some of them tells nothing about the others.

Roll a fair die again and again, and let $X_k$ be the result of the $k$-th roll. The average of the first $n$ rolls is random, but it settles down: the figure shows three simulated sequences of $1000$ rolls, whose averages approach $3.5$. The strong law says that this happens for **almost every** infinite sequence of rolls. Sequences whose averages misbehave, such as rolling a $6$ forever, do exist, but all of them together have probability $0$.

![Running averages of three simulated sequences of die rolls, approaching 3.5 as the number of rolls grows.](figures/running_averages.svg)

The finite expected value is needed. For the Cauchy distribution, whose density is $\frac{1}{\pi (1 + x^2)}$, the expected value does not exist, and the average of $n$ independent Cauchy variables has the same Cauchy distribution again: it never settles down.

The **weak** law of large numbers says less: for each fixed large $n$, the average is probably close to $\mu$. The strong law says that, with probability $1$, the averages eventually stay close to $\mu$ forever.

## Why it matters

The strong law is the mathematical reason why frequencies and averages can be measured by experiment: the proportion of heads in many tosses of a fair coin tends to $\frac{1}{2}$, and averages of repeated measurements tend to the true mean. It justifies Monte Carlo methods, which compute integrals as averages of random samples, and the interpretation of probability as long-run frequency. Jacob Bernoulli proved the first law of large numbers, for a random variable with two values, in his *Ars Conjectandi* (1713); Andrey Kolmogorov proved the strong law for independent identically distributed integrable variables in 1930, and Nasrollah Etemadi showed in 1981 that pairwise independence is enough.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Etemadi's proof](proofs/etemadi/) | Reduce to nonnegative variables, truncate $X_n$ at level $n$, use Chebyshev's inequality and the Borel–Cantelli lemma along a geometric subsequence $n \approx c^k$, and fill in the other $n$ by monotonicity | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (Ω : Type) [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (X : ℕ → Ω → ℝ),
    Integrable (X 0) μ →
    (∀ i j, i ≠ j → IndepFun (X i) (X j) μ) →
    (∀ i, IdentDistrib (X i) (X 0) μ μ) →
    ∀ᵐ ω ∂μ, Tendsto (fun n : ℕ => (∑ i ∈ Finset.range n, X i ω) / n) atTop
      (𝓝 (∫ ω, X 0 ω ∂μ))
```

Read in plain English:

- `∀ (Ω : Type) [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]` "for every probability space: a set $\Omega$ of outcomes, its events, and a probability $\mu$ with total mass $1$",
- `(X : ℕ → Ω → ℝ)` "and every sequence of real random variables $X_0, X_1, X_2, \ldots$" (numbered from $0$, as Lean does),
- `Integrable (X 0) μ` "$X_0$ has a finite expected value" ($\mathbb{E}|X_0| < \infty$),
- `∀ i j, i ≠ j → IndepFun (X i) (X j) μ` "any two different $X_i$ and $X_j$ are independent" (**pairwise** independence),
- `∀ i, IdentDistrib (X i) (X 0) μ μ` "every $X_i$ has the same distribution as $X_0$" (this also says that each $X_i$ is measurable, up to a set of probability $0$),
- `∀ᵐ ω ∂μ, …` "for almost every outcome $\omega$", that is, with probability $1$,
- `Tendsto (fun n : ℕ => (∑ i ∈ Finset.range n, X i ω) / n) atTop (𝓝 (∫ ω, X 0 ω ∂μ))` "the average $\frac{X_0(\omega) + \cdots + X_{n-1}(\omega)}{n}$ tends to $\mathbb{E}[X_0] = \int X_0 \, d\mu$".

**Pairwise instead of full independence.** Textbooks usually assume that the $X_i$ are independent as a whole family (i.i.d.). The statement here asks only that any two of them be independent, which is weaker, so the statement is **stronger** than the textbook one and contains it. This is Etemadi's version, and it is what Mathlib proves (`ProbabilityTheory.strong_law_ae_real`). Since $X_i$ has the same distribution as $X_0$, every $X_i$ is integrable with mean $\mathbb{E}[X_0]$.

**Junk values.** For $n = 0$ the average is $\frac{0}{0}$, which Lean evaluates to $0$; a single term does not affect the limit. The expected value is an honest integral because $X_0$ is assumed integrable. Mathlib's theorem does not even need $\mu$ to be a probability measure; the statement keeps the probabilistic setting.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Wanted (not in the library yet):** Weak law of large numbers: the averages of i.i.d. integrable random variables converge in probability to the mean
- **Wanted (not in the library yet):** Borel–Cantelli lemma: if the probabilities of events Aₙ have a finite sum, then with probability 1 only finitely many Aₙ occur
- **Wanted (not in the library yet):** Chebyshev's inequality: P(|X − E[X]| ≥ t) ≤ Var(X)/t²
- **Wanted (not in the library yet):** Central limit theorem
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Law of large numbers](https://en.wikipedia.org/wiki/Law_of_large_numbers): statement of the strong law, pairwise independence suffices (Etemadi 1981), the Cauchy counterexample, history
- [ProofWiki: Strong Law of Large Numbers](https://proofwiki.org/wiki/Strong_Law_of_Large_Numbers): statement (with finite variance) and a proof along the subsequence $\lfloor (1 + \varepsilon)^k \rfloor$
- [Mathlib documentation: Probability.StrongLaw](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Probability/StrongLaw.html): Mathlib's statement and the outline of Etemadi's proof that it follows
