# Ax–Grothendieck theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [7 · Research](../../../../levels/level-7.md) · **Areas:** [Algebraic geometry](../../../../categories/algebraic_geometry.md) · [Logic](../../../../categories/logic.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

Over an algebraically closed field such as the complex numbers, a polynomial map from $n$-space to itself that is one-to-one is also onto.

$$
P = (p_1, \ldots, p_n) : K^n \to K^n \ \text{ injective} \quad \Longrightarrow \quad P \ \text{ surjective}.
$$

## What it means

A **polynomial map** $K^n \to K^n$ sends a point $x = (x_1, \ldots, x_n)$ to $(p_1(x), \ldots, p_n(x))$, where each $p_i$ is a polynomial in $n$ variables. A field $K$ is **algebraically closed** if every non-constant polynomial in one variable has a root in $K$; the complex numbers $\mathbb{C}$ are the main example.

For $n = 1$ this is already familiar. A one-to-one complex polynomial $p(x)$ must have degree 1: if its degree were 2 or more, then for a value $c$ the equation $p(x) = c$ would have several roots, and only finitely many values $c$ give a repeated root. So $p(x) = ax + b$ with $a \ne 0$, which is onto.

For $n = 2$, take $P(x, y) = (x,\ y + x^2)$. It is one-to-one, and it is onto: the point $(u, v)$ comes from $(u,\ v - u^2)$. The theorem says that this is no accident: there is no one-to-one polynomial map that misses a point.

The condition on the field matters:

| Field | Map | One-to-one? | Onto? |
|---|---|---|---|
| $\mathbb{C}$ | $x \mapsto x^3$ | no ($1$, $\omega$, $\omega^2$ all go to 1) | yes |
| $\mathbb{Q}$ | $x \mapsto x^3$ | yes | no ($2$ is not the cube of a fraction) |
| $\mathbb{C}$ | $(x, y) \mapsto (x,\ y + x^2)$ | yes | yes |

The rational numbers are not algebraically closed, and over them the conclusion fails.

The surprising part is the proof. For a finite set, a one-to-one map to itself is automatically onto: it cannot leave a gap without two points colliding. The proof uses this for **finite fields** and then carries the result over to $\mathbb{C}$ with tools from mathematical logic.

![From finite fields to the complex numbers: counting over finite fields, a union of finite fields, all algebraically closed fields of characteristic p, and finally characteristic 0.](figures/transfer.svg)

## Why it matters

The theorem was proved independently by James Ax (1968), with model theory, and by Alexander Grothendieck (in his foundations of algebraic geometry, 1966), and it holds more generally for regular maps of algebraic varieties. Ax's proof is a standard showcase of the **Lefschetz principle**: statements about algebraically closed fields that can be written in first-order logic hold in characteristic 0 exactly when they hold in characteristic $p$ for all large primes $p$. It also gives a proof of the Garden of Eden theorem for cellular automata.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Finite fields and transfer](proofs/finite_fields_transfer/) | Injective maps of finite sets are onto; extend to the algebraic closure of $\mathbb{F}_p$, then to every algebraically closed field with the completeness of their first-order theory and the Lefschetz principle | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (K : Type) [Field K] [IsAlgClosed K] (n : ℕ) (p : Fin n → MvPolynomial (Fin n) K),
    Function.Injective (fun x : Fin n → K => fun i => MvPolynomial.eval x (p i)) →
      Function.Surjective (fun x : Fin n → K => fun i => MvPolynomial.eval x (p i))
```

Read in plain English:

- `∀ (K : Type) [Field K] [IsAlgClosed K]` "for every algebraically closed field $K$",
- `(n : ℕ)` "and every number of variables $n$",
- `Fin n` is the set $\{0, 1, \ldots, n - 1\}$, so `Fin n → K` is the set of points $x = (x_0, \ldots, x_{n-1})$ of $K^n$,
- `(p : Fin n → MvPolynomial (Fin n) K)` "and every list of $n$ polynomials $p_0, \ldots, p_{n-1}$ in the $n$ variables $x_0, \ldots, x_{n-1}$, with coefficients in $K$" (`MvPolynomial` means a polynomial in several variables),
- `fun x => fun i => MvPolynomial.eval x (p i)` is the polynomial map $P(x) = (p_0(x), \ldots, p_{n-1}(x))$: coordinate $i$ of $P(x)$ is $p_i$ evaluated at $x$,
- `Function.Injective … → Function.Surjective …` "if $P$ is one-to-one, then $P$ is onto".

The statement is for every algebraically closed field, which includes $\mathbb{C}$ (in Mathlib, `IsAlgClosed ℂ` holds by the [fundamental theorem of algebra](../../../analysis/complex_analysis/fundamental_theorem_of_algebra/)). For $n = 0$ it says nothing interesting: $K^0$ has a single point.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Wanted (not in the library yet):** Lefschetz principle: a first-order sentence in the language of rings holds in ℂ exactly when it holds in algebraically closed fields of characteristic p for all large primes p
- **Wanted (not in the library yet):** Completeness of the theory of algebraically closed fields of a fixed characteristic
- **Wanted (not in the library yet):** Every one-to-one map from a finite set to itself is onto
- **Wanted (not in the library yet):** Jacobian conjecture (open): a polynomial map ℂⁿ → ℂⁿ whose Jacobian determinant is a nonzero constant has a polynomial inverse
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Ax–Grothendieck theorem](https://en.wikipedia.org/wiki/Ax%E2%80%93Grothendieck_theorem): the statement and its generalization, the proof through finite fields, the history, and the Garden of Eden theorem
- [ProofWiki: Ax-Grothendieck Theorem](https://proofwiki.org/wiki/Ax-Grothendieck_Theorem): the statement for $\mathbb{C}^n$ and the three-step proof explained here
- [ProofWiki: Lefschetz Principle (First-Order)](https://proofwiki.org/wiki/Lefschetz_Principle_(First-Order)): the Lefschetz principle and its proof from the completeness of the theories of algebraically closed fields
