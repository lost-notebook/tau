# e is irrational: Fourier's proof

[← Back to the theorem](../../)

## Idea

Suppose $e = \frac{p}{q}$. Split $e$ into the partial sum $S_q = \frac{1}{0!} + \cdots + \frac{1}{q!}$ and the rest. Multiplying by $q!$ turns both $e$ and $S_q$ into whole numbers, so $q!\,(e - S_q)$ is a whole number. But the rest of the series is so small that $q!\,(e - S_q)$ is strictly between 0 and 1. No whole number is.

![The partial sums approach e from below; the scaled gap q! · (e − S_q) would lie strictly between 0 and 1.](../../figures/partial_sums.svg)

## Proof

Suppose, for a contradiction, that $e = \frac{p}{q}$ with integers $p$ and $q \ge 1$. Let $S_q = \sum_{k=0}^{q} \frac{1}{k!}$, and let $x = q!\,(e - S_q)$.

1. **Setting up.** Write $e = \frac{p}{q}$ with $q \ge 1$ (every fraction can be written with a positive denominator).
2. **$x > 0$.** $e$ is $S_q$ plus the positive terms $\frac{1}{(q+1)!} + \frac{1}{(q+2)!} + \cdots$, so $e - S_q > 0$. (It is already larger than its first term $\frac{1}{(q+1)!}$.)
3. **The gap is small.** Multiply the remaining terms by $q!$:
   $$x = \frac{1}{q+1} + \frac{1}{(q+1)(q+2)} + \frac{1}{(q+1)(q+2)(q+3)} + \cdots.$$
   Each term after the first is smaller than the matching power of $\frac{1}{q+1}$, so
   $$x < \frac{1}{q+1} + \frac{1}{(q+1)^2} + \frac{1}{(q+1)^3} + \cdots = \frac{1}{q} \le 1,$$
   by the formula for a geometric series.
4. **So $0 < x < 1$.**
5. **But $x$ is a whole number.** First, $q!\,e = q!\,\frac{p}{q} = p \cdot \frac{q!}{q} = p \cdot (q - 1)!$, a whole number. Second, $q!\,S_q = \frac{q!}{0!} + \frac{q!}{1!} + \cdots + \frac{q!}{q!}$, and each $\frac{q!}{k!} = (k+1)(k+2)\cdots q$ for $k \le q$ is a whole number. So $x = q!\,e - q!\,S_q$ is a whole number.
6. **Contradiction.** There is no whole number strictly between 0 and 1. So $e$ is not a fraction. ∎

Example of Step 5: if $e$ were $\frac{19}{7}$, then $q = 7$ and $7!\,e$ would be $19 \cdot 6! = 13680$, while $7!\,S_7 = 5040 + 5040 + 2520 + 840 + 210 + 42 + 7 + 1 = 13700$. Then $x = -20$, which is not between 0 and 1; this just confirms that $e \ne \frac{19}{7}$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `rintro ⟨r, hr⟩`: suppose `e` equals a rational number `r`; its denominator `n = r.den` is at least 1 and plays the role of `q`; `S` is the partial sum up to `n` | `Rat.den_pos` |
| 2 | `hlow : 0 < exp 1 - S`: the partial sum with one more term, `S + 1^(n+1)/(n+1)!`, is still at most `e` | `Real.sum_le_exp_of_nonneg` |
| 3 | `hup`: `e - S ≤ (n + 2) / ((n + 1)! · (n + 1))`, Mathlib's bound on the tail of the exponential series | `Real.exp_bound` |
| 4 | `hpos` and `hlt1`: `0 < n! · (e - S) < 1`; the upper bound becomes `(n + 2) / (n + 1)² < 1` | `field_simp`, `nlinarith` |
| 5 | `he`: `n! · e = p · (n!/n)` (as whole numbers, since `n ∣ n!`); `hSint`: `n! · S = ∑ n!/k!` (each `k! ∣ n!`); `hkeq`: `n! · (e - S)` equals the integer `k` | `Nat.dvd_factorial`, `Nat.factorial_dvd_factorial`, `Nat.cast_div`, `Rat.cast_def` |
| 6 | `omega`: no integer `k` has `0 < k < 1` | `omega` |

**Step 3 in Lean.** The README bounds the tail by a geometric series with ratio $\frac{1}{q+1}$. The Lean proof uses Mathlib's ready-made tail bound `Real.exp_bound` instead, which gives $e - S_q \le \frac{q+2}{(q+1)!\,(q+1)}$, so $x \le \frac{q+2}{(q+1)^2}$. That is less than 1 because $(q+1)^2 = q^2 + 2q + 1 > q + 2$ for $q \ge 1$. Both routes show the same thing: $x < 1$.

Mathlib does not (in the version used here) contain a proof that $e$ is irrational, so this is a new formalization rather than a link to an existing one.

[View the Lean proof](Proof.lean)
