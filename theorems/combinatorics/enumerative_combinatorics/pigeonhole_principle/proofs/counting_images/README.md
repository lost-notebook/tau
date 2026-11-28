# The pigeonhole principle: counting the occupied boxes proof

[← Back to the theorem](../../)

## Idea

Suppose no two objects share a box. Then every object sits in its own box, so the number of boxes in use equals the number of objects. But the boxes in use are only some of the boxes, so there can't be more of them than there are boxes. That makes the number of objects at most the number of boxes, contradicting the assumption that there are more objects than boxes.

## Proof

Let $A$ (the objects) and $B$ (the boxes) be finite sets with $|B| < |A|$, and let $f : A \to B$ say which box each object goes into. We prove the claim by **contradiction**: we assume it is false and derive something impossible.

1. **Assume the opposite.** Suppose there are no two different objects $x \neq y$ with $f(x) = f(y)$.
2. **Then $f$ is one-to-one.** If $f(x) = f(y)$, then $x = y$, since otherwise $x$ and $y$ would be two different objects in the same box. (A function with this property is called **one-to-one**, or **injective**.)
3. **Count the occupied boxes.** Let $f(A) = \{ f(x) : x \in A \}$ be the set of boxes that receive at least one object. Because $f$ is one-to-one, different objects land in different boxes, so $f(A)$ has exactly as many elements as $A$: $|f(A)| = |A|$.
4. **The occupied boxes are some of the boxes.** $f(A)$ is a subset of $B$, so $|f(A)| \leq |B|$.
5. **Contradiction.** Steps 3 and 4 give $|A| \leq |B|$, but we assumed $|B| < |A|$. So the assumption in Step 1 was false: two different objects do share a box. ∎

Example with the picture on the theorem page: 5 pigeons, 4 holes. If no hole had two pigeons, the 5 pigeons would occupy 5 different holes, but there are only 4.

![Five pigeons sent to four holes; hole B receives two of them.](../../figures/pigeonholes.svg)

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `by_contra hno`: assume there are no such `x` and `y` | `by_contra` |
| 2 | `have injective : Function.Injective f`: if `f x = f y` and `x ≠ y`, then `hno` is contradicted | — |
| 3 | `have occupied : (Finset.univ.image f).card = Fintype.card α` (`Finset.univ.image f` is the set of occupied boxes) | `Finset.card_image_of_injective` |
| 4 | `have at_most : (Finset.univ.image f).card ≤ Fintype.card β` | `Finset.card_le_univ` |
| 5 | `omega` combines `occupied`, `at_most` and the hypothesis `card β < card α` into a contradiction | `omega` |

Mathlib's own version is `Fintype.exists_ne_map_eq_of_card_lt`. Steps 2 to 5 together are also Mathlib's `Fintype.card_le_of_injective`; the Lean proof spells them out instead of quoting it.

[View the Lean proof](Proof.lean)
