# Sum of the first n odd numbers: induction proof

[← Back to the theorem](../../)

## Idea

Suppose the first $k$ odd numbers add up to $k^2$. The next odd number is $2k + 1$, and $k^2 + 2k + 1 = (k + 1)^2$. So the formula keeps working when we add one more term. This is a proof by **induction**.

## Proof

**Induction** proves a statement for every natural number $n$ by proving it for $n = 0$ (the base case), and then showing that if it holds for some $k$, it also holds for $k + 1$ (the step).

Write $S(n) = 1 + 3 + \cdots + (2n - 1)$ for the sum of the first $n$ odd numbers. With $i$ counting from 0, the odd numbers are $2i + 1$ for $i = 0, 1, \ldots, n - 1$.

1. **Base case, $n = 0$.** The sum of no numbers is $0$, and $0^2 = 0$. ✓
2. **Split off the last term.** Assume $S(k) = k^2$. The first $k + 1$ odd numbers are the first $k$ ones plus the next one, $2k + 1$:
   $$S(k + 1) = S(k) + (2k + 1) = k^2 + 2k + 1.$$
3. **Recognize the square.** $k^2 + 2k + 1 = (k + 1)^2$, by multiplying out $(k + 1)(k + 1)$. So $S(k + 1) = (k + 1)^2$. ✓

By induction, $S(n) = n^2$ for every $n$. ∎

Step 3 is the picture: the $k \times k$ square plus an L-shaped layer of $2k + 1$ squares is the $(k + 1) \times (k + 1)$ square.

![A 5 × 5 square split into L-shaped layers of 1, 3, 5, 7 and 9 small squares.](../../figures/l_shapes.svg)

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Induction | `induction n with`: base case `zero`, step `succ k ih` (where `ih` is $S(k) = k^2$) | `induction` |
| 1 | `zero` case: the sum over the empty range is 0, and `0 ^ 2 = 0`; closed by `simp` | `simp` |
| 2 | `rw [Finset.sum_range_succ, ih]`: split off the term `2 * k + 1`, then replace the rest by `k ^ 2` | `Finset.sum_range_succ` |
| 3 | `ring` checks `k ^ 2 + (2 * k + 1) = (k + 1) ^ 2` | `ring` |

Step 3 is the square of a sum, $(k + 1)^2 = k^2 + 2k + 1$, for natural numbers. The library's [square of a sum](../../../../../algebra/elementary_algebra/square_of_sum/) is stated for real numbers, so the Lean proof checks this small identity directly with `ring` instead of importing it.

[View the Lean proof](Proof.lean)
