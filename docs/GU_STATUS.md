# Geometric Unity Scoreboard

Single status page for the machine-checked Lean 4.36.0 audit of **Geometric Unity** (Weinstein, 2013 Oxford lecture; April 1, 2021 draft). Summarizes [`ObserverseSignature.lean`](../GUCore/ObserverseSignature.lean) and [`Spin77Branching.lean`](../GUCore/Spin77Branching.lean).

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

## Scheduled Pre-Committed Audits (Open)

| Audit | Core Question | Status |
| --- | --- | --- |
| **A1 — Observerse signature & non-compact ghosts** | Fiber signature $(6,4)$, total $(7,7)/(9,5)$, indefinite Killing form ($24$ / $49$ ghost signs) | **Proved** in [`ObserverseSignature.lean`](../GUCore/ObserverseSignature.lean) |
| **A2 — $\mathrm{Spin}(7,7)$ spinor & generation count** | $64 = (16, 2_L) \oplus (\overline{16}, 2_R)$; 1 SM gen + 1 mirror gen, not 3 | **Proved** in [`Spin77Branching.lean`](../GUCore/Spin77Branching.lean) |
| **A3 — Shiab operator existence (Nguyen–Polya 2021)** | Does the proposed gauge-equivariant Shiab map $\Omega^2(\mathrm{ad}\,P) \to \Omega^{13}(\mathrm{ad}\,P)$ exist as claimed in the 2021 draft? | **Open** (next target) |
| **A4 — Swerve equations & Einstein–Yang–Mills recovery** | Do the GU field equations reduce to 4D GR + SM Yang–Mills–Dirac on the pullback section $\iota^* : Y^{14} \to X^4$? | **Open** |
| **A5 — Unitarity & ghost decoupling** | Does any mechanism in GU remove the 24 non-compact $\mathrm{Spin}(6,4)$ ghosts and mirror/impostor fermions? | **Open** (Level 2) |

## Sources

- [`GUCore/ObserverseSignature.lean`](../GUCore/ObserverseSignature.lean)
- [`GUCore/Spin77Branching.lean`](../GUCore/Spin77Branching.lean)
- E. Weinstein, *Geometric Unity: Author's Working Draft* (April 1, 2021).
- T. Nguyen & T. Polya, *A Response to Geometric Unity* (2021).
