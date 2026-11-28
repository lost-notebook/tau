# Fermat's Last Theorem for n = 4: proof by infinite descent

[← Back to the theorem](../../)

## Idea

Prove more: $x^4 + y^4 = z^2$ has no solution with $x, y \ne 0$. Given a solution, $(x^2)^2 + (y^2)^2 = z^2$ is a Pythagorean triple. Writing it with the standard formula for Pythagorean triples, and then doing the same with a second triple that appears, produces a new solution $j^4 + k^4 = i^2$ with $i$ smaller than $z$. Repeating this would give an endless decreasing sequence of positive whole numbers, which is impossible.

![One step of the descent, from x⁴ + y⁴ = z² to j⁴ + k⁴ = i² with i < z.](../../figures/descent.svg)

## Proof

We work with integers (whole numbers, possibly negative). Two integers are **coprime** if no prime divides both. We use two facts about integers:

- **Primitive Pythagorean triples.** If $u^2 + v^2 = w^2$ with $u, v$ coprime, $u$ odd and $w > 0$, then there are coprime integers $m \ge 0$ and $n$ with $u = m^2 - n^2$, $v = 2mn$ and $w = m^2 + n^2$. (Example: $3^2 + 4^2 = 5^2$ with $m = 2$, $n = 1$.)
- **Coprime factors of a square.** If $ab$ is a square and $a, b$ are coprime, then $a$ is a square or minus a square. (Each prime appears in $a$ or in $b$ but not both, so its even exponent in $ab$ goes entirely to one of them.)

1. **Reduction.** If $a^4 + b^4 = c^4$ with $a, b, c \ge 1$, then $x = a$, $y = b$, $z = c^2$ solve $x^4 + y^4 = z^2$ with $x, y \ne 0$. So it is enough to show that $x^4 + y^4 = z^2$ has no such solution.
2. **Descent on $|z|$.** Suppose it has one. We show that there is then another solution with a smaller $|z|$. Repeating this forever is impossible, since $|z|$ is a whole number; formally, we prove by strong induction on $N$ that there is no solution with $|z| = N$. Note $z \ne 0$, because $x^4 + y^4 > 0$.
3. **Common factors.** If a prime $p$ divides both $x$ and $y$, write $x = p x'$, $y = p y'$. Then $p^4$ divides $z^2$, so $p^2$ divides $z$; with $z = p^2 z'$ we get $x'^4 + y'^4 = z'^2$, and $|z'| < |z|$. So we may assume that $x$ and $y$ are coprime.
4. **Normalizing.** $x$ and $y$ are not both even (they are coprime). Swapping them if needed, $x$ is odd. Changing the sign of $z$ if needed, $z > 0$.
5. **First triple.** $(x^2)^2 + (y^2)^2 = z^2$, with $x^2, y^2$ coprime, $x^2$ odd and $z > 0$. So there are coprime $m \ge 0$ and $n$ with
   $$x^2 = m^2 - n^2, \qquad y^2 = 2mn, \qquad z = m^2 + n^2.$$
   Since $y \ne 0$, also $m > 0$ and $n \ne 0$.
6. **Second triple.** Now $x^2 + n^2 = m^2$, with $x$ odd and $m > 0$. Also $x$ and $n$ are coprime: a prime dividing both would divide $x^2 + n^2 = m^2$, so it would divide $m$ and $n$. So there are coprime $r, s$ with
   $$x = r^2 - s^2, \qquad n = 2rs, \qquad m = r^2 + s^2.$$
7. **Halving $y$.** $y^2 = 2mn$ is even, so $y$ is even: $y = 2w$. Then $4w^2 = 2m \cdot 2rs$, that is
   $$w^2 = m \cdot (rs).$$
8. **Three squares.** $m = r^2 + s^2$ is coprime to $r$ (a prime dividing $m$ and $r$ divides $s^2$, hence $s$) and likewise to $s$, so $m$ is coprime to $rs$. By the fact on coprime factors, $m = \pm i^2$, and since $m > 0$, $m = i^2$. Then $rs = w^2 / m \ge 0$, so $rs$ is a square $d^2$ (the case $rs = -d^2$ would force $rs = 0$, so $n = 0$). Since $r$ and $s$ are coprime, $r = \pm j^2$ and $s = \pm k^2$, with $j, k \ne 0$ because $n = 2rs \ne 0$.
9. **The smaller solution.** Squaring removes the signs: $r^2 = j^4$ and $s^2 = k^4$. So $m = r^2 + s^2$ becomes
   $$j^4 + k^4 = i^2,$$
   a new solution with $j, k \ne 0$. And $|i| \le i^2 = m < m^2 + n^2 = z$, using $m \ge 1$ and $n \ne 0$. This is the smaller solution that Step 2 needs. ∎

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `infinite_descent`: from $a^4 + b^4 = c^4$ in ℕ, apply `no_solution` to the integers $a$, $b$, $c^2$ | `pow_mul`, `exact_mod_cast` |
| 2 | `no_solution N`: strong induction on $N = \lvert z \rvert$ (`Int.natAbs`); `hz` shows $z \ne 0$ | `Nat.strong_induction_on`, `nlinarith` |
| 3 | Second branch of `by_cases hxy`: a prime $p$ dividing $x$ and $y$; $p^2 \mid z$; the cancelled equation `h'`; `hlt`: $\lvert z' \rvert < \lvert z \rvert$ | `Nat.Prime.not_coprime_iff_dvd`, `Int.pow_dvd_pow_iff`, `mul_left_cancel₀` |
| 4 | First branch: `key` handles $x$ odd, splitting on the sign of $z$; the parity case split swaps $x$ and $y$, or contradicts $\gcd(x, y) = 1$ when both are even | `Int.emod_two_eq_zero_or_one`, `Int.dvd_coe_gcd` |
| 5 | `descent_step`: `ht` and the classification giving `m`, `n`; `hn`, `hm` | `PythagoreanTriple.coprime_classification'` |
| 6 | `ht'`, `hxn` (coprimality of $x$ and $n$), and the classification giving `r`, `s` | `PythagoreanTriple.coprime_classification'`, `IsCoprime.of_mul_left_left` |
| 7 | `h2y`: $2 \mid y$; `hw`: $w^2 = m \cdot (rs)$ | `Int.Prime.dvd_pow'`, `linear_combination` |
| 8 | `hmrs'`: $m$ coprime to $rs$; then `i`, `d`, `j`, `k` from the fact on coprime factors, discarding the negative cases with `nlinarith` | `Int.sq_of_gcd_eq_one`, `IsCoprime.mul_right` |
| 9 | `hr2`, `hs2`, the new equation, and `h1`, `h2`: $\lvert i \rvert \le i^2 = m < z$ | `Int.natAbs_le_self_sq`, `nlinarith` |

The two facts at the top of the proof are Mathlib's building blocks (`PythagoreanTriple.coprime_classification'` and `Int.sq_of_gcd_eq_one`). The descent itself is carried out in this file. Mathlib has its own proof of the same theorem (`fermatLastTheoremFour`, via `not_fermat_42`), which the Lean proof does not use.

[View the Lean proof](Proof.lean)
