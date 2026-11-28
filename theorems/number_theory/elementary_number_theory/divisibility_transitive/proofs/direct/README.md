# Divisibility is transitive: direct proof

[← Back to the theorem](../../)

## Idea

Write $b$ as a multiple of $a$, and $c$ as a multiple of $b$. Substituting the first into the second shows $c$ is a multiple of $a$.

## Proof

1. **Write out the two facts.** Since $a \mid b$, there is an integer $k$ with $b = a \cdot k$. Since $b \mid c$, there is an integer $l$ with $c = b \cdot l$.
2. **Substitute.** Then
   $$c = b \cdot l = (a \cdot k) \cdot l = a \cdot (k \cdot l).$$
   Since $k \cdot l$ is an integer, $c$ is a multiple of $a$, so $a \mid c$. ∎

Example: $3 \mid 6$ with $k = 2$, and $6 \mid 24$ with $l = 4$. So $24 = 3 \cdot (2 \cdot 4) = 3 \cdot 8$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `rintro a b c ⟨k, rfl⟩ ⟨l, rfl⟩`: unpack `b = a * k` and `c = b * l` | `rintro` |
| 2 | `exact ⟨k * l, by ring⟩`: the multiplier is `k * l`, and `ring` checks `(a * k) * l = a * (k * l)` | `ring` (algebra) |

Mathlib's own version is `dvd_trans`.

[View the Lean proof](Proof.lean)
