# Sum of the first n natural numbers: Gauss's pairing proof

[← Back to the theorem](../../)

## Idea

Write the sum $S = 0 + 1 + \cdots + n$ twice, once forwards and once backwards, one above the other. In each column, the top number goes up by 1 while the bottom goes down by 1, so every column adds up to the same total, $n$. There are $n + 1$ columns, so $2S = n(n + 1)$.

## Proof

Let $n$ be a natural number and $S = 0 + 1 + 2 + \cdots + n$.

1. **Backwards is the same sum.** Writing the terms in the opposite order doesn't change the total:
   $$S = n + (n - 1) + \cdots + 1 + 0.$$
2. **Add the two versions.** $2S = S + S$, forwards plus backwards:
   $$\begin{array}{rccccccc} S = & 0 & + & 1 & + & \cdots & + & n \\ S = & n & + & (n-1) & + & \cdots & + & 0 \end{array}$$
3. **Add column by column.** The term $i$ forwards sits above the term $n - i$ backwards. So
   $$2S = \big(0 + n\big) + \big(1 + (n - 1)\big) + \cdots + \big(n + 0\big).$$
4. **Every column adds up to $n$.** $i + (n - i) = n$.
5. **Count the columns.** $i$ runs from $0$ to $n$, so there are $n + 1$ columns, each equal to $n$:
   $$2S = n(n + 1).$$

Dividing by 2 gives $S = \frac{n(n+1)}{2}$. ∎

Example, $n = 4$: $(0 + 4) + (1 + 3) + (2 + 2) + (3 + 1) + (4 + 0) = 5 \cdot 4 = 20$, so $S = 10$.

![Five rows of four squares, each row split into i blue squares and 4 − i orange squares.](../../figures/pairing.svg)

The more familiar version pairs $1 + n$, $2 + (n - 1)$, … without the 0: then there are $n$ pairs, each adding up to $n + 1$. It gives the same answer. Here the sum starts at 0 because the Lean statement does (see the [theorem page](../../)).

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `backwards`: summing `n - i` over `i = 0, …, n` gives the same as summing `i` | `Finset.sum_range_reflect` |
| 2 | `2 * S = S + (backwards sum)` | `two_mul`, then `backwards` |
| 3 | The two sums become one sum of `i + (n - i)` | `Finset.sum_add_distrib` |
| 4 | Each term `i + (n - i)` equals `n`, because `i ≤ n` | `Finset.sum_congr`, `Nat.add_sub_cancel'`, `Finset.mem_range` |
| 5 | A sum of `n + 1` copies of `n` is `n * (n + 1)` | `Finset.sum_const`, `Finset.card_range` |

Step 4 is where the natural-number subtraction `n - i` is checked: Lean's `n - i` would be cut off at 0 if `i` were bigger than `n`, but every `i` in the sum is at most `n`, so it is the ordinary difference.

Mathlib's own version is `Finset.sum_range_id_mul_two`.

[View the Lean proof](Proof.lean)
