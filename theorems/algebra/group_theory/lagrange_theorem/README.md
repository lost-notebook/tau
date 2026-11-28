# Lagrange's theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Group theory](../../../../categories/group_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

In a finite group, the number of elements of a subgroup divides the number of elements of the whole group.

$$
H \le G,\ G \text{ finite} \quad \Longrightarrow \quad |H| \text{ divides } |G|
$$

## What it means

A **group** is a set $G$ with an operation (written $g \cdot h$, or $g + h$ when it is addition) that is associative, has a neutral element $e$, and where every element $g$ has an inverse $g^{-1}$. A **subgroup** $H$ is a part of $G$ that is a group by itself: it contains $e$, and products and inverses of its elements stay in $H$. The **order** $|G|$ of a finite group is its number of elements.

Example: the 12 hours of a clock, $\{0, 1, \ldots, 11\}$, form a group under addition "modulo 12" (so $8 + 7 = 3$). The hours $H = \{0, 4, 8\}$ form a subgroup: $4 + 8 = 0$, $8 + 8 = 4$, and so on. It has 3 elements, and 3 divides 12. ✓

Lagrange's theorem says this always happens. So a group with 12 elements can have subgroups of 1, 2, 3, 4, 6 or 12 elements, but **never** of 5, 7, 8, 9, 10 or 11.

The reason is that $H$ can be "moved around" inside $G$. Adding 1 to every element of $H$ gives $1 + H = \{1, 5, 9\}$; adding 2 gives $\{2, 6, 10\}$; adding 3 gives $\{3, 7, 11\}$. These copies of $H$ are called **cosets**. They do not overlap, together they cover $G$, and each has exactly as many elements as $H$. So $G$ is cut into equal pieces of size $|H|$:

![The 12 hours split into the four cosets H = {0, 4, 8}, 1 + H, 2 + H and 3 + H, each with 3 elements: 12 = 4 · 3.](figures/cosets.svg)

The number of pieces is called the **index** of $H$ in $G$, written $[G : H]$. Here $|G| = [G : H] \cdot |H|$ reads $12 = 4 \cdot 3$.

The converse is false: a number that divides $|G|$ need not be the order of a subgroup. The group of rotations of a tetrahedron has 12 elements but no subgroup with 6.

## Why it matters

It is the first big theorem of group theory, and it restricts the structure of finite groups by pure counting. Applied to the subgroup of powers of one element $g$, it shows that $g^{|G|} = e$ for every $g$; for the group of invertible remainders modulo $n$ this is Euler's theorem, and for a prime $n$ it gives [Fermat's little theorem](../../../number_theory/elementary_number_theory/fermat_little_theorem/). It also shows that a group with a prime number of elements has no subgroups except the trivial ones. Lagrange found a version of it in 1771 while studying permutations of the roots of polynomial equations; the general statement for permutation groups was proved by Camille Jordan in 1861.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Counting cosets](proofs/cosets/) | The left cosets $gH$ split $G$ into disjoint pieces, each in bijection with $H$, so $\lvert G \rvert = (\text{number of cosets}) \cdot \lvert H \rvert$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (H : Subgroup G), Nat.card H ∣ Nat.card G
```

Read in plain English:

- `∀ (G : Type) [Group G] [Finite G]` "for every group `G` with finitely many elements",
- `(H : Subgroup G)` "and every subgroup `H` of `G`",
- `Nat.card H ∣ Nat.card G` "the number of elements of `H` divides the number of elements of `G`". `Nat.card` counts the elements of a type; `∣` (a vertical bar, not `|`) means "divides".

The group operation is written multiplicatively in Mathlib's `Group`, but the statement covers additive examples such as the clock too, since they can be written multiplicatively. The hypothesis `[Finite G]` matters for the meaning: Mathlib's `Nat.card` gives 0 for an infinite type, and every number divides 0, so without it the statement would still be true but would say nothing about infinite groups.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Used by:** [Euler's theorem](../../../number_theory/elementary_number_theory/euler_totient_theorem/README.md)
- **Related:** [Fermat's little theorem](../../../number_theory/elementary_number_theory/fermat_little_theorem/README.md) · [First isomorphism theorem for groups](../first_isomorphism_theorem/README.md)
- **Wanted (not in the library yet):** The order of an element of a finite group divides the order of the group
- **Wanted (not in the library yet):** Every group of prime order is cyclic
- **Wanted (not in the library yet):** Cauchy's theorem: if a prime p divides |G|, then G has an element of order p
- **Wanted (not in the library yet):** Sylow theorems
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Lagrange's Theorem (Group Theory)](https://proofwiki.org/wiki/Lagrange%27s_Theorem_(Group_Theory)): the statement, and the proof by left cosets
- [Wikipedia: Lagrange's theorem (group theory)](https://en.wikipedia.org/wiki/Lagrange%27s_theorem_(group_theory)): statement, the coset proof, applications to Fermat's and Euler's theorems, history
