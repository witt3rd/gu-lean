# Geometric Unity Parameter Ledger

Honest count of inputs vs. quantitative predictions in the April 2021 Geometric Unity draft.

**Stage 4 clarification · independent review pending.** Structural inputs below describe the audit parametrization; attribution to the draft is under review.

## 1. Structural Inputs & Unspecified Choices

1. Base spacetime dimension $n = 4$ and Lorentzian signature $(1, 3)$ (or $(3, 1)$).
2. Choice of trace sign on the metric fibre (draft pp. 19, 22). The audit’s DeWitt parametrization $\lambda > 1/4$ implements a sign flip; it is not a separate measured parameter supplied by the draft.
3. Choice of relative base and fiber signs on $Y^{14}$ giving $(7, 7)$ vs. $(9, 5)$.
4. Choice of Shiab contraction: (9.3) gives a candidate; §8.2 and footnote 10 distinguish the unavailable earlier choice. Full variation remains [open](GU_ASSESSMENT.md#24-swerve-the-two-displayed-versions-of-the-action-need-reconciliation).
5. Symmetry-breaking mechanism from $\mathrm{Spin}(7, 7)$ / $\mathrm{Spin}(6, 4)$ to $\mathrm{SU}(3)_C \times \mathrm{SU}(2)_L \times \mathrm{U}(1)_Y$ (not specified in the 2021 draft).
6. Scale parameters: Newton's constant $G$, cosmological constant $\Lambda$, electroweak VEV $v$, and fermion Yukawa couplings (none derived numerically in the 2021 draft).

## 2. Algebraic predictions versus observable quantities

Weinstein explicitly claims algebraic predictions on p. 67 while distinguishing the unresolved energy scales. Section 11.3 (pp. 52–53) proposes a spin-3/2 cousin with reversed weak assignments and lists additional multiplets, including a weak triplet with electric charges +2, +1, 0 (row 15). These are specific candidate quantum numbers. This audit has not verified that a fixed reduction forces them as physical particles. See [Stage 4](GU_ASSESSMENT.md#4-scientific-merit).

| Observable | GU Prediction | Status |
| --- | --- | --- |
| Additional fermionic content | Draft pp. 64–65 propose effective chirality and an apparent third family from the one-form sector. A mirror partner and an “imposter” family are not interchangeable. | **Open:** no verified mass and coupling prediction here; consult the [review agenda](RESEARCH_AGENDA.md). |
| Coupling constants ($\alpha, \alpha_s, \sin^2\theta_W$) | None derived | **Open** |
| Fermion masses / CKM / PMNS | None derived | **Open** |
| Higgs mass / self-coupling | None derived | **Open** |

## Summary

- **Independently fixed numerical masses, couplings or rates verified in this review:** **0**. This is not a count of algebraic claims.
- **Scope of Level 1:** `GUCore` checks counts of noncompact generators and spinor components. Physical ghost multiplicities and independent mirror generations do not follow from these counts alone.
