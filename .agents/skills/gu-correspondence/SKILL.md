---
name: gu-correspondence
description: Use when tracing a GU claim, objection, correction, dependency or publication back to its source.
---

# Provenance before verdict

Use `ETHOS.md` and `docs/METHODOLOGY.md` for the four-column comparison and the three negative classifications. Read the actual source, including notation on surrounding pages. Cite the edition, page and equation; disclose OCR ambiguity. Put the exact Lean quantifiers beside the claim. A surrogate tests only its own premises.

- `registry/provenance.json` is the index; `docs/CORRESPONDENCE_REGISTER.md` is the narrative. Keep IDs permanent. A reading of an original is not an author-issued correction. Link a changed rule to its parent, attribute the delta and name the branch. A competing audit or external criticism needs its own source, not the draft's attribution.
- Record directed dependencies from premise to consumer, with the kind of dependence and reason. A path means review required, not falsity. Check upstream consistency as well as downstream impacts. Run `python3 tools/provenance.py GU-001` (substitute the relevant ID); inspect additional conceptual dependencies by hand. No path is not proof of independence.
- Keep baseline module names for compatibility only. File new declarations in their layer's namespace. Sources must not import corrections. Cross-branch comparisons belong in `GUCore/Correspondence/`. Do not promote a local identity to a global repair or transfer results without a proof of equivalence or separate verification.
- Before publication, follow `docs/METHODOLOGY.md` § Corrections and publication. Include the ID, edition, narrow conclusion, actual contributors and independent review status in the public account. Keep corrections to our objections as visible as corrections to the source.
