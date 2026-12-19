# gu-lean

**First principle:** Audit the correspondence between the original claim and the theorem as rigorously as the proof. Put the source passage beside the Lean declaration. What did the author say, what did we assume, what did we actually prove? Hold objections to the same standard. A failed argument alone does not refute its conclusion. See [ETHOS.md](ETHOS.md).

[**Start with the bounded research agenda**](docs/RESEARCH_AGENDA.md). We are evaluating both the proposal and the scope of our existing proofs. Dimension checks alone do not establish a physical spectrum.

**Lean 4.37.0** audit of **Geometric Unity** (Weinstein, [2013 Oxford lecture](https://geometricunity.org/2013-oxford-lecture/) & April 2021 draft).

`GUCore` targets Core Lean 4.37.0 without Mathlib, proof placeholders or custom axioms. Build and independent kernel verification are distinct checks; record the tool versions and result for each.

## Status & Scoreboards

- **[Discrepancies and downstream impact](docs/CORRESPONDENCE_REGISTER.md)** — our review findings, not author-issued errata. The printed draft, reviewer reconstructions and corrections to our own audit are tracked separately. Independent review pending.

- **[Scientific assessment](docs/GU_ASSESSMENT.md)** — Stages 1–4: source fidelity, consistency, evidence matrix and [scientific merit](docs/GU_ASSESSMENT.md#4-scientific-merit). Independent review pending.

- **[docs/GU_STATUS.md](docs/GU_STATUS.md)** — Single scoreboard: algebraic results, scope corrections, conditional claims and open physical obligations.
- **[docs/PARAMETER_LEDGER.md](docs/PARAMETER_LEDGER.md)** — Honest count of inputs vs. genuine predictions.
- **[docs/METHODOLOGY.md](docs/METHODOLOGY.md)** — Frozen-test and epistemic-labeling protocol (`Proved`, `Kinematic`, `Hypothesis`, `Obstructed`, `Data gate`).

## Build & Verify

```bash
# Requires Lean 4.37.0 (see lean-toolchain / mise.toml)
lake build GUCore
lake env nl-fast --olean GUCore
```

## Layout

[Audit directory and module provenance](docs/README.md) · [Research workflow](.agents/skills/gu-research/SKILL.md) · [Correction workflow](.agents/skills/gu-correspondence/SKILL.md)

The four paths below remain public import facades. Read the [module map](docs/README.md#module-map) to distinguish source transcriptions, tests and reconstructions. Use `python3 tools/provenance.py GU-001` to trace affected claims. The [migration record](docs/MIGRATION.md) distinguishes Lean replay from unavailable independent checks.

- `GUCore.lean`, `GUCore/ObserverseSignature.lean` — $Y^{14} = \mathrm{Met}(X^4)$ dimension, DeWitt $(6, 4)$ fiber signature, total $(7, 7)$ / $(9, 5)$ signature, and noncompact generator counts, not physical ghost counts.
- `GUCore/Spin77Branching.lean` — $\mathrm{Spin}(14)$ / $\mathrm{Spin}(7, 7)$ 64-dim Weyl spinor branching, component counts and hypercharge sums; physical chirality and family identification under review.
- `GUCore/ShiabAudit.lean` — Audit A3: augmented-torsion cancellation for a different sign from (6.13), form degrees and finite-dimensional matrix tests.
- `GUCore/SteelmanAudit.lean` — Audit A4: Steelman tests of Eq. (11.3) Rarita–Schwinger $832 = 192 + 576 + 64$ (positive) and `144` dimension check, real skew-projection of the raw product, scalar polynomial expansion and matrix self-adjointness.
- `docs/` — Scoreboard, parameter ledger, and methodology.
