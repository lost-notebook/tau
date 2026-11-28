# Cauchy–Schwarz inequality: Lagrange's identity proof

[← Back to the theorem](../../)

## Idea

Instead of comparing the two sides directly, compute their difference. **Lagrange's identity** says that the difference is a sum of squares:

$$
(a_1^2 + \cdots + a_n^2)(b_1^2 + \cdots + b_n^2) - (a_1 b_1 + \cdots + a_n b_n)^2 = \frac12 \sum_{i=1}^{n} \sum_{j=1}^{n} (a_i b_j - a_j b_i)^2.
$$

A square is never negative, so a sum of squares is never negative, and the inequality follows.

For $n = 2$ the identity reads $(a_1^2 + a_2^2)(b_1^2 + b_2^2) - (a_1 b_1 + a_2 b_2)^2 = (a_1 b_2 - a_2 b_1)^2$. (In the double sum, the pairs $(1, 2)$ and $(2, 1)$ both give this square, and the pairs $(1, 1)$ and $(2, 2)$ give 0; the $\frac12$ cancels the doubling.)

## Proof

Write $A = \sum_i a_i^2$, $B = \sum_i b_i^2$ and $S = \sum_i a_i b_i$. We must show $S^2 \leq A B$. All sums run over $1, \ldots, n$, and $\sum_i \sum_j$ means: add over all $n^2$ pairs $(i, j)$.

1. **Multiply out one square.** For each pair $(i, j)$:
   $$(a_i b_j - a_j b_i)^2 = a_i^2 b_j^2 + a_j^2 b_i^2 - 2\,(a_i b_i)(a_j b_j).$$
2. **Add over all pairs.** Each of the three kinds of terms gives a familiar product:
   - $\sum_i \sum_j a_i^2 b_j^2 = \left(\sum_i a_i^2\right)\left(\sum_j b_j^2\right) = A B$, because multiplying out a product of two sums gives every product of one term from each;
   - $\sum_i \sum_j a_j^2 b_i^2 = A B$ as well: it is the same sum with the names $i$ and $j$ swapped;
   - $\sum_i \sum_j (a_i b_i)(a_j b_j) = \left(\sum_i a_i b_i\right)\left(\sum_j a_j b_j\right) = S^2$.
3. **Lagrange's identity.** Putting Steps 1 and 2 together:
   $$\sum_i \sum_j (a_i b_j - a_j b_i)^2 = A B + A B - 2 S^2 = 2\,(A B - S^2).$$
4. **Squares are not negative.** Every term $(a_i b_j - a_j b_i)^2$ is at least 0, so the left side of Step 3 is at least 0.
5. **Conclude.** So $2\,(A B - S^2) \geq 0$, that is, $S^2 \leq A B$. ∎

Example, $a = (1, 2, 3)$ and $b = (4, 5, 6)$: the pairs give $a_1 b_2 - a_2 b_1 = 5 - 8 = -3$, $a_1 b_3 - a_3 b_1 = 6 - 12 = -6$, $a_2 b_3 - a_3 b_2 = 12 - 15 = -3$. The squares add up to $9 + 36 + 9 = 54$, and indeed $AB - S^2 = 1078 - 1024 = 54$. (The double sum counts each of these pairs twice and is $108 = 2 \cdot 54$.)

The proof also shows when equality holds: exactly when every $a_i b_j - a_j b_i$ is 0, which means the two lists are proportional.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Setup | `set A`, `set B`, `set S` name the three sums | — |
| 1 | `expand`: multiply out `(a i * b j - a j * b i) ^ 2` | `ring` |
| 2 | `first`, `second`, `third`: the three double sums are `A * B`, `A * B` and `S ^ 2` | `Finset.sum_mul_sum`, `Finset.sum_comm` |
| 3 | `lagrange`: split the double sum into the three kinds of terms (`twice` pulls out the factor 2), then use Step 2 | `Finset.sum_sub_distrib`, `Finset.sum_add_distrib`, `Finset.mul_sum` |
| 4 | `nonneg`: a sum of squares is at least 0 | `Finset.sum_nonneg`, `sq_nonneg` |
| 5 | `linarith` combines `lagrange` and `nonneg` | `linarith` |

The Lean proof sums over all ordered pairs $(i, j)$, which gives $2\,(AB - S^2)$; Wikipedia's form of Lagrange's identity sums over pairs with $i < j$ only, which gives $AB - S^2$. The two are the same, since the pairs $(i, j)$ and $(j, i)$ give the same square and the pairs $(i, i)$ give 0.

Mathlib's own versions are `Finset.sum_mul_sq_le_sq_mul_sq` (this form) and `norm_inner_le_norm` (for inner product spaces).

[View the Lean proof](Proof.lean)
