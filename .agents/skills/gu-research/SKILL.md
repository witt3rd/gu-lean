---
name: gu-research
description: Use when planning, filing, verifying or handing off a gu-lean review.
---

# Bounded review

Start at `docs/RESEARCH_AGENDA.md`, not the most recent hypothesis. Check the pinned edition and revision. Use `gu-correspondence` for findings, `lean4-vbm` for Lean changes and `lean4-spec-auditor` for independent challenge. Don't start A5 or repair missing physics during the assessment.

1. Keep the main assessment in `docs/GU_ASSESSMENT.md`. Put lengthy evidence under `docs/audits/<ID>/`, variant deltas in `docs/reconstructions/<ID>/`, decisions in `docs/decisions/`, release drafts in `docs/publication/`. Link rather than duplicate. Keep the author's PDF local. No placeholder dossiers.
2. If separately authorized, freeze new studies before scoring; put code, data, replay instructions and results together in `experiments/<study>/`. Repository checks belong in `tools/`. Preserve negative results and previously known outcomes. Never amend a freeze to fit a result.
3. Update `docs/GU_STATUS.md` in the same commit as audit notes or Lean edits. Update the ledger for changed premises. Run `python3 tools/provenance.py` and `git diff --cached --check`. Follow `AGENTS.md` for approved build hosts. Record compilation, axiom checks, replay and independent verification separately; a checker that could not read an artifact has not verified it.
4. Name the candidate revision and remaining doubts for a separate reviewer. End at the agenda stop rule. No agent may claim independent sign-off for its own work.
