# The pigeonhole principle

<!-- BEGIN GENERATED: badges -->
**Level:** [3 · Pre-university](../../../../levels/level-3.md) · **Areas:** [Counting](../../../../categories/enumerative_combinatorics.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If more than $m$ objects are put into $m$ boxes, at least one box contains two or more objects.

In the language of functions: if $A$ and $B$ are finite sets with $|A| > |B|$, then every function $f : A \to B$ sends two different elements to the same place: there are $x \neq y$ in $A$ with $f(x) = f(y)$.

## What it means

Picture pigeons flying into pigeonholes. With 5 pigeons and only 4 holes, however they choose, some hole ends up with at least two pigeons:

![Five pigeons sent to four holes; hole B receives pigeons 2 and 4.](figures/pigeonholes.svg)

Here the pigeons are the elements of $A$, the holes are the elements of $B$, and $f$ says which hole each pigeon goes to.

The principle says that some box gets two objects, but not which one. That is typical: it proves that something exists without finding it. Some examples:

- Among any 13 people, two were born in the same month (13 people, 12 months).
- In any group of 367 people, two share a birthday (at most 366 possible birthdays).
- Pick any 6 whole numbers. Two of them leave the same remainder when divided by 5, so their difference is a multiple of 5 (6 numbers, 5 possible remainders).
- London has more people than any human head has hairs, so two Londoners have exactly the same number of hairs.

## Why it matters

The principle looks too obvious to be useful, but it is one of the most powerful tools in combinatorics and number theory, and many olympiad problems are solved by finding the right "pigeons" and "holes". In computer science it explains why hashing, which files a huge number of possible inputs into a fixed number of slots, can never avoid collisions. The idea appears in print as early as 1622, and it is often called Dirichlet's box (or drawer) principle after Dirichlet's 1834 use of it.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Counting the occupied boxes](proofs/counting_images/) | If no box had two objects, the occupied boxes would be as many as the objects, which is more than the number of boxes | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (α β : Type) [Fintype α] [Fintype β] (f : α → β),
    Fintype.card β < Fintype.card α → ∃ x y : α, x ≠ y ∧ f x = f y
```

Read in plain English:

- `∀ (α β : Type)` "for any two types `α` and `β`" (think of `α` as the set of pigeons and `β` as the set of holes),
- `[Fintype α] [Fintype β]` "both finite",
- `(f : α → β)` "and any function `f` from `α` to `β`" (which hole each pigeon goes to),
- `Fintype.card β < Fintype.card α →` "if `β` has fewer elements than `α`",
- `∃ x y : α, x ≠ y ∧ f x = f y` "then there are two elements `x` and `y` of `α` that are different but are sent to the same element".

The objects are "different" in the sense of being different elements of `α`, so they are counted correctly even if they look alike. Both sets may be empty: if `α` is empty, the hypothesis `card β < 0` can't hold, and the statement says nothing, as it should.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Used by:** [Fermat's theorem on sums of two squares](../../../number_theory/diophantine_equations/fermat_two_squares/README.md)
- **Related:** [Erdős–Ginzburg–Ziv theorem](../../combinatorial_structures/erdos_ginzburg_ziv/README.md) · [Hall's marriage theorem](../../combinatorial_structures/hall_marriage_theorem/README.md)
- **Wanted (not in the library yet):** Generalized pigeonhole principle: if n objects are put into k boxes, some box holds at least ⌈n/k⌉ of them
- **Wanted (not in the library yet):** Infinite pigeonhole principle: infinitely many objects in finitely many boxes put infinitely many in one box
- **Wanted (not in the library yet):** Dirichlet's approximation theorem (proved with the pigeonhole principle)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Dirichlet's Box Principle/Corollary](https://proofwiki.org/wiki/Dirichlet%27s_Box_Principle/Corollary): statement, and its other names
- [Wikipedia: Pigeonhole principle](https://en.wikipedia.org/wiki/Pigeonhole_principle): statement, the version with functions, examples, history
