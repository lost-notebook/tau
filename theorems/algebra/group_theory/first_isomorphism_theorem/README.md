# First isomorphism theorem for groups

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Group theory](../../../../categories/group_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For every group homomorphism $\varphi : G \to H$, the quotient of $G$ by the kernel of $\varphi$ is isomorphic to the image of $\varphi$.

$$
G / \ker \varphi \;\cong\; \operatorname{im} \varphi, \qquad g \ker\varphi \mapsto \varphi(g)
$$

## What it means

A **homomorphism** $\varphi : G \to H$ is a map between groups that respects the operation: $\varphi(g g') = \varphi(g)\, \varphi(g')$. Its **kernel** $\ker \varphi$ is the set of elements sent to the neutral element $1$ of $H$, and its **image** $\operatorname{im} \varphi$ is the set of all values $\varphi(g)$, a subgroup of $H$.

The kernel $K = \ker \varphi$ cuts $G$ into **cosets** $gK = \{g k : k \in K\}$, as in [Lagrange's theorem](../lagrange_theorem/). The **quotient group** $G/K$ is the set of these cosets, multiplied by $(gK)(g'K) = (g g')K$. (This works because a kernel is a *normal* subgroup.)

The theorem says: $\varphi$ takes the same value on all elements of one coset, and different values on different cosets. So the cosets and the values match one to one, and the matching respects multiplication. A homomorphism "forgets" exactly the kernel, and nothing else.

Example: on the 12-hour clock $\{0, 1, \ldots, 11\}$ with addition modulo 12, let $\varphi(x) = 3x$ (modulo 12). It is a homomorphism, since $3(x + y) = 3x + 3y$. Its kernel is $\{0, 4, 8\}$ (the $x$ with $3x$ a multiple of 12), and its image is $\{0, 3, 6, 9\}$. The four cosets of the kernel go to the four values:

![The map x ↦ 3x on the 12-hour clock: the cosets {0, 4, 8}, {1, 5, 9}, {2, 6, 10}, {3, 7, 11} of the kernel go to the values 0, 3, 6, 9.](figures/induced_map.svg)

Counting elements, the theorem gives $|G| = |\ker\varphi| \cdot |\operatorname{im}\varphi|$ for a finite group, here $12 = 3 \cdot 4$.

## Why it matters

It is the basic tool for recognizing quotient groups: to understand $G/N$, find a homomorphism out of $G$ whose kernel is $N$ and look at its image. For example, the map "remainder modulo $n$" from the integers onto the clock with $n$ hours has kernel the multiples of $n$, so $\mathbb{Z}/n\mathbb{Z}$ is that clock. Versions of the same theorem hold for rings, vector spaces and modules. The isomorphism theorems were stated in this general form by Emmy Noether in 1927.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Induced map](proofs/induced_map/) | The map $gK \mapsto \varphi(g)$ is well defined, a homomorphism, one-to-one, and onto the image | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (G H : Type) [Group G] [Group H] (φ : G →* H), Nonempty (G ⧸ φ.ker ≃* φ.range)
```

Read in plain English:

- `∀ (G H : Type) [Group G] [Group H]` "for all groups `G` and `H`",
- `(φ : G →* H)` "and every group homomorphism `φ` from `G` to `H`",
- `G ⧸ φ.ker` "the quotient group of `G` by the kernel of `φ`". Mathlib proves that the kernel is a normal subgroup, so this quotient is a group,
- `φ.range` "the image of `φ`", as a subgroup of `H` (and so a group itself),
- `Nonempty (… ≃* …)` "there is a group isomorphism between them". `≃*` is a bijection that respects multiplication; `Nonempty` says that at least one exists.

The statement only asserts that an isomorphism exists. The textbook adds that it is the map $g \ker\varphi \mapsto \varphi(g)$; the proof below builds exactly this map.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Fundamental theorem of Galois theory](../../field_theory/fundamental_theorem_of_galois_theory/README.md) · [Lagrange's theorem](../lagrange_theorem/README.md)
- **Wanted (not in the library yet):** The kernel of a group homomorphism is a normal subgroup
- **Wanted (not in the library yet):** Second and third isomorphism theorems for groups
- **Wanted (not in the library yet):** First isomorphism theorem for rings: R/ker φ ≅ im φ
- **Wanted (not in the library yet):** Rank–nullity theorem for linear maps
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: First Isomorphism Theorem for Groups](https://proofwiki.org/wiki/First_Isomorphism_Theorem_for_Groups): the statement and the proof with the induced map
- [Wikipedia: Isomorphism theorems](https://en.wikipedia.org/wiki/Isomorphism_theorems): the statement (Theorem A for groups) and its history
