# Bolzano–Weierstrass theorem: peak point proof

[← Back to the theorem](../../)

## Idea

Call an index $n$ a **peak** if no later term is bigger than $u_n$. If there are infinitely many peaks, the peaks themselves form a subsequence that never goes up. If there are only finitely many, then after the last one every term is followed, somewhere later, by a bigger term, and jumping from term to bigger term gives a subsequence that keeps going up. Either way we get a monotone subsequence, and a bounded monotone sequence converges because the real numbers have no gaps.

![The peaks of the sequence (−1)ⁿ(1 + 1/(n + 1)) form a subsequence that never goes up and tends to 1.](../../figures/peaks.svg)

## Proof

Let $u_0, u_1, u_2, \ldots$ be a sequence with $|u_n| \le M$ for all $n$.

1. **Peaks.** Say $n$ is a **peak** if $u_m \le u_n$ for every $m > n$. Either there are infinitely many peaks or only finitely many.
2. **Infinitely many peaks.** List them in increasing order: $p_0 < p_1 < p_2 < \cdots$. Each $p_i$ is a peak and $p_j$ comes later, so $u_{p_j} \le u_{p_i}$ whenever $i < j$. The subsequence $u_{p_0}, u_{p_1}, \ldots$ never goes up.
3. **Finitely many peaks.** Then there is an $N$ after which no index is a peak: every $n \ge N$ has some $m > n$ with $u_m > u_n$. Start at $q_0 = N$. Since $q_0$ is not a peak, there is $q_1 > q_0$ with $u_{q_1} > u_{q_0}$. Since $q_1 \ge N$ is not a peak either, there is $q_2 > q_1$ with $u_{q_2} > u_{q_1}$, and so on. The subsequence $u_{q_0} < u_{q_1} < u_{q_2} < \cdots$ keeps going up.
4. **Still bounded.** The subsequence from Step 2 or 3 consists of terms of $u$, so it also stays between $-M$ and $M$.
5. **Monotone convergence.** A sequence that never goes up and is bounded below tends to its **greatest lower bound** (the largest number $\le$ all its terms); one that never goes down and is bounded above tends to its **least upper bound**. These bounds exist by the completeness of the real numbers.

   *Why, for the increasing case.* Let $s$ be the least upper bound and $\varepsilon > 0$. Since $s - \varepsilon$ is not an upper bound, some term $u_{q_k}$ is bigger than $s - \varepsilon$. All later terms are at least as big, and none is bigger than $s$, so from then on every term lies within $\varepsilon$ of $s$. The decreasing case is the same, upside down.

   So the subsequence converges. ∎

In the example of the figure, the peaks are the even indices $0, 2, 4, \ldots$ (a negative term with odd index is never bigger, and the later even terms $1 + \frac{1}{n+1}$ get smaller). Step 2 applies, and the subsequence $2, \frac{4}{3}, \frac{6}{5}, \ldots$ tends to its greatest lower bound, $1$.

## How the Lean proof follows it

Steps 1–3 are the lemma `exists_monotone_subseq`; Steps 4–5 are the main theorem `peak_points`.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `by_cases hpeaks : ∃ᶠ n in atTop, ∀ m, n < m → u m ≤ u n`, "there are infinitely many peaks" (`∃ᶠ n in atTop` reads "for infinitely many `n`") | `Filter.Frequently` |
| 2 | `extraction_of_frequently_atTop` lists the peaks as a strictly increasing `φ`; the subsequence is `Antitone` (never goes up) | `Filter.extraction_of_frequently_atTop` |
| 3 | `hN`: from `N` on, no index is a peak; `choose next` picks for each `n` a later index with a bigger term; `φ k = next^[k] N` (apply `next` `k` times to `N`); `hup`: the subsequence is strictly increasing | `Filter.not_frequently`, `Filter.eventually_atTop`, `Function.iterate_succ_apply'`, `strictMono_nat_of_lt_succ` |
| 4 | `hbdd_above`, `hbdd_below` from `\|u n\| ≤ M` | `abs_le` |
| 5 | an antitone bounded sequence tends to its infimum, a monotone bounded one to its supremum | `tendsto_atTop_ciInf`, `tendsto_atTop_ciSup` |

The monotone convergence step (5) is taken from Mathlib, where it is proved as in the "Why" paragraph. Mathlib's own version of the whole theorem is `tendsto_subseq_of_bounded`, proved with compactness.

[View the Lean proof](Proof.lean)
