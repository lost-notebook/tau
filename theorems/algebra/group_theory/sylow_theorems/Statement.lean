module

public import Mathlib

@[expose] public section

namespace Tau.sylow_theorems

/-- The Sylow theorems. Let `G` be a finite group and `p` a prime, and write
`|G| = p ^ k · m` with `p` not dividing `m` (so `k = (Nat.card G).factorization p`). Then:
1. for every `n` with `p ^ n ∣ |G|`, `G` has a subgroup with `p ^ n` elements (in particular a
   *Sylow `p`-subgroup*, a subgroup with `p ^ k` elements);
2. any two Sylow `p`-subgroups `P` and `Q` are conjugate: `Q = g P g⁻¹` for some `g ∈ G`;
3. the number of Sylow `p`-subgroups is `≡ 1 (mod p)`;
4. the number of Sylow `p`-subgroups divides `m = |G| / p ^ k`. -/
abbrev statement : Prop :=
  ∀ (G : Type) [Group G] [Finite G] (p : ℕ), p.Prime →
    (∀ n : ℕ, p ^ n ∣ Nat.card G → ∃ H : Subgroup G, Nat.card H = p ^ n) ∧
    (∀ P Q : Subgroup G, Nat.card P = p ^ (Nat.card G).factorization p →
      Nat.card Q = p ^ (Nat.card G).factorization p →
      ∃ g : G, ∀ x : G, x ∈ Q ↔ g⁻¹ * x * g ∈ P) ∧
    Nat.card {P : Subgroup G // Nat.card P = p ^ (Nat.card G).factorization p} ≡ 1 [MOD p] ∧
    Nat.card {P : Subgroup G // Nat.card P = p ^ (Nat.card G).factorization p} ∣
      Nat.card G / p ^ (Nat.card G).factorization p

end Tau.sylow_theorems
