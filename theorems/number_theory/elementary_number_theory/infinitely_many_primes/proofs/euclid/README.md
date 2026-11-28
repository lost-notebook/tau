# There are infinitely many primes: Euclid's proof

[← Back to the theorem](../../)

## Idea

Suppose some number $n$ were at least as big as every prime. The number $n! + 1$ has a prime factor $p$. Every number from 1 to $n$ divides $n!$, so dividing $n! + 1$ by any of them leaves remainder 1. So $p$ can't be any of them: $p$ is a prime bigger than $n$, which contradicts the assumption.

## Proof

This is a **proof by contradiction**: assume the opposite, and show it leads to something impossible.

1. **Assume the primes are bounded.** Suppose there is a number $n$ with $p \le n$ for every prime $p$. (If there were only finitely many primes, the largest one would be such an $n$.)
2. **Build a new number.** Let $N = n! + 1 = (1 \cdot 2 \cdot 3 \cdots n) + 1$. Since $n! \ge 1$, $N \ge 2$, so $N$ has a prime factor $p$, because [every number greater than 1 has one](../../../exists_prime_factor/).
3. **That prime divides $n!$.** By the assumption, $p \le n$. So $p$ is one of the numbers $1, 2, \ldots, n$ multiplied together in $n!$, and therefore $p \mid n!$.
4. **Contradiction.** $p$ divides both $N = n! + 1$ and $n!$, so it divides their difference, which is $1$. But no prime divides 1 (primes are at least 2). This is impossible.

So no such bound $n$ exists, and there are infinitely many primes. ∎

Euclid's original argument multiplies the primes themselves instead of all the numbers up to $n$. Using $n!$ gives the same contradiction and is a little simpler to write down.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `apply Set.infinite_of_not_bddAbove` then `rintro ⟨n, hn⟩`: a set of naturals is infinite if it has no upper bound; assume the bound `n` | `Set.infinite_of_not_bddAbove` |
| 2 | `Tau.exists_prime_factor.strong_induction (n.factorial + 1) hN`: the prime factor `p`, from this library's theorem | [Every number greater than 1 has a prime factor](../../../exists_prime_factor/) |
| 3 | `hn hp` gives `p ≤ n`, then `Nat.dvd_factorial` gives `p ∣ n!` | `Nat.dvd_factorial` |
| 4 | `(Nat.dvd_add_right h1).mp hpN` gives `p ∣ 1`, which contradicts `p > 1` | `Nat.dvd_add_right`, `Nat.dvd_one` |

Mathlib's own version is `Nat.infinite_setOfPred_prime`.

[View the Lean proof](Proof.lean)
