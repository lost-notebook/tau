# Fermat's theorem on sums of two squares: proof with Thue's lemma

[← Back to the theorem](../../)

## Idea

If $x^2 \equiv -1 \pmod p$ and $a \equiv x b \pmod p$, then $a^2 + b^2 \equiv x^2 b^2 + b^2 = b^2 (x^2 + 1) \equiv 0 \pmod p$: $p$ divides $a^2 + b^2$. If moreover $a$ and $b$ are smaller than $\sqrt p$ and not both zero, then $0 < a^2 + b^2 < 2p$, and the only multiple of $p$ in that range is $p$ itself. Wilson's theorem provides $x$, and the pigeonhole principle provides the small $a$ and $b$ (this is Thue's lemma).

![For p = 13 and x = 5, the 16 remainders of u − 5v modulo 13; the equal cells (0, 0) and (2, 3) give a = 2, b = 3.](../../figures/pigeonhole_13.svg)

## Proof

Let $p$ be a prime. If $p = 2$, then $p = 1^2 + 1^2$. Otherwise $p$ is odd; suppose $p \not\equiv 3 \pmod 4$, so $p = 4k + 1$.

1. **A square root of $-1$.** By [Wilson's theorem](../../../../elementary_number_theory/wilson_theorem/), $(p - 1)! = (4k)! \equiv -1 \pmod p$. Split the product into its two halves:
   $$(4k)! = \big(1 \cdot 2 \cdots 2k\big) \cdot \big((2k + 1) \cdots 4k\big).$$
   The factors of the second half are $p - 2k, \ldots, p - 1$, which are $\equiv -2k, \ldots, -1 \pmod p$. So the second half is $\equiv (-1)^{2k} (2k)! = (2k)!$, and $x = (2k)!$ satisfies $x^2 \equiv -1 \pmod p$.
2. **The size bound.** Let $s = \lfloor \sqrt p \rfloor$, so $s^2 \le p < (s + 1)^2$. In fact $s^2 < p$: if $s^2 = p$, then $s$ would divide the prime $p$, so $s = 1$ or $s = p$, and both are impossible.
3. **Pigeonhole.** Consider the $(s + 1)^2$ pairs $(u, v)$ with $0 \le u, v \le s$, and for each the remainder of $u - x v$ modulo $p$. There are only $p < (s + 1)^2$ possible remainders, so by the [pigeonhole principle](../../../../../combinatorics/enumerative_combinatorics/pigeonhole_principle/) two different pairs $(u, v) \ne (u', v')$ give the same remainder.
4. **$p$ divides $a^2 + b^2$.** Let $a = u - u'$ and $b = v - v'$ (integers, possibly negative). From $u - x v \equiv u' - x v'$ we get $a \equiv x b \pmod p$, so $a^2 + b^2 \equiv b^2 (x^2 + 1) \equiv 0 \pmod p$ by Step 1.
5. **$a^2 + b^2 = p$.** Since $0 \le u, u', v, v' \le s$, we have $|a|, |b| \le s$, so $a^2 + b^2 \le 2 s^2 < 2p$ by Step 2. The pairs are different, so $a$ and $b$ are not both 0, and $a^2 + b^2 > 0$. The only multiple of $p$ strictly between $0$ and $2p$ is $p$, so $a^2 + b^2 = p$, and $|a|, |b|$ are the two natural numbers we want.
6. **The converse.** A square leaves remainder 0 or 1 when divided by 4, so $a^2 + b^2$ leaves remainder 0, 1 or 2, never 3. So a prime $p \equiv 3 \pmod 4$ is not a sum of two squares. ∎

Example, $p = 13 = 4 \cdot 3 + 1$: Step 1 gives $x = 6! = 720 \equiv 5 \pmod{13}$, and indeed $5^2 = 25 = 26 - 1 \equiv -1$. Step 2 gives $s = 3$. Among the 16 pairs, $(0, 0)$ and $(2, 3)$ both give remainder 0 (the figure), so $a = 2$, $b = 3$, and $2^2 + 3^2 = 13$.

## How the Lean proof follows it

In Lean, remainders modulo $p$ are the elements of `ZMod p`.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| $p = 2$ | `hp.eq_two_or_odd`: either $p = 2$ (take $a = b = 1$) or $p$ is odd; then `omega` writes $p = 4k + 1$ | `Nat.Prime.eq_two_or_odd` |
| 1 | `sq_factorial_eq_neg_one`: imports the library's Wilson's theorem (`Tau.wilson_theorem.inverse_pairs`), splits $(4k)!$ into two products of $2k$ factors, reverses the second (`key`: each factor is $-(j + 1)$ modulo $p$) and simplifies $(-1)^{2k} = 1$ | `Finset.prod_range_add_one_eq_factorial`, `Finset.prod_range_add`, `Finset.prod_range_reflect`, `Finset.prod_neg` |
| 2 | `s := Nat.sqrt p`, `hs1`, `hs2`, and `hs` ($s^2 < p$, using that $p$ is prime) | `Nat.sqrt_le`, `Nat.lt_succ_sqrt`, `Nat.dvd_prime` |
| 3 | Imports the library's pigeonhole principle (`Tau.pigeonhole_principle.counting_images`), applied to the map $(u, v) \mapsto u - x v$ from `Fin (s + 1) × Fin (s + 1)` to `ZMod p` | `ZMod.card`, `Fintype.card_prod` |
| 4 | `hab`: $a = x b$ in `ZMod p`; `hdvd`: $p \mid a^2 + b^2$ | `linear_combination`, `ZMod.intCast_zmod_eq_zero_iff_dvd` |
| 5 | `ha2`, `hb2`: $a^2, b^2 \le s^2$; `hpos`: $a^2 + b^2 > 0$ (else the pairs would be equal); `hc1`: the quotient $c$ in $a^2 + b^2 = p c$ is 1; finally $\lvert a \rvert$, $\lvert b \rvert$ as natural numbers | `nlinarith`, `Int.natAbs`, `sq_abs` |
| 6 | `sq_add_sq_mod_four`: check the four remainders of $a$ and of $b$ modulo 4 | `Nat.pow_mod`, `interval_cases` |

The Lean proof does not use Mathlib's `Nat.Prime.sq_add_sq`, which is proved with Gaussian integers.

[View the Lean proof](Proof.lean)
