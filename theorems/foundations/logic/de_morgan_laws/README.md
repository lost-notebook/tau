# De Morgan's laws

<!-- BEGIN GENERATED: badges -->
**Level:** [0 · Foundations](../../../../levels/level-0.md) · **Areas:** [Logic](../../../../categories/logic.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For any two statements $p$ and $q$:

1. "not ($p$ and $q$)" means the same as "(not $p$) or (not $q$)".
2. "not ($p$ or $q$)" means the same as "(not $p$) and (not $q$)".

$$
\neg(p \land q) \iff (\neg p \lor \neg q) \qquad\qquad \neg(p \lor q) \iff (\neg p \land \neg q)
$$

Here $\neg$ means "not", $\land$ means "and", $\lor$ means "or", and $\iff$ means "is equivalent to" (each one is true exactly when the other is).

## What it means

To deny "and", you deny at least one part. To deny "or", you deny every part.

Example: let $p$ be "it is raining" and $q$ be "it is cold".

- "It is **not** both raining and cold" means: it isn't raining, **or** it isn't cold (or neither).
- "It is **neither** raining nor cold", i.e. "not (raining or cold)", means: it isn't raining, **and** it isn't cold.

So when "not" moves inside the brackets, "and" turns into "or", and "or" turns into "and".

In the diagrams, the inside of each circle stands for the situations where that statement is true. The shaded area is where the law's left-hand side is true:

![Two Venn diagrams. Left: everything except the overlap of p and q is shaded, showing "not (p and q)" equals "not p or not q". Right: only the area outside both circles is shaded, showing "not (p or q)" equals "not p and not q".](figures/venn.svg)

## Why it matters

De Morgan's laws are used constantly, often without being named: to simplify conditions in proofs, to negate statements before a proof by contradiction, in computer programs (`!(a && b)` is `!a || !b`), and in digital circuit design, where they let NAND gates build every other gate. The same pattern holds for sets, with "complement", "intersection" and "union" in place of "not", "and" and "or".

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Case analysis proof](proofs/case_analysis/) | Prove each of the four directions, splitting into "p true" / "p false" where needed | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ p q : Prop, (¬(p ∧ q) ↔ (¬p ∨ ¬q)) ∧ (¬(p ∨ q) ↔ (¬p ∧ ¬q))
```

Read in plain English:

- `∀ p q : Prop,` "for all statements `p` and `q`" (`Prop` is Lean's type of statements),
- `(¬(p ∧ q) ↔ (¬p ∨ ¬q))` the first law,
- `∧` "and also",
- `(¬(p ∨ q) ↔ (¬p ∧ ¬q))` the second law.

A note for the curious: one of the four directions, "not both, therefore one is false", needs the **law of excluded middle** (every statement is either true or false). The case split "p is true, or p is false" in the proof is exactly where it is used. Logicians who reject that law (intuitionists) accept the other three directions but not this one.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [A statement is equivalent to its contrapositive](../contrapositive_equivalence/README.md)
- **Wanted (not in the library yet):** De Morgan's laws for sets: the complement of A ∩ B is (complement of A) ∪ (complement of B), and vice versa
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: De Morgan's Laws (Logic)](https://proofwiki.org/wiki/De_Morgan%27s_Laws_(Logic)): statement of both laws, and the intuitionist perspective
- [Wikipedia: De Morgan's laws](https://en.wikipedia.org/wiki/De_Morgan%27s_laws): statement, history and examples
