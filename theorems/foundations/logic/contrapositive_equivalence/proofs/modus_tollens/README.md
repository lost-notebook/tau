# A statement is equivalent to its contrapositive: modus tollens proof

[← Back to the theorem](../../)

## Idea

**Modus tollens** is the rule: if "$p$ implies $q$" and $q$ is false, then $p$ is false. It gives one direction immediately. For the other direction, apply the same rule to the contrapositive itself. That gives "not not $p$ implies not not $q$", and removing the double negations gives "$p$ implies $q$".

## Proof

1. **From "if p then q" to "if not q then not p".** Assume $p \Rightarrow q$, and assume $q$ is false. If $p$ were true, then $q$ would be true, a contradiction. So $p$ is false. This is modus tollens.
2. **Apply Step 1 to the contrapositive.** Now assume $\neg q \Rightarrow \neg p$. Step 1 works for *any* two statements, so apply it with $\neg q$ in place of $p$ and $\neg p$ in place of $q$. It gives $\neg\neg p \Rightarrow \neg\neg q$.
3. **Remove the double negations.** Assume $p$ is true. Then "not not $p$" is true (it is impossible for $p$ to be false). By Step 2, "not not $q$" is true. A statement whose falsehood is impossible is true, so $q$ is true. This shows $p \Rightarrow q$.

Steps 1 and 2–3 give the two directions, so the two statements are equivalent. ∎

Step 3's last move, from "not not $q$" to "$q$", is double-negation elimination. It relies on the law of excluded middle.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | The helper lemma `modus_tollens_step`, used for the first direction | function application |
| 2 | `have h2 : ¬¬p → ¬¬q := modus_tollens_step h` | the same helper lemma |
| 3 | `not_not.mp (h2 (not_not.mpr hp))` | `not_not` (Mathlib: `¬¬a ↔ a`) |

Mathlib's own version of the whole theorem is `not_imp_not`.

[View the Lean proof](Proof.lean)
