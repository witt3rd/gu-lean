# Ethos

This repository adopts the formal-work ethos codified in `witt3rd/vbm` (`ebf98406`).

## First principle for formal work: prove the right claim

**Audit the correspondence between the original claim and the mathematical theorem as rigorously as you audit the proof.** Put the source passage beside the Lean declaration. What did the author say, what did we assume, what did we actually prove?

Apply the same scrutiny to objections. A failed reconstruction may expose a mistake in our translation, a gap in the argument, or a false conclusion. Distinguish them. A counterexample to an intermediate step may leave the conclusion true. To call the conclusion false, refute it under the original assumptions.

## Three distinct findings

Whenever a claim or an objection fails to go through in Lean, classify the finding explicitly:

- **Reconstruction failure:** Our mathematical translation is inadequate (wrong domain, narrowed hypothesis, or missing structure from the source).
- **Argument failure:** The author's proposed reasoning does not establish the stated conclusion (missing step, sign/domain error, or unproved intermediate claim).
- **Conclusion refuted:** The original conclusion is demonstrably false under its stated assumptions (via a counterexample satisfying the original premises or a proof of the original claim's negation).

The first two do not imply the third.

## Proof assistant boundary

The proof assistant establishes that the theorem follows from its stated premises. It does not establish that we chose the right theorem or faithfully represented the source's premises. Source-to-theorem correspondence is an independent obligation required of both authors (`.agents/skills/lean4-vbm/SKILL.md`) and auditors (`.agents/skills/lean4-spec-auditor/SKILL.md`).
