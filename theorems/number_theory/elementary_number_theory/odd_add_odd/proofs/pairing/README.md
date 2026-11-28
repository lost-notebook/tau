# The sum of two odd numbers is even: pairing proof

[← Back to the theorem](../../)

## Idea

An odd number is some pairs plus one leftover. Two odd numbers have two leftovers, and those two make one more pair. So everything is paired.

## Proof

1. **Write both numbers as pairs plus one.** Since $m$ is odd, $m = 2a + 1$ for some integer $a$. Since $n$ is odd, $n = 2b + 1$ for some integer $b$.
2. **Regroup.** Then
   $$m + n = (2a + 1) + (2b + 1) = 2a + 2b + 2 = (a + b + 1) + (a + b + 1).$$
   So $m + n$ splits into two equal halves, each equal to $a + b + 1$. That means $m + n$ is even. ∎

Example: $m = 5 = 2 \cdot 2 + 1$ and $n = 7 = 2 \cdot 3 + 1$, so $m + n = (2 + 3 + 1) + (2 + 3 + 1) = 6 + 6 = 12$.

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `rintro m n ⟨a, rfl⟩ ⟨b, rfl⟩`: unpack "m is odd" as `m = 2 * a + 1`, and the same for `n` | `rintro` |
| 2 | `exact ⟨a + b + 1, by ring⟩`: the half is `a + b + 1`, and `ring` checks the regrouping | `ring` (algebra) |

Mathlib's own version is `Odd.add_odd`.

[View the Lean proof](Proof.lean)
