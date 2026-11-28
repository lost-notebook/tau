# The sum of two even numbers is even: pairing proof

[← Back to the theorem](../../)

## Idea

Each even number is two equal halves. Put the halves of $m$ next to the halves of $n$, and the result is still two equal halves.

## Proof

1. **Split both numbers into halves.** Since $m$ is even, $m = a + a$ for some integer $a$. Since $n$ is even, $n = b + b$ for some integer $b$.
2. **Regroup.** Then
   $$m + n = (a + a) + (b + b) = (a + b) + (a + b).$$
   So $m + n$ splits into two equal halves, each equal to $a + b$. That means $m + n$ is even. ∎

Example: $m = 6 = 3 + 3$ and $n = 4 = 2 + 2$, so $m + n = (3 + 2) + (3 + 2) = 5 + 5 = 10$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `rintro m n ⟨a, rfl⟩ ⟨b, rfl⟩`: unpack "m is even" as `m = a + a`, and the same for `n` | `rintro` |
| 2 | `exact ⟨a + b, by ring⟩`: the half is `a + b`, and `ring` checks the regrouping | `ring` (algebra) |

Mathlib's own version is `Even.add`.

[View the Lean proof](Proof.lean)
