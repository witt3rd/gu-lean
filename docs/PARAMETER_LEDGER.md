# Geometric Unity Parameter Ledger

Honest count of inputs vs. quantitative predictions in the April 2021 Geometric Unity draft.

**Last updated:** 2026-12-15.

## 1. Structural Inputs & Unspecified Choices

1. Base spacetime dimension $n = 4$ and Lorentzian signature $(1, 3)$ (or $(3, 1)$).
2. Choice of DeWitt metric parameter $\lambda > 1/4$ on the metric fiber $\mathrm{Met}(X^4)$ to obtain signature $(6, 4)$ rather than $(7, 3)$.
3. Choice of overall sign convention on $Y^{14}$ giving $(7, 7)$ vs. $(9, 5)$.
4. Choice of Shiab operator $\star_\varepsilon$ (not uniquely specified in the 2021 draft; subject of Audit A3).
5. Symmetry-breaking mechanism from $\mathrm{Spin}(7, 7)$ / $\mathrm{Spin}(6, 4)$ to $\mathrm{SU}(3)_C \times \mathrm{SU}(2)_L \times \mathrm{U}(1)_Y$ (not specified in the 2021 draft).
6. Scale parameters: Newton's constant $G$, cosmological constant $\Lambda$, electroweak VEV $v$, and fermion Yukawa couplings (none derived numerically in the 2021 draft).

## 2. Quantitative Predictions

| Observable | GU Prediction | Status |
| --- | --- | --- |
| New "impostor" / mirror fermion states | Qualitative prediction of opposite-chirality partners in $64 = (16, 2_L) \oplus (\overline{16}, 2_R)$ | **No predicted mass scale** (unfalsifiable until a mass/coupling is derived) |
| Coupling constants ($\alpha, \alpha_s, \sin^2\theta_W$) | None derived | **Open** |
| Fermion masses / CKM / PMNS | None derived | **Open** |
| Higgs mass / self-coupling | None derived | **Open** |

## Summary

- **Quantitative predictions derived to date:** **0**.
- **Key Level-1 obstructions proved in `GUCore`:** Indefinite Killing form ($24$ non-compact generators in $\mathrm{Spin}(6,4)$, $49$ in $\mathrm{Spin}(7,7)$) and single-Weyl mirror doubling ($16_L \oplus \overline{16}_R$, not 3 SM generations).
