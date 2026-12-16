# Geometric Unity Scoreboard

Single status page for the machine-checked Lean 4.36.0 audit of **Geometric Unity** (Weinstein, 2013 Oxford lecture; April 1, 2021 draft). Summarizes [`ObserverseSignature.lean`](../GUCore/ObserverseSignature.lean), [`Spin77Branching.lean`](../GUCore/Spin77Branching.lean), [`ShiabAudit.lean`](../GUCore/ShiabAudit.lean), and [`SteelmanAudit.lean`](../GUCore/SteelmanAudit.lean).

**Last updated:** 2026-12-15. Initial Level-1 algebraic & signature audit (`GUCore`).

## Labels

| Label | Meaning |
| --- | --- |
| **Proved** | Machine-checked theorem in `GUCore` (zero Mathlib, zero `sorry`, dual-kernel `nl-fast` verified). |
| **Kinematic** | True for any bundle/group with the stated dimensions or signature; does not distinguish GU dynamically. |
| **Obstructed** | Proved mathematical obstruction or unitarity/chirality conflict that the 2021 draft does not resolve. |
| **Open** | Unfinished in the 2021 draft or scheduled for a subsequent pre-committed audit module. |

## Proved (Level 1 — Kinematic & Obstructions)

### 1. Observerse $Y^{14} = \mathrm{Met}(X^4)$ Dimension, Signature & Ghost Obstruction ([`ObserverseSignature.lean`](../GUCore/ObserverseSignature.lean))

- **Observerse dimension (**Kinematic**):** `observerse_dim_eq_14` — symmetric $4\times 4$ matrices have fiber dimension $4(4+1)/2 = 10$, giving $\dim Y^{14} = 4 + 10 = 14$ (with general formula `symMatrixDim n = n * (n + 1) / 2`).
- **DeWitt fiber signature (**Proved**, **Kinematic**):** `dewitt_lorentzian_fiber_signature` — on Lorentzian $X^{1,3}$ ($1$ timelike, $3$ spacelike directions), the naive tensor-product metric on $\mathrm{Sym}^2(T^*X)$ has signature **$(7, 3)$** ($1$ time-time $+$ $6$ space-space positive, $3$ mixed time-space negative). With the standard DeWitt supermetric $G^{abcd} = \frac{1}{2}(g^{ac}g^{bd}+g^{ad}g^{bc}) - \lambda g^{ab}g^{cd}$ for $\lambda > 1/4$, the conformal trace mode flips sign from $+$ to $-$, yielding the **$(6, 4)$** fiber signature.
- **Total Observerse signature (**Proved**, **Kinematic**):** `observerse_total_signature` — combining $X^{1,3}$ $(1, 3)$ or $(3, 1)$ with the $(6, 4)$ DeWitt fiber gives **$(7, 7)$** (split signature) or **$(9, 5)$** depending on overall sign convention; in *every* sign convention, both positive and negative counts are $\ge 5$ (strictly indefinite).
- **Non-compact Killing-form ghost obstruction (**Proved**, **Obstructed**):** `so_pq_compact_iff`, `spin64_and_spin77_indefinite_killing` — for $\mathfrak{so}(p, q)$ of dimension $n(n-1)/2$, the number of compact (rotation) generators is $p(p-1)/2 + q(q-1)/2$ and the number of non-compact (boost) generators is $p \cdot q$. The Killing form is definite if and only if $p \cdot q = 0$. For the internal fiber group $\mathrm{Spin}(6, 4)$ ($21$ compact, $24$ non-compact) and full group $\mathrm{Spin}(7, 7)$ ($42$ compact, $49$ non-compact), the Killing form is strictly indefinite — meaning any naive Yang–Mills kinetic term $\mathrm{Tr}(F \wedge \star F)$ carries **24 (or 49) wrong-sign ghost gauge fields**.

### 2. $\mathrm{Spin}(14)$ / $\mathrm{Spin}(7, 7)$ Weyl Spinor & Branching ([`Spin77Branching.lean`](../GUCore/Spin77Branching.lean))

- **Weyl spinor dimension (**Proved**, **Kinematic**):** `spin14_weyl_dim_eq_64` — in $d = 14 = 2 \cdot 7$, the full Dirac spinor has dimension $2^7 = 128$, splitting into chiral half-spinors $S^+$ and $S^-$ each of dimension **$64$**.
- **$\mathrm{Spin}(10) \times \mathrm{Spin}(4)$ branching (**Proved**, **Kinematic**):** `spin14_to_spin10_spin4_branching` — under $\mathrm{Spin}(14) \supset \mathrm{Spin}(10) \times \mathrm{Spin}(4)$, the 64-dim Weyl spinor decomposes as
  $$64 = (16, 2_L) \oplus (\overline{16}, 2_R)$$
  matching $16 \cdot 2 + 16 \cdot 2 = 64$.
