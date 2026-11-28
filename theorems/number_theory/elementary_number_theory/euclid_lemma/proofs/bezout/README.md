# Euclid's lemma: proof using Bézout's identity

[← Back to the theorem](../../)

## Idea

If $p$ doesn't divide $a$, then $p$ and $a$ share no common factor, so [Bézout's identity](../../../bezout_identity/) gives $1 = p x + a y$. Multiplying by $b$ writes $b$ as a sum of two multiples of $p$, so $p$ divides $b$.

## Proof

Let $p$ be prime with $p \mid a b$.

1. **Easy case.** If $p \mid a$, we are done.
2. **Otherwise, $\gcd(p, a) = 1$.** The only divisors of the prime $p$ are 1 and $p$. Since $p \nmid a$, the only common divisor of $p$ and $a$ is 1.
3. **Use Bézout.** By [Bézout's identity](../../../bezout_identity/), there are integers $x, y$ with
   $$1 = p x + a y.$$
4. **Multiply by $b$.**
   $$b = p\,(b x) + (a b)\,y.$$
5. **Both terms are multiples of $p$.** $p\,(bx)$ obviously is, and $(ab)\,y$ is because $p \mid ab$. A sum of multiples of $p$ is a multiple of $p$, so $p \mid b$. ∎

Example: $p = 7$, $a = 4$, $b = 21$. Since $7 \nmid 4$: $1 = 7 \cdot (-1) + 4 \cdot 2$. Multiply by 21: $21 = 7 \cdot (-21) + 84 \cdot 2$, and both $7 \cdot (-21)$ and $84$ are multiples of 7.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `by_cases hpa : p ∣ a`, first case: `Or.inl hpa` | `by_cases` |
| 2 | `hcop : Nat.gcd p a = 1` | `Nat.Prime.coprime_iff_not_dvd` |
| 3 | `Tau.bezout_identity.euclidean_algorithm p a` gives `gcd(p, a) = p * x + a * y`; `h1` turns it into `1 = p * x + a * y` | [Bézout's identity](../../../bezout_identity/), `Int.gcd_natCast_natCast` |
| 4 | `hb`, by `linear_combination (b : ℤ) * h1` | `linear_combination` |
| 5 | `dvd_add (dvd_mul_right _ _) (dvd_mul_of_dvd_left hab' _)`, then convert back from integers to natural numbers | `dvd_add`, `exact_mod_cast` |

The proof works in the integers (Bézout needs negative numbers) and converts back to natural numbers at the end.

Mathlib's own version is `Nat.Prime.dvd_mul`.

[View the Lean proof](Proof.lean)
