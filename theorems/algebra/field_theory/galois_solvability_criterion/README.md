# Galois's criterion for solvability by radicals

<!-- BEGIN GENERATED: badges -->
**Level:** [6 · Graduate](../../../../levels/level-6.md) · **Areas:** [Field theory](../../../../categories/field_theory.md) · [Group theory](../../../../categories/group_theory.md) · **Statement review:** pending · **Explanation review:** pending
<!-- END GENERATED: badges -->

## Statement

If a root of an irreducible polynomial $q$ over a field $F$ can be written with the elements of $F$, the four arithmetic operations and $n$-th roots, then the Galois group of $q$ is a solvable group.

$$
x \text{ is a root of } q \text{ and is expressible by radicals over } F \quad \Longrightarrow \quad \mathrm{Gal}(q) \text{ is solvable}
$$

Only this direction is stated here. The converse (a solvable Galois group makes the roots expressible by radicals) also holds over fields of characteristic 0, such as $\mathbb{Q}$, but it is not part of this entry.

## What it means

**Solvable by radicals.** The [quadratic formula](../../elementary_algebra/quadratic_formula/) writes the roots of $ax^2 + bx + c$ using the coefficients, $+$, $-$, $\times$, $\div$ and a square root. Cardano's formula does the same for cubics with square and cube roots, for example the real root of $x^3 - 2$ is $\sqrt[3]{2}$, and the root $\sqrt 2 + \sqrt 3$ of $x^4 - 10x^2 + 1$ is built from two square roots. An element is **expressible by radicals** over $F$ if it can be reached from the elements of $F$ by finitely many such steps, where a "root" step may produce any $y$ whose power $y^n$ ($n \ge 1$) has already been reached.

**The Galois group of $q$** is the group of automorphisms, over $F$, of the smallest field containing all roots of $q$ (its *splitting field*). Each automorphism permutes the roots, so for a polynomial of degree $d$ it is a group of permutations of the $d$ roots.

**Solvable group.** A finite group $G$ is *solvable* if there is a chain of subgroups $\{e\} = G_0 \subseteq G_1 \subseteq \cdots \subseteq G_r = G$, each normal in the next, where every step $G_{i+1} / G_i$ is abelian (commutative). Abelian groups are solvable, and so are subgroups and quotients of solvable groups and groups built from solvable pieces.

The idea: adjoining an $n$-th root is an "abelian step", and abelian steps on the field side become abelian steps in the chain of subgroups.

![Left: the tower ℚ ⊂ ℚ(ω) ⊂ ℚ(ω, ∛2), built by adjoining a cube root of 1 and then a cube root of 2. Right: the matching chain of subgroups S₃ ⊃ A₃ ⊃ {e} of the Galois group of x³ − 2, with abelian steps of 2 and 3 elements.](figures/radical_tower.svg)

| Polynomial over $\mathbb{Q}$ | A root by radicals | Galois group | Solvable? |
|---|---|---|---|
| $x^2 - 2$ | $\sqrt 2$ | 2 elements (swap $\pm \sqrt 2$) | yes, abelian |
| $x^4 - 10x^2 + 1$ | $\sqrt 2 + \sqrt 3$ | $\{1, f, g, fg\}$, 4 elements | yes, abelian |
| $x^3 - 2$ | $\sqrt[3]{2}$ | $S_3$, all 6 permutations of the roots | yes: $\{e\} \subset A_3 \subset S_3$ |
| $x^5 - x - 1$ | none | $S_5$, all 120 permutations | no |

The last row is how the criterion is used: $S_5$ is not solvable, so **no root** of $x^5 - x - 1$ can be written with radicals.

## Why it matters

