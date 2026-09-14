# Submission checklist

## Mathematical and technical checks supplied by this package

- [ ] `PROMOTION_RECORDS.md` records the exact weak-theorem candidate as promoted.
- [ ] `PUBLICATION_STATEMENT.md` is used as the self-contained reader-facing statement; no
  parent-directory statement is needed.
- [ ] `STATEMENT_WEAK.md` still has SHA-256
  `968a761ae66a8e32616c458da38448f927b19d14be106ad96c1165b3744e34a4`.
- [ ] Every historical path family is accounted for in `RELOCATION_MAP.md`, with exact copies
  distinguished from summary-only references.
- [ ] `propositions/AUDIT_PROVENANCE_SCOPE.md` is included, and no copied audit verdict is
  described as independently replayable from this package.
- [ ] Readers are directed to the clean `P-SLE14-001` reconstruction and its erratum; the
  immutable carriage-return-corrupted candidate remains byte-for-byte unchanged.
- [ ] `sh replay/verify_all.sh verify` authenticates every distributed ordinary file.
- [ ] `latexmk -pdf -jobname=proof_weak -halt-on-error -interaction=nonstopmode
  -outdir=output/pdf latex/main.tex` builds the paper.
- [ ] Every page of `output/pdf/proof_weak.pdf` has been rendered and visually inspected.
- [ ] Extracted PDF text contains both endpoints `2415/224` and `805/2240` and no draft-status
  disclaimer.
- [ ] The manuscript and supplement use the same final candidate version and dependency digests.

## Fields the submitting rights holder must decide

- [ ] Add author names, affiliations, acknowledgements, and contact information, or retain the
  anonymous title page for blind review.
- [ ] Choose a license for the manuscript and code.
- [ ] Confirm redistribution permission for the supplied source PDF and historical proposition
  artifacts, or replace them with stable public citations.
- [ ] Replace the source-note bibliography entry with complete author/journal/repository metadata
  if such metadata is available.
- [ ] Select the venue's document class, bibliography style, and disclosure language for
  computer-assisted proofs.

These are publication-administration decisions, not gaps in the stated mathematical theorem.
