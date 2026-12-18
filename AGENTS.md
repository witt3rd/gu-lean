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

- `GUCore/` — [module map and layer rules](docs/README.md). Four legacy paths remain public import facades; add no new declarations there. `Sources/Weinstein2021/` holds attributed inputs only, `Audits/` includes narrowed models, `Correspondence/` collects cross-branch checks.
- `registry/provenance.json` — run `python3 tools/provenance.py` before commits. `tools/check_migration.py` is a one-time baseline comparison.
  - A1: signature and generator counts, not physical ghosts.
  - A2: spinor component counts and hypercharge traces, not a family census.
  - A3: `Reconstructions/GU001R1/` is the plus-sign variant, not the printed rule.
  - A4: dimension arithmetic, raw projection and finite-dimensional variation models.
- `ETHOS.md` — first principle for formal work (`witt3rd/vbm @ ebf98406`): source-to-theorem correspondence and the three failure classes (`Reconstruction failure`, `Argument failure`, `Conclusion refuted`).
- `.agents/skills/lean4-vbm/SKILL.md`, `.agents/skills/lean4-spec-auditor/SKILL.md` — author and independent auditor skills requiring side-by-side source-to-theorem correspondence.
- `docs/GU_STATUS.md` — single public scoreboard (Proved, Falsified / Obstructed, Conditional, Open Level-2 obligations) and side-by-side correspondence table.
- `docs/PARAMETER_LEDGER.md` — inputs vs. genuine predictions ledger.
- `docs/METHODOLOGY.md` — pre-committed falsification & epistemic-label protocol.
