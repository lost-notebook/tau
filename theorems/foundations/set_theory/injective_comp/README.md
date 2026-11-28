# The composition of one-to-one functions is one-to-one

<!-- BEGIN GENERATED: badges -->
**Level:** [0 · Foundations](../../../../levels/level-0.md) · **Areas:** [Set theory](../../../../categories/set_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If $f$ is a one-to-one function from a set $A$ to a set $B$, and $g$ is a one-to-one function from $B$ to a set $C$, then doing $f$ first and $g$ second is also a one-to-one function from $A$ to $C$.

$$
f \text{ injective and } g \text{ injective} \implies g \circ f \text{ injective}
$$

## What it means

A function is **one-to-one** (or **injective**) if different inputs always give different outputs. Equivalently: if two inputs give the same output, they were the same input.

The **composition** $g \circ f$ (read "$g$ after $f$") is the function that takes $x$, applies $f$, then applies $g$ to the result: $(g \circ f)(x) = g(f(x))$.

Example: $f(x) = x + 1$ and $g(x) = 2x$ on the whole numbers are both one-to-one. Their composition is $g(f(x)) = 2(x + 1) = 2x + 2$, and it is one-to-one too: different $x$ give different $2x + 2$.

![Three sets α, β, γ. Arrows f go from α to β and arrows g from β to γ. No two arrows of either function land on the same point, so following f then g never merges two points.](figures/composition.svg)

If neither step ever merges two points, then doing both steps can't merge two points either.

## Why it matters

One-to-one functions are how mathematicians compare the sizes of sets: "$A$ is no bigger than $B$" means there is a one-to-one function from $A$ to $B$. This theorem shows the comparison chains together: if $A$ is no bigger than $B$ and $B$ is no bigger than $C$, then $A$ is no bigger than $C$. It is used constantly in set theory, algebra and counting.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Direct proof](proofs/direct/) | Take two inputs with the same output, and peel off $g$, then $f$ | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (α β γ : Type) (f : α → β) (g : β → γ),
    Function.Injective f → Function.Injective g → Function.Injective (g ∘ f)
```

Read in plain English:

- `∀ (α β γ : Type)` "for any three types" (Lean's version of sets; each `x : α` is an element of `α`),
- `(f : α → β) (g : β → γ)` "and any functions `f` from `α` to `β` and `g` from `β` to `γ`",
- `Function.Injective f →` "if `f` is one-to-one, then",
- `Function.Injective g →` "if `g` is one-to-one, then",
- `Function.Injective (g ∘ f)` "the composition `g ∘ f` is one-to-one".

In Mathlib, `Function.Injective f` is defined as: for all `x` and `y`, if `f x = f y` then `x = y`. Lean writes function application without brackets, so `f x` means $f(x)$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Wanted (not in the library yet):** The composition of two onto (surjective) functions is onto
- **Wanted (not in the library yet):** The composition of two bijections is a bijection
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Composite of Injections is Injection](https://proofwiki.org/wiki/Composite_of_Injections_is_Injection): statement and proof
- [Wikipedia: Injective function](https://en.wikipedia.org/wiki/Injective_function): definition and examples
