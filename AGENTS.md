# gu-lean

**First principle: Audit the correspondence between the physical claim and the mathematical theorem as rigorously as you audit the proof.** See [`ETHOS.md`](ETHOS.md).

Before marking a claim **Proved**, cite the source passage and compare it with the Lean declaration’s actual hypotheses and conclusion. State what was assumed, what was proved and what remains open. A dimension count alone proves neither a representation decomposition nor a physical particle spectrum. Apply the same standard to objections as to the theory, and explicitly distinguish **Reconstruction failure**, **Argument failure**, and **Conclusion refuted**.

Lean 4.37.0 audit of **Geometric Unity** (Eric Weinstein, 2013 Oxford lecture and April 2021 draft).

**Never silently repair a source or an objection.** Read `docs/METHODOLOGY.md` § Corrections and publication. Log discrepancies, alternative readings and our own mistakes in `docs/CORRESPONDENCE_REGISTER.md`; trace affected claims and preserve the original. Every public statement, including social posts, must distinguish the author’s version from our contribution and state the review status.

**Procedure:** load `.agents/skills/gu-research/SKILL.md` for research work and `.agents/skills/gu-correspondence/SKILL.md` for source claims, variants and corrections. See `docs/README.md` for the layer contract. Never import a legacy facade from a layered module.

## Research scope

Start with `docs/RESEARCH_AGENDA.md`. This is an evidence review, not a construction effort. No new physics, repairs or A5 work without Donald’s decision. Read `docs/METHODOLOGY.md` before scoring. Keep the primary text, commentary, Lean propositions and physical conclusions separate. Historical descriptions below are module topics, not verdicts.

## Invariants

- **Core-first, zero-Mathlib `GUCore`:** `GUCore` depends only on Core Lean 4.37.0 + `Std`. Any future Mathlib-backed differential-geometry / real-analytic modules live in a separate library (`GUAnalytic`).
- **Zero `sorry` / `axiom` / `unsafe`:** Never introduce `sorry`, `admit`, `axiom`, `unsafe`, `implemented_by`, or `csimp`. Modeling hypotheses live in explicit `structure` interfaces paired with non-vacuity witnesses.
- **Lean 4.37.0 `module` hygiene:** Put `module` on line 1, wrap exported APIs in `@[expose] public section ... end`, keep proofs private where appropriate, and keep modules focused (~150–300 lines).
- **No builds on `roger`:** `roger` has `/etc/vbm/no-build-host`. Run all `lake` and `nl-fast` commands on `mcfeely` (or `R2D2`).
- **Scoreboard invariant:** Any change to `GUCore/` or `docs/` audit notes must update `docs/GU_STATUS.md` in the same commit.

## Build & Verify (`mcfeely`)

```bash
rsync -az --delete --exclude .lake --exclude .git \
  ~/src/witt3rd/gu-lean/ mcfeely:~/src/witt3rd/gu-lean/

ssh mcfeely 'cd ~/src/witt3rd/gu-lean && eval "$(mise env -s bash)" && lake build GUCore'
ssh mcfeely 'cd ~/src/witt3rd/gu-lean && eval "$(mise env -s bash)" && lake env nl-fast --olean GUCore'
```

## Map

- `GUCore.lean`, `GUCore/` — zero-Mathlib Lean 4.37.0 library:
  - `GUCore/ObserverseSignature.lean` — Observerse $Y^{14} = \mathrm{Met}(X^4)$ dimension, DeWitt metric fiber signature $(6, 4)$ & total signature $(7, 7)$ / $(9, 5)$, non-compact Killing-form ghost obstruction for $\mathrm{Spin}(6, 4)$ / $\mathrm{Spin}(7, 7)$.
  - `GUCore/Spin77Branching.lean` — $\mathrm{Spin}(14)$ / $\mathrm{Spin}(7, 7)$ Weyl spinor dimension ($64$), $\mathrm{Spin}(10) \times \mathrm{Spin}(4)$ branching ($16_L \oplus \overline{16}_R$ + impostor sector), and exact anomaly/chirality accounting.
  - `GUCore/ShiabAudit.lean` — Audit A3: Lemma 7.2 augmented-torsion equivariance (positive), $Y^{14}$ exterior degree/dimension mismatch ($14 - 2 \neq 13$), Nguyen–Polya commutator/anticommutator complexification obstruction, and variational self-adjointness obstruction.
  - `GUCore/SteelmanAudit.lean` — Audit A4: Steelman tests of GU's strongest escape hatches — Eq. (11.3) Rarita–Schwinger direct-sum identity ($832 = 192 + 576 + 64$) vs. `144` exotic/vector-like accounting, real `skewPart` projection killing `{X, Y}`, and cubic Swerve `(1, 1/2, 1/6)` weights vs. `Sᵀ = S` necessity.
- `ETHOS.md` — first principle for formal work (`witt3rd/vbm @ ebf98406`): source-to-theorem correspondence and the three failure classes (`Reconstruction failure`, `Argument failure`, `Conclusion refuted`).
- `.agents/skills/lean4-vbm/SKILL.md`, `.agents/skills/lean4-spec-auditor/SKILL.md` — author and independent auditor skills requiring side-by-side source-to-theorem correspondence.
- `docs/GU_STATUS.md` — single public scoreboard (Proved, Falsified / Obstructed, Conditional, Open Level-2 obligations) and side-by-side correspondence table.
- `docs/PARAMETER_LEDGER.md` — inputs vs. genuine predictions ledger.
- `docs/METHODOLOGY.md` — pre-committed falsification & epistemic-label protocol.
