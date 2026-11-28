# Fermat's little theorem: induction with the binomial theorem proof

[← Back to the theorem](../../)

## Idea

Go up from $a$ to $a + 1$. By the [binomial theorem](../../../../../combinatorics/enumerative_combinatorics/binomial_theorem/),
$$(a + 1)^p = a^p + \binom{p}{p-1} a^{p-1} + \cdots + \binom{p}{1} a + 1.$$
When $p$ is prime, every coefficient in the middle, $\binom{p}{k}$ with $0 < k < p$, is a multiple of $p$. So modulo $p$ only the two ends survive: $(a + 1)^p \equiv a^p + 1$. If $a^p \equiv a$ already, then $(a + 1)^p \equiv a + 1$. Starting from $0^p = 0$, this climbs to every $a$. The argument goes back to Euler.

## Proof

Fix a prime $p$. We prove $a^p \equiv a \pmod p$ for every natural number $a$ by **induction** on $a$. First a fact about binomial coefficients.

**Lemma.** If $0 < k < p$, then $p$ divides $\binom{p}{k}$.

*Proof of the lemma.* The binomial coefficients satisfy $\binom{p}{k} \cdot k! \cdot (p - k)! = p!$, where $m! = 1 \cdot 2 \cdots m$. The prime $p$ divides $p! = 1 \cdot 2 \cdots p$. By [Euclid's lemma](../../../euclid_lemma/) (if a prime divides a product, it divides one of the factors), $p$ divides $\binom{p}{k}$ or $p$ divides $k! \cdot (p - k)!$. In the second case, Euclid's lemma again gives $p \mid k!$ or $p \mid (p - k)!$. But $k!$ and $(p - k)!$ are products of numbers that are all smaller than $p$ (because $k < p$ and $p - k < p$), so $p$ divides neither of them. Hence $p$ divides $\binom{p}{k}$. ∎

Example: $p = 5$ gives the coefficients $\binom{5}{1}, \ldots, \binom{5}{4} = 5, 10, 10, 5$, all multiples of 5. For $p = 4$, not prime, $\binom{4}{2} = 6$ is not a multiple of 4.

Now the theorem.

1. **Base case, $a = 0$.** $0^p = 0$, since $p \geq 2$. So $0^p \equiv 0$. ✓
2. **The step $(a + 1)^p \equiv a^p + 1$.** By the binomial theorem with $x = a$ and $y = 1$,
   $$(a + 1)^p = \sum_{k=0}^{p} \binom{p}{k} a^k.$$
   The term $k = p$ is $a^p$ and the term $k = 0$ is $1$. Every other term has $0 < k < p$, so it is a multiple of $p$ by the lemma, and so is their sum $M$. Hence $(a + 1)^p = a^p + 1 + M$ with $p \mid M$, that is, $(a + 1)^p \equiv a^p + 1 \pmod p$.
3. **Use the induction hypothesis.** Assume $a^p \equiv a$. Adding 1 to both sides, $a^p + 1 \equiv a + 1$. Together with Step 2, $(a + 1)^p \equiv a + 1 \pmod p$. ✓

By induction, $a^p \equiv a \pmod p$ for every $a$. ∎

Example, $p = 5$, from $a = 2$ to $a = 3$: $3^5 = (2 + 1)^5 = 2^5 + 5 \cdot 2^4 + 10 \cdot 2^3 + 10 \cdot 2^2 + 5 \cdot 2 + 1 = 32 + 80 + 80 + 40 + 10 + 1 = 243$. The middle terms add up to $210 = 5 \cdot 42$, so $3^5 \equiv 2^5 + 1 = 33 \equiv 3 \pmod 5$.

## How the Lean proof follows it

Lean writes $x \equiv y \pmod p$ as `x ≡ y [MOD p]` (`Nat.ModEq`).

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Lemma | `prime_dvd_choose`: `hfact` is $\binom{p}{k} \cdot (k!\,(p - k)!) = p!$; `p ∣ p !`; then [Euclid's lemma](../../../euclid_lemma/) twice (`Tau.euclid_lemma.bezout`); a prime divides $m!$ only if $p \leq m$, which `omega` rules out | `Nat.choose_mul_factorial_mul_factorial`, `Nat.dvd_factorial`, `Nat.Prime.dvd_factorial` |
| 1 | `zero` case: `zero_pow` with `p ≠ 0` | `zero_pow`, `Nat.Prime.ne_zero` |
| 2 | `pow_add_one`: `hbin` takes the library's [binomial theorem](../../../../../combinatorics/enumerative_combinatorics/binomial_theorem/) `Tau.binomial_theorem.induction` with `x = a`, `y = 1` and brings it from the real numbers back to the natural numbers (`exact_mod_cast`); writing `p = m + 1`, `Finset.sum_range_succ` and `Finset.sum_range_succ'` split off the terms `k = p` and `k = 0`; `hdvd` shows `p` divides the `middle` sum using the lemma | `Finset.dvd_sum`, `Nat.modEq_zero_iff_dvd`, `Nat.ModEq.add_right` |
| 3 | `succ` case: `(pow_add_one hp a).trans (ih.add_right 1)` chains $(a + 1)^p \equiv a^p + 1 \equiv a + 1$ | `Nat.ModEq.trans`, `Nat.ModEq.add_right` |

The library's binomial theorem is stated for real numbers, so the proof transfers it to natural numbers: both sides of $(a + 1)^p = \sum_k \binom{p}{k} a^k \cdot 1^{p-k}$ are natural numbers, and an equation between natural numbers holds exactly when it holds after turning them into real numbers.

Mathlib's own versions are `ZMod.pow_card` ($x^p = x$ in the integers modulo $p$) and `Nat.ModEq.pow_card_sub_one_eq_one` ($a^{p-1} \equiv 1$ when $a$ and $p$ are coprime). Mathlib's lemma `Nat.Prime.dvd_choose_self` is the lemma above; the Lean proof proves it with Euclid's lemma instead of quoting it.

[View the Lean proof](Proof.lean)
