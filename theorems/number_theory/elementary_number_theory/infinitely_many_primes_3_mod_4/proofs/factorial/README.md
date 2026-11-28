# There are infinitely many primes of the form 4k + 3: Euclid-style proof with 4 · N! − 1

[← Back to the theorem](../../)

## Idea

Copy [Euclid's proof](../../../infinitely_many_primes/) that there are infinitely many primes, but use $4 \cdot N! - 1$ instead of $N! + 1$. This number leaves remainder 3 when divided by 4. A product of numbers of the form $4k + 1$ is again of the form $4k + 1$, so at least one prime factor $q$ of $4 \cdot N! - 1$ has the form $4k + 3$. If $q$ were at most $N$, it would divide $N!$, and so it would divide $4 \cdot N! - (4 \cdot N! - 1) = 1$, which is impossible. So there is such a prime beyond every $N$.

## Proof

1. **Reduce to "beyond every bound".** A set of natural numbers is infinite exactly when no number $N$ is at least as large as all its elements. So suppose, for contradiction, that every prime of the form $4k + 3$ is at most $N$.
2. **Key lemma: every number of the form $4k + 3$ has a prime factor of the form $4k + 3$.** By strong induction on the number $n$, with $n \equiv 3 \pmod 4$.
   - $n \geq 3$, so by [the existence of prime factors](../../../exists_prime_factor/) it has a prime factor $p$.
   - $n$ is odd, so $p \neq 2$, and $p$ is odd: $p \equiv 1$ or $p \equiv 3 \pmod 4$.
   - If $p \equiv 3 \pmod 4$, we are done.
   - If $p \equiv 1 \pmod 4$, write $n = p m$. Then $3 \equiv n = p m \equiv 1 \cdot m = m \pmod 4$, so $m$ is again of the form $4k + 3$, and $m < n$ because $p \geq 2$. By the induction hypothesis $m$ has a prime factor $q \equiv 3 \pmod 4$, and $q$ divides $n = p m$ too.
3. **Apply it to $M = 4 \cdot N! - 1$.** Since $N! \geq 1$, $M = 4(N! - 1) + 3$ leaves remainder 3 when divided by 4. By Step 2 it has a prime factor $q$ with $q \equiv 3 \pmod 4$. By our assumption, $q \leq N$, so $q$ is one of the factors of $N! = 1 \cdot 2 \cdots N$, and $q$ divides $4 \cdot N!$.
4. **Contradiction.** $q$ divides both $4 \cdot N!$ and $4 \cdot N! - 1$, so it divides their difference, $1$. But a prime is at least 2. So no such $N$ exists, and there are infinitely many primes of the form $4k + 3$. ∎

Example, $N = 4$: $M = 4 \cdot 24 - 1 = 95 = 5 \cdot 19$. If Step 2 first finds the factor $5$, of the form $4k + 1$, it moves on to $95 / 5 = 19$, which is prime and of the form $4k + 3$. And $19 > 4$.

The textbook proof (see the sources) multiplies the supposedly finitely many primes $p_1, \ldots, p_k$ of the form $4k + 3$ instead of taking $N!$: it uses $4 p_1 \cdots p_k - 1$. Using $N!$ avoids having to list those primes; both versions rest on the same lemma.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `apply Set.infinite_of_not_bddAbove`, then `rintro ⟨N, hN⟩`: `hN` says every prime with remainder 3 is at most `N` | `Set.infinite_of_not_bddAbove` |
| 2 | `exists_prime_factor_mod_four_eq_three`, by `Nat.strong_induction_on`: a prime factor `p` from the library's [`exists_prime_factor`](../../../exists_prime_factor/); `p ≠ 2` because `n` is odd; case split `p % 4 = 1 ∨ p % 4 = 3` (by `omega`); in the first case `n = p * m`, `Nat.mul_mod` gives `m % 4 = 3`, `m < p * m` by `nlinarith`, and the induction hypothesis applies to `m` | `Tau.exists_prime_factor.strong_induction`, `Nat.mul_mod`, `Dvd.dvd.mul_left` |
| 3 | `hM : (4 * N.factorial - 1) % 4 = 3` (by `omega`, using `N! > 0`); the lemma gives `q`; `hqN : q ≤ N` from `hN`; `h4 : q ∣ 4 * N.factorial` | `Nat.factorial_pos`, `Nat.dvd_factorial` |
| 4 | `h1 : q ∣ 4 * N! - (4 * N! - 1)`, rewritten to `q ∣ 1` (the subtraction is computed by `omega`); a prime is greater than 1 | `Nat.dvd_sub`, `Nat.dvd_one`, `Nat.Prime.one_lt` |

Mathlib proves the general Dirichlet theorem (`Nat.infinite_setOfPred_prime_and_eq_mod`) with analysis; the Lean proof here does not use it.

[View the Lean proof](Proof.lean)
