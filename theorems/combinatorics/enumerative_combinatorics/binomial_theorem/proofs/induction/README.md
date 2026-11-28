# The binomial theorem: proof by induction

[← Back to the theorem](../../)

## Idea

If we already know the expansion of $(x + y)^n$, then $(x + y)^{n+1} = x\,(x + y)^n + y\,(x + y)^n$. Multiplying by $x$ raises every power of $x$ by one; multiplying by $y$ raises every power of $y$. When the two results are added, the term $x^{k+1} y^{n-k}$ receives the coefficient $\binom{n}{k}$ from the first and $\binom{n}{k+1}$ from the second, and [Pascal's rule](../../../pascal_rule/) says these add up to $\binom{n+1}{k+1}$, exactly the coefficient the formula wants.

## Proof

We prove the formula for every $n$ by **induction**: first for $n = 0$, then we show that if it holds for some $n$, it also holds for $n + 1$. Write $T_n$ for the right-hand side, $T_n = \sum_{k=0}^{n} \binom{n}{k} x^k y^{n-k}$.

1. **Base case, $n = 0$.** $(x + y)^0 = 1$, and $T_0$ has one term, $\binom{0}{0} x^0 y^0 = 1$. ✓

Now assume $(x + y)^n = T_n$. We show that $T_{n+1} = (x + y)^{n+1}$.

2. **Split off the first term.** The term $k = 0$ of $T_{n+1}$ is $\binom{n+1}{0} x^0 y^{n+1} = y^{n+1}$. Write the remaining terms with $k + 1$ in place of $k$, for $k = 0, \ldots, n$:
   $$T_{n+1} = \sum_{k=0}^{n} \binom{n+1}{k+1} x^{k+1} y^{n-k} + y^{n+1}.$$
3. **Pascal's rule.** Replace each $\binom{n+1}{k+1}$ by $\binom{n}{k} + \binom{n}{k+1}$ and split the sum in two:
   $$T_{n+1} = \underbrace{\sum_{k=0}^{n} \binom{n}{k} x^{k+1} y^{n-k}}_{\text{part }x} + \underbrace{\sum_{k=0}^{n} \binom{n}{k+1} x^{k+1} y^{n-k} + y^{n+1}}_{\text{part }y}.$$
4. **Part $x$ is $x\,(x + y)^n$.** Each term is $x$ times $\binom{n}{k} x^k y^{n-k}$, so part $x$ is $x \cdot T_n = x\,(x + y)^n$ by the induction hypothesis.
5. **Part $y$ is $y\,(x + y)^n$.** The last term of the sum, $k = n$, contains $\binom{n}{n+1} = 0$ (a set of $n$ elements has no subsets with $n + 1$ elements), so it drops out. In each remaining term, $k + 1 \leq n$, so $y^{n-k} = y \cdot y^{n-(k+1)}$. The term $y^{n+1}$ is $y \cdot \binom{n}{0} x^0 y^n$. So part $y$ is $y$ times
   $$\binom{n}{0} x^0 y^n + \sum_{k=0}^{n-1} \binom{n}{k+1} x^{k+1} y^{n-(k+1)} = T_n,$$
   that is, $y \cdot T_n = y\,(x + y)^n$.
6. **Add.** $T_{n+1} = x\,(x + y)^n + y\,(x + y)^n = (x + y)^{n+1}$. ✓

By induction, the formula holds for every $n$. ∎

Example, from $n = 2$ to $n = 3$: $x(y^2 + 2xy + x^2) = xy^2 + 2x^2y + x^3$ and $y(y^2 + 2xy + x^2) = y^3 + 2xy^2 + x^2y$. Adding, the coefficient of $xy^2$ is $1 + 2 = 3 = \binom{3}{1}$ and that of $x^2y$ is $2 + 1 = 3 = \binom{3}{2}$, giving $y^3 + 3xy^2 + 3x^2y + x^3$.

## How the Lean proof follows it

The proof first turns the library's [Pascal's rule](../../../pascal_rule/), which counts subsets, into a statement about `Nat.choose`: in the private lemma `pascal`, Mathlib's `Finset.card_powersetCard` (the number of $k$-subsets of an $m$-element set is `m.choose k`) and `Finset.card_range` (the set $\{0, \ldots, m - 1\}$ has $m$ elements) translate `Tau.pascal_rule.split_by_new_element n k` into `(n + 1).choose (k + 1) = n.choose k + n.choose (k + 1)`.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Induction | `induction n with`: cases `zero` and `succ n ih` | — |
| 1 | `zero` case, closed by `simp` | `simp` |
| 2 | `rw [Finset.sum_range_succ']` splits off the `k = 0` term and shifts the others | `Finset.sum_range_succ'` |
| 3 | `simp only [pascal, Nat.cast_add, add_mul, Finset.sum_add_distrib]` | [Pascal's rule](../../../pascal_rule/), via `pascal` |
| 4 | `part_x`: rewrite with `ih`, pull `x` into the sum, compare term by term | `Finset.mul_sum`, `Finset.sum_congr`, `Nat.add_sub_add_right` |
| 5 | `part_y`: the last term vanishes since `n.choose (n + 1) = 0`; the others match after `y ^ (n - k) = y * y ^ (n - (k + 1))`, which `omega` checks for `k < n` | `Finset.sum_range_succ`, `Nat.choose_succ_self`, `Nat.choose_zero_right` |
| 6 | `rw [part_x, add_assoc, part_y, pow_succ]`, then `ring` | `ring` |

Mathlib's own version is `add_pow`, which writes the terms as `x ^ m * y ^ (n - m) * n.choose m`.

[View the Lean proof](Proof.lean)
