# There are infinitely many primes of the form 4k + 3

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

There are infinitely many prime numbers that leave remainder 3 when divided by 4.

$$
\{\, p \text{ prime} : p = 4k + 3 \text{ for some } k \geq 0 \,\} \text{ is infinite}
$$

## What it means

Every odd number leaves remainder 1 or 3 when divided by 4, so every prime except 2 has the form $4k + 1$ or $4k + 3$. The primes of the form $4k + 3$ start like this:

$$
3,\ 7,\ 11,\ 19,\ 23,\ 31,\ 43,\ 47,\ 59,\ 67,\ 71,\ 79,\ 83,\ \ldots
$$

The theorem says that this list never ends. It is a strengthening of [Euclid's theorem](../infinitely_many_primes/) that there are infinitely many primes, and the proof copies Euclid's idea with one twist.

The twist is a fact about remainders: multiplying numbers of the form $4k + 1$ always gives a number of the form $4k + 1$, because
$$(4a + 1)(4b + 1) = 4(4ab + a + b) + 1.$$
So a number of the form $4k + 3$, such as $95 = 4 \cdot 23 + 3$, cannot have only prime factors of the form $4k + 1$: one of them must be of the form $4k + 3$. Indeed $95 = 5 \cdot 19$, and $19 = 4 \cdot 4 + 3$.

The proof uses the numbers $4 \cdot N! - 1$, which all leave remainder 3 when divided by 4. Each has a prime factor of the form $4k + 3$, and that factor is bigger than $N$:

| $N$ | $4 \cdot N! - 1$ | factored | prime factor of the form $4k + 3$ |
|---|---|---|---|
| 1 | 3 | 3 | 3 |
| 2 | 7 | 7 | 7 |
| 3 | 23 | 23 | 23 |
| 4 | 95 | 5 · 19 | 19 |
| 5 | 479 | 479 | 479 |
| 7 | 20159 | 19 · 1061 | 19 |

## Why it matters

It is the simplest case of **Dirichlet's theorem** (1837): if $a$ and $d$ have no common factor, there are infinitely many primes of the form $dk + a$. Dirichlet's proof needs analysis, but some special cases, like this one, have short proofs in the style of Euclid. The same argument does not work for $4k + 1$, since a product of numbers of the form $4k + 3$ can be of the form $4k + 1$ ($3 \cdot 7 = 21$); that case needs a different idea.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Euclid-style proof with $4 \cdot N! - 1$](proofs/factorial/) | A number $4k + 3$ has a prime factor $4k + 3$ (otherwise it would be $4k + 1$); for $4 \cdot N! - 1$ that prime factor is bigger than $N$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  {p : ℕ | p.Prime ∧ p % 4 = 3}.Infinite
```

Read in plain English:

- `{p : ℕ | p.Prime ∧ p % 4 = 3}` "the set of natural numbers `p` that are prime and leave remainder 3 when divided by 4" (`%` is the remainder),
- `.Infinite` "is infinite" (Mathlib's `Set.Infinite`: not a finite set).

"Remainder 3" is the same as "of the form $4k + 3$ for some natural number $k$", and also the same as "of the form $4n - 1$ for some $n \geq 1$", as some books write it.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Builds on:** [Every number greater than 1 has a prime factor](../exists_prime_factor/README.md)
- **Generalized by:** [Dirichlet's theorem on primes in arithmetic progressions](../../analytic_number_theory/dirichlet_primes_in_ap/README.md)
- **Related:** [Fermat's theorem on sums of two squares](../../diophantine_equations/fermat_two_squares/README.md) · [There are infinitely many primes](../infinitely_many_primes/README.md)
- **Wanted (not in the library yet):** There are infinitely many primes of the form 4k + 1
- **Wanted (not in the library yet):** There are infinitely many primes of the form 6k + 5
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Infinite Number of Primes of form 4n − 1](https://proofwiki.org/wiki/Infinite_Number_of_Primes_of_form_4n_-_1): the statement and the proof with $4 p_1 \cdots p_k - 1$
- [Wikipedia: Dirichlet's theorem on arithmetic progressions](https://en.wikipedia.org/wiki/Dirichlet%27s_theorem_on_arithmetic_progressions): the list of primes $4n + 3$, the Euclid-style proof, and Dirichlet's general theorem
