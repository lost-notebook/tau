module

public import theorems.combinatorics.enumerative_combinatorics.kruskal_katona.Statement

public section

namespace Tau.kruskal_katona

/-- Uses Mathlib's `Finset.kruskal_katona`, proved with UV-compressions as in the README.
Mathlib allows `𝒞` to have at most as many sets as `𝒜`; here they have the same number. -/
theorem compression : statement := by
  intro n r 𝒜 𝒞 h𝒜 h𝒞 hcard
  exact Finset.kruskal_katona (fun s hs => h𝒜 s hs) hcard.le h𝒞

end Tau.kruskal_katona
