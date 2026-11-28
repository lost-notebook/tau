# Law of quadratic reciprocity: Eisenstein's lattice point proof

[← Back to the theorem](../../)

> **What the Lean proof does itself, and what it takes from Mathlib.** The Lean proof follows the structure below, but Steps 2 and 3 (Gauss's and Eisenstein's lemmas, packaged together as `ZMod.eisenstein_lemma`) and Step 4 (the lattice point count, `ZMod.sum_mul_div_add_sum_mul_div_eq_mul`) are Mathlib lemmas, used as building blocks. The Lean file checks that they fit together into the law (Step 5). It does not use Mathlib's own proof of quadratic reciprocity (`legendreSym.quadratic_reciprocity`), which goes through Gauss sums instead.

## Idea

Eisenstein's lemma turns the Legendre symbol $\left(\frac{q}{p}\right)$ into $(-1)^{N}$, where $N$ counts the lattice points (points with whole-number coordinates) below the diagonal of the rectangle $0 < x < \frac{p}{2}$, $0 < y < \frac{q}{2}$. By the same lemma with $p$ and $q$ swapped, $\left(\frac{p}{q}\right) = (-1)^{M}$, where $M$ counts the points above the diagonal. No point lies on the diagonal, so $N + M$ is the number of points in the rectangle, $\frac{p-1}{2} \cdot \frac{q-1}{2}$.

![The 15 lattice points of the rectangle for p = 7, q = 11: 8 below the diagonal, 7 above.](../../figures/lattice_points.svg)

## Proof

Let $p$ and $q$ be different odd primes. Write $\lfloor t \rfloor$ for $t$ rounded down to a whole number. Remainders modulo $p$ are taken from $0, 1, \ldots, p - 1$.

1. **Euler's criterion.** For $a$ not divisible by $p$: $\left(\frac{a}{p}\right) \equiv a^{(p-1)/2} \pmod p$. (By [Fermat's little theorem](../../../fermat_little_theorem/), $a^{p-1} \equiv 1$, so $a^{(p-1)/2} \equiv \pm 1$; it is $+1$ exactly for the squares, because the $\frac{p-1}{2}$ nonzero squares are roots of $x^{(p-1)/2} - 1$, a polynomial with at most $\frac{p-1}{2}$ roots modulo $p$.)
2. **Gauss's lemma.** Let $a$ be not divisible by $p$, and let $n$ be the number of the multiples $a, 2a, \ldots, \frac{p-1}{2} a$ whose remainder modulo $p$ is bigger than $\frac{p}{2}$. Then $\left(\frac{a}{p}\right) = (-1)^n$.

   *Why.* Replace each remainder $r > \frac{p}{2}$ by $-(p - r) \equiv r$, a negative number of size less than $\frac{p}{2}$. The sizes of the $\frac{p-1}{2}$ resulting numbers are all different (if $k a \equiv \pm l a$ then $k \equiv \pm l$, impossible for different $k, l$ between 1 and $\frac{p-1}{2}$), so they are $1, 2, \ldots, \frac{p-1}{2}$ in some order. Multiplying all the multiples,
   $$a^{(p-1)/2} \cdot \left(\tfrac{p-1}{2}\right)! \equiv (-1)^n \cdot \left(\tfrac{p-1}{2}\right)! \pmod p.$$
   Cancel $\left(\frac{p-1}{2}\right)!$ (not divisible by $p$) and use Step 1.

   Example, $p = 11$, $a = 7$: the multiples $7, 14, 21, 28, 35$ leave remainders $7, 3, 10, 6, 2$; three of them ($7, 10, 6$) exceed $5.5$, so $\left(\frac{7}{11}\right) = (-1)^3 = -1$.
