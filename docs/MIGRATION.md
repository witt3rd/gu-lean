# GUCore migration verification and review handoff

**18 December 2026 · Candidate `74bc3eb` · Lean-only; independent acceptance pending.** The scientific source audit remains pinned to `af61dae`. The last tree before the infrastructure changes was `50bb3f5`. Those two trees have identical Lean inputs. No repair was adopted.

## Results from the migration author

| Check | Evidence |
|---|---|
| Source preservation | `python3 tools/check_migration.py` compared 86 named source blocks including proof bodies, ignoring block comments, by qualified name. All matched `50bb3f5`. This is a restricted text check, not equivalence of arbitrary Lean programs. |
| Fresh compilation | On `mcfeely`, separate new directories with only `GUCore/`, `GUCore.lean`, `lean-toolchain` and `lakefile.toml`. Lean 4.37.0 (`8ace68f`), `lake build GUCore`: baseline 13 jobs, candidate 51 jobs, both passed. One cold wall-clock sample each, 1.235 s and 1.236 s respectively; not a benchmark. |
| Public declarations | Four probes each imported one historical module. Combined `#check` output for 85 named public declarations plus `#print axioms` for 37 public theorems was byte-identical. SHA-256 of each full transcript: `6aea637d4de66411dcabb6292ef78de11bd35085eab5c86e8a478e90ad546ab8`. The remaining named block is a private helper. Auto-generated declarations are not separately inventoried. |
| Axiom reports | 18 public theorems with no axiom dependencies. Others used subsets of `propext`, `Classical.choice`, `Quot.sound`. No additional dependencies reported. |
| Lean replay | `lake env leanchecker GUCore` passed before and after. `leanchecker-paranoid` also returned success for the candidate root and each of its 23 modules individually. These are not counted as the required independent kernel. |
| Independent checking | `nl-fast --olean GUCore` could not read olean format 4 on either tree. `lean4lean GUCore` reported incompatible headers. Neither verified the candidate. `#min_imports` was unavailable in the baseline Core environment; imports were instead selected by dependency and checked by compilation and the layout script. |
| Scientific boundary | Only the ordinary fermion table data was placed in `Sources`. The previously encoded alternative sign is `Reconstructions/GU001R1`, not an original claim. The printed counterexample remains a hand argument. No A5, new physical theory or independent review. |

## Independent reviewer checklist

Use a fresh reviewer and verify against the pinned Git objects, not just this summary. From a checkout of `74bc3eb` with full history, generate probes using `python3 tools/check_migration.py --probes /tmp/<new-probe-directory>` and run `python3 tools/provenance.py GU-001`. On an approved host build `50bb3f5` and `74bc3eb` in separate clean directories. In each, run `lake env lean` on the same four probe files in lexical order, concatenating stdout; compare the transcripts. Check the new import paths and visibility, including any generated declarations required by consumers. Retry independent verification with a compatible checker and record the version and exact roots.

Review the [layer assignments](README.md#module-map), primary-source references and [impact trace](CORRESPONDENCE_REGISTER.md) separately. Confirm that no statement or proof acquired new assumptions, no mathematical alternatives were declared equivalent, and no reclassification was presented as author endorsement. Record findings in a separate commit with the scoreboard. The migration author cannot supply this sign-off.
