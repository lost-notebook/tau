# Cantor's theorem: diagonal set proof

[← Back to the theorem](../../)

## Idea

From the function $f$, build a subset that disagrees with each $f(x)$ about the element $x$ itself: put $x$ in it exactly when $x$ is **not** in $f(x)$. This set $D$ differs from $f(a)$ for every $a$, so $f$ misses it.

![Flipping the diagonal of the table of f gives the set D, which differs from every row.](../../figures/diagonal_set.svg)

## Proof

Let $A$ be a set and $f : A \to \mathcal{P}(A)$ a function. Suppose, for a contradiction, that $f$ is onto.

1. **The diagonal set.** Let $D = \{\, x \in A : x \notin f(x) \,\}$. It is a subset of $A$, so it belongs to $\mathcal{P}(A)$.
2. **$D$ would be a value of $f$.** Since $f$ is onto, $D = f(a)$ for some $a \in A$.
3. **Ask whether $a$ is in $D$.** By the definition of $D$, $a \in D$ exactly when $a \notin f(a)$. But $f(a) = D$, so $a \in D$ exactly when $a \notin D$.
4. **Contradiction.** A statement can't be true exactly when it is false: if $a \in D$, then $a \notin D$; and if $a \notin D$, then $a \in D$. Both cases are impossible, so $f$ is not onto. ∎

In the example of the figure, $D = \{2, 4\}$. It differs from $f(1) = \{1, 2\}$ at the element 1, from $f(2) = \{3, 4\}$ at 2, from $f(3) = \{1, 3\}$ at 3 and from $f(4) = \emptyset$ at 4.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Set-up | `intro α f hf`: `hf` is the assumption that `f` is onto | |
| 1 | `let D : Set α := {x \| x ∉ f x}` | set-builder notation |
| 2 | `obtain ⟨a, ha⟩ := hf D` gives `a` with `ha : f a = D` | `Function.Surjective` |
| 3 | `hmem : a ∈ D ↔ a ∉ f a` holds by the definition of `D` (`Iff.rfl`); `rw [ha] at hmem` turns it into `a ∈ D ↔ a ∉ D` | `Iff.rfl`, `rw` |
| 4 | `iff_not_self hmem`: no statement is equivalent to its own negation | `iff_not_self` |

The whole argument is carried out here; Mathlib's own version of the theorem is `Function.cantor_surjective`.

[View the Lean proof](Proof.lean)
