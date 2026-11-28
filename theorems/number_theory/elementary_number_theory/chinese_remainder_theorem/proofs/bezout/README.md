# Chinese remainder theorem: Bézout's identity proof

[← Back to the theorem](../../)

## Idea

Since $\gcd(m, n) = 1$, [Bézout's identity](../../../bezout_identity/) gives integers $u, v$ with $m u + n v = 1$. Then $n v$ is $\equiv 1$ modulo $m$ and $\equiv 0$ modulo $n$, while $m u$ is $\equiv 0$ modulo $m$ and $\equiv 1$ modulo $n$. They work like switches: $x = a \cdot nv + b \cdot mu$ has remainder $a$ modulo $m$ and $b$ modulo $n$. For uniqueness, the difference of two solutions is a multiple of both $m$ and $n$, and Bézout's identity again shows it is a multiple of $mn$.

![The numbers 0 to 14 placed by their remainders modulo 3 and modulo 5; every cell holds exactly one number.](../../figures/remainder_table.svg)

## Proof

Let $\gcd(m, n) = 1$ and let $a, b$ be integers.

1. **Bézout.** By [Bézout's identity](../../../bezout_identity/) there are integers $u, v$ with
   $$m u + n v = \gcd(m, n) = 1.$$
2. **Existence.** Let $x = a n v + b m u$. Using $n v = 1 - m u$,
   $$a - x = a(1 - n v) - b m u = a m u - b m u = m \cdot u(a - b),$$
   a multiple of $m$, so $x \equiv a \pmod m$. In the same way, using $m u = 1 - n v$,
   $$b - x = b(1 - m u) - a n v = b n v - a n v = n \cdot v(b - a),$$
   so $x \equiv b \pmod n$.
3. **Uniqueness.** Let $x$ and $y$ both satisfy the two congruences. Then $y - x$ is a multiple of $m$, say $y - x = m s$, and a multiple of $n$, say $y - x = n t$. Multiply $y - x$ by $1 = m u + n v$:
   $$y - x = (y - x) m u + (y - x) n v = (n t) m u + (m s) n v = m n (t u + s v).$$
   So $mn$ divides $y - x$, that is, $x \equiv y \pmod{mn}$. ∎

Example, $m = 3$, $n = 5$, $a = 2$, $b = 3$: Bézout gives $3 \cdot 2 + 5 \cdot (-1) = 1$, so $u = 2$, $v = -1$. Then $x = 2 \cdot 5 \cdot (-1) + 3 \cdot 3 \cdot 2 = -10 + 18 = 8$, and indeed $8 = 2 \cdot 3 + 2 = 1 \cdot 5 + 3$.

## How the Lean proof follows it

Lean writes $x \equiv a \pmod m$ for integers as `x ≡ a [ZMOD m]` (`Int.ModEq`), and `Int.modEq_iff_dvd` turns it into "$m$ divides $a - x$".

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `Tau.bezout_identity.euclidean_algorithm m n` gives `u`, `v` with `gcd(m, n) = m * u + n * v`; `h1` rewrites the gcd to 1 using `Nat.Coprime` | [Bézout's identity](../../../bezout_identity/), `Int.gcd_natCast_natCast`, `Nat.Coprime.gcd_eq_one` |
| 2 | `refine ⟨a * n * v + b * m * u, ?_, ?_⟩`; each congruence becomes a divisibility, with witness `u * (a - b)` or `v * (b - a)`; the equations are checked by `linear_combination a * h1` and `linear_combination b * h1` | `Int.modEq_iff_dvd`, `linear_combination` |
| 3 | `s` and `t` with `y - x = m * s` and `y - x = n * t` come from chaining the congruences (`hxa.trans hya.symm`); the witness `t * u + s * v` is checked by `linear_combination (y - x) * h1 + (m * u) * ht + (n * v) * hs`, which is the computation in Step 3 | `Int.ModEq.trans`, `Int.ModEq.symm`, `linear_combination` |

Mathlib's version for natural numbers is `Nat.chineseRemainder` (existence) with `Nat.chineseRemainder_modEq_unique` (uniqueness); the Lean proof here does not use them.

[View the Lean proof](Proof.lean)
