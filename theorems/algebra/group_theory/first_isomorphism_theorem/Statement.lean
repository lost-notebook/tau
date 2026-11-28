module

public import Mathlib

@[expose] public section

namespace Tau.first_isomorphism_theorem

/-- The first isomorphism theorem for groups: for every group homomorphism `φ : G → H`, the
quotient of `G` by the kernel of `φ` is isomorphic, as a group, to the image of `φ`. -/
abbrev statement : Prop :=
  ∀ (G H : Type) [Group G] [Group H] (φ : G →* H), Nonempty (G ⧸ φ.ker ≃* φ.range)

end Tau.first_isomorphism_theorem
