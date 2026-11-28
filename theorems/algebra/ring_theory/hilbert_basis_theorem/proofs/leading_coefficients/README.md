# Hilbert's basis theorem: proof with ideals of leading coefficients

[← Back to the theorem](../../)

## Idea

Take an ideal $I$ of $R[x]$. For each degree $k$, the leading coefficients of the polynomials in $I$ of degree at most $k$ form an ideal $L_k$ of $R$, and these ideals grow with $k$. Because $R$ is Noetherian, they stop growing at some degree $N$. Then a finite set of polynomials of degree at most $N$ generates $I$: the leading term of any polynomial of higher degree can be cancelled by a polynomial of degree at most $N$ times a power of $x$, which lowers the degree, and repeating this brings every polynomial down to degree $N$.

## Proof

Let $R$ be a commutative Noetherian ring and $I$ an ideal of $R[x]$. We show that $I$ is finitely generated. The **leading coefficient** of a nonzero polynomial $a_d x^d + \cdots + a_0$ with $a_d \ne 0$ is $a_d$, and its degree is $d$.

1. **Ideals of leading coefficients.** For each $k$, let $L_k$ consist of 0 and the leading coefficients of the nonzero polynomials in $I$ of degree at most $k$. Multiplying by a power of $x$ does not change the leading coefficient, so $L_k$ is also 0 together with the leading coefficients of the polynomials in $I$ of degree exactly $k$. This makes $L_k$ an ideal of $R$: adding two polynomials of degree $k$ adds their leading coefficients (or gives degree less than $k$ when they cancel to 0), and multiplying by $r \in R$ multiplies the leading coefficient by $r$. For the same reason $L_k \subseteq L_{k+1}$: multiply by $x$.
2. **They stop growing.** $L_0 \subseteq L_1 \subseteq L_2 \subseteq \cdots$ is an increasing chain of ideals of the Noetherian ring $R$, so there is an $N$ with $L_k = L_N$ for all $k \ge N$. Hence $L_k \subseteq L_N$ for **every** $k$.
3. **The polynomials of low degree.** The polynomials of degree at most $N$ form a copy of $R^{N+1}$ (their $N + 1$ coefficients). Those that lie in $I$ form a submodule of it, and a submodule of $R^{N+1}$ over a Noetherian ring is finitely generated. So there are finitely many $g_1, \ldots, g_m \in I$ of degree at most $N$ such that every polynomial in $I$ of degree at most $N$ is $r_1 g_1 + \cdots + r_m g_m$ with $r_i \in R$.
4. **They generate $I$.** Let $J = (g_1, \ldots, g_m)$ be the ideal of $R[x]$ they generate. Since each $g_i \in I$, $J \subseteq I$. We show $f \in J$ for every $f \in I$, by strong induction on the degree $k$ of $f$.
   - If $k \le N$ (this includes $f = 0$): by Step 3, $f$ is a combination of the $g_i$, so $f \in J$.
   - If $k > N$: the leading coefficient $a$ of $f$ lies in $L_k \subseteq L_N$, so some $g \in I$ of degree $d \le N$ also has leading coefficient $a$. By the first case, $g \in J$. The polynomial $h = g \cdot x^{k - d}$ lies in $J$ and has the same degree $k$ and the same leading coefficient $a$ as $f$. So $f - h$ lies in $I$ and has degree less than $k$ (or is 0). By induction $f - h \in J$, and then $f = (f - h) + h \in J$.

   So $I = J = (g_1, \ldots, g_m)$ is finitely generated. ∎

Example: in $\mathbb{Z}[x]$, $I = (2, x)$: $L_0 = 2\mathbb{Z}$ and $L_k = \mathbb{Z}$ for $k \ge 1$, so $N = 1$, and $g_1 = 2$, $g_2 = x$ in Step 3. For $f = 3x^3 + 5x + 4$ (degree 3, leading coefficient 3), Step 4 takes $g = 3x$ ($d = 1$) and $h = 3x \cdot x^2$; then $f - h = 5x + 4 = 2 \cdot 2 + 5 \cdot x$.

## How the Lean proof follows it

In Lean, `f.natDegree` is the degree of `f`, `I.leadingCoeffNth k` is the ideal $L_k$, and `I.degreeLE N` is the set of polynomials in $I$ of degree at most $N$.

| Step | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Set-up | Rewrite "Noetherian" as "every ideal is finitely generated" and take an ideal `I` of `R[X]` | `isNoetherianRing_iff`, `isNoetherian_def` |
| 1 | `L`: the ideals `I.leadingCoeffNth k`, as an increasing sequence | `Ideal.leadingCoeffNth`, `Ideal.leadingCoeffNth_mono`, `Ideal.mem_leadingCoeffNth` |
| 2 | `N`, `hN`: the chain stops growing because `R` is Noetherian; `hLN`: $L_k \subseteq L_N$ for all $k$ | `monotone_stabilizes_iff_noetherian` |
| 3 | `s`, `hs`: a finite set spanning the polynomials of degree $\le N$ in `I` (Mathlib's building block: a submodule of $R^{N+1}$ is finitely generated); `hsI`: they lie in `I`; `hlow`: every polynomial of degree $\le N$ in `I` is in the ideal they generate | `Ideal.is_fg_degreeLE`, `Submodule.span_le_restrictScalars` |
| 4 | `Ideal.span_le` gives $J \subseteq I$; then `Nat.strong_induction_on` on the degree `k`. Case `k ≤ N` is `hlow`. Case `k > N`: `hlead` puts the leading coefficient in $L_N$, `g` is the polynomial of degree $\le N$ with the same leading coefficient, `h = g * X ^ (k - g.natDegree)`, `hdeg` and `hlc` check its degree and leading coefficient, `hsub` applies the induction to `f - h`, and the last line adds `h` back | `Polynomial.degree_mul_X_pow`, `Polynomial.leadingCoeff_mul_X_pow`, `Polynomial.degree_sub_lt_left` |

The Lean proof does not call Mathlib's own proof of the theorem, `Polynomial.isNoetherianRing`. That proof uses the same ideals of leading coefficients, so the two are close.

[View the Lean proof](Proof.lean)
