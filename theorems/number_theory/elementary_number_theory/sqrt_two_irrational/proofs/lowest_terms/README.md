# √2 is irrational: lowest terms proof

[← Back to the theorem](../../)

## Idea

Suppose $\sqrt{2} = \frac{a}{b}$ as a fraction in **lowest terms** (top and bottom have no common factor). Squaring gives $a^2 = 2b^2$. That forces $a$ to be even, which then forces $b$ to be even. But then 2 is a common factor, contradicting "lowest terms".

## Proof

This is a **proof by contradiction**.

1. **Assume the opposite.** Suppose $\sqrt{2}$ is rational.
2. **Write it in lowest terms.** Then $\sqrt{2} = \frac{a}{b}$ with whole numbers $a, b$, $b \neq 0$, and $\gcd(a, b) = 1$. Any fraction can be reduced to lowest terms by cancelling common factors. (Since $\sqrt{2} > 0$, we can take $a$ and $b$ positive.)
3. **Square both sides.** $2 = \frac{a^2}{b^2}$, so
   $$a^2 = 2 b^2.$$
4. **$a$ is even.** $a^2 = 2b^2$ is even, so $2 \mid a \cdot a$. By [Euclid's lemma](../../../euclid_lemma/) with the prime 2, $2 \mid a$. Write $a = 2k$.
5. **$b$ is even too.** Substituting: $(2k)^2 = 2 b^2$, so $4k^2 = 2b^2$, so $b^2 = 2k^2$. Now $b^2$ is even, and the same argument gives $2 \mid b$.
6. **Contradiction.** 2 divides both $a$ and $b$, so $2 \mid \gcd(a, b) = 1$. That is impossible.

So $\sqrt{2}$ is not rational. ∎

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `rintro ⟨r, hr⟩`: a rational `r` with `r = √2` (as reals) | definition of `Irrational` |
| 2 | `a` = size of the numerator, `b` = denominator; `hcop : gcd a b = 1`. Lean always stores rationals in lowest terms | `Rat.reduced` |
| 3 | `hsq`, `hq`: `r² = 2`; then `key : a ^ 2 = 2 * b ^ 2` by clearing the denominator | `Real.sq_sqrt`, `Rat.num_div_den`, `div_eq_iff` |
| 4 | `two_dvd_of_two_dvd_sq` turns `2 ∣ a²` into `2 ∣ a`, using this library's Euclid's lemma; `a = 2 * k` | [Euclid's lemma](../../../euclid_lemma/) |
| 5 | `hb2 : b ^ 2 = 2 * k ^ 2` by cancelling 2, then `2 ∣ b` the same way | `Nat.eq_of_mul_eq_mul_left` |
| 6 | `Nat.dvd_gcd` gives `2 ∣ gcd a b = 1`, and `norm_num` finds the contradiction | `Nat.dvd_gcd` |

Mathlib's own version is `irrational_sqrt_two`.

[View the Lean proof](Proof.lean)
