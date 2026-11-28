# Sum of a geometric series: telescoping proof

[← Back to the theorem](../../)

## Idea

Multiply the sum by $r - 1$. Each term $r^i$ becomes $r^{i+1} - r^i$, the difference of two neighbouring powers. When these differences are added, every power in the middle appears once with a plus sign and once with a minus sign, so it cancels. Only the last power $r^n$ and the first power $r^0 = 1$ survive. A sum that collapses like this is called **telescoping**, after a folding telescope.

## Proof

Let $r \neq 1$ be a real number, $n$ a natural number, and $S = 1 + r + r^2 + \cdots + r^{n-1}$.

1. **One term.** For each $i$, multiplying $r^i$ by $r - 1$ gives
   $$(r - 1)\, r^i = r^{i+1} - r^i.$$
2. **The whole sum telescopes.** Multiply every term of $S$ by $r - 1$ and use Step 1:
   $$(r - 1)\,S = (r^1 - r^0) + (r^2 - r^1) + (r^3 - r^2) + \cdots + (r^n - r^{n-1}).$$
   Each of $r^1, r^2, \ldots, r^{n-1}$ appears once with $+$ and once with $-$, so they all cancel, and
   $$(r - 1)\,S = r^n - r^0 = r^n - 1.$$
   (For $n = 0$ both sides are $0$.)
3. **Divide.** Since $r \neq 1$, the number $r - 1$ is not zero, so we may divide by it:
   $$S = \frac{r^n - 1}{r - 1}. \quad \blacksquare$$

Example, $r = 3$ and $n = 4$: $(3 - 1)(1 + 3 + 9 + 27) = (3 - 1) + (9 - 3) + (27 - 9) + (81 - 27) = 81 - 1 = 80$, so the sum is $\frac{80}{2} = 40$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `term : ∀ i, (r - 1) * r ^ i = r ^ (i + 1) - r ^ i` | `pow_succ`, `ring` |
| 2 | `times`: push `r - 1` inside the sum, rewrite each term with Step 1, then cancel | `Finset.mul_sum`, `Finset.sum_range_sub` (a sum of differences $f(i+1) - f(i)$ for $i < n$ equals $f(n) - f(0)$) |
| 3 | `hr1 : r - 1 ≠ 0`, then turn the equation with a division into one with a multiplication, and use Step 2 | `sub_ne_zero`, `eq_div_iff` |

Mathlib's own version is `geom_sum_eq`.

[View the Lean proof](Proof.lean)
