# Cauchy–Davenport theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [7 · Research](../../../../levels/level-7.md) · **Areas:** [Combinatorial structures](../../../../categories/combinatorial_structures.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If $A$ and $B$ are nonempty sets of remainders modulo a prime $p$, then the set of all sums $a + b$ has at least $\min(p,\ |A| + |B| - 1)$ elements.

$$
|A + B| \ \ge\ \min\big(p,\ |A| + |B| - 1\big), \qquad A + B = \{ a + b \bmod p : a \in A,\ b \in B \}.
$$

## What it means

We work in $\mathbb{Z}/p\mathbb{Z}$, the remainders $0, 1, \ldots, p - 1$ modulo $p$, added "around the clock". The **sumset** $A + B$ collects every sum of an element of $A$ and an element of $B$; $|A|$ is the number of elements of $A$.

- **The bound is the best possible.** For $A = \{0, 1, 2\}$ and $B = \{0, 1\}$ modulo 7, $A + B = \{0, 1, 2, 3\}$ has exactly $3 + 2 - 1 = 4$ elements. In general two runs of consecutive remainders give exactly $|A| + |B| - 1$ sums, until they wrap around and fill everything; that is why the minimum with $p$ appears.
- **A typical case.** For $A = \{0, 1, 3\}$ and $B = \{0, 2, 5\}$ modulo 7, $A + B = \{0, 1, 2, 3, 5, 6\}$ has 6 elements, at least $\min(7, 5) = 5$.
- **The prime matters.** Modulo 6, the sets $A = B = \{0, 2, 4\}$ give $A + B = \{0, 2, 4\}$, only 3 elements, below $\min(6, 5) = 5$. The even remainders form a smaller "closed" system inside $\mathbb{Z}/6\mathbb{Z}$; modulo a prime there is no such thing.

For ordinary integers the bound $|A + B| \ge |A| + |B| - 1$ is easy: if $a_1 < \cdots < a_k$ and $b_1 < \cdots < b_l$, then $a_1 + b_1 < a_2 + b_1 < \cdots < a_k + b_1 < a_k + b_2 < \cdots < a_k + b_l$ are $k + l - 1$ different sums. Modulo $p$ there is no order to use, and the proof needs a different idea.

![Sets of residues modulo 7: A = {0, 1, 3}, B = {0, 2, 5} and A + B; then one Davenport transform, A′ = {0, 1, 2, 3, 5} and B′ = {0}, whose sumset lies inside A + B.](figures/transform_mod7.svg)

## Why it matters

Augustin-Louis Cauchy proved the theorem in 1813 and used it to show that equations $Ax^2 + By^2 + C \equiv 0 \pmod p$ have solutions; Harold Davenport rediscovered it in 1935. It is the basic result of **additive combinatorics** about how sets grow under addition. It generalizes to all groups (with $p$ replaced by the size of the smallest nontrivial subgroup) and to all abelian groups (Kneser's theorem), and it gives a proof of the [Erdős–Ginzburg–Ziv theorem](../erdos_ginzburg_ziv/).

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Davenport transform](proofs/davenport_transform/) | Induction on $\lvert B \rvert$: replace $(A, B)$ by $(A \cup (B + c),\ \{ b \in B : b + c \in A \})$, which keeps $\lvert A \rvert + \lvert B \rvert$, makes $B$ smaller and does not enlarge $A + B$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ p : ℕ, p.Prime → ∀ A B : Finset (ZMod p), A.Nonempty → B.Nonempty →
    min p (A.card + B.card - 1) ≤ (A + B).card
```

Read in plain English:

- `∀ p : ℕ, p.Prime →` "for every prime number $p$",
- `∀ A B : Finset (ZMod p)` "and all finite sets $A$, $B$ of integers modulo $p$" (`ZMod p` is $\mathbb{Z}/p\mathbb{Z}$),
- `A.Nonempty → B.Nonempty →` "that are both nonempty",
- `min p (A.card + B.card - 1) ≤ (A + B).card` "the smaller of $p$ and $|A| + |B| - 1$ is at most the number of elements of $A + B$".

`A + B` is Mathlib's pointwise sum of sets, $\{a + b : a \in A,\ b \in B\}$. The subtraction $|A| + |B| - 1$ is between natural numbers, where $0 - 1 = 0$; it does no harm here, because $A$ and $B$ are nonempty, so $|A| + |B| \ge 2$. Without the nonempty conditions the statement would be false: if $B$ is empty, so is $A + B$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Erdős–Ginzburg–Ziv theorem](../erdos_ginzburg_ziv/README.md)
- **Wanted (not in the library yet):** Kneser's theorem: a lower bound for |A + B| in any abelian group, in terms of the stabilizer of A + B
- **Wanted (not in the library yet):** Erdős–Heilbronn conjecture (Dias da Silva–Hamidoune theorem): the sums a + a′ of two different elements of A ⊆ ℤ/pℤ take at least min(p, 2|A| − 3) values
- **Wanted (not in the library yet):** Cauchy–Davenport theorem in torsion-free groups and in ℤ: |A + B| ≥ |A| + |B| − 1
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Cauchy–Davenport theorem](https://en.wikipedia.org/wiki/Cauchy%E2%80%93Davenport_theorem): the statement, the generalization to all groups, Kneser's theorem, and the link to the Erdős–Ginzburg–Ziv theorem
- [PlanetMath: Cauchy-Davenport theorem](https://planetmath.org/cauchydavenporttheorem): the statement
- [Wheeler, *The Cauchy-Davenport Theorem for Finite Groups* (arXiv:1202.1816)](https://arxiv.org/abs/1202.1816): the history (Cauchy 1813, Davenport 1935) and Cauchy's application to $Ax^2 + By^2 + C \equiv 0 \pmod p$
- [Mathlib: `Combinatorics/Additive/CauchyDavenport.lean`](https://github.com/leanprover-community/mathlib4/blob/master/Mathlib/Combinatorics/Additive/CauchyDavenport.lean): the transform method of proof, the sharpness example with intervals, and the general version for groups
