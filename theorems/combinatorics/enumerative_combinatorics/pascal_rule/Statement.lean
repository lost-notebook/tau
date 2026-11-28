module

public import Mathlib

@[expose] public section

namespace Tau.pascal_rule

/-- Pascal's rule, stated by counting subsets: the number of `(k+1)`-element subsets of
`{0, 1, …, n}` equals the number of `k`-element subsets of `{0, 1, …, n−1}` plus the number
of `(k+1)`-element subsets of `{0, 1, …, n−1}`. In binomial coefficients:
`C(n+1, k+1) = C(n, k) + C(n, k+1)`. -/
abbrev statement : Prop :=
  ∀ n k : ℕ,
    ((Finset.range (n + 1)).powersetCard (k + 1)).card =
      ((Finset.range n).powersetCard k).card + ((Finset.range n).powersetCard (k + 1)).card

end Tau.pascal_rule
