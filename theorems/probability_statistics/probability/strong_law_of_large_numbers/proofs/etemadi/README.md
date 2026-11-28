# Strong law of large numbers: Etemadi's proof with truncation and geometric subsequences

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The human proof below is Etemadi's. The Lean proof does not carry it out step by step: it applies Mathlib's `ProbabilityTheory.strong_law_ae_real`, which is proved by exactly this argument, and only translates the independence hypothesis into Mathlib's form (`Pairwise (IndepFun on X)`).

## Idea

If the $X_n$ had finite variance, Chebyshev's inequality would bound the probability that an average is far from $\mu$, and summing these bounds along a sparse subsequence of $n$'s would give almost sure convergence there by the Borel–Cantelli lemma. Etemadi's trick removes the need for finite variance: **truncate** $X_n$ at level $n$, which changes only finitely many terms (almost surely) but makes the variances small enough. For nonnegative variables the partial sums increase with $n$, so convergence along a **geometric subsequence** $n \approx c^k$ controls all $n$.

![Running averages of simulated die rolls approaching the mean.](../../figures/running_averages.svg)

## Proof

Write $S_n = X_1 + \cdots + X_n$ and $\mu = \mathbb{E}[X_1]$. We use two tools:

- **Chebyshev's inequality:** $\mathbb{P}(|Z - \mathbb{E}[Z]| \ge t) \le \frac{\operatorname{Var}(Z)}{t^2}$.
- **Borel–Cantelli lemma:** if $\sum_n \mathbb{P}(A_n) < \infty$, then with probability $1$ only finitely many of the events $A_n$ happen.

1. **Reduce to $X_n \ge 0$.** Write $X_n = X_n^+ - X_n^-$ with $X_n^+ = \max(X_n, 0)$ and $X_n^- = \max(-X_n, 0)$. The $X_n^+$ are again identically distributed, pairwise independent and integrable (functions of independent variables are independent), and so are the $X_n^-$. If the law holds for both, subtracting the averages gives it for $X_n$. From now on $X_n \ge 0$.
2. **Truncate.** Let $Y_n = X_n$ if $X_n < n$, and $Y_n = 0$ otherwise. Then
   $$\sum_{n \ge 1} \mathbb{P}(Y_n \ne X_n) = \sum_{n \ge 1} \mathbb{P}(X_1 \ge n) \le \mathbb{E}[X_1] < \infty,$$
   since $X_n$ has the same distribution as $X_1$, and $\sum_{n \ge 1} \mathbb{1}[x \ge n] \le x$ for $x \ge 0$. By Borel–Cantelli, with probability $1$, $Y_n = X_n$ for all but finitely many $n$; finitely many differences do not change the limit of the averages. Also $\mathbb{E}[Y_n] \to \mu$ (monotone convergence), so the averages of $\mathbb{E}[Y_1], \ldots, \mathbb{E}[Y_n]$ tend to $\mu$ too. It remains to show that $\frac{1}{n} \sum_{i \le n} (Y_i - \mathbb{E}[Y_i]) \to 0$ almost surely, at least along a subsequence (Step 3) and then for all $n$ (Step 4).
3. **Along a geometric subsequence.** Fix $c > 1$ and let $k_m = \lfloor c^m \rfloor$. The $Y_i$ are pairwise independent, so the variance of their sum is the sum of their variances: $\operatorname{Var}\left(\sum_{i \le k} Y_i\right) = \sum_{i \le k} \operatorname{Var}(Y_i)$. For $\varepsilon > 0$, Chebyshev's inequality gives
   $$\sum_m \mathbb{P}\left( \Bigl| \sum_{i \le k_m} (Y_i - \mathbb{E}[Y_i]) \Bigr| \ge \varepsilon k_m \right) \le \frac{1}{\varepsilon^2} \sum_m \frac{1}{k_m^2} \sum_{i \le k_m} \operatorname{Var}(Y_i) \le \frac{C}{\varepsilon^2} \sum_{i \ge 1} \frac{\mathbb{E}[Y_i^2]}{i^2},$$
   because $\sum_{m : k_m \ge i} \frac{1}{k_m^2} \le \frac{C}{i^2}$ for a constant $C$ depending on $c$ (a geometric series). Finally $\sum_i \frac{\mathbb{E}[Y_i^2]}{i^2} = \mathbb{E}\left[ \sum_{i > X_1} \frac{X_1^2}{i^2} \right] \le 2\,\mathbb{E}[X_1] + 2 < \infty$, because $\sum_{i > x} \frac{1}{i^2} \le \frac{2}{x}$ for $x \ge 1$ and $\sum_{i \ge 1} \frac{1}{i^2} \le 2$. By Borel–Cantelli (for each $\varepsilon = \frac{1}{j}$), $\frac{S'_{k_m}}{k_m} \to \mu$ almost surely, where $S'_n = Y_1 + \cdots + Y_n$; by Step 2 also $\frac{S_{k_m}}{k_m} \to \mu$.
4. **Fill the gaps.** For $k_m \le n \le k_{m+1}$, the partial sums increase ($X_i \ge 0$), so
   $$\frac{k_m}{k_{m+1}} \cdot \frac{S_{k_m}}{k_m} \le \frac{S_n}{n} \le \frac{S_{k_{m+1}}}{k_{m+1}} \cdot \frac{k_{m+1}}{k_m}.$$
   As $\frac{k_{m+1}}{k_m} \to c$, almost surely $\frac{\mu}{c} \le \liminf \frac{S_n}{n} \le \limsup \frac{S_n}{n} \le c \mu$.
5. **Conclusion.** Apply Step 4 for $c = 1 + \frac{1}{j}$, $j = 1, 2, \ldots$: countably many events of probability $1$ all happen with probability $1$, and then $\liminf$ and $\limsup$ of $\frac{S_n}{n}$ both equal $\mu$. ∎

Only pairwise independence is used, in Step 3, to add up variances. The proof never needs the variance of $X_1$ itself to be finite.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| all | `strong_law_ae_real X hint (fun i j hij => hindep i j hij) hident`: Mathlib's strong law for real random variables; the independence hypothesis `∀ i j, i ≠ j → IndepFun …` is Mathlib's `Pairwise ((· ⟂ᵢ[μ] ·) on X)` written out | `ProbabilityTheory.strong_law_ae_real` |

Inside Mathlib (file `Mathlib/Probability/StrongLaw.lean`), the steps appear as follows: Step 1 is the reduction to `X⁺` and `X⁻` at the end of `strong_law_ae_real`; Step 2 is `ProbabilityTheory.truncation` with `tsum_prob_mem_Ioi_lt_top` and the Borel–Cantelli lemma `ae_eventually_notMem` (in `strong_law_aux5`); Step 3 is `strong_law_aux1` with the variance bound `sum_variance_truncation_le`; Steps 4 and 5 are `strong_law_aux7`, through `tendsto_div_of_monotone_of_tendsto_div_floor_pow`.

[View the Lean proof](Proof.lean)
