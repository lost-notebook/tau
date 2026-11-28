# Fundamental theorem of arithmetic: prime-by-prime proof

[← Back to the theorem](../../)

## Idea

**Existence:** take any prime factor of $n$, split it off, and repeat on what's left until you reach 1.

**Uniqueness:** suppose two lists of primes have the same product. Take a prime $p$ from the first list. It divides the product of the second list, so by [Euclid's lemma](../../../euclid_lemma/) it equals one of the primes there. Cancel $p$ from both lists and repeat until both are empty.

## Proof

### Existence (by strong induction on $n$)

1. **$n = 1$:** the empty product equals 1. ✓
2. **$n \geq 2$:** by [every number greater than 1 has a prime factor](../../../exists_prime_factor/), there is a prime $p$ with $n = p \cdot m$. Since $p \ge 2$, $m < n$ (and $m \ne 0$).
3. By induction, $m$ is a product of primes. Adding $p$ to that list gives a list of primes with product $p \cdot m = n$. ✓

### Uniqueness

First a helper fact:

4. **A prime dividing a product of primes is one of them.** Suppose prime $p$ divides $q_1 q_2 \cdots q_k$, all $q_i$ prime. By [Euclid's lemma](../../../euclid_lemma/), $p \mid q_1$ or $p \mid q_2 \cdots q_k$. If $p \mid q_1$, then $p = q_1$, because the only divisors of the prime $q_1$ are 1 and $q_1$, and $p \ne 1$. Otherwise repeat with $q_2 \cdots q_k$. An empty product is 1, which no prime divides, so the search must stop at some $q_i = p$.

Now suppose two lists of primes, $F$ and $G$, have the same product. Induction on the length of $F$:

5. **$F$ is empty.** Then the product of $G$ is 1. If $G$ contained a prime $q$, then $q \mid 1$, which is impossible. So $G$ is empty too. ✓
6. **$F = p, f_2, \ldots, f_k$.** Then $p$ divides the product of $F$, which is the product of $G$. By Step 4, $p$ is in $G$.
7. **Cancel $p$.** Remove one copy of $p$ from each list. The products are both divided by $p$, so they are still equal. By induction, the shorter lists are equal (up to order), so $F$ and $G$ are equal (up to order). ✓ ∎

Example: $2 \cdot 2 \cdot 3 \cdot 5 = 5 \cdot 2 \cdot 3 \cdot 2$. The first 2 divides the right side, so it appears there; cancel it to get $2 \cdot 3 \cdot 5 = 5 \cdot 3 \cdot 2$, then cancel the next 2, and so on until both sides are empty.

![Two factor trees of 60 ending in the same primes 2, 2, 3, 5.](../../figures/factor_trees.svg)

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1–3 | `exists_factorization`: strong induction; `n = 1` gives the empty multiset `0`; otherwise `n = p * m` and the answer is `p ::ₘ f` (add `p` to `f`) | [Every number greater than 1 has a prime factor](../../../exists_prime_factor/), `Nat.strong_induction_on` |
| 4 | `mem_of_dvd_prod`: induction on the multiset, using Euclid's lemma at each element | [Euclid's lemma](../../../euclid_lemma/), `Nat.prime_dvd_prime_iff_eq` |
| 5 | `unique_factorization`, `empty` case: every element of `g` would divide 1 | `Multiset.dvd_prod`, `Nat.dvd_one` |
| 6 | `cons` case: `hpg : p ∈ g` from Step 4 | — |
| 7 | `Multiset.cons_erase` rewrites `g` as `p` plus the rest; `Nat.eq_of_mul_eq_mul_left` cancels `p`; then the induction hypothesis `ih` | `Multiset.cons_erase`, `Nat.eq_of_mul_eq_mul_left` |
| — | `prime_by_prime` combines existence and uniqueness into "exactly one" (`∃!`) | — |

Mathlib's own versions are `Nat.prod_primeFactorsList` (existence) and `Nat.primeFactorsList_unique` (uniqueness).

[View the Lean proof](Proof.lean)
