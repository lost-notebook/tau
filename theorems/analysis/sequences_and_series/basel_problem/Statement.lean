module

public import Mathlib

@[expose] public section

namespace Tau.basel_problem

/-- The Basel problem: the series `1 + 1/2² + 1/3² + 1/4² + ⋯` converges, and its sum is
`π² / 6`. Written as: the terms `1 / (n + 1)²` for `n = 0, 1, 2, …` have sum `π² / 6`. -/
abbrev statement : Prop :=
  HasSum (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2) (Real.pi ^ 2 / 6)

end Tau.basel_problem
