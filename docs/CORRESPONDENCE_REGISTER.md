# Source discrepancies, reconstructions and downstream impact

**Review record, not an author-issued erratum.** Eric Weinstein is the author of *Geometric Unity: Author’s Working Draft* (1 April 2021). The interpretations, criticisms and alternative calculations here are the `gu-lean` reviewers’ responsibility. We do not speak for the author. No author confirmation or independent review is recorded for the entries below.

[Source version and SHA-256](RESEARCH_AGENDA.md) · [Detailed evidence and four-column comparisons](GU_ASSESSMENT.md) · [Scoreboard](GU_STATUS.md) · [Rules for corrections and publication](METHODOLOGY.md#corrections-and-publication)

The printed equations remain the baseline. IDs are permanent and denote findings, not votes against a theory. **At risk** means the cited argument depends on a disputed step, not that its conclusion is false. **Unchecked** means no credit transfers from another version. The impact lists are initial dependency traces, not exhaustive certifications.

## Source findings

### GU-001 — Which sign governs the tilted action?

- **Source:** pp. 36–40, (6.4), (6.6)–(6.14), (6.20), (6.22), (7.3)–(7.4). [Evidence and witness](GU_ASSESSMENT.md#21-highest-priority-lemma-72-fails-under-the-printed-action).
- **Finding:** **Conclusion refuted under the printed pair of definitions**, first-pass hand deduction. For $b=h^{-1}d_0h$, the stated minus action and torsion give $T'=h^{-1}Th-2b$. A nonconstant central phase gives a counterexample. The sign changes within the displayed proof. Whether this reflects a typo, incompatible conventions or another intention is unknown.
- **Direct impact:** the written equivariance argument for the two connections (6.20) and Lemma 7.2 cannot both use the specified action as claimed. **At risk:** any later covariance or redundancy argument using that transformation for $T$, including the justification of (9.4)–(9.6). This does not by itself decide the variation at fixed gauge variables or disprove the field equations.
- **Independent of this finding:** the spinor dimension arithmetic and form-degree check. **Alternative:** GU-001-R1 below. No correction adopted. The [Stage 3 comparison](GU_ASSESSMENT.md#31-first-order-construction--remaining-indexed-claims) records the projection residual for the plus variant alongside the torsion residual for the printed rule. This is a hand check, not a new Lean result.

### GU-002 — Degree of the expanded action

- **Source:** pp. 43–44, (9.2)–(9.4); p. 66, (12.24). [Evidence](GU_ASSESSMENT.md#24-swerve-the-two-displayed-versions-of-the-action-need-reconciliation).
- **Finding:** **Argument failure under the ordinary Hodge convention**, first-pass hand check. Reading the expanded term literally gives $T\wedge\star S(\xi)$ of degree two, not fourteen. The compact pairing is a distinct expression. A convention or notation we have missed could change the reading.
- **Direct impact:** equality of the two presentations of (9.4) is unsupported. **At risk:** deriving (9.5)–(9.8) from the displayed integral, and any later use of those equations *as variational consequences*. **Unaffected:** the two terms of (9.3) separately have the requested degree. No corrected integral adopted.

### GU-003 — Relative torsion coefficient

- **Source:** pp. 44–45, (9.4), (9.7). [Evidence](GU_ASSESSMENT.md#24-swerve-the-two-displayed-versions-of-the-action-need-reconciliation).
- **Finding:** **Argument failure under a common pairing normalization**, first-pass hand check. The compact mass term uses $\kappa_1/2$, the expansion $\kappa_1$. For a symmetric pairing at fixed metric the variations differ by a factor of two when the term is nonzero. A separately specified normalization could change this assessment.
- **Direct impact:** the coefficient in (9.7)–(9.8) cannot be inferred interchangeably from both versions. **At risk:** subsequent quantitative uses of that coefficient. **Unaffected:** GU-002 is a separate degree question. Neither finding fixes the other. No preferred coefficient adopted.

### GU-004 — Scalar multiplicity in the bosonic split

- **Source:** April draft p. 54, rendered (11.7)–(11.9). In (11.7) both indices start at zero. In (11.8) two full exterior algebras appear in direct sum, followed by mixed terms with both indices positive.
- **Manual check, pending independent review:** over the same field, the ranks are 2⁴·2¹⁰ = 16384 versus 2⁴ + 2¹⁰ + (2⁴−1)(2¹⁰−1) = 16385. The scalar occurs twice on the right. **Conclusion refuted narrowly** for a literal direct sum of full exterior algebras. If the notation means a sum sharing the scalar, or one pure term omits degree zero, the count changes. Neither interpretation is silently substituted or attributed to the author.
- **Impact:** (11.9) uses the original double sum starting at zero. The extra scalar in (11.8) does not by itself invalidate (11.9), the particular positive-degree slots in (11.10), or the fermion counts. Check any multiplicity inferred specifically from (11.8). Incidental Stage 4 finding, AI-assisted, not a Lean result.

## Reviewer reconstructions and corrections to our own record

### GU-001-R1 — Plus-sign rule already encoded in A3

- **Parent:** GU-001. **Provenance:** pre-existing `gu-lean` reconstruction in [the pinned A3 source](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/ShiabAudit.lean#L69), not an author correction or a new derivation of GU. The plus sign also appears in the draft’s subsequent manipulation; the choice to privilege it over (6.13) is ours.
- **Delta:** replace $-b$ by $+b$ in the transformation of $\varpi$, retaining (7.3). **Local result:** algebraic cancellation for that alternative rule. **Reconstruction failure** if reported as proof of the original (6.13) claim.
- **Propagation:** changing the subgroup sign also changes the stabilizer and projection calculations. With the original connection action the stabilizer condition (6.6) now has residual $2b$; with (6.11) the projection changes by $2\varepsilon(d_0h)h^{-1}\varepsilon^{-1}$. These are manual substitutions, not Lean results. Thus the one-sign substitution is **not a consistent global repair with those definitions held fixed**. Subsequent bundle construction, gauge invariance and physical consequences are unchecked for any further variant. Do not build on R1 as a verified replacement.

### AUD-001 — Family counts and mirror assignment

- **Our claim:** the [baseline scoreboard](https://github.com/witt3rd/gu-lean/blob/af61dae/docs/GU_STATUS.md) treated equal dimensions as proof of vector-like content and the 144 count as excluding the apparent third family. **Reconstruction failure.** [Stage 1](GU_ASSESSMENT.md#16-audit-of-the-audit) limits the result to counts. The draft’s p. 53 labels versus (12.22) remain an interpretation question, not a declared author error.
- **Impact:** withdraw the physical exclusion from A2/A4 and the ledger. Retain arithmetic. Neither presence nor absence of the claimed light families follows. See revisions `c804431` and `d08af35`.

- **FAMILIES pilot clarification:** rendered p. 61 has y in (12.13–14), x in (12.16) and y in (12.17). Stage 1 §1.5 suppresses the arguments and takes exact zero rather than the printed approximate limit. The [pilot](audits/FAMILIES/MATRIX.md) uses (12.13–14) at fixed background only. A dummy-variable change and an intended restriction to X are distinct readings; no pullback of the differential operator or error bound follows from that substitution. Interpretation pending, not an author correction.

- **Stage 4 ledger clarification:** the earlier headline “Quantitative predictions derived to date: 0” could obscure the algebraic predictions explicitly claimed on pp. 52–53 and 67. Preserve the numerical scope (rates, masses and couplings verified by this audit); distinguish the tabulated charges from a derived observable spectrum. No change to A2/A4.

### AUD-002 — Ghost counts, real projection and variation

- **Our claims:** noncompact generator counts as propagating ghost counts; raw real skew projection as a test of the draft’s $i$-weighted product; matrix and scalar checks as a verdict on the full field variation. **Reconstruction failures.** [Stage 2](GU_ASSESSMENT.md#22-observerse-signature-choices-are-not-a-particle-census) narrows each inference.
- **Impact:** withdraw those general verdicts. Preserve the restricted algebraic checks. The physical spectrum, full contraction and variational derivation remain open. See revisions `c804431` and `8ad6787`. This is not a finding against the entirety of any external critique.

## Review history

- **18 December 2026:** initial register from the retrospective review through `8ad6787`. Human project owner: Donald Thompson. AI-assisted analysis and drafting; no independent sign-off. No modification of the primary text or the pinned Lean sources. Later corrections, responses and publication amendments belong here under their original IDs.
