# A statement is equivalent to its contrapositive

<!-- BEGIN GENERATED: badges -->
**Level:** [0 · Foundations](../../../../levels/level-0.md) · **Areas:** [Logic](../../../../categories/logic.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

For any two statements $p$ and $q$, "if $p$ then $q$" is equivalent to "if not $q$ then not $p$".

$$
(p \Rightarrow q) \iff (\neg q \Rightarrow \neg p)
$$

The statement "if not $q$ then not $p$" is called the **contrapositive** of "if $p$ then $q$".

## What it means

"If it is raining, the ground is wet" says exactly the same as "if the ground is not wet, it is not raining". Each sentence is true in exactly the same situations.

Picture "if $p$ then $q$" as the region where $p$ is true lying entirely inside the region where $q$ is true. Then anything outside $q$ is automatically outside $p$:

![A small circle p inside a larger circle q. The area outside q is shaded and labelled "not q"; it lies entirely outside p.](figures/nested.svg)

**Careful:** the contrapositive is not the same as the **converse**, "if $q$ then $p$". "If the ground is wet, it is raining" is a different claim, and it can be false (someone may have watered the garden).

## Why it matters

This equivalence is the basis of **proof by contrapositive**, one of the most common proof techniques: to prove "if $p$ then $q$", it is often easier to assume $q$ is false and show $p$ must be false too. For example, "if $n^2$ is even, then $n$ is even" is easiest to prove as "if $n$ is odd, then $n^2$ is odd".

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Modus tollens proof](proofs/modus_tollens/) | Prove one direction directly, then get the other by applying the same argument to the contrapositive and removing double negations | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ p q : Prop, (p → q) ↔ (¬q → ¬p)
```

Read in plain English:

- `∀ p q : Prop,` "for all statements `p` and `q`",
- `(p → q)` "p implies q" (if p then q),
- `↔` "if and only if",
- `(¬q → ¬p)` "not q implies not p".

As with [De Morgan's laws](../de_morgan_laws/), one direction (from the contrapositive back to the original) needs the law of excluded middle. In Lean it enters through double-negation elimination: "not not q" gives q.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [De Morgan's laws](../de_morgan_laws/README.md)
<!-- END GENERATED: connections -->

## Sources

- [ProofWiki: Rule of Transposition](https://proofwiki.org/wiki/Rule_of_Transposition): statement
- [Wikipedia: Contraposition](https://en.wikipedia.org/wiki/Contraposition): statement, terminology, comparison with proof by contradiction, intuitionistic logic
