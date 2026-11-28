# Dirichlet's theorem: proof with Dirichlet L-functions

[← Back to the theorem](../../)

> **Proof style: `mathlib`.** The Lean proof applies Mathlib's Dirichlet theorem `Nat.infinite_setOfPred_prime_and_eq_mod` (in `Mathlib/NumberTheory/LSeries/PrimesInAP.lean`) and only translates the hypotheses and the conclusion. The human proof below is the argument Mathlib formalizes, in outline; its analytic core, the non-vanishing of L-functions, is a long theory of its own and is only described here, not proved.

## Idea

Euler showed that there are infinitely many primes by proving that $\sum_p 1/p$ diverges, using the zeta function $\zeta(s) = \sum_n n^{-s}$ and its pole at $s = 1$. Dirichlet did the same for one residue class at a time. **Characters** $\chi$ are used to cut out the class $a$ from all the numbers, and each character has an **L-function** $L(s, \chi) = \sum_n \chi(n) n^{-s}$. The class gets the pole of the trivial character's L-function, which is $\zeta$ in disguise, while every other character contributes something bounded, because its L-function does not vanish at $s = 1$. So the sum over the primes in the class diverges as well.

## Proof

Let $d \ge 1$ and $\gcd(a, d) = 1$. Write $\varphi(d)$ for the number of remainders modulo $d$ that are coprime to $d$, and $\Lambda(n) = \log p$ if $n$ is a power $p^k$ ($k \ge 1$) of a prime $p$, and $\Lambda(n) = 0$ otherwise.

1. **Characters.** A *Dirichlet character* modulo $d$ is a function $\chi$ from the integers to the complex numbers with $\chi(m n) = \chi(m) \chi(n)$, $\chi(n)$ depending only on $n$ modulo $d$, and $\chi(n) = 0$ exactly when $\gcd(n, d) > 1$. There are $\varphi(d)$ of them, among them the *trivial* character $\chi_0$ (equal to 1 on all $n$ coprime to $d$). They satisfy the **orthogonality relation**
   $$\frac{1}{\varphi(d)} \sum_\chi \chi(a)^{-1} \chi(n) = \begin{cases} 1 & n \equiv a \pmod d, \\ 0 & \text{otherwise}. \end{cases}$$
2. **L-functions.** For real $s > 1$ the series $L(s, \chi) = \sum_{n \ge 1} \chi(n) n^{-s}$ converges absolutely and equals the Euler product $\prod_p (1 - \chi(p) p^{-s})^{-1}$, because $\chi$ is multiplicative. Taking the logarithmic derivative of the product gives
   $$-\frac{L'(s, \chi)}{L(s, \chi)} = \sum_{n \ge 1} \frac{\chi(n) \Lambda(n)}{n^s}.$$
3. **Cutting out the class.** Multiply by $\chi(a)^{-1}$, add over all $\chi$ and divide by $\varphi(d)$; by Step 1,
   $$\sum_{n \equiv a \ (d)} \frac{\Lambda(n)}{n^s} = \frac{1}{\varphi(d)} \sum_\chi \chi(a)^{-1} \left( -\frac{L'(s, \chi)}{L(s, \chi)} \right) \qquad (s > 1).$$
4. **The behaviour at $s = 1$.**
   - For $\chi_0$: $L(s, \chi_0) = \zeta(s) \prod_{p \mid d} (1 - p^{-s})$, and $\zeta$ has a simple pole at $s = 1$. So $-L'/L(s, \chi_0) = \frac{1}{s - 1} + (\text{a function bounded near } 1)$.
   - For $\chi \ne \chi_0$: $L(s, \chi)$ extends to a function that is analytic on the whole complex plane, and **it is not zero at $s = 1$** (in fact nowhere on the line $\mathrm{Re}\, s = 1$). This is the heart of Dirichlet's proof. So $-L'/L(s, \chi)$ stays bounded as $s \to 1$.
5. **Divergence.** By Steps 3 and 4,
   $$\sum_{n \equiv a \ (d)} \frac{\Lambda(n)}{n^s} = \frac{1}{\varphi(d)} \cdot \frac{1}{s - 1} + (\text{bounded}) \longrightarrow \infty \quad \text{as } s \to 1^+.$$
   Each term is at most $\Lambda(n)/n$, so the series $\sum_{n \equiv a} \Lambda(n)/n$ diverges.
6. **Only the primes matter.** The prime powers $p^k$ with $k \ge 2$ contribute at most $\sum_p \sum_{k \ge 2} \frac{\log p}{p^k} = \sum_p \frac{\log p}{p (p - 1)}$, which converges. So $\sum_{p \equiv a \ (d)} \frac{\log p}{p}$, over primes only, diverges. A sum with finitely many terms cannot diverge, so there are infinitely many primes $p \equiv a \pmod d$. ∎

Example of Step 1, $d = 4$: the two characters are $\chi_0$ (1 on odd numbers) and $\chi_1$ with $\chi_1(n) = 1$ for $n \equiv 1$ and $-1$ for $n \equiv 3 \pmod 4$. For $a = 3$: $\frac{1}{2}(\chi_0(n) - \chi_1(n))$ is 1 when $n \equiv 3$ and 0 otherwise. Here $L(1, \chi_1) = 1 - \frac{1}{3} + \frac{1}{5} - \frac{1}{7} + \cdots = \frac{\pi}{4} \ne 0$.

## How the Lean proof follows it

| Part | In `Proof.lean` | Main Lean tools |
|---|---|---|
| Translation | `hu`: $\gcd(a, d) = 1$ means that $a$ is a unit in `ZMod d`; the final `simp` turns `(p : ZMod d) = a` into `p % d = a % d` | `ZMod.isUnit_iff_coprime`, `ZMod.natCast_eq_natCast_iff'` |
| Steps 1–6 | One call to Mathlib's theorem | `Nat.infinite_setOfPred_prime_and_eq_mod` |
| Steps 1, 3 | Inside Mathlib: the class of $a$ as a combination of characters, and the corresponding L-series | `DirichletCharacter.sum_char_inv_mul_char_eq`, `ArithmeticFunction.vonMangoldt.residueClass_eq`, `ArithmeticFunction.vonMangoldt.LSeries_residueClass_eq` |
| Steps 4–5 | Inside Mathlib: the sum minus $\frac{1}{\varphi(d)(s-1)}$ extends continuously to $\mathrm{Re}\, s \ge 1$, using non-vanishing | `ArithmeticFunction.vonMangoldt.continuousOn_LFunctionResidueClassAux`, `DirichletCharacter.LFunction_ne_zero_of_one_le_re` |
| Step 6 | Inside Mathlib | `ArithmeticFunction.vonMangoldt.summable_residueClass_non_primes_div`, `ArithmeticFunction.vonMangoldt.not_summable_residueClass_prime_div` |

None of Steps 1–6 is written out in `Proof.lean`.

[View the Lean proof](Proof.lean)
