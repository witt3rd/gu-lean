# Methodology

This repository applies the pre-committed falsification and Lean 4 verification protocol developed in `witt3rd/vortex` to **Geometric Unity** (Eric Weinstein, 2013 Oxford lecture and April 2021 draft).

## Source-to-theorem correspondence (`ETHOS.md` / `witt3rd/vbm @ ebf98406`)

Before proving a claim or an objection — and in every independent audit — place the primary source passage beside the exact Lean declaration using the four-column correspondence table:

| Source passage and locator | Lean declaration with binders and hypotheses | Added assumptions or changed scope | What follows, what remains open |
| --- | --- | --- | --- |

Compare domains, definitions, quantifiers, direction of implication, and exceptions. If the source is unavailable or ambiguous, say so explicitly. Classify every negative finding into one of three distinct categories:

- **Reconstruction failure:** Our mathematical translation is inadequate (narrowed scope, missing structure, or mismatched domain).
- **Argument failure:** The proposed reasoning does not establish the conclusion (unjustified step, sign/domain error, or gap).
- **Conclusion refuted:** The original conclusion is demonstrably false under its stated assumptions (counterexample satisfying the original premises, or proof of the original claim's negation).

The first two do not imply the third.

## Retrospective review

Follow the [agenda](RESEARCH_AGENDA.md). The baseline A1–A4 results were visible before this review. Do not present it as blind or call a historical test pre-committed without an identifiable earlier freeze. For each claim compare the actual draft statement with the exact theorem signature: distinguish what is defined, assumed, calculated and inferred. Report missing evidence as open, not as a refutation. Cite verification commands and toolchain evidence separately from a source-level reading. Retain the original record in Git and request independent review before final disposition.

## Core Principles

1. **Freeze tests before scoring.** Every candidate mechanism, operator definition, or branching claim is evaluated against explicit, pre-stated mathematical and physical gates (existence, gauge equivariance, unitarity / absence of ghosts, chirality, and precision data).
2. **Separate Level 1 from Level 2.**
   - **Level 1 (Kinematic / Algebraic / Obstruction):** Pure dimension counts, signature counts, Lie-algebra / spinor branching, Killing-form signs, and existence/well-definedness of proposed operators. Machine-checked in Lean 4.37.0 with zero `sorry` and zero custom axioms.
   - **Level 2 (Dynamical):** A complete, ghost-free action, symmetry breaking to $\mathrm{SU}(3)_C \times \mathrm{SU}(2)_L \times \mathrm{U}(1)_Y$ at observed scales, quantitative mass/coupling predictions, and quantization.
3. **Strict epistemic labels.** Every entry in [`GU_STATUS.md`](GU_STATUS.md) carries one of:
   - **Proved** — Machine-checked theorem in Lean 4.37.0 (dual-kernel verified with `nl-fast`).
   - **Kinematic** — True for any mathematical structure with the stated symmetry/signature; does not by itself validate GU as physics.
   - **Hypothesis** — Physical identification assumed by the draft, not derived from dynamics.
   - **Obstructed / Falsified** — A proved mathematical obstruction or conflict with a physical gate (e.g., wrong-sign kinetic terms, missing operator well-definedness, or mirror-fermion doubling).
   - **Open** — Unfinished in the 2021 draft or awaiting formalization.
4. **Same-commit scoreboard discipline.** Every change to `GUCore/` or audit notes updates [`GU_STATUS.md`](GU_STATUS.md) in the same commit.
