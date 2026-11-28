# Twin prime conjecture

<!-- BEGIN GENERATED: badges -->
> **Statement only: not proven in this library.** Open problem. It is known that some gap between consecutive primes of at most 246 occurs infinitely often (Zhang, Maynard, Polymath, 2013–2014), but not that the gap 2 does.

**Level:** [7 · Research](../../../../levels/level-7.md) · **Areas:** [Elementary number theory](../../../../categories/elementary_number_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

There are infinitely many prime numbers $p$ such that $p + 2$ is also prime.

$$
\{\, p \in \mathbb{N} : p \text{ and } p + 2 \text{ are both prime} \,\} \text{ is infinite}
$$

## What it means

Two primes that differ by 2 are called **twin primes**. The first pairs are

$$
(3, 5),\ (5, 7),\ (11, 13),\ (17, 19),\ (29, 31),\ (41, 43),\ (59, 61),\ (71, 73),\ (101, 103),\ (107, 109),\ \ldots
$$

Primes cannot be closer than this, apart from 2 and 3: of any two numbers that differ by 1, one is even, and 2 is the only even prime. After $(3, 5)$, every twin pair has the form $(6k - 1, 6k + 1)$, with a multiple of 6 in the middle, for example $(29, 31)$ around 30. (Of $6k - 3$, $6k - 1$, $6k + 1$, $6k + 3$, the outer two are multiples of 3.)

![Number lines from 1 to 100 with every prime marked; the twin pairs (3, 5), (5, 7), (11, 13), (17, 19), (29, 31), (41, 43), (59, 61) and (71, 73) are joined by arches](figures/twin_primes.svg)

Up to 100 there are 8 twin pairs, but they thin out as the numbers grow, just as the primes themselves do. The conjecture says that they never stop: past any number, however large, there is another pair. This is a stronger claim than [there are infinitely many primes](../infinitely_many_primes/), which only says that primes never stop, not that they keep coming in close pairs.

## Why it matters

The twin prime conjecture is one of the best-known open questions about primes; it is the second of "Landau's problems", a famous list of unsolved problems on primes, and part of Hilbert's eighth problem. It asks how small the gaps between consecutive primes can be. On average the gap near a number $x$ is about $\ln x$, which grows; the conjecture says that the smallest possible gap, 2, still appears infinitely often. Work on it created **sieve methods**, now basic tools of number theory, starting with Viggo Brun's in 1915.

## What is known

None of the following proves the conjecture; it remains open.

- **Bounded gaps (proved):** in 2013 Yitang Zhang proved that some gap smaller than 70 million occurs between infinitely many pairs of consecutive primes. James Maynard (and independently Terence Tao) then found a simpler method, and the Polymath project lowered the bound to **246**: there are infinitely many pairs of consecutive primes at most 246 apart. The conjecture is the case where 246 is replaced by 2. (Several further improvements were claimed in 2026, but according to the source consulted none of them had been peer reviewed as of September 2026.)
- **Brun's theorem (proved, 1915):** the sum $\left(\frac13 + \frac15\right) + \left(\frac15 + \frac17\right) + \left(\frac1{11} + \frac1{13}\right) + \cdots$ over all twin pairs is finite. So twin primes are much rarer than primes, whose reciprocals add up to infinity. This does not decide whether there are finitely or infinitely many.
- **Numerical evidence:** twin pairs keep appearing as far as anyone has counted, and their number up to $x$ agrees well with the Hardy–Littlewood prediction (about a constant times $x / (\ln x)^2$) in a study of all pairs up to $4.35 \times 10^{15}$. Enormous twin pairs with hundreds of thousands of digits are known. Evidence like this cannot prove that the pairs never stop.

## Proofs

**None in this library.** This is a *statement-only* entry: the statement below is checked by Lean, but no Lean proof of it is given, because no proof is known. Nothing else in the library depends on it.

## The Lean statement

```lean
abbrev statement : Prop :=
  {p : ℕ | p.Prime ∧ (p + 2).Prime}.Infinite
```

Read in plain English:

- `{p : ℕ | p.Prime ∧ (p + 2).Prime}` "the set of natural numbers $p$ such that $p$ is prime and $p + 2$ is prime", that is, the smaller members of the twin pairs: $3, 5, 11, 17, 29, \ldots$
- `.Infinite` "is infinite" (Mathlib defines this as "not finite").

The same pattern, without `∧ (p + 2).Prime`, states [there are infinitely many primes](../infinitely_many_primes/) in this library. Counting the smaller member of each pair is the same as counting the pairs, since each pair has exactly one smaller member.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [There are infinitely many primes](../infinitely_many_primes/README.md)
- **Wanted (not in the library yet):** Brun's theorem: the sum of the reciprocals of the twin primes converges (1915)
- **Wanted (not in the library yet):** Zhang's theorem on bounded gaps between primes: some gap below 70 million occurs between infinitely many pairs of primes (2013)
- **Wanted (not in the library yet):** Polignac's conjecture: for every even k there are infinitely many pairs of consecutive primes that differ by k
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Twin Prime Conjecture](https://proofwiki.org/wiki/Twin_Prime_Conjecture): the statement, as Landau's second problem and part of Hilbert's eighth problem
- [Wikipedia: Twin prime](https://en.wikipedia.org/wiki/Twin_prime): the first pairs and the form $6k \pm 1$, Brun's theorem, Zhang's theorem and its improvement to 246 by Maynard and the Polymath project, and the numerical evidence
- [Wikipedia: Prime gap](https://en.wikipedia.org/wiki/Prime_gap): the history of the bounded-gaps results (Zhang, Polymath, Maynard), and the status in 2026 of later claimed improvements