3. **Eisenstein's lemma.** If moreover $a$ is odd, then $n$ has the same parity as
   $$S(a, p) = \sum_{k=1}^{(p-1)/2} \left\lfloor \frac{k a}{p} \right\rfloor,$$
   so $\left(\frac{a}{p}\right) = (-1)^{S(a, p)}$.

   *Why.* Divide: $k a = p \lfloor \frac{k a}{p} \rfloor + r_k$. Adding these up for $k = 1, \ldots, \frac{p-1}{2}$ gives $a T = p\, S(a, p) + R$, where $T = 1 + 2 + \cdots + \frac{p-1}{2}$ and $R$ is the sum of the remainders $r_k$. By Step 2, $T$ is also the sum of the $r_k$ with the $n$ remainders above $\frac{p}{2}$ replaced by $p - r_k$: $T = R + p n - 2B$, where $B$ is the sum of those $n$ remainders. Subtracting, $(a - 1) T = p\,(S(a, p) - n) + 2B$. The left side is even because $a$ is odd, and $p$ is odd, so $S(a, p) - n$ is even.
4. **Counting lattice points.** Consider the points $(x, y)$ with whole numbers $1 \le x \le \frac{p-1}{2}$ and $1 \le y \le \frac{q-1}{2}$: there are $\frac{p-1}{2} \cdot \frac{q-1}{2}$ of them. The diagonal of the rectangle is the line $y = \frac{q}{p} x$.
   - No point is on it: $p y = q x$ would make $p$ divide $x$, but $0 < x < p$.
   - In the column $x$, the points below the line are $y = 1, \ldots, \lfloor \frac{q x}{p} \rfloor$ (all inside the rectangle, since $\frac{q x}{p} < \frac{q}{2}$). So there are $S(q, p)$ points below.
   - In the same way, in the row $y$ the points above the line are $x = 1, \ldots, \lfloor \frac{p y}{q} \rfloor$, so there are $S(p, q)$ points above.

   Hence $S(q, p) + S(p, q) = \frac{p-1}{2} \cdot \frac{q-1}{2}$.
5. **Conclusion.** By Step 3, applied to $a = q$ modulo $p$ and to $a = p$ modulo $q$ (both odd, and neither divisible by the other prime),
   $$\left(\frac{p}{q}\right)\left(\frac{q}{p}\right) = (-1)^{S(p, q)} (-1)^{S(q, p)} = (-1)^{S(p, q) + S(q, p)} = (-1)^{\frac{p-1}{2} \cdot \frac{q-1}{2}}. \quad \blacksquare$$

Example, $p = 7$, $q = 11$ (the figure): $S(11, 7) = 1 + 3 + 4 = 8$ and $S(7, 11) = 0 + 1 + 1 + 2 + 3 = 7$, so $\left(\frac{11}{7}\right) = 1$, $\left(\frac{7}{11}\right) = -1$, and the product is $(-1)^{15} = -1$.

## How the Lean proof follows it

In Lean, `legendreSym q p` is $\left(\frac{p}{q}\right)$, `p / 2` is $\frac{p - 1}{2}$ for odd `p` (division rounds down), and `Finset.Ico 1 (p / 2).succ` is the range $1, \ldots, \frac{p-1}{2}$.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Set-up | `hp1`, `hq1`: `p` and `q` are odd; `hpq0`, `hqp0`: neither prime divides the other, so `p ≢ 0 (mod q)` and `q ≢ 0 (mod p)` | `Nat.Prime.mod_two_eq_one_iff_ne_two`, `Nat.prime_dvd_prime_iff_eq`, `ZMod.natCast_eq_zero_iff` |
| 1–3 | `hpq_sym` and `hqp_sym`: Eisenstein's lemma for $\left(\frac{p}{q}\right)$ and for $\left(\frac{q}{p}\right)$. Mathlib proves it from Gauss's lemma (`ZMod.gauss_lemma`), which it proves from Euler's criterion (`legendreSym.eq_pow`) | `ZMod.eisenstein_lemma` |
| 4 | `hcount`: $S(q, p) + S(p, q) = \frac{p-1}{2} \cdot \frac{q-1}{2}$; Mathlib proves it by splitting the points of the rectangle into those below and above the diagonal, as in Step 4 | `ZMod.sum_mul_div_add_sum_mul_div_eq_mul` |
| 5 | `rw [hpq_sym, hqp_sym, ← pow_add, add_comm, hcount]` multiplies the two powers of −1 and replaces the exponent; `omega` checks that `p / 2 = (p - 1) / 2` for odd `p` | `pow_add`, `omega` |

[View the Lean proof](Proof.lean)
