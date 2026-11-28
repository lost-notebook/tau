# Fermat's Last Theorem for n = 3: proof by descent in the Eisenstein integers

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The Lean proof applies Mathlib's theorem `fermatLastTheoremThree`, whose statement `FermatLastTheoremFor 3` is exactly the Lean statement here. The human proof below follows the structure of Mathlib's proof (which follows lecture notes of Marc Hindry). Case 1 is complete. Case 2 is a **sketch**: it gives every construction and the reason for each claim, but leaves out routine checks (for example that the new solution again satisfies all the coprimality conditions), which take several hundred lines in Mathlib.

## Idea

If 3 divides none of $a$, $b$, $c$, cubes modulo 9 already rule out $a^3 + b^3 = c^3$. Otherwise, work in the Eisenstein integers, where $a^3 + b^3 = (a + b)(a + \omega b)(a + \omega^2 b)$. The three factors are almost coprime, so by unique factorization each is a unit times a cube, and a linear relation between them gives a new solution in which the prime $\lambda = \omega - 1$ divides $c$ one time fewer. That cannot go on forever.

![The Eisenstein integers, their six units and the prime λ = ω − 1.](../../figures/eisenstein.svg)

## Proof

**Setting.** Let $\omega = \frac{-1 + i\sqrt 3}{2}$, so $\omega^3 = 1$ and $\omega^2 + \omega + 1 = 0$. The **Eisenstein integers** are the complex numbers $a + b\omega$ with $a, b$ whole numbers. We use these facts about them:

- They have **unique factorization** into primes, up to the six **units** (invertible elements) $\pm 1, \pm\omega, \pm\omega^2$.
- $\lambda = \omega - 1$ is a prime, and $\lambda^2 = \omega^2 - 2\omega + 1 = -3\omega$. So $3$ is a unit times $\lambda^2$, and an ordinary integer is divisible by $\lambda$ exactly when it is divisible by 3.
- Every Eisenstein integer is congruent to $0$, $1$ or $-1$ modulo $\lambda$ (there are three remainders, as for 3 in the integers).

**Case 1: 3 divides none of $a$, $b$, $c$.**

1. If $3 \nmid n$, then $n \equiv \pm 1, \pm 2, \pm 4 \pmod 9$, and the cubes of these are $\pm 1 \pmod 9$ (the table on the theorem page).
2. So $a^3 + b^3 - c^3 \equiv (\pm 1) + (\pm 1) + (\pm 1) \pmod 9$, which is one of $-3, -1, 1, 3$. None is $0$, so $a^3 + b^3 \ne c^3$.

**Case 2: 3 divides one of them** (sketch).

3. **Reduction.** Divide $a, b, c$ by their greatest common divisor; then they are pairwise coprime and 3 divides exactly one. Moving terms across (over the integers, $a^3 + b^3 = c^3$ is the same as $a^3 + (-c)^3 = (-b)^3$, and so on) we may assume that $3 \mid c$. It is then enough to show more generally: there are no Eisenstein integers $a, b, c$ and unit $u$ with
   $$a^3 + b^3 = u\,c^3, \qquad c \ne 0,\ \lambda \nmid a,\ \lambda \nmid b,\ \lambda \mid c,\ a, b \text{ coprime}.$$
   The unit $u$ is needed because the descent below cannot keep it equal to 1. We descend on the number $m$ of factors $\lambda$ in $c$.
4. **$m \ge 2$.** If $\lambda \nmid x$, then $x \equiv \pm 1 \pmod \lambda$, and a short computation gives $x^3 \equiv \pm 1 \pmod{\lambda^4}$. So $a^3 + b^3 \equiv 0$ or $\pm 2 \pmod{\lambda^4}$. Since $\lambda \mid u c^3$ and $\lambda \nmid 2$, it must be $0$: $\lambda^4 \mid c^3$, so $\lambda^2 \mid c$.
5. **Factoring.** $a^3 + b^3 = (a + b)(a + \omega b)(a + \omega^2 b)$. The three factors differ by multiples of $\lambda b$, so they are congruent modulo $\lambda$; as $\lambda$ divides their product, $\lambda$ divides each. Replacing $b$ by $\omega b$ or $\omega^2 b$ (which does not change $b^3$) we can arrange that $\lambda^2 \mid a + b$. Then $\lambda^2$ divides neither $a + \omega b = (a + b) + \lambda b$ nor $a + \omega^2 b$, so these contain exactly one factor $\lambda$, and $a + b$ contains the remaining $3m - 2$.
6. **Each factor is a cube.** Write $c = \lambda^m w$ and
   $$a + b = \lambda^{3m-2} x, \qquad a + \omega b = \lambda y, \qquad a + \omega^2 b = \lambda z.$$
   Then $x y z = u w^3$, and $x, y, z$ are pairwise coprime (a common prime would divide $a$ and $b$, or be $\lambda$). By unique factorization, $x = u_1 X^3$, $y = u_2 Y^3$, $z = u_3 Z^3$ with units $u_1, u_2, u_3$, and $\lambda \nmid X, Y, Z$.
7. **A linear relation.** $(a + b) + \omega (a + \omega b) + \omega^2 (a + \omega^2 b) = (1 + \omega + \omega^2)(a + b) = 0$. Substituting and dividing by $\lambda \omega u_2$:
   $$Y^3 + u_4 Z^3 = u_5 \left(\lambda^{m-1} X\right)^3$$
   for some units $u_4, u_5$.
8. **Removing $u_4$.** Since $m \ge 2$, the right side is divisible by $\lambda^3$. Reducing modulo $\lambda^2$ as in Step 4, $\pm 1 \pm u_4 \equiv 0$, so $u_4$ is congruent to an ordinary integer modulo $\lambda^2$, that is modulo 3. Of the six units only $\pm 1$ have this property ($\pm\omega$ and $\pm\omega^2$ are not congruent to any integer modulo 3). So $u_4 = \pm 1$ and $u_4 Z^3 = (\pm Z)^3$.
9. **Descent.** Now $Y^3 + (\pm Z)^3 = u_5 (\lambda^{m-1} X)^3$ is a new solution of the equation in Step 3, and its third number contains exactly $m - 1$ factors $\lambda$. Repeating gives solutions with $m - 1, m - 2, \ldots$ factors, until fewer than 2, contradicting Step 4. So there is no solution. ∎

## How the Lean proof follows it

| Step | In `Proof.lean` | Mathlib result used (inside `fermatLastTheoremThree`) |
|---|---|---|
| Whole theorem | `exact fermatLastTheoremThree a b c ha hb hc` | `fermatLastTheoremThree` |
| 1–2 | Case 1, inside Mathlib | `fermatLastTheoremThree_case_1` (cubes in `ZMod 9`) |
| 3 | Reduction to $3 \mid c$ and to the equation with a unit | `fermatLastTheoremThree_of_three_dvd_only_c`, `FermatLastTheoremForThree_of_FermatLastTheoremThreeGen` |
| 4–9 | The descent on the multiplicity of $\lambda$ | `FermatLastTheoremForThreeGen.exists_Solution_multiplicity_lt`, using `IsCyclotomicExtension.Rat.Three.eq_one_or_neg_one_of_unit_of_congruent` for Step 8 |

None of the steps is written out in `Proof.lean`; the file only applies Mathlib's theorem. Mathlib works in the ring of integers of the field $\mathbb{Q}(\omega)$, which is $\mathbb{Z}[\omega]$, and gets unique factorization from the fact that this ring is a principal ideal domain.

[View the Lean proof](Proof.lean)
