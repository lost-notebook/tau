module

public import Mathlib

@[expose] public section

namespace Tau.collatz_conjecture

/-- One step of the Collatz process: an even number `n` goes to `n / 2`, and an odd number `n`
goes to `3 * n + 1`. (The division is exact, since it is only used when `n` is even.) -/
def collatzStep (n : ℕ) : ℕ :=
  if n % 2 = 0 then n / 2 else 3 * n + 1

/-- The Collatz conjecture: starting from any positive whole number and applying `collatzStep`
again and again, one eventually reaches `1`. Here `collatzStep^[k] n` is the result of applying
`collatzStep` to `n` exactly `k` times. -/
abbrev statement : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∃ k : ℕ, collatzStep^[k] n = 1

end Tau.collatz_conjecture
