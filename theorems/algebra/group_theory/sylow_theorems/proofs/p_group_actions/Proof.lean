module

public import theorems.algebra.group_theory.sylow_theorems.Statement

public section

namespace Tau.sylow_theorems

open scoped Pointwise in
/-- Uses Mathlib's Sylow theorems, which are proved with actions of `p`-groups and the
congruence `|X| ≡ |fixed points| (mod p)`. Mathlib phrases them for its structure `Sylow p G`
of maximal `p`-subgroups; the proof translates them to subgroups with `p ^ k` elements. -/
theorem p_group_actions : statement := by
  intro G _ _ p hp
  have : Fact p.Prime := ⟨hp⟩
  -- Mathlib's Sylow `p`-subgroups (`Sylow p G`) are exactly the subgroups with `p ^ k` elements.
  let e : Sylow p G ≃ {P : Subgroup G // Nat.card P = p ^ (Nat.card G).factorization p} :=
    { toFun := fun P => ⟨P, P.card_eq_multiplicity⟩
      invFun := fun P => Sylow.ofCard P.1 P.2
      left_inv := fun P => by ext; simp
      right_inv := fun P => by ext; simp }
  -- Part 1 (existence of subgroups of every order `p ^ n` dividing `|G|`): Mathlib.
  refine ⟨fun n hn => Sylow.exists_subgroup_card_pow_prime p hn, ?_, ?_, ?_⟩
  · -- Part 2 (conjugacy): `G` acts transitively on its Sylow subgroups by conjugation,
    -- so `g • P = Q` for some `g`; unfold `g • P = g P g⁻¹`.
    intro P Q hP hQ
    obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G (Sylow.ofCard P hP) (Sylow.ofCard Q hQ)
    refine ⟨g, fun x => ?_⟩
    have hx := congrArg (fun S : Sylow p G => x ∈ (S : Subgroup G)) hg
    simp only [Sylow.coe_subgroup_smul, Sylow.coe_ofCard] at hx
    rw [← hx, Subgroup.mem_pointwise_smul_iff_inv_smul_mem]
    simp
  · -- Part 3 (the number is `≡ 1 mod p`): Mathlib, moved along the bijection `e`.
    rw [← Nat.card_congr e]
    exact card_sylow_modEq_one p G
  · -- Part 4 (the number divides `m`): Mathlib proves that it divides the index `[G : P]`,
    -- and `[G : P] = |G| / |P| = |G| / p ^ k`.
    rw [← Nat.card_congr e]
    obtain ⟨P⟩ := (inferInstance : Nonempty (Sylow p G))
    have hidx : Nat.card G / p ^ (Nat.card G).factorization p = (P : Subgroup G).index :=
      Nat.div_eq_of_eq_mul_right (pow_pos hp.pos _)
        (by rw [← P.card_eq_multiplicity, Subgroup.card_mul_index])
    rw [hidx]
    exact P.card_dvd_index

end Tau.sylow_theorems
