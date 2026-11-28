# Dirichlet's theorem on primes in arithmetic progressions

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Analytic number theory](../../../../categories/analytic_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If $d \ge 1$ and $a$ have no common factor, then the arithmetic progression $a, a + d, a + 2d, a + 3d, \ldots$ contains infinitely many primes:

$$
\gcd(a, d) = 1 \quad \Longrightarrow \quad \text{there are infinitely many primes } p \equiv a \pmod d.
$$

## What it means

The condition $\gcd(a, d) = 1$ is necessary: if $a$ and $d$ share a factor $g > 1$, every term $a + n d$ is divisible by $g$, so at most one term (namely $g$ itself) can be prime. Dirichlet's theorem says that apart from this obstruction, every progression contains infinitely many primes.

Example, $d = 10$: a prime's last digit is its remainder modulo 10. The remainders coprime to 10 are 1, 3, 7 and 9, and each of these classes contains infinitely many primes, while the classes 0, 2, 4, 5, 6, 8 contain only the primes 2 and 5:

| Last digit $a$ | First primes $p \equiv a \pmod{10}$ | How many below 1000 | How many below 10 000 |
|---|---|---|---|
| 1 | 11, 31, 41, 61, 71, 101, … | 40 | 306 |
| 3 | 3, 13, 23, 43, 53, 73, … | 42 | 310 |
| 7 | 7, 17, 37, 47, 67, 97, … | 46 | 308 |
| 9 | 19, 29, 59, 79, 89, 109, … | 38 | 303 |
| 0, 2, 4, 5, 6, 8 | only 2 and 5 | 2 | 2 |

The counts are close to each other. A stronger form of the theorem says that, in the long run, the primes are shared equally among the $\varphi(d)$ classes coprime to $d$ ($\varphi$ is Euler's totient function; here $\varphi(10) = 4$), but the statement here only claims that each class is infinite.

Special cases have short proofs: $d = 1$ (or $d = 2$, $a = 1$) is [Euclid's theorem](../../elementary_number_theory/infinitely_many_primes/), and $d = 4$, $a = 3$ is the theorem on [primes of the form 4k + 3](../../elementary_number_theory/infinitely_many_primes_3_mod_4/). The general case needs a new idea.

## Why it matters

Dirichlet's proof (1837) introduced the tools that started analytic number theory: characters, which separate the residue classes, and L-functions, which carry the primes of each class into the analysis of a complex function, extending Euler's use of the zeta function to show that there are infinitely many primes. The statement had been conjectured earlier (by Legendre, and as Gauss noted), and Euler stated the case $a = 1$. Dirichlet characters and L-functions are now everywhere in number theory, and the theorem was later generalized to the Chebotarev density theorem of algebraic number theory. An elementary proof, without complex analysis, was found by Selberg in 1949.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Dirichlet L-functions](proofs/dirichlet_l_functions/) | Characters single out the class $a$; the L-functions of the non-trivial characters do not vanish at $s = 1$, so the sum of $\log p / p$ over the primes $p \equiv a$ diverges | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ a d : ℕ, 1 ≤ d → Nat.Coprime a d → {p : ℕ | p.Prime ∧ p % d = a % d}.Infinite
```

Read in plain English:

- `∀ a d : ℕ, 1 ≤ d →` "for all natural numbers $a$ and $d$ with $d \ge 1$",
- `Nat.Coprime a d →` "if $\gcd(a, d) = 1$",
- `{p : ℕ | p.Prime ∧ p % d = a % d}` "the set of primes $p$ that leave the same remainder as $a$ when divided by $d$", that is, $p \equiv a \pmod d$,
- `.Infinite` "is infinite".

The statement does not require $a < d$: only the remainder of $a$ matters. It does not say that the primes are $\ge a$ (the progression is $a, a + d, \ldots$ in the textbook form), but an infinite set of primes contains infinitely many above any bound, so this is the same. With $d = 1$ every number is coprime to $d$ and the statement says that there are infinitely many primes; $a = 0$ is only coprime to $d = 1$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Generalizes:** [There are infinitely many primes](../../elementary_number_theory/infinitely_many_primes/README.md) · [There are infinitely many primes of the form 4k + 3](../../elementary_number_theory/infinitely_many_primes_3_mod_4/README.md)
- **Related:** [Riemann hypothesis](../riemann_hypothesis/README.md)
- **Wanted (not in the library yet):** Orthogonality of Dirichlet characters: summing χ(a)⁻¹χ(n) over the characters modulo d picks out n ≡ a (mod d)
- **Wanted (not in the library yet):** The L-function of a non-trivial Dirichlet character does not vanish at s = 1
- **Wanted (not in the library yet):** The sum of 1/p over the primes p ≡ a (mod d) diverges, and the primes are evenly distributed among the φ(d) classes
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Dirichlet's theorem on arithmetic progressions](https://en.wikipedia.org/wiki/Dirichlet%27s_theorem_on_arithmetic_progressions): the statement, examples, stronger forms, the idea of the proof, history
- [Wikipedia: Dirichlet L-function](https://en.wikipedia.org/wiki/Dirichlet_L-function): L-functions, Euler products, the pole and the non-vanishing at $s = 1$
- [Wikipedia: Dirichlet character](https://en.wikipedia.org/wiki/Dirichlet_character): characters and their orthogonality
- [MathWorld: Dirichlet's Theorem](https://mathworld.wolfram.com/DirichletsTheorem.html): the statement and history
