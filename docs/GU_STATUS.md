# Geometric Unity Scoreboard

Single status page for the machine-checked Lean 4.37.0 audit of **Geometric Unity** (Weinstein, 2013 Oxford lecture; April 1, 2021 draft). Summarizes [`ObserverseSignature.lean`](../GUCore/ObserverseSignature.lean), [`Spin77Branching.lean`](../GUCore/Spin77Branching.lean), [`ShiabAudit.lean`](../GUCore/ShiabAudit.lean), and [`SteelmanAudit.lean`](../GUCore/SteelmanAudit.lean).

**2026-12-18 · [Stage 1: fermion source fidelity](GU_ASSESSMENT.md)** — First pass, pending independent review. **Kinematic:** the Clifford contraction admits a second spinor-shaped summand after restriction (mathematical argument, not proved by A4’s counts). **Open:** Eq. (12.22) labels that term, not the 144 factor, as the apparent third family. Its relation to the p. 53 labels remains unclear. The toy limit removes mass mixing, not demonstrably the extra observable currents. Neither three light families nor their impossibility follows.

**Stage 4 · [Scientific merit](GU_ASSESSMENT.md#4-scientific-merit)** — first pass, independent review pending. Specific algebraic predictions are stated; no independently fixed mass, coupling or rate was verified. Parsimony at equal scope and independent fertility remain unresolved. [GU-004](CORRESPONDENCE_REGISTER.md#gu-004--scalar-multiplicity-in-the-bosonic-split) records an extra scalar in the literal direct sum (11.8), a manual check only. No new Lean verdict.

**Stage 3 · [Indexed evidence matrix](GU_ASSESSMENT.md#3-evidence-matrix)** — ten topics reviewed provisionally. Neither sign alone preserves both printed projection invariance and torsion equivariance in general. The separate detector example is not a GU simulation.

**[FAMILIES pilot](audits/FAMILIES/MATRIX.md)** — geometric recurrence supported conditionally; selective weak visibility and a Z-width prediction remain open. The experimental probe is ours, not a prediction attributed to Weinstein. Independent review pending; no new Lean verdict.

**Retrospective review scope.** See the [bounded agenda](RESEARCH_AGENDA.md) and the [original scoreboard](https://github.com/witt3rd/gu-lean/blob/af61dae/docs/GU_STATUS.md). The scope corrections below concern what the written propositions say. They do not change Lean, certify a fresh kernel run or resolve the physics. [Stage 2: first-order consistency](GU_ASSESSMENT.md#2-consistency-does-the-first-order-construction-work-as-written) provides the detailed four-column comparisons for A1, A3 and A4. **First pass, independent review pending.** The printed action (6.13) refutes Lemma 7.2 as written, not every reformulation. The two displays in (9.4) need reconciliation. The real projection and ghost counts do not refute GU.

**Provenance and impact:** [GU-001–003, GU-001-R1 and AUD-001–002](CORRESPONDENCE_REGISTER.md) distinguish printed-source findings, the existing plus-sign reconstruction and corrections to our audit. The reconstruction does not preserve the original stabilizer and projection as written. No repair adopted; downstream claims are not refuted merely by dependency.

**Migration baseline:** [contract and provenance layers](README.md). No verdict or scientific scope change. The pre-migration tree is `50bb3f5`; the source review remains pinned to `af61dae`.

**Impact index:** [machine-readable relationships](../registry/provenance.json) · `python3 tools/provenance.py GU-001`. An edge requests review, not automatic invalidation. The narrative register controls the scope and attribution of each finding.

**Layered migration:** [module map](README.md#module-map) · [verification and open checks](MIGRATION.md). The old imports re-export the original declaration names. Line citations in the assessment refer to the frozen baseline. `74bc3eb`: 86 named blocks retained; clean Lean builds, replay and identical public probes. `nl-fast` and `lean4lean` could not load the artifacts. Independent kernel verification and migration review remain outstanding.

## Labels

| Label | Meaning |
| --- | --- |
| **Proved** | Historical baseline label (Lean and reported dual-kernel check). Current migration: **Lean-only**, independent replay outstanding. See the verification record; the physical reading is not certified. |
| **Kinematic** | True for any bundle/group with the stated dimensions or signature; does not distinguish GU dynamically. |
| **Obstructed** | Proved mathematical obstruction or unitarity/chirality conflict that the 2021 draft does not resolve. |
| **Open** | Unfinished in the 2021 draft or scheduled for a subsequent pre-committed audit module. |

## Proved (Level 1 — Kinematic & Obstructions)

### 1. Observerse $Y^{14} = \mathrm{Met}(X^4)$ Dimension, Signature & Ghost Obstruction ([`ObserverseSignature.lean`](../GUCore/ObserverseSignature.lean))

- **Observerse dimension (**Kinematic**):** `observerse_dim_eq_14` — symmetric $4\times 4$ matrices have fiber dimension $4(4+1)/2 = 10$, giving $\dim Y^{14} = 4 + 10 = 14$ (with general formula `symMatrixDim n = n * (n + 1) / 2`).
- **DeWitt fiber signature (**Proved**, **Kinematic**):** `dewitt_lorentzian_fiber_signature` — on Lorentzian $X^{1,3}$ ($1$ timelike, $3$ spacelike directions), the naive tensor-product metric on $\mathrm{Sym}^2(T^*X)$ has signature **$(7, 3)$** ($1$ time-time $+$ $6$ space-space positive, $3$ mixed time-space negative). With the standard DeWitt supermetric $G^{abcd} = \frac{1}{2}(g^{ac}g^{bd}+g^{ad}g^{bc}) - \lambda g^{ab}g^{cd}$ for $\lambda > 1/4$, the conformal trace mode flips sign from $+$ to $-$, yielding the **$(6, 4)$** fiber signature.
- **Total Observerse signature (encoded choices only):** `observerse_total_signature` — combining $X^{1,3}$ $(1, 3)$ or $(3, 1)$ with the $(6, 4)$ DeWitt fiber gives **$(7, 7)$** (split signature) or **$(9, 5)$** for the two choices of base sign with fixed fiber sign. Both are indefinite. An overall reversal of the full metric just swaps the two counts.
- **Noncompact generator counts (kinematic; physical obstruction open):** `so_pq_compact_iff`, `spin64_and_spin77_indefinite_killing` — for $\mathfrak{so}(p, q)$ of dimension $n(n-1)/2$, the number of compact (rotation) generators is $p(p-1)/2 + q(q-1)/2$ and the number of non-compact (boost) generators is $p \cdot q$. The declarations check when the noncompact count vanishes and the counts 21/24 and 42/49. An indefinite kinetic form is a concern for a naive Killing-form Yang–Mills model. The counts are not a proof of 24 or 49 propagating ghosts in GU’s constrained theory.

### 2. $\mathrm{Spin}(14)$ / $\mathrm{Spin}(7, 7)$ Weyl Spinor & Branching ([`Spin77Branching.lean`](../GUCore/Spin77Branching.lean))

- **Weyl spinor dimension (**Proved**, **Kinematic**):** `spin14_weyl_dim_eq_64` — in $d = 14 = 2 \cdot 7$, the full Dirac spinor has dimension $2^7 = 128$, splitting into chiral half-spinors $S^+$ and $S^-$ each of dimension **$64$**.
- **Dimension check, not a branching proof:** `spin14_to_spin10_spin4_branching` checks the dimensions of the proposed decomposition. The representation-theoretic input is that under $\mathrm{Spin}(14) \supset \mathrm{Spin}(10) \times \mathrm{Spin}(4)$, the 64-dim Weyl spinor decomposes as
  $$64 = (16, 2_L) \oplus (\overline{16}, 2_R)$$
  matching $16 \cdot 2 + 16 \cdot 2 = 64$.
- **Single-Weyl component count (kinematic):** [`single_weyl_64_not_three_generations`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/Spin77Branching.lean#L98) — both counts are defined as `weylDimEven 5`. Subtracting them gives zero, and 64 is less than 96. No representation action, reality constraint, symmetry breaking or mass spectrum occurs in this theorem. It does not establish an independent mirror family. The draft also uses one-form-valued spinors (pp. 64–65).

### 3. Augmented Torsion, Shiab Operator & Variational Obstruction ([`ShiabAudit.lean`](../GUCore/ShiabAudit.lean))

- **Augmented torsion equivariance (positive for the plus rule only):** `augmented_torsion_equivariant` — for any associative `DiffRing` with a Leibniz derivation `d₀`, `T(ε, ϖ) = ϖ - ε⁻¹ d₀ ε` is strictly right-equivariant (`T((ε, ϖ)·h) = h⁻¹ T(ε, ϖ) h`) under `(ε, ϖ)·h = (ε h, h⁻¹ ϖ h + h⁻¹ d₀ h)` (changing the action of Eq. 6.13, not merely simplifying Eq. 7.4). The original minus rule gives an extra `−2 h⁻¹ d₀h`.
- **Exterior degree & dimension mismatch (**Proved**, **Kinematic**):** `shiab_degree_and_dim_audit` — on $Y^{14}$, $\dim \Lambda^2 = 91$, $\dim \Lambda^{12} = 91$, $\dim \Lambda^{13} = 14$, giving fibre ranks 8,281 and 1,274 only for rank-91 coefficients. Eq. (3.34) instead uses the rank-16,384 pseudo-unitary algebra. Both terms of (9.3) have degree 13.
- **Matrix tests (kinematic, not a verdict on the external critique):** `commutator_skew_is_skew`, `commutator_trace_zero`, `anticommutator_skew_is_sym`, `anticommutator_leaves_skew` — the commutator `[X, Y]` of skew-symmetric matrices stays in $\mathfrak{so}(p, q)$ but is identically traceless (`Tr([X, Y]) = 0`), whereas the anticommutator `{X, Y}` of skew-symmetric matrices is symmetric (`∉ so(p, q)`), witnessed by `{J, J} = -2 I₂` (`trace = -4`). The draft already chooses $\mathfrak{u}(64,64)$ and uses `i(XY+YX)` in the symmetric branch, which is skew-adjoint for skew-adjoint inputs.
- **Finite-dimensional variational test (GU application open):** `quadratic_first_variation`, `variational_adjoint_obstruction` — the first variation of `⟨w, L w⟩` is `⟨α, (L + Lᵀ) w⟩`, not `2⟨α, L w⟩`, unless `L` is self-adjoint (`Lᵀ = L`); witnessed by `rotGenJ`, where `(L + Lᵀ) w = 0` while `L w ≠ 0`.

### 4. Steelman Audit of GU's Strongest Escape Hatches ([`SteelmanAudit.lean`](../GUCore/SteelmanAudit.lean))

- **Rarita–Schwinger dimension identity (kinematic — Weinstein §11.1–11.2, Eq. 11.3):** `rarita_schwinger_direct_sum_dim`, `gu_rarita_schwinger_832_split` — checks the dimension identity associated with Eq. (11.3) and verifies $832 = 192 + 576 + 64$. Establishing an equivariant direct sum and identifying a second physical family require more than dimension equality.
- **2+1 component accounting (kinematic):** [`gu_two_plus_one_exotic_and_vectorlike`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/SteelmanAudit.lean#L119) checks equal assigned counts and the numbers 144, 576 and 192. The name goes beyond the proposition: vector-like pairing and the low-energy content of the 144-dimensional sector remain open.
- **Real skew-projection escape hatch for arbitrary $\mathfrak{so}(p, q)$ (**Proved**, **Positive + Obstructed**):** `StarRing.skewPart_is_skew`, `StarRing.skewPart_anticomm_skew_eq_zero`, `indef_boost_anticomm_projection_zero` — for *any* associative ring with anti-involution (`X† = η⁻¹ Xᵀ η`, covering $\mathfrak{so}(p, q)$ in all dimensions and signatures including $\mathfrak{so}(6, 4)$ and $\mathfrak{so}(7, 7)$), projecting via `skewPart M = M - M†` stays strictly real inside $\mathfrak{so}(p, q)$, **but** `skewPart({X, Y}) = 0` identically for all skew-adjoint $X, Y \in \mathfrak{so}(p, q)$, annihilating the raw product, not the draft’s product multiplied by `i` (real examples: Euclidean `so(2)` and indefinite `so(1, 1)`).
- **Scalar polynomial and matrix tests (not the field variation):** `swerve_cubic_scalar_derivative`, `swerve_self_adjoint_iff`, `swerve_variation_self_adjoint_iff`, `swerve_self_adjoint_obstruction_witness` — check an integer polynomial with normalized coefficients `(1, 1/2, 1/6)` and show for the encoded matrices that the first variation `⟨α, S(T)⟩ + ⟨T, S(α)⟩` equals `2 ⟨α, S(T)⟩` (equivalently `(S + Sᵀ) T = 2 S T`) for all $T, \alpha$ **iff** $S^T = S$ (witnessed by `rotGenJ`).

## Source-to-theorem correspondence (A1–A4 baseline)

Per [`ETHOS.md`](../ETHOS.md) and [`METHODOLOGY.md`](METHODOLOGY.md), every audited claim and objection is placed beside its exact Lean declaration, noting narrowed scope and classifying negative findings into **Reconstruction failure**, **Argument failure**, or **Conclusion refuted**.

| Source passage and locator | Lean declaration with binders and hypotheses | Added assumptions or changed scope | What follows, what remains open |
| --- | --- | --- | --- |
| Draft §§3.1, 3.5 (pp. 19, 22): trace-sign and split-signature choices. DeWitt parametrization is the audit’s. | `ObserverseSignature.observerse_dim_eq_14`, `dewitt_lorentzian_fiber_signature`, `observerse_total_signature` (no extra hypotheses; fixed `Signature` arithmetic). | Encodes the $\lambda > 1/4$ trace-sign flip directly in `dewittFiberSig` and fixes fiber sign $(6,4)$ across both base conventions. | **Follows (Kinematic):** dimension `14` and signature arithmetic match. **Open:** derivation of the DeWitt metric signature from the manifold structure on $Y^{14}$. |
| Draft (2021) §3.2–3.5 & Yang–Mills ghost objection: internal $\mathrm{Spin}(6,4)$ / $\mathrm{Spin}(7,7)$ has indefinite Killing form. | `ObserverseSignature.so_pq_compact_iff (s : Signature)`, `spin64_and_spin77_indefinite_killing`. | Counts compact vs. non-compact generators of $\mathfrak{so}(p,q)$; does **not** formalize GU's first-order Swerve Lagrangian or constraints. | **Follows (Kinematic):** `24` / `49` non-compact generators exist; naive Killing-form YM is indefinite. **Open (Reconstruction gap for GU's action):** does not refute ghost-freedom of GU's constrained first-order action (Stage 2 / A5). |
| Draft (2021) §3.5, §11.2 (pp. 22, 50–53, 64–65): $\mathrm{Spin}(7,7)$ Weyl spinor $S^+$ and 2+1 fermion families. | `Spin77Branching.spin14_weyl_dim_eq_64`, `spin14_to_spin10_spin4_branching`, `so10_16_sm_decomposition`, `single_weyl_64_not_three_generations`. | Checks integer dimension and `U(1)_Y` trace sums only; assigns `nL = nR = 16` without representation action, reality condition, or $\Omega^1(S)$ sector. | **Follows (Kinematic):** `128 = 64 + 64`, `64 = 16·2 + 16·2`, and `16`-plet anomaly sums vanish. **Open (Reconstruction failure for 3-gen refutation):** dimension counts alone do not prove vector-like pairing or refute the full 2+1 proposal (see [`GU_ASSESSMENT.md`](GU_ASSESSMENT.md)). |
| Draft (2021) §7.1, Lemma 7.2, Eq. (7.3)–(7.4) (pp. 39–40): Augmented torsion $T(\varepsilon, \varpi) = \varpi - \varepsilon^{-1} d_{A_0} \varepsilon$ is right-equivariant. | `ShiabAudit.augmented_torsion_equivariant {R : Type} (D : DiffRing R) (one : R) (one_mul ...) (mul_sub ...) (sub_mul ...) (eps epsInv h hInv varpi : R) (hEpsInv : D.mul epsInv eps = one)`. | Abstract associative `DiffRing` with Leibniz `d0`; replaces the repeated minus sign of (6.4), (6.13) and (7.4) with `+`. | **Reconstruction failure** for the printed action. **Conclusion refuted** under (6.13) and (7.3) by a local central phase (manual, §2.1). The encoded plus-rule cancellation stands. |
| Draft (2021) §8, Eq. (8.1) & (8.4) (pp. 41–42); Nguyen–Polya (2021): Shiab contraction $i^{(1\pm 1)/2}[(\varepsilon^{-1}\Phi_r \varepsilon) \wedge \star_m \eta]_\pm$ into $\Omega^{13}(\mathrm{ad})$. | `ShiabAudit.shiab_degree_and_dim_audit`, `commutator_skew_is_skew`, `commutator_trace_zero`, `anticommutator_skew_is_sym`, `anticommutator_leaves_skew`; `SteelmanAudit.StarRing.skewPart_anticomm_skew_eq_zero`. | `ShiabAudit` uses `Mat2` (witnessing `n ≥ 2`); `SteelmanAudit` generalizes skew-projection to any associative `StarRing` with anti-involution (`so(p, q)` in arbitrary dimension/signature). Does not yet formalize the full Clifford-graded exterior product $\Lambda^r \wedge \Lambda^{12}$ on $Y^{14}$. | **Reconstruction failure:** the real skew projection does not test pseudo-unitary product (12.27). Coefficient closure works; full contraction and Weyl annihilation remain open (§2.3). |
| Draft (2021) §9, Eq. (9.4)–(9.8) (pp. 43–45) & variational obstruction note: variation of $I_1^B$ with `(1, 1/2, 1/3)` weights. | `ShiabAudit.quadratic_first_variation`, `variational_adjoint_obstruction`; `SteelmanAudit.swerve_cubic_scalar_derivative`, `swerve_variation_self_adjoint_iff`. | Finite-dimensional `Vec2`/`Mat2` pairing and 1D integer polynomial `swerveCubic1D`; does not formalize infinite-dimensional integration by parts of $d_{B_\omega}$ or nonlinear $[\varpi, \varpi]$. | **Argument failure:** the displayed forms of (9.4) disagree in degree and mass coefficient under ordinary conventions (§2.4). **Open:** symmetry of the composed differential pairing, cubic normalization and full variation. The scalar expansion does not settle these. |
| Draft (2021) §11.1–11.2, Eq. (11.1)–(11.3) (pp. 50–53): $R(U \oplus V) = R(U)\otimes S(V) \oplus S(U)\otimes R(V) \oplus S(U)\otimes S(V)$ (`832 = 192 + 576 + 64`). | `SteelmanAudit.rarita_schwinger_direct_sum_dim`, `gu_rarita_schwinger_832_split`, `gu_two_plus_one_exotic_and_vectorlike`. | Dimension arithmetic only (`raritaDim dW sW = (dW - 1) * sW`); does not construct the equivariant representation isomorphism or identify physical low-energy states. | **Follows (Kinematic):** exact dimension identity holds (`832 = 192 + 576 + 64`, `raritaDim 10 16 = 144`). **Open:** equivariant representation proof and Eq. (12.22) third-family identification (see [`GU_ASSESSMENT.md`](GU_ASSESSMENT.md)). |

## Audit coverage (not a work queue)

| Audit | Core Question | Status |
| --- | --- | --- |
| **A1 — Observerse signature & non-compact ghosts** | Fiber signature $(6,4)$, total $(7,7)/(9,5)$, noncompact generator counts (not physical ghost counts) | **Proved** in [`ObserverseSignature.lean`](../GUCore/ObserverseSignature.lean) |
| **A2 — $\mathrm{Spin}(7,7)$ spinor & generation count** | $64 = (16, 2_L) \oplus (\overline{16}, 2_R)$; physical family count open | **Dimensions checked** in [`Spin77Branching.lean`](../GUCore/Spin77Branching.lean) |
| **A3 — Shiab operator & variational obstruction** | Plus-rule identity, form ranks and matrix witnesses; printed Lemma 7.2 fails separately | **Algebra only** in [`ShiabAudit.lean`](../GUCore/ShiabAudit.lean) |
| **A4 — Steelman escape hatches (Rarita–Schwinger, projection, cubic Swerve)** | Eq. (11.3) `832 = 192 + 576 + 64` (positive) + `144` dimension check; real raw projection, scalar polynomial and matrix symmetry iff | **Algebra only** in [`SteelmanAudit.lean`](../GUCore/SteelmanAudit.lean) |
| **A5 — Unitarity & ghost decoupling (first-order spectrum)** | Which independent physical modes survive the constraints, and what are their kinetic signs and masses? | **Open, deferred** (Level 2) |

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
