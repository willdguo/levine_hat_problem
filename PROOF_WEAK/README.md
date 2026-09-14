# Publication package: the bound \(A_4(\Pi)\le 2415/224\)

This folder is the manuscript and referee supplement for the theorem
\[
  A_4(\Pi)\le \frac{2415}{224},
  \qquad
  V_2\le \frac{805}{2240}=\frac{23}{64}.
\]

The proof is a three-case argument. It combines the promoted non-all-separated theorem
`P-SLE14-001`, the promoted selected-plane theorem `P-SELECTED-ONE-001`, the promoted literal
rank-three catalog theorem `P-ZSC-FP-001`, Proposition 3 of the supplied source note, and an
analytic sevenfold hyperplane-incidence inequality proved in the manuscript. It does not use the
large terminal-backend computation or `P-ZSC-UNION-001`.

## Reader entry points

- `output/pdf/proof_weak.pdf`: final typeset paper.
- `latex/main.tex`: LaTeX source.
- `PUBLICATION_STATEMENT.md`: self-contained package-facing theorem, conventions, and complete
  dependency boundary.
- `STATEMENT_WEAK.md`: immutable campaign freeze retained for provenance; it is not the reader's
  path-resolution entry point.
- `source/levine_hat_improved_upper.pdf`: the six-page source note containing the rank-three gap
  and balanced-matrix reduction.
- `propositions/`: exact contracts, proof text, and replayable decisive computations for the
  three promoted computer-assisted prerequisites.
- `verification/`: the exact final weak-theorem candidate and its complete verification cadence.
- `RELOCATION_MAP.md`: resolution of every retained historical path family to an exact package
  copy or an explicitly identified summary-only record.
- `propositions/AUDIT_PROVENANCE_SCOPE.md`: precise separation between replayable computations
  and non-replayable historical audit verdicts.
- `propositions/P-SLE14-001/ERRATA_AND_PATH_MAP.md`: immutable candidate typography erratum and
  designation of the clean reconstruction as the reader-facing proof.
- `BUILD.md` and `ENVIRONMENT.md`: paper build and finite-check replay instructions.
- `PDF_QA.md` and `REPLAY_RESULTS.md`: final rendering/text checks and full finite-replay results.
- `INVENTORY.tsv` and `MANIFEST.sha256`: roles and byte identities of all distributed files.

The package-wide integrity check is:

```sh
sh replay/verify_all.sh verify
```

The more expensive finite computations are described in `BUILD.md` and can be requested
individually or together. The copied leakage, hostile-audit, reconstruction, and comparison
verdicts are historical provenance records, not executable audit harnesses; see
`propositions/AUDIT_PROVENANCE_SCOPE.md`. They are not needed merely to compile the paper.

For page rendering and layout-preserving text extraction, run from the package root:

```sh
qa_dir=$(mktemp -d "${TMPDIR:-/tmp}/proof-weak-pdf-qa.XXXXXX")
pdftoppm -png -r 120 output/pdf/proof_weak.pdf "$qa_dir/page"
pdftotext -layout output/pdf/proof_weak.pdf "$qa_dir/proof_weak.txt"
pdfinfo output/pdf/proof_weak.pdf
```

Inspect every rendered page and the extracted text before release. These commands keep their QA
products outside the package tree.

The exact theorem status and promotion identifier are recorded in `PROMOTION_RECORDS.md`. Until
that file says `promoted` and the final manifest verifies, this folder remains an in-progress
publication build.
