# Every number greater than 1 has a prime factor: strong induction proof

[← Back to the theorem](../../)

## Idea

If $n$ is prime, it is its own prime factor. If not, it has a factor $m$ between 2 and $n$. Since $m$ is smaller, we may assume we already know $m$ has a prime factor, and that prime also divides $n$.

## Proof

**Strong induction** proves a statement for every number $n$ by showing: *if* it holds for all numbers smaller than $n$, *then* it holds for $n$. Since there are no numbers below the smallest case to rely on, this covers every case.

Let $n \geq 2$, and assume every number $m$ with $2 \le m < n$ has a prime factor.

1. **Case 1: $n$ is prime.** Then $n$ divides itself, so $n$ is a prime factor of $n$. ✓
2. **Case 2: $n$ is not prime.** Then $n$ has a divisor $m$ other than 1 and $n$, so $2 \le m < n$. (Example: $n = 60$, $m = 15$.)
3. **Use the smaller number.** Since $m < n$, the assumption gives a prime $p$ that divides $m$. (Example: $p = 5$ divides 15.)
4. **Pass it along.** $p \mid m$ and $m \mid n$, so $p \mid n$, because [divisibility is transitive](../../../divisibility_transitive/). So $p$ is a prime factor of $n$. ✓

In both cases $n$ has a prime factor, so by strong induction every $n \geq 2$ does. ∎

![60 is not prime, with factor 15. 15 is not prime, with factor 5. 5 is prime, so 5 is a prime factor of 60.](../../figures/chain.svg)

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Mathlib lemmas |
|---|---|---|
| Induction | `induction n using Nat.strong_induction_on`: gives `ih`, the result for all smaller numbers | `Nat.strong_induction_on` |
| 1 | `by_cases hp : n.Prime`, first case: `⟨n, hp, dvd_refl n⟩` | `dvd_refl` |
| 2 | Second case: get a factor `m` with `m ∣ n`, `2 ≤ m`, `m < n` | `Nat.exists_dvd_of_not_prime2` |
| 3 | `ih m hmlt hm2`: the induction hypothesis for `m` | — |
| 4 | `dvd_trans hpm hmn`: `p ∣ m` and `m ∣ n` give `p ∣ n` | `dvd_trans` |

Step 4 uses Mathlib's `dvd_trans`, which states the same fact as [Divisibility is transitive](../../../divisibility_transitive/), for natural numbers.

Mathlib's own version of the whole theorem is `Nat.exists_prime_and_dvd`.

[View the Lean proof](Proof.lean)
