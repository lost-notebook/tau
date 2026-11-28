# Sylow theorems

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Group theory](../../../../categories/group_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Let $G$ be a finite group and $p$ a prime, and write $|G| = p^k m$ with $p$ not dividing $m$. Then $G$ has subgroups of every order $p^n$ that divides $|G|$; the largest ones, of order $p^k$, are all conjugate to each other; and their number $n_p$ satisfies

$$
n_p \equiv 1 \pmod p \qquad \text{and} \qquad n_p \text{ divides } m.
$$

## What it means

[Lagrange's theorem](../lagrange_theorem/) says that the order (number of elements) of a subgroup divides the order of the group. The converse is false in general: a group with 12 elements need not have a subgroup with 6. The Sylow theorems give the converse for **powers of a prime**.

A **Sylow $p$-subgroup** of $G$ is a subgroup with $p^k$ elements, where $p^k$ is the largest power of $p$ that divides $|G|$. Two subgroups $P$ and $Q$ are **conjugate** if $Q = g P g^{-1} = \{ g x g^{-1} : x \in P \}$ for some $g \in G$. Conjugate subgroups are copies of each other inside $G$: the map $x \mapsto g x g^{-1}$ is an isomorphism from $P$ to $Q$.

The theorem has four parts:

1. **Existence.** For every $p^n$ that divides $|G|$, there is a subgroup with exactly $p^n$ elements. With $n = k$ this gives a Sylow $p$-subgroup.
2. **Conjugacy.** Any two Sylow $p$-subgroups are conjugate.
3. **Counting.** The number $n_p$ of Sylow $p$-subgroups leaves remainder 1 when divided by $p$.
4. **Divisibility.** $n_p$ divides $m = |G| / p^k$.

Example: the six symmetries of an equilateral triangle form a group with $6 = 2 \cdot 3$ elements: the identity $e$, two rotations $r$ and $r^2$ (by 120° and 240°), and three reflections $s_1, s_2, s_3$, one in each mirror line.

![The six symmetries of a triangle. The three mirror lines give the three Sylow 2-subgroups {e, s1}, {e, s2}, {e, s3}; the rotation r carries one mirror to the next, which makes them conjugate. The rotations {e, r, r²} form the only Sylow 3-subgroup.](figures/triangle_symmetries.svg)

| $p$ | $p^k$ | $m$ | Sylow $p$-subgroups | $n_p$ | $n_p \equiv 1 \pmod p$? | $n_p$ divides $m$? |
|---|---|---|---|---|---|---|
| 2 | 2 | 3 | $\{e, s_1\}$, $\{e, s_2\}$, $\{e, s_3\}$ | 3 | $3 = 1 + 2$ ✓ | 3 divides 3 ✓ |
| 3 | 3 | 2 | $\{e, r, r^2\}$ | 1 | ✓ | 1 divides 2 ✓ |

The three Sylow 2-subgroups are conjugate: turning the triangle back by $r^{-1}$, reflecting in mirror 1, and turning forward by $r$ is the reflection in mirror 2, so $r s_1 r^{-1} = s_2$ and $r \{e, s_1\} r^{-1} = \{e, s_2\}$.

## Why it matters

The Sylow theorems are the main tool for working out what a finite group of a given order can look like. For example, in a group of order $15 = 3 \cdot 5$, the number $n_3$ divides 5 and is $\equiv 1 \pmod 3$, so $n_3 = 1$; in the same way $n_5 = 1$; from this one shows that every group of order 15 is cyclic. Counting Sylow subgroups in this way is the standard first step in sorting out the groups of a given order, and in showing that no group of a given order is simple (has no normal subgroups except the trivial ones). Ludwig Sylow published the theorems in 1872; the case $n = 1$ of Part 1, an element of order $p$ whenever $p$ divides $|G|$, is Cauchy's earlier theorem.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Actions of $p$-groups](proofs/p_group_actions/) | When a group of order $p^n$ acts on a finite set, the number of elements is congruent modulo $p$ to the number of fixed points; applied to cosets and to the set of Sylow subgroups | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (p : ℕ), p.Prime →
    (∀ n : ℕ, p ^ n ∣ Nat.card G → ∃ H : Subgroup G, Nat.card H = p ^ n) ∧
    (∀ P Q : Subgroup G, Nat.card P = p ^ (Nat.card G).factorization p →
      Nat.card Q = p ^ (Nat.card G).factorization p →
      ∃ g : G, ∀ x : G, x ∈ Q ↔ g⁻¹ * x * g ∈ P) ∧
    Nat.card {P : Subgroup G // Nat.card P = p ^ (Nat.card G).factorization p} ≡ 1 [MOD p] ∧
    Nat.card {P : Subgroup G // Nat.card P = p ^ (Nat.card G).factorization p} ∣
      Nat.card G / p ^ (Nat.card G).factorization p
```

Read in plain English:

- `∀ (G : Type) [Group G] [Finite G] (p : ℕ), p.Prime →` "for every finite group `G` and every prime number `p`",
- `Nat.card G` is the number of elements of `G`, and `(Nat.card G).factorization p` is the exponent $k$ of $p$ in it, so `p ^ (Nat.card G).factorization p` is $p^k$, the largest power of $p$ dividing $|G|$. A subgroup with that many elements is a Sylow $p$-subgroup,
- Part 1, `∀ n : ℕ, p ^ n ∣ Nat.card G → ∃ H : Subgroup G, Nat.card H = p ^ n`: "for every $n$ with $p^n$ dividing $|G|$, some subgroup $H$ has $p^n$ elements",
- Part 2: "if $P$ and $Q$ both have $p^k$ elements, there is a $g$ such that $x \in Q$ exactly when $g^{-1} x g \in P$". The condition $g^{-1} x g \in P$ says $x = g y g^{-1}$ for some $y \in P$, so this is $Q = g P g^{-1}$,
- Part 3: `{P : Subgroup G // Nat.card P = p ^ …}` is the set of subgroups with $p^k$ elements, `Nat.card` of it is $n_p$, and `≡ 1 [MOD p]` says $n_p \equiv 1 \pmod p$,
- Part 4: $n_p$ divides `Nat.card G / p ^ …`, which is $m = |G| / p^k$. The division is between natural numbers, but it has no remainder because $p^k$ divides $|G|$.

Part 1 is stated for every $p^n$ dividing $|G|$, not only for $p^k$; it includes Cauchy's theorem ($n = 1$). For a prime $p$ that does not divide $|G|$ the statement still holds and says little: $k = 0$, the only Sylow $p$-subgroup is $\{e\}$, and $n_p = 1$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Lagrange's theorem](../lagrange_theorem/README.md)
- **Wanted (not in the library yet):** Cauchy's theorem: if a prime p divides |G|, then G has an element of order p
- **Wanted (not in the library yet):** Fixed point congruence: if a group of order pⁿ acts on a finite set X, then |X| is congruent modulo p to the number of fixed points
- **Wanted (not in the library yet):** Every group of order 15 is cyclic
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Sylow theorems](https://en.wikipedia.org/wiki/Sylow_theorems): the statements, the fixed point lemma and the proofs by group actions, examples, history
- [ProofWiki: Sylow Theorems](https://proofwiki.org/wiki/Sylow_Theorems): the statements, numbered as five theorems, and the date of publication
