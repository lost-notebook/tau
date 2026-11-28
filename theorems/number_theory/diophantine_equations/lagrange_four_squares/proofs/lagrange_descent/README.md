# Lagrange's four-square theorem: Lagrange's descent proof

[← Back to the theorem](../../)

## Idea

Euler's identity writes the product of two sums of four squares as a sum of four squares, so it is enough to handle primes. For a prime $p$, some multiple $m p$ with $m < p$ is a sum of four squares. Take the smallest such $m$. If $m > 1$, reduce the four numbers modulo $m$ to small remainders and combine the two sums with Euler's identity again: everything becomes divisible by $m$, and dividing out gives a smaller multiple $r p$, which is impossible. So $m = 1$.

## Proof

"Sum of four squares" means of four integers; at the end, signs are dropped.

1. **Euler's four-square identity.** For all numbers,
   $$(a^2 + b^2 + c^2 + d^2)(x^2 + y^2 + z^2 + w^2) = z_1^2 + z_2^2 + z_3^2 + z_4^2,$$
   where
   $$\begin{aligned} z_1 &= a x + b y + c z + d w, & z_2 &= a y - b x + c w - d z, \\ z_3 &= a z - b w - c x + d y, & z_4 &= a w + b z - c y - d x. \end{aligned}$$
   (Multiply out both sides.) Note that for $(x, y, z, w) = (a, b, c, d)$ these are $z_1 = a^2 + b^2 + c^2 + d^2$ and $z_2 = z_3 = z_4 = 0$.
2. **Products.** By Step 1, if $m$ and $n$ are sums of four squares, so is $m n$. Every number $n \ge 2$ is a product of primes, and $0 = 0^2 + 0^2 + 0^2 + 0^2$, $1 = 1^2 + 0^2 + 0^2 + 0^2$; so it suffices to treat primes. For $p = 2 = 1^2 + 1^2 + 0^2 + 0^2$; let now $p$ be an odd prime.
3. **A first multiple.** The $\frac{p+1}{2}$ numbers $a^2$ with $0 \le a \le \frac{p-1}{2}$ leave different remainders modulo $p$ (if $a^2 \equiv c^2$, then $p$ divides $(a - c)(a + c)$, which forces $a = c$ in this range), and so do the $\frac{p+1}{2}$ numbers $-1 - b^2$. That is $p + 1$ numbers but only $p$ remainders, so by the pigeonhole principle some $a^2 \equiv -1 - b^2$: $a^2 + b^2 + 1^2 + 0^2 = k p$. As $a, b \le \frac{p-1}{2}$, $k p \le 2 \left(\frac{p-1}{2}\right)^2 + 1 < p^2$, so $0 < k < p$.
4. **The smallest multiple; even case.** Let $m$ be the smallest number with $0 < m < p$ such that $m p = x_1^2 + x_2^2 + x_3^2 + x_4^2$ (Step 3 shows there is one). Suppose $m > 1$; we derive a contradiction. If $m$ is even, then $x_1^2 + \cdots + x_4^2$ is even, so an even number of the $x_i$ are odd, and we can number them so that $x_1 \equiv x_2$ and $x_3 \equiv x_4 \pmod 2$. Then
   $$\frac{m}{2}\, p = \left(\frac{x_1 - x_2}{2}\right)^2 + \left(\frac{x_1 + x_2}{2}\right)^2 + \left(\frac{x_3 - x_4}{2}\right)^2 + \left(\frac{x_3 + x_4}{2}\right)^2$$
   is a sum of four squares of integers, with $\frac{m}{2} < m$: a contradiction.
5. **Odd case: descent.** If $m > 1$ is odd, choose for each $x_i$ an integer $y_i \equiv x_i \pmod m$ with $|y_i| < \frac{m}{2}$.
   - $y_1^2 + \cdots + y_4^2 \equiv x_1^2 + \cdots + x_4^2 = m p \equiv 0 \pmod m$, so $y_1^2 + \cdots + y_4^2 = m r$ for some integer $r \ge 0$.
   - $r < m$, because $m r < 4 \cdot \frac{m^2}{4} = m^2$.
   - $r > 0$: if $r = 0$, all $y_i = 0$, so $m$ divides every $x_i$, hence $m^2$ divides $m p$ and $m$ divides $p$. That is impossible for $1 < m < p$.
   - By Step 1 with $(a, b, c, d) = (x_1, \ldots, x_4)$ and $(x, y, z, w) = (y_1, \ldots, y_4)$: $(m p)(m r) = z_1^2 + z_2^2 + z_3^2 + z_4^2$. Modulo $m$ we may replace each $y_i$ by $x_i$, which turns $z_1$ into $x_1^2 + \cdots + x_4^2 = m p \equiv 0$ and $z_2, z_3, z_4$ into $0$. So $m$ divides every $z_i$; with $w_i = z_i / m$,
   $$w_1^2 + w_2^2 + w_3^2 + w_4^2 = \frac{m^2 r p}{m^2} = r p.$$
   As $0 < r < m$, this contradicts the choice of $m$. So $m = 1$, and $p$ is a sum of four squares.
6. **Natural numbers.** Replacing each integer by its absolute value does not change its square, so every natural number is a sum of four squares of natural numbers. ∎

Example, $p = 17$: Step 3 can give $1^2 + 7^2 + 1^2 + 0^2 = 51 = 3 \cdot 17$, so $m = 3$ (odd). The remainders are $(y_i) = (1, 1, 1, 0)$, with $1 + 1 + 1 + 0 = 3 = 3 \cdot 1$, so $r = 1$. Step 1 gives $(z_i) = (9, -6, 0, 6)$, all divisible by 3, and $(w_i) = (3, -2, 0, 2)$: $9 + 4 + 0 + 4 = 17$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `euler_identity`, checked by `ring` in any commutative ring | `ring` |
| 2 | `lagrange_descent`: induction over the prime factorization (`zero`, `one`, `prime`, `mul` cases); the `mul` case is Euler's identity | `Nat.recOnMul` |
| 3 | `prime_sum_four_squares`, `p = 2` directly; for odd `p`, Mathlib's lemma giving $a^2 + b^2 + 1 = k p$ with $0 < k < p$, a building block whose proof is the counting in Step 3 | `Int.exists_sq_add_sq_add_one_eq_mul` |
| 4 | `Nat.find hex` is the smallest $m$ (`hmin`: nothing smaller works); the even case calls `half`, which compares parities (`sq_emod_two`, `omega`) and then `half_of_pairs` | `Nat.find_spec`, `Nat.find_min` |
| 5 | `descent_odd`: `hy` chooses $y_i$ (Mathlib's least absolute remainder `valMinAbs`, with $4 y_i^2 < m^2$ because $m$ is odd); `r`, `hr0`, `hrm`, `hrpos` are the three bullet points; `hw₁`–`hw₄` show $m \mid z_i$ by computing in `ZMod m`; the last lines divide by $m^2$ | `ZMod.valMinAbs`, `ZMod.natAbs_valMinAbs_le`, `ZMod.coe_valMinAbs`, `ZMod.intCast_zmod_eq_zero_iff_dvd`, `nlinarith` |
| 6 | The `suffices` block at the start of `lagrange_descent`: take `Int.natAbs` of the four integers | `Int.natAbs`, `sq_abs` |

The Lean proof does not use Mathlib's `Nat.sum_four_squares` or `Nat.Prime.sum_four_squares`, which follow the same descent.

[View the Lean proof](Proof.lean)