- **Single-generation + mirror accounting (**Proved**, **Obstructed**):** `single_weyl_64_gives_one_gen_plus_mirror` — a single $S^+(Y^{14})$ contains **1** Standard Model generation ($16_L$, 32 real / 16 Weyl components) plus **1** opposite-chirality mirror ("impostor") generation ($\overline{16}_R$), **not 3** Standard Model generations ($3 \times 16 = 48$ chiral Weyl states in the same chirality). Getting 3 generations in GU relies on the Rarita–Schwinger / bundle-valued spinor sector ($\Omega^1 \otimes S$, etc.), which also introduces higher-spin / wrong-chirality states not yet shown to decouple.

### 3. Augmented Torsion, Shiab Operator & Variational Obstruction ([`ShiabAudit.lean`](../GUCore/ShiabAudit.lean))

- **Augmented torsion equivariance (**Proved**, **Positive** — Weinstein 2021 Lemma 7.2):** `augmented_torsion_equivariant` — for any associative `DiffRing` with a Leibniz derivation `d₀`, `T(ε, ϖ) = ϖ - ε⁻¹ d₀ ε` is strictly right-equivariant (`T((ε, ϖ)·h) = h⁻¹ T(ε, ϖ) h`) under `(ε, ϖ)·h = (ε h, h⁻¹ ϖ h + h⁻¹ d₀ h)` (correcting the `-` sign typo on the first line of Eq. 7.4).
- **Exterior degree & dimension mismatch (**Proved**, **Kinematic**):** `shiab_degree_and_dim_audit` — on $Y^{14}$, $\dim \Lambda^2 = 91$, $\dim \Lambda^{12} = 91$, $\dim \Lambda^{13} = 14$, giving $\dim \Omega^2(\mathrm{ad}) = 8{,}281$ vs. $\dim \Omega^{13}(\mathrm{ad}) = 1{,}274$, with $14 - 2 = 12 \neq 13$ (forcing an extra $1$-form contraction $\Phi_1$).
- **Commutator vs. anticommutator complexification obstruction (**Proved**, **Obstructed** — Nguyen–Polya 2021):** `commutator_skew_is_skew`, `commutator_trace_zero`, `anticommutator_skew_is_sym`, `anticommutator_leaves_skew` — the commutator `[X, Y]` of skew-symmetric matrices stays in $\mathfrak{so}(p, q)$ but is identically traceless (`Tr([X, Y]) = 0`), whereas the anticommutator `{X, Y}` of skew-symmetric matrices is symmetric (`∉ so(p, q)`), witnessed by `{J, J} = -2 I₂` (`trace = -4`). Multiplying by `i` in Eq. (8.1) forces complexification into $\mathfrak{u}(64, 64)$.
- **Variational self-adjointness obstruction (**Proved**, **Obstructed**):** `quadratic_first_variation`, `variational_adjoint_obstruction` — the first variation of `⟨w, L w⟩` is `⟨α, (L + Lᵀ) w⟩`, not `2⟨α, L w⟩`, unless `L` is self-adjoint (`Lᵀ = L`); witnessed by `rotGenJ`, where `(L + Lᵀ) w = 0` while `L w ≠ 0`.

### 4. Steelman Audit of GU's Strongest Escape Hatches ([`SteelmanAudit.lean`](../GUCore/SteelmanAudit.lean))

