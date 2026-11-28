# Cantor's theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [5 · Upper undergraduate](../../../../levels/level-5.md) · **Areas:** [Set theory](../../../../categories/set_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

No function from a set $A$ to the set of all subsets of $A$ can reach every subset: some subset is always left out.

$$
\text{for every } f : A \to \mathcal{P}(A), \text{ there is a subset } D \subseteq A \text{ with } f(x) \neq D \text{ for all } x \in A
$$

## What it means

The **power set** $\mathcal{P}(A)$ of a set $A$ is the set of all its subsets. For $A = \{1, 2, 3\}$ it has $2^3 = 8$ members: $\emptyset, \{1\}, \{2\}, \{3\}, \{1, 2\}, \{1, 3\}, \{2, 3\}, \{1, 2, 3\}$.

A function $f : A \to \mathcal{P}(A)$ gives each element $x$ of $A$ a subset $f(x)$. It is **onto** (surjective) if every subset of $A$ is $f(x)$ for some $x$. The theorem says this never happens. For a finite set it is no surprise, because a set with $n$ elements has $2^n > n$ subsets (see [A set with n elements has 2ⁿ subsets](../card_powerset/)). The point is that it holds for **infinite** sets too, where counting doesn't help.

The proof builds the missing subset directly. Call $x$ **outside its own set** if $x \notin f(x)$, and let

$$
D = \{\, x \in A : x \notin f(x) \,\}.
$$

Then $D$ can't be $f(a)$ for any $a$: if it were, then $a$ would be in $D$ exactly when $a$ is not in $f(a) = D$, which is impossible.

Example with $A = \{1, 2, 3, 4\}$ and $f(1) = \{1, 2\}$, $f(2) = \{3, 4\}$, $f(3) = \{1, 3\}$, $f(4) = \emptyset$. Here $1 \in f(1)$, $2 \notin f(2)$, $3 \in f(3)$ and $4 \notin f(4)$, so $D = \{2, 4\}$, and indeed no $f(x)$ equals $\{2, 4\}$. In the table, $D$ is the diagonal with every entry flipped:

![A table of the sets f(1) to f(4) with the diagonal highlighted; flipping the diagonal gives D = {2, 4}, which is not a row.](figures/diagonal_set.svg)

An infinite example: on the natural numbers, let $f(n) = \{0, 1, \ldots, n\}$. Every $n$ is in its own set, so $D = \emptyset$, and indeed the empty set is not any $f(n)$.

## Why it matters

The theorem says that every set is strictly smaller than its power set (each $x$ can be sent to $\{x\}$, but nothing can be onto). So there is no largest infinity: $\mathbb{N}$, $\mathcal{P}(\mathbb{N})$, $\mathcal{P}(\mathcal{P}(\mathbb{N}))$, … get bigger and bigger. Since $\mathcal{P}(\mathbb{N})$ has the same size as the real numbers, it gives another proof that the [real numbers are uncountable](../reals_uncountable/). Georg Cantor published the argument in 1891. With $f$ the identity it becomes Russell's paradox, and the same "diagonal" idea is behind Gödel's incompleteness theorems and the unsolvability of the halting problem.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Diagonal set proof](proofs/diagonal_set/) | The set $D$ of all $x$ with $x \notin f(x)$ differs from every $f(a)$ at the element $a$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (α : Type) (f : α → Set α), ¬ Function.Surjective f
```

Read in plain English:

- `∀ (α : Type)` "for every type `α`". A type is Lean's version of a set of objects; `α` plays the role of $A$,
- `(f : α → Set α)` "and every function `f` that sends each element of `α` to a set of elements of `α`". `Set α` is the type of all subsets of `α`, the power set $\mathcal{P}(A)$,
- `¬ Function.Surjective f` "it is not the case that `f` is surjective". `Function.Surjective f` means: every `s : Set α` equals `f x` for some `x`.

`Type` is the lowest **universe** of Lean's types. It contains all the usual sets of mathematics (natural numbers, real numbers, their subsets and functions), so the statement covers every set an ordinary proof would use. The same proof works word for word in higher universes.

The statement allows `α` to be empty. Then there is exactly one function into `Set α`, and it is not onto: the only subset, $\emptyset$, is not hit because there are no elements to send to it.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [A set with n elements has 2ⁿ subsets](../card_powerset/README.md) · [The real numbers are uncountable](../reals_uncountable/README.md)
- **Wanted (not in the library yet):** Every set is strictly smaller than its power set: x ↦ {x} is one-to-one, but no map is a bijection
- **Wanted (not in the library yet):** Russell's paradox: there is no set of all sets that are not members of themselves
- **Wanted (not in the library yet):** Schröder–Bernstein theorem: one-to-one maps A → B and B → A give a bijection between A and B
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Cantor's Theorem](https://proofwiki.org/wiki/Cantor%27s_Theorem): statement and the proof with the set of all $x$ with $x \notin f(x)$
- [Wikipedia: Cantor's theorem](https://en.wikipedia.org/wiki/Cantor%27s_theorem): statement, the diagonal set and its table picture, the comparison of sizes, the link to Russell's paradox, history
