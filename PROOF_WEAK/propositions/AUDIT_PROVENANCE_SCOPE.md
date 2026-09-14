# Audit and replay provenance scope

This file separates three different notions that must not be conflated: package integrity,
finite-computation replay, and historical mathematical audit.

## What is replayable

The proposition computations distributed here are replayable from package-local inputs:

| proposition | replay entry point | decisive distributed evidence |
|---|---|---|
| `P-SLE14-001` | `replay/replay_sle14.sh` | `propositions/P-SLE14-001/evidence/universal_checker_v6.cpp`, run plan, reference output, and reference log |
| `P-SELECTED-ONE-001` | `replay/replay_selected_one.sh` | the sealed candidate directory and `EVIDENCE_ARCHIVE_v2.tar` under `propositions/P-SELECTED-ONE-001/` |
| `P-ZSC-FP-001` | `replay/replay_zsc_fp.sh` | `EVIDENCE_ARCHIVE_v3.tar` and `EVIDENCE_MANIFEST_v3.json` under `propositions/P-ZSC-FP-001/` |

The package-wide integrity command checks the distributed byte manifest. A successful integrity
check proves only that the files match the package manifest. A successful finite replay additionally
recomputes the proposition-specific exact output. Neither operation repeats a hostile mathematical
audit or a proof-blind reconstruction interview.

The final weak theorem introduces no new exhaustive search. Its new ingredients—the catalog
bridge, the sevenfold incidence inequality, the marginal-law calculation, the three-case split,
and the balanced-matrix consequence—are written as mathematical arguments in `latex/main.tex` and
in the promoted candidate under `verification/`.

## What the copied audit records are

Every file in a proposition's `audits/` directory and every file in
`verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/` is a preserved, version-bound historical
verdict or reconstruction. The package copies retain the original hashes where exact copies are
distributed. They are supplied so a reader can inspect what was checked, what inputs were
authenticated, what scope was excluded, and which exact candidate version was promoted.

The verdict files are not executable audit harnesses. Some historical input manifests, checklist
snapshots, support programs, evidence directories, route transcripts, and model-context isolation
records named inside them are deliberately not distributed. Accordingly:

- the proposition audit verdicts are **non-replayable provenance summaries** from this package
  alone;
- the final weak-theorem audit records are inspectable exact copies, but the original independent
  agent contexts and their isolation cannot be recreated by running a script; and
- the presence of a `PASS` file does not by itself constitute a new third-party audit of this
  publication package.

`RELOCATION_MAP.md` resolves every retained historical path and distinguishes exact byte copies
from summary-only references. No missing audit-support path is silently redirected to a different
program or certificate.

## Status and review boundary

The historical campaign promoted `P-SLE14-001`, `P-SELECTED-ONE-001`, `P-ZSC-FP-001`, and the
exact final weak candidate identified in `PROMOTION_RECORDS.md`. The promotion record is a compact,
digest-bound extract rather than a copy of the entire campaign ledger.

The requester separately attested to manual checks of the three named promoted inputs and the weak
all-separated zero-sharp averaging claim, as recorded in
`verification/USER_MANUAL_ATTESTATION_SCOPE_v1.md`. That attestation did not bind the final
assembled version-2 candidate bytes. The publication theorem is therefore labelled **promoted**,
not `independently audited`.

For independent publication review, a referee should read the reader-facing proof, rerun the three
finite proposition checks if desired, verify the catalog identification against Proposition 3 of
the source note, and then audit the incidence and marginal-law argument. Historical audit summaries
are evidence about the development process, not a substitute for that review.
