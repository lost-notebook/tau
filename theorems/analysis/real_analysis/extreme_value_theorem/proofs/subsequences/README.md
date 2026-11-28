# Extreme value theorem: proof with convergent subsequences

[← Back to the theorem](../../)

## Idea

Let $s$ be the least upper bound of the values of $f$ on $[a, b]$. Pick points where $f$ comes within $1, \frac{1}{2}, \frac{1}{3}, \ldots$ of $s$. They need not converge, but by the [Bolzano–Weierstrass theorem](../../../bolzano_weierstrass/) some subsequence does, to a point $c$ of $[a, b]$. Continuity says the values along the subsequence tend to $f(c)$, and they also tend to $s$, so $f(c) = s$. Before that, the same trick shows that $f$ is bounded, so that $s$ exists.

![The largest value f(c) and the smallest value f(d) of a continuous function on [a, b].](../../figures/max_min.svg)

## Proof

Let $a \le b$ and $f$ be continuous on $[a, b]$.

**A tool (Steps A–C).** Let $x_0, x_1, x_2, \ldots$ be any points of $[a, b]$.

- A. They are bounded: $|x_n| \le |a| + |b|$. So by the Bolzano–Weierstrass theorem a subsequence $x_{\varphi(0)}, x_{\varphi(1)}, \ldots$ converges, to some $p$.
- B. $p$ lies in $[a, b]$: every $x_{\varphi(k)}$ satisfies $a \le x_{\varphi(k)} \le b$, and limits keep non-strict inequalities.
- C. Since $f$ is continuous at $p$, the values $f(x_{\varphi(k)})$ tend to $f(p)$.

**Boundedness.**

1. **Suppose $f$ is not bounded above.** Then for each $n$ there is a point $x_n$ in $[a, b]$ with $f(x_n) > n$.
2. **Use the tool.** A subsequence $x_{\varphi(k)}$ tends to some $p$ in $[a, b]$, and $f(x_{\varphi(k)}) \to f(p)$.
3. **Contradiction.** Since $\varphi(k) \ge k$, we have $f(x_{\varphi(k)}) > \varphi(k) \ge k$. So for large $k$ the values exceed $f(p) + 1$, but they should be close to $f(p)$. So $f$ is bounded above.

**The maximum.**

4. **The least upper bound.** The values $f(x)$ for $x \in [a, b]$ form a nonempty set, bounded above by Step 3. By the completeness of the real numbers it has a least upper bound $s$, so $f(x) \le s$ for all $x$ in $[a, b]$.
5. **Points closer and closer to $s$.** For each $n$, the number $s - \frac{1}{n+1}$ is smaller than $s$, so it is not an upper bound: there is $x_n$ in $[a, b]$ with $s - \frac{1}{n+1} < f(x_n) \le s$.
6. **Use the tool.** A subsequence $x_{\varphi(k)}$ tends to some $c$ in $[a, b]$, and $f(x_{\varphi(k)}) \to f(c)$.
7. **Squeeze.** Also $s - \frac{1}{\varphi(k)+1} < f(x_{\varphi(k)}) \le s$, and $\frac{1}{\varphi(k)+1} \to 0$, so $f(x_{\varphi(k)}) \to s$.
8. **Conclusion for the maximum.** A sequence has only one limit, so $f(c) = s$. Then $f(x) \le s = f(c)$ for every $x$ in $[a, b]$.

**The minimum.**

9. **Turn $f$ upside down.** The function $-f$ is also continuous on $[a, b]$. By Steps 1–8 it has a largest value, at some $d$: $-f(x) \le -f(d)$ for all $x$. That is, $f(d) \le f(x)$ for all $x$ in $[a, b]$. ∎

## How the Lean proof follows it

The proof is split into three lemmas: `exists_subseq_tendsto` (Steps A–C), `bddAbove_image` (Steps 1–3) and `exists_max` (Steps 4–8). The main theorem `subsequences` adds Step 9.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| A | `hbound`: `\|x n\| ≤ \|a\| + \|b\|`; then the library's Bolzano–Weierstrass theorem, `Tau.bolzano_weierstrass.peak_points` | `abs_le`, [Bolzano–Weierstrass](../../../bolzano_weierstrass/) |
| B | `hpI : p ∈ Set.Icc a b`, because `[a, b]` is closed | `isClosed_Icc`, `IsClosed.mem_of_tendsto` |
| C | `hwithin`, then continuity of `f` at `p` within `[a, b]` | `tendsto_nhdsWithin_iff`, `ContinuousWithinAt.tendsto` |
| 1 | `by_contra hnot`; `hbig` gives each `n` a point with `n < f y`; `choose x hx hfx` | `BddAbove`, `choose` |
| 2 | `exists_subseq_tendsto` gives `φ`, `p` and `hlim` | |
| 3 | `h1`: eventually `f (x (φ k)) < f p + 1`; `h2`: eventually `f p + 1 ≤ k`; `hk3 : k ≤ φ k`; `linarith` | `Tendsto.eventually_lt_const`, `tendsto_natCast_atTop_atTop`, `StrictMono.id_le` |
| 4 | `s := sSup (f '' Set.Icc a b)`, with `hbdd` from Step 3 | `sSup` |
| 5 | `hclose`, then `choose x hx hfx`; `hle : f (x n) ≤ s` | `exists_lt_of_lt_csSup`, `le_csSup` |
| 6 | `exists_subseq_tendsto` gives `φ`, `c`, `hc` and `hlim` | |
| 7 | `hlow`: `s - 1 / (φ k + 1) → s`; `hlim_s` by squeezing | `tendsto_one_div_add_atTop_nhds_zero_nat`, `StrictMono.tendsto_atTop`, `tendsto_of_tendsto_of_tendsto_of_le_of_le` |
| 8 | `hfc : f c = s`; then every `f y ≤ s` | `tendsto_nhds_unique`, `le_csSup` |
| 9 | `exists_max` for `fun x => -f x`; `linarith` | `ContinuousOn.neg` |

Mathlib's own version of the theorem is `IsCompact.exists_isMaxOn` (with `isCompact_Icc`), proved with compactness. It is not used here.

[View the Lean proof](Proof.lean)
