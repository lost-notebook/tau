module

public import Mathlib

@[expose] public section

namespace LeanBook.injective_comp

/-- If `f : α → β` and `g : β → γ` are both one-to-one (injective),
then so is their composition `g ∘ f : α → γ` ("first f, then g"). -/
abbrev statement : Prop :=
  ∀ (α β γ : Type) (f : α → β) (g : β → γ),
    Function.Injective f → Function.Injective g → Function.Injective (g ∘ f)

end LeanBook.injective_comp
