# The harmonic series diverges: Oresme's grouping proof

[← Back to the theorem](../../)

## Idea

Group the terms in blocks: $\frac{1}{2}$, then $\frac{1}{3} + \frac{1}{4}$, then $\frac{1}{5} + \cdots + \frac{1}{8}$, then $\frac{1}{9} + \cdots + \frac{1}{16}$, and so on. Each block has twice as many terms as the one before, and each term is at least the block's last term. So each block adds up to at least $\frac{1}{2}$, and infinitely many halves make an infinite sum.

![Each block of terms, replaced by its smallest term, still adds up to 1/2.](../../figures/grouping.svg)

## Proof

Write $H_n = 1 + \frac{1}{2} + \cdots + \frac{1}{n}$, with $H_0 = 0$.

1. **The partial sums increase.** $H_{n+1} = H_n + \frac{1}{n+1} > H_n$. More generally, $H_m \le H_n$ whenever $m \le n$, since the extra terms are positive.
2. **One block is at least $\frac{1}{2}$.** The terms after $H_{2^k}$ up to $H_{2^{k+1}}$ are
   $$\frac{1}{2^k + 1} + \frac{1}{2^k + 2} + \cdots + \frac{1}{2^k + 2^k}.$$
   There are $2^k$ of them, and each has denominator at most $2^k + 2^k = 2^{k+1}$, so each is at least $\frac{1}{2^{k+1}}$. Together they are at least $2^k \cdot \frac{1}{2^{k+1}} = \frac{1}{2}$.
3. **$H_{2^k} \ge 1 + \frac{k}{2}$, by induction on $k$.** For $k = 0$: $H_1 = 1$. If $H_{2^k} \ge 1 + \frac{k}{2}$, then by Step 2, $H_{2^{k+1}} = H_{2^k} + (\text{block}) \ge 1 + \frac{k}{2} + \frac{1}{2} = 1 + \frac{k+1}{2}$.
4. **Beyond every bound.** Given any number $B$, choose a whole number $k > 2B$. Then $H_{2^k} \ge 1 + \frac{k}{2} > B$, and by Step 1, $H_n \ge H_{2^k} > B$ for every $n \ge 2^k$. ∎

Example: to get past $B = 3$, take $k = 7$: $H_{128} \ge 1 + 3.5 = 4.5 > 3$. (In fact $H_{128} \approx 5.43$.)

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| — | `H n` is the partial sum `∑ i ∈ Finset.range n, 1 / (i + 1)` | — |
| 1 | `hmono : Monotone H`: a bigger range adds non-negative terms | `Finset.sum_le_sum_of_subset_of_nonneg`, `Finset.range_mono` |
| 2 | `block_ge k`: the block `∑ i < 2ᵏ, 1 / (2ᵏ + i + 1)` is at least `1/2`, since each term is at least `1 / 2ᵏ⁺¹` and there are `2ᵏ` of them | `Finset.sum_le_sum`, `Finset.sum_const`, `one_div_le_one_div_of_le` |
| 3 | `H_two_pow k`: induction; `hsplit` splits `range (2ᵏ + 2ᵏ)` into the first `2ᵏ` terms and the block | `Finset.sum_range_add` |
| 4 | `tendsto_atTop_atTop_of_monotone hmono`: for each `B`, choose `k > 2B` (`exists_nat_gt`) and `n = 2ᵏ` | `Filter.tendsto_atTop_atTop_of_monotone`, `exists_nat_gt` |

Mathlib's own version is `Real.tendsto_sum_range_one_div_nat_succ_atTop`.

[View the Lean proof](Proof.lean)
