# gu-lean

**First principle:** Audit the correspondence between the original claim and the theorem as rigorously as the proof. Put the source passage beside the Lean declaration. What did the author say, what did we assume, what did we actually prove? Hold objections to the same standard. A failed argument alone does not refute its conclusion. See [ETHOS.md](ETHOS.md).

[**Start with the bounded research agenda**](docs/RESEARCH_AGENDA.md). We are evaluating both the proposal and the scope of our existing proofs. Dimension checks alone do not establish a physical spectrum.

**Lean 4.37.0** audit of **Geometric Unity** (Weinstein, [2013 Oxford lecture](https://geometricunity.org/2013-oxford-lecture/) & April 2021 draft).

`GUCore` targets Core Lean 4.37.0 without Mathlib, proof placeholders or custom axioms. Build and independent kernel verification are distinct checks; record the tool versions and result for each.

## Status & Scoreboards

- **[Scientific assessment](docs/GU_ASSESSMENT.md)** — Stage 1: the draft’s two-plus-one fermion proposal versus the A2/A4 dimension checks. Independent review pending.

- **[docs/GU_STATUS.md](docs/GU_STATUS.md)** — Single scoreboard: proved kinematic/algebraic theorems, obstructions (non-compact ghost signs, Nguyen–Polya Shiab critique, chirality/impostor accounting), conditional claims, and open Level-2 obligations.
- **[docs/PARAMETER_LEDGER.md](docs/PARAMETER_LEDGER.md)** — Honest count of inputs vs. genuine predictions.
- **[docs/METHODOLOGY.md](docs/METHODOLOGY.md)** — Frozen-test and epistemic-labeling protocol (`Proved`, `Kinematic`, `Hypothesis`, `Obstructed`, `Data gate`).

## Build & Verify

```bash
# Requires Lean 4.37.0 (see lean-toolchain / mise.toml)
lake build GUCore
lake env nl-fast --olean GUCore
```

## Layout

- `GUCore.lean`, `GUCore/ObserverseSignature.lean` — $Y^{14} = \mathrm{Met}(X^4)$ dimension, DeWitt $(6, 4)$ fiber signature, total $(7, 7)$ / $(9, 5)$ signature, and non-compact Killing-form ghost obstruction.
- `GUCore/Spin77Branching.lean` — $\mathrm{Spin}(14)$ / $\mathrm{Spin}(7, 7)$ 64-dim Weyl spinor branching, component counts and hypercharge sums; physical chirality and family identification under review.
- `GUCore/ShiabAudit.lean` — Audit A3: Lemma 7.2 augmented-torsion equivariance (positive), $Y^{14}$ degree mismatch, Nguyen–Polya anticommutator complexification obstruction, and variational self-adjointness obstruction.
- `GUCore/SteelmanAudit.lean` — Audit A4: Steelman tests of Eq. (11.3) Rarita–Schwinger $832 = 192 + 576 + 64$ (positive) and `144` dimension check, real skew-projection of `{X, Y}`, and cubic Swerve `(1, 1/2, 1/6)` weights vs. `Sᵀ = S`.
- `docs/` — Scoreboard, parameter ledger, and methodology.
