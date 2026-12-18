# GU audit guide

[Agenda](RESEARCH_AGENDA.md) · [Assessment](GU_ASSESSMENT.md) · [Scoreboard](GU_STATUS.md) · [Findings and variants](CORRESPONDENCE_REGISTER.md) · [Inputs](PARAMETER_LEDGER.md) · [Method](METHODOLOGY.md)

## Migration contract

The scientific baseline is `af61dae`; the last pre-migration tree is [`50bb3f5`](https://github.com/witt3rd/gu-lean/tree/50bb3f5f4548398da15b13c05be1ad441c45b161). The four Lean modules are identical between these pins. The [agenda](RESEARCH_AGENDA.md) identifies the source PDF by digest. Do not redistribute the local copy.

This is a provenance migration, not a repair. Preserve the four import paths, original declaration names, hypotheses, definitions and proof bodies. Correct misleading commentary and locate historical line citations at the original revision. Classify by what a declaration actually does, not what its legacy name suggests.

| Layer under `GUCore/` | Obligation | May depend on |
|---|---|---|
| `Foundations` | General algebra and counting tools | Foundations |
| `Sources/Weinstein2021` | Explicit source data or faithfully transcribed statements, not endorsements | Foundations, same edition |
| `Audits` | Reviewer tests, including deliberately narrower models | Foundations, Sources, Audits |
| `Reconstructions` | A stated change with parent ID and impact trace | Foundations, Sources, same variant |
| `Extensions` | Separately attributed new assumptions | Foundations, Sources, named reconstructions and extensions |
| `Correspondence` | Compare branches or collect legacy results spanning branches; a conjunction is not an equivalence | All layers |

Do not populate unused layers. The four legacy modules are public import shims, never dependencies of layered modules. Existing declarations keep historical namespaces for compatibility; new work uses layer-qualified names. No archival theorem name constitutes a physical verdict. See [agent procedures](../.agents/skills/gu-research/SKILL.md).

## Acceptance

Compare the baseline and candidate declarations and their axiom reports, build each independently on an approved host, verify imports and local references, and record unavailable checks. Require a separate migration reviewer before independent sign-off. The review of the science remains separate.
