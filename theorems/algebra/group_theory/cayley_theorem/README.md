# Cayley's theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Group theory](../../../../categories/group_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Every group is a group of permutations: it is isomorphic to a subgroup of the group of all permutations of its own elements.

$$
G \hookrightarrow \operatorname{Sym}(G), \qquad g \mapsto (x \mapsto g x)
$$

## What it means

A **permutation** of a set is a way of rearranging its elements: a bijection from the set to itself. The permutations of a set $X$ form a group $\operatorname{Sym}(X)$, where the operation is "do one rearrangement, then the other" (composition).

Groups were first studied as collections of permutations, such as the rearrangements of the roots of an equation. The modern definition is abstract: a set with an operation obeying a few rules. Cayley's theorem says nothing is lost by the abstraction: every abstract group can be found inside some $\operatorname{Sym}(X)$, with $X$ the group itself.

The idea: each element $g$ acts on the group by multiplying from the left, $x \mapsto g x$. Example with the 4-hour clock $\{0, 1, 2, 3\}$ under addition modulo 4: adding 1 moves every hour one step forward, $0 \to 1 \to 2 \to 3 \to 0$; adding 2 swaps opposite hours, $0 \leftrightarrow 2$ and $1 \leftrightarrow 3$.

![For each g in the 4-hour clock, the permutation x ↦ g + x: the identity, one step forward, swapping opposite hours, one step back.](figures/left_multiplication.svg)

The four elements give four different permutations, and adding $g$ and then $h$ is the same rearrangement as adding $g + h$. So the clock group is copied faithfully into the 24 permutations of $\{0, 1, 2, 3\}$.

A map $f$ between groups is a **homomorphism** when it respects the operation, $f(g h) = f(g)\, f(h)$. It is **injective** (one-to-one) when different elements have different images. An injective homomorphism makes $G$ isomorphic to its image, which is a subgroup of the target.

## Why it matters

It shows that the abstract definition of a group describes exactly the same objects as the older idea of a group of permutations. In particular, every finite group with $n$ elements lives inside the symmetric group $S_n$ of permutations of $n$ objects, so in principle all finite groups can be found there. The idea of letting a group act on a set by permutations, here on itself, is the starting point of group actions, one of the main tools of group theory. Arthur Cayley introduced abstract groups in 1854, and this theorem is named after him.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Left multiplication](proofs/left_multiplication/) | Send $g$ to the permutation $x \mapsto g x$; it respects products by associativity and is one-to-one because $g \cdot 1 = g$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (G : Type) [Group G], ∃ f : G →* Equiv.Perm G, Function.Injective f
```

Read in plain English:

- `∀ (G : Type) [Group G],` "for every group `G`",
- `∃ f : G →* Equiv.Perm G,` "there is a group homomorphism `f` from `G` to the permutations of `G`". `Equiv.Perm G` is Mathlib's $\operatorname{Sym}(G)$: the bijections from `G` to itself, with composition as the operation. `→*` means a map that respects multiplication and sends 1 to 1,
- `Function.Injective f` "and `f` is injective: `f g = f h` only when `g = h`".

The textbook says "$G$ is isomorphic to a subgroup of $\operatorname{Sym}(G)$". The Lean statement says "there is an injective homomorphism $G \to \operatorname{Sym}(G)$". These are the same: the image of an injective homomorphism is a subgroup, and the homomorphism is an isomorphism onto it. The group may be infinite.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Wanted (not in the library yet):** Every finite group with n elements is isomorphic to a subgroup of the symmetric group Sₙ
- **Wanted (not in the library yet):** A group action of G on a set X is the same as a homomorphism from G to the permutations of X
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Cayley's Representation Theorem](https://proofwiki.org/wiki/Cayley%27s_Representation_Theorem): the statement, and the proof with the left regular representation
- [Wikipedia: Cayley's theorem](https://en.wikipedia.org/wiki/Cayley%27s_theorem): the statement, the proof with left multiplication, history