- **Rarita–Schwinger direct-sum identity (**Proved**, **Positive** — Weinstein §11.1–11.2, Eq. 11.3):** `rarita_schwinger_direct_sum_dim`, `gu_rarita_schwinger_832_split` — proves Eq. (11.3) for all $u, v \ge 1$ and instantiates it on both chiral summands of $S^+(Y^{14}) = (2_L \otimes 16) \oplus (2_R \otimes \overline{16})$ to verify $832 = 192 + 576 + 64$, confirming that a genuine second copy of $S(Y^{14})$ reappears inside $R(U^4 \oplus V^{10})$ (Weinstein's "2 true families").
- **2+1 exotic & vector-like accounting (**Proved**, **Obstructed**):** `gu_two_plus_one_exotic_and_vectorlike` — both true copies ($64 + 64 = 128$) remain strictly vector-like in 4D ($N_L = N_R = 32$), the remaining 4D spin-½ "impostor" sector sits in $\dim R(V^{10}) = 9 \times 16 = 144 \neq 16$ of $\mathrm{Spin}(10)$ ($576$ vector-like components), alongside $192$ 4D spin-3/2 states.
- **Real skew-projection escape hatch for arbitrary $\mathfrak{so}(p, q)$ (**Proved**, **Positive + Obstructed**):** `StarRing.skewPart_is_skew`, `StarRing.skewPart_anticomm_skew_eq_zero`, `indef_boost_anticomm_projection_zero` — for *any* associative ring with anti-involution (`X† = η⁻¹ Xᵀ η`, covering $\mathfrak{so}(p, q)$ in all dimensions and signatures including $\mathfrak{so}(6, 4)$ and $\mathfrak{so}(7, 7)$), projecting via `skewPart M = M - M†` stays strictly real inside $\mathfrak{so}(p, q)$, **but** `skewPart({X, Y}) = 0` identically for all skew-adjoint $X, Y \in \mathfrak{so}(p, q)$, annihilating the anticommutator term in Eq. (8.1) (witnessed on both Euclidean `so(2)` and indefinite `so(1, 1)`).
- **Cubic Swerve weights & self-adjointness gate (**Proved**, **Positive + Obstructed** — §9, Eq. 9.4):** `swerve_cubic_scalar_derivative`, `swerve_self_adjoint_iff`, `swerve_variation_self_adjoint_iff`, `swerve_self_adjoint_obstruction_witness` — constructively (zero `Classical.choice`) confirms that Weinstein's `(1, 1/2, 1/6)` Chern–Simons-like cubic weights integrate curvature in the 1D / self-adjoint case, while proving that the first variation `⟨α, S(T)⟩ + ⟨T, S(α)⟩` equals `2 ⟨α, S(T)⟩` (equivalently `(S + Sᵀ) T = 2 S T`) for all $T, \alpha$ **iff** $S^T = S$ (witnessed by `rotGenJ`).

## Scheduled Pre-Committed Audits (Open)

| Audit | Core Question | Status |
| --- | --- | --- |
| **A1 — Observerse signature & non-compact ghosts** | Fiber signature $(6,4)$, total $(7,7)/(9,5)$, indefinite Killing form ($24$ / $49$ ghost signs) | **Proved** in [`ObserverseSignature.lean`](../GUCore/ObserverseSignature.lean) |
| **A2 — $\mathrm{Spin}(7,7)$ spinor & generation count** | $64 = (16, 2_L) \oplus (\overline{16}, 2_R)$; 1 SM gen + 1 mirror gen, not 3 | **Proved** in [`Spin77Branching.lean`](../GUCore/Spin77Branching.lean) |
| **A3 — Shiab operator & variational obstruction** | Lemma 7.2 equivariance (positive); degree $12 \neq 13$, commutator/anticommutator complexification, and variational self-adjointness obstruction | **Proved** in [`ShiabAudit.lean`](../GUCore/ShiabAudit.lean) |
| **A4 — Steelman escape hatches (Rarita–Schwinger, projection, cubic Swerve)** | Eq. (11.3) `832 = 192 + 576 + 64` (positive) + `144` exotic/vector-like count; `skewPart({X,Y}) = 0`; cubic Swerve `(1, 1/2, 1/6)` (positive) + `Sᵀ = S` iff | **Proved** in [`SteelmanAudit.lean`](../GUCore/SteelmanAudit.lean) |
| **A5 — Unitarity & ghost decoupling (first-order spectrum)** | Does the linearized first-order Swerve action avoid the 24 non-compact $\mathrm{Spin}(6,4)$ ghosts and decouple the $192$ spin-3/2 + $144$-multiplet + mirror states? | **Open** (Level 2) |

## Sources

- [`GUCore/ObserverseSignature.lean`](../GUCore/ObserverseSignature.lean)
- [`GUCore/Spin77Branching.lean`](../GUCore/Spin77Branching.lean)
- [`GUCore/ShiabAudit.lean`](../GUCore/ShiabAudit.lean)
- [`GUCore/SteelmanAudit.lean`](../GUCore/SteelmanAudit.lean)
- E. Weinstein, [*Geometric Unity: 2013 Oxford Lecture*](https://geometricunity.org/2013-oxford-lecture/) (May 23, 2013).
- E. Weinstein, *Geometric Unity: Author's Working Draft* (April 1, 2021).
- [*A Portal Special Presentation — Geometric Unity: A First Look*](https://theportal.wiki/wiki/A_Portal_Special_Presentation-_Geometric_Unity:_A_First_Look) (The Portal Wiki).
- T. Nguyen & T. Polya, *A Response to Geometric Unity* (2021).
- [*GU Variational Obstruction*](https://pdfhost.io/v/k2fD5U757m_GU_variational_obstruction) (variational obstruction note).
