# Hilbert's basis theorem

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Rings and modules](../../../../categories/ring_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If every ideal of a commutative ring $R$ is finitely generated, then the same is true for the polynomial ring $R[x]$.

$$
R \text{ Noetherian} \quad \Longrightarrow \quad R[x] \text{ Noetherian}
$$

## What it means

An **ideal** of a commutative ring is a nonempty set of elements closed under addition and under multiplication by any element of the ring, like the even numbers inside $\mathbb{Z}$. It is **finitely generated** if it consists of all combinations $r_1 g_1 + \cdots + r_m g_m$ of finitely many elements $g_1, \ldots, g_m$, with coefficients $r_i$ from the ring; we write $(g_1, \ldots, g_m)$. A ring is **Noetherian** if every ideal is finitely generated. Equivalently, every increasing chain of ideals $J_1 \subseteq J_2 \subseteq \cdots$ stops growing after finitely many steps.

Examples: every field is Noetherian (its only ideals are $\{0\}$ and the whole field), and $\mathbb{Z}$ is Noetherian (every ideal is $(n)$ for a single $n$). The theorem says that $\mathbb{Z}[x]$, $\mathbb{Q}[x]$, and, applying it again, $\mathbb{Q}[x, y]$, $\mathbb{C}[x_1, \ldots, x_n]$ and so on, are Noetherian too.

In $\mathbb{Z}[x]$ not every ideal has a single generator. The polynomials with an even constant term form the ideal $I = (2, x)$, which needs two generators. The proof finds generators by looking at **leading coefficients** (the coefficient of the highest power of $x$):

| Degree $k$ | Leading coefficients of the polynomials in $I$ of degree $\le k$ (with 0) |
|---|---|
| 0 | the even numbers $2\mathbb{Z}$ (the constants in $I$ are even) |
| 1 | all of $\mathbb{Z}$ (for example $x \in I$ has leading coefficient 1) |
| 2, 3, … | all of $\mathbb{Z}$ |

These ideals of $\mathbb{Z}$ stop growing at degree $N = 1$. The polynomials of degree at most 1 in $I$ are the $a + bx$ with $a$ even, all combinations of $2$ and $x$. Any polynomial in $I$ of higher degree can be brought down: for $f = 3x^3 + 5x + 4$, subtract $3x \cdot x^2$ (a multiple of $x$ with the same leading term) to get $5x + 4 = 2 \cdot 2 + 5 \cdot x$. So $I = (2, x)$.

## Why it matters

Polynomial equations in several variables are the subject of algebraic geometry, and the theorem says that any system of such equations, even an infinite one, has the same solutions as a finite part of it: the polynomials generate an ideal, and finitely many generators suffice. Hilbert proved it in 1890 to show that rings of invariants are finitely generated, solving a central problem of invariant theory. His proof shows that finitely many generators exist without saying how to find them, and this non-constructive style was a surprise to mathematicians of the time; Gröbner bases, introduced much later, compute such generators. In modern algebra, rings in which every ideal is finitely generated are called Noetherian rings, and the theorem says that taking polynomials keeps a ring Noetherian.

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Ideals of leading coefficients](proofs/leading_coefficients/) | The leading coefficients of the polynomials of degree $\le k$ in an ideal form ideals of $R$ that stop growing at some $N$; finitely many polynomials of degree $\le N$ then generate everything, by cancelling leading terms | explanatory |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (R : Type) [CommRing R], IsNoetherianRing R → IsNoetherianRing (Polynomial R)
```

Read in plain English:

- `∀ (R : Type) [CommRing R]` "for every commutative ring $R$",
- `IsNoetherianRing R →` "if $R$ is Noetherian", that is, every ideal of $R$ is finitely generated (Mathlib's definition),
- `IsNoetherianRing (Polynomial R)` "then the ring $R[x]$ of polynomials in one variable with coefficients in $R$ is Noetherian".

The several-variable version follows by applying the theorem $n$ times, since $R[x_1, \ldots, x_n] = R[x_1, \ldots, x_{n-1}][x_n]$; it is not part of this statement. The textbook theorem is about commutative rings, as here; versions for noncommutative rings exist with left or right ideals.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Hilbert's Nullstellensatz](../../../geometry/algebraic_geometry/hilbert_nullstellensatz/README.md)
- **Wanted (not in the library yet):** Hilbert's basis theorem in several variables: R[X₁, …, Xₙ] is Noetherian when R is
- **Wanted (not in the library yet):** Every finitely generated module over a Noetherian ring is a Noetherian module
- **Wanted (not in the library yet):** A ring is Noetherian exactly when every increasing chain of ideals stops growing
- **Wanted (not in the library yet):** Every algebraic set in kⁿ is the zero set of finitely many polynomials
<!-- END GENERATED: connections -->

## Sources

- [Wikipedia: Hilbert's basis theorem](https://en.wikipedia.org/wiki/Hilbert%27s_basis_theorem): the statement, history, the meaning for algebraic sets, and a proof with ideals of leading coefficients
- [The Stacks Project, Lemma 10.31.1 (tag 00FN)](https://stacks.math.columbia.edu/tag/00FN): a proof with leading coefficients and induction on the degree
