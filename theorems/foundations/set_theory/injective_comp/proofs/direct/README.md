# The composition of one-to-one functions is one-to-one: direct proof

[← Back to the theorem](../../)

## Idea

To show $g \circ f$ is one-to-one, take two inputs that give the same output and show they are equal. Undo the two functions one at a time, $g$ first because it was applied last.

## Proof

1. **Take two inputs with the same output.** Let $x$ and $y$ be elements of $A$ with $(g \circ f)(x) = (g \circ f)(y)$, that is, $g(f(x)) = g(f(y))$.
2. **Peel off $g$.** The function $g$ gives the same output on the inputs $f(x)$ and $f(y)$. Since $g$ is one-to-one, those inputs are equal: $f(x) = f(y)$.
3. **Peel off $f$.** Now $f$ gives the same output on $x$ and $y$. Since $f$ is one-to-one, $x = y$.

So any two inputs with the same output under $g \circ f$ are equal, which means $g \circ f$ is one-to-one. ∎

## How the Lean proof follows it

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| 1 | `intro α β γ f g hf hg x y h`: name everything; `h` is `g (f x) = g (f y)` | `intro` |
| 2 | `have h1 : f x = f y := hg h`: `g` is injective, applied to `h` | the definition of `Function.Injective` |
| 3 | `exact hf h1`: `f` is injective, applied to `h1` | the definition of `Function.Injective` |

Mathlib's own version is `Function.Injective.comp`.

[View the Lean proof](Proof.lean)