For centuries, mathematicians looked for a formula like the quadratic formula for equations of degree 5. Ruffini (1799) and Abel (1824) showed that no general formula exists; Galois, in the memoir he submitted in 1830, explained exactly which equations can be solved by radicals: those whose group of symmetries of the roots is solvable. This direction of his criterion, together with the fact that the symmetric group $S_n$ is not solvable for $n \ge 5$, shows that some specific equations of every degree $n \ge 5$ have no solution by radicals. The usual proof relies on the correspondence between fields and groups of the [fundamental theorem of Galois theory](../fundamental_theorem_of_galois_theory/).

## Proofs

| Proof | Method | Style |
|---|---|---|
| [Induction on radical expressions](proofs/induction_on_radicals/) | Follow how the root is built: elements of $F$ have trivial groups, sums and products keep the groups solvable, and adjoining an $n$-th root adds only abelian steps | mathlib |

## The Lean statement

```lean
abbrev statement : Prop :=
  ∀ (F E : Type) [Field F] [Field E] [Algebra F E] (q : Polynomial F) (x : E),
    Irreducible q → Polynomial.aeval x q = 0 → x ∈ solvableByRad F E →
      Group.IsSolvable q.Gal
```

Read in plain English:

- `∀ (F E : Type) [Field F] [Field E] [Algebra F E]` "for every field $F$ and every field $E$ containing it",
- `(q : Polynomial F) (x : E)` "every polynomial $q$ with coefficients in $F$ and every element $x$ of $E$",
- `Irreducible q →` "if $q$ is irreducible (it is not a constant and does not factor into polynomials of smaller degree)",
- `Polynomial.aeval x q = 0 →` "and $x$ is a root of $q$",
- `x ∈ solvableByRad F E →` "and $x$ is expressible by radicals over $F$". Mathlib defines `solvableByRad F E` as the smallest field between $F$ and $E$ that contains $y$ whenever it contains $y^n$ for some $n \ne 0$; its elements are exactly those reached from $F$ by arithmetic and $n$-th roots inside $E$,
- `Group.IsSolvable q.Gal` "then the Galois group of $q$ is solvable". `q.Gal` is the automorphism group of the splitting field of $q$ over $F$; Mathlib's `Group.IsSolvable` says that repeatedly taking commutator subgroups reaches $\{e\}$, which is equivalent to the chain with abelian steps above.

Differences from the usual textbook form: the textbook says "if $q$ is solvable by radicals" (all roots expressible); here **one** root suffices, which is the same thing for an irreducible $q$, since its Galois group moves any root to any other. Textbooks usually also assume characteristic 0. The Lean statement does not: this direction holds over every field. Irreducibility matters: $x (x^5 - x - 1)$ has the root $0$, which is in $\mathbb{Q}$, but its Galois group is $S_5$.

<!-- BEGIN GENERATED: connections -->
## Connections

- **Related:** [Fundamental theorem of Galois theory](../fundamental_theorem_of_galois_theory/README.md) · [The quadratic formula](../../elementary_algebra/quadratic_formula/README.md)
- **Wanted (not in the library yet):** Abel–Ruffini theorem: the general polynomial equation of degree 5 or more cannot be solved by radicals
- **Wanted (not in the library yet):** The symmetric group Sₙ is not solvable for n ≥ 5
- **Wanted (not in the library yet):** The polynomial x⁵ − x − 1 is not solvable by radicals over ℚ
- **Wanted (not in the library yet):** Converse of Galois's criterion in characteristic 0: a polynomial with a solvable Galois group is solvable by radicals
<!-- END GENERATED: connections -->

## Sources

- [MathWorld: Galois's Theorem](https://mathworld.wolfram.com/GaloissTheorem.html): the statement, and the meaning of "solvable by radicals"
- [Wikipedia: Galois theory](https://en.wikipedia.org/wiki/Galois_theory): solvable groups and solution by radicals, the example $x^5 - x - 1$, history
- [Wikipedia: Abel–Ruffini theorem](https://en.wikipedia.org/wiki/Abel%E2%80%93Ruffini_theorem): solution in radicals, the Galois-theoretic proof, history
