# Banach fixed-point theorem: proof by iteration

[← Back to the theorem](../../)

## Idea

Start anywhere and apply $T$ again and again. The first step moves by some distance $c$; since $T$ shrinks distances by the factor $K$, the next step moves by at most $Kc$, then $K^2 c$, and so on. The total distance still to travel after step $n$ is at most $K^n c + K^{n+1} c + \cdots = \frac{K^n c}{1 - K}$, which tends to $0$. So the iterates form a Cauchy sequence, which converges because the space is complete, and the limit must be fixed by $T$.

![The cobweb diagram for cos x on [0, 1]: each step moves less than the one before.](../../figures/cobweb.svg)

## Proof

Let $X$ be a non-empty complete metric space and $d(T(x), T(y)) \le K \, d(x, y)$ with $0 \le K < 1$. For a starting point $x_0$, write $x_n = T^n(x_0)$, so $x_{n+1} = T(x_n)$, and let $c = d(x_0, x_1)$.

1. **Steps shrink geometrically.** $d(x_n, x_{n+1}) \le c K^n$, by induction on $n$: it holds for $n = 0$, and $d(x_{n+1}, x_{n+2}) = d(T(x_n), T(x_{n+1})) \le K \, d(x_n, x_{n+1}) \le K \cdot c K^n$.
2. **A Cauchy sequence.** For $m > n$, the triangle inequality and Step 1 give
   $$d(x_n, x_m) \le d(x_n, x_{n+1}) + \cdots + d(x_{m-1}, x_m) \le c K^n (1 + K + K^2 + \cdots) = \frac{c K^n}{1 - K}.$$
   Since $K^n \to 0$, the terms eventually stay as close together as we like.
3. **A limit.** $X$ is complete, so $x_n \to p$ for some $p \in X$.
4. **The limit is fixed.** A contraction is continuous: $d(T(x), T(p)) \le K \, d(x, p)$. So $x_{n+1} = T(x_n) \to T(p)$. But $x_{n+1} \to p$ as well, and a sequence has only one limit, so $T(p) = p$.
5. **Only one fixed point.** If $T(p) = p$ and $T(q) = q$, then $d(q, p) = d(T(q), T(p)) \le K \, d(q, p)$, so $(1 - K) \, d(q, p) \le 0$. As $1 - K > 0$, $d(q, p) = 0$, and $q = p$.
6. **Every start leads to $p$.** $X$ is non-empty, so Steps 1–4 from some $x_0$ give a fixed point $p$. From any other start $y_0$ they give a limit that is also a fixed point; by Step 5 it is $p$. ∎

For $T(x) = \cos x$ on $[0, 1]$ with $x_0 = 1$: $c = 1 - \cos 1 \approx 0.46$ and $K = \sin 1 \approx 0.84$, so Step 2 says $|x_n - p| \le \frac{0.46 \cdot 0.84^n}{0.16}$, below $0.001$ from $n = 47$ on. (The actual convergence is faster, because $|\sin p| \approx 0.67$ near the fixed point.)

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `dist_iterate_succ_le`: `dist (T^[n] x₀) (T^[n + 1] x₀) ≤ dist x₀ (T x₀) * K ^ n`, by induction on `n` | `Function.iterate_succ_apply'`, `gcongr` |
| 2 | `hcauchy` in `exists_fixed_tendsto`: the geometric bound gives a Cauchy sequence (Mathlib's lemma does the sum of Step 2) | `cauchySeq_of_le_geometric` |
| 3 | `cauchySeq_tendsto_of_complete` gives the limit `p` | `cauchySeq_tendsto_of_complete` |
| 4 | `hTc`: `T` is Lipschitz, hence continuous; `h1`: `T (Tⁿ x₀) → T p`; `h2`: the same sequence is `Tⁿ⁺¹ x₀ → p`; limits are unique | `LipschitzWith.of_dist_le_mul`, `tendsto_add_atTop_nat`, `tendsto_nhds_unique` |
| 5 | `huniq` in `iteration`: from `dist q p ≤ K * dist q p`, `nlinarith` gives `dist q p ≤ 0` | `dist_le_zero` |
| 6 | pick `x₀` from `Nonempty X`, get `p`; for any `y₀`, `exists_fixed_tendsto` gives a fixed limit `p'`, and `huniq` shows `p' = p` | |

Mathlib's own version is `ContractingWith.exists_fixedPoint` with `ContractingWith.fixedPoint_unique`; it is not used here.

[View the Lean proof](Proof.lean)
