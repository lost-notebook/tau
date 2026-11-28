module

public import theorems.foundations.set_theory.injective_comp.Statement

public section

namespace LeanBook.injective_comp

/-- Direct proof: two inputs with the same output must be equal. -/
theorem direct : statement := by
  -- Step 1: take two inputs x and y that g ∘ f sends to the same place,
  -- i.e. g (f x) = g (f y).
  intro α β γ f g hf hg x y h
  -- Step 2: g is one-to-one, so f x = f y.
  have h1 : f x = f y := hg h
  -- Step 3: f is one-to-one, so x = y.
  exact hf h1

end LeanBook.injective_comp
