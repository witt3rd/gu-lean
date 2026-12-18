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

## Corrections and publication

Maintain the [correspondence register](CORRESPONDENCE_REGISTER.md) for discrepancies in the draft, objections and our own work. Follow the [ethos](../ETHOS.md) and the four-column comparison above. A question about interpretation can remain open; do not force it into a negative verdict.

1. **Preserve the original.** Pin edition, digest, page and equation; cite the exact proposition, conventions and evidence. Never silently normalize an apparent typo or infer intent. Keep the baseline reproducible. Attribute corrections by the author only to an explicit, dated source; a later revision does not retroactively change the earlier one.
2. **Separate readings.** A demonstrably equivalent notation change needs a recorded translation, not a new theory. A change that could affect truth, domain, symmetry, solutions or predictions gets its own `GU-NNN-Rn` ID, parent, precise delta, rationale and contributor. A new physical premise is an extension, not a correction. Label it accordingly and update the ledger. Recording an existing alternative does not authorize developing one.
3. **Trace consequences in both directions.** Check upstream definitions that must still agree, direct consumers and transitive claims, including computations, observations and public summaries. Mark each affected claim unchecked until rederived or shown independent. Explain why unaffected results survive. For authorized formal work use separate versioned namespaces and files, never substitute a changed theorem under the original name. Preserve unsuccessful alternatives. Update register, evidence, scoreboard and affected ledger entries together.
4. **Review before promotion.** Record the originator, date, evidence type (text, hand derivation, computation, Lean, kernel replay), uncertainty, independent reviewer and revision. Seek the strongest contrary reading. Where practical invite the author to clarify before announcing a substantive fault. Silence is not agreement. Preserve the history of corrections to our own statements as carefully as corrections to the source.
5. **Keep attribution visible in every medium.** Name the source and version, distinguish the printed claim from our reading or variant, state the narrow result and its verification status, and link the register ID and revision. In papers give the full comparison and impact trace. On a website show the status next to the result. In a short post include the key qualifier in the post itself; if it won't fit, narrow the claim. Do not imply author endorsement, coauthorship, a proof of GU or a global refutation. Credit specific contributions and disclose AI assistance. Check redistribution rights separately. If the public conclusion changes, correct the same channels and link old and new records.

## Retrospective review

Follow the [agenda](RESEARCH_AGENDA.md). The baseline A1–A4 results were visible before this review. Do not present it as blind or call a historical test pre-committed without an identifiable earlier freeze. For each claim compare the actual draft statement with the exact theorem signature: distinguish what is defined, assumed, calculated and inferred. Report missing evidence as open, not as a refutation. Cite verification commands and toolchain evidence separately from a source-level reading. Retain the original record in Git and request independent review before final disposition.

## Core Principles

1. **Freeze tests before scoring.** Every candidate mechanism, operator definition, or branching claim is evaluated against explicit, pre-stated mathematical and physical gates (existence, gauge equivariance, unitarity / absence of ghosts, chirality, and precision data).
2. **Separate Level 1 from Level 2.**
   - **Level 1 (Kinematic / Algebraic / Obstruction):** Pure dimension counts, signature counts, Lie-algebra / spinor branching, Killing-form signs, and existence/well-definedness of proposed operators. Machine-checked in Lean 4.37.0 with zero `sorry` and zero custom axioms.
   - **Level 2 (Dynamical):** A complete, ghost-free action, symmetry breaking to $\mathrm{SU}(3)_C \times \mathrm{SU}(2)_L \times \mathrm{U}(1)_Y$ at observed scales, quantitative mass/coupling predictions, and quantization.
3. **Strict epistemic labels.** Every entry in [`GU_STATUS.md`](GU_STATUS.md) carries one of:
   - **Proved** — Machine-checked theorem in Lean 4.37.0 (dual-kernel verified with `nl-fast`). Where that verification is unavailable, explicitly report **Lean-only**, not a fresh Proved verdict.
   - **Kinematic** — True for any mathematical structure with the stated symmetry/signature; does not by itself validate GU as physics.
   - **Hypothesis** — Physical identification assumed by the draft, not derived from dynamics.
   - **Obstructed / Falsified** — A proved mathematical obstruction or conflict with a physical gate (e.g., wrong-sign kinetic terms, missing operator well-definedness, or mirror-fermion doubling).
   - **Open** — Unfinished in the 2021 draft or awaiting formalization.
4. **Same-commit scoreboard discipline.** Every change to `GUCore/` or audit notes updates [`GU_STATUS.md`](GU_STATUS.md) in the same commit.
