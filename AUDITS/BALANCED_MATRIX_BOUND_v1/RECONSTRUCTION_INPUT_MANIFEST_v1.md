# Independent reconstruction input manifest, version 1

Record type: proof-blind reconstruction provenance. Mathematical status of the reconstruction: **candidate**. Bound claim: `BALANCED_MATRIX_BOUND_v1`. Reconstruction output: `AUDITS/BALANCED_MATRIX_BOUND_v1/RECONSTRUCTION_v1.md`, SHA256 `a4fafbe592ba9eaa6d5d2045567aab7ec02efcaebbc3e636229185088eb764f6`.

## Actual external mathematical inputs

The reconstructor read exactly these three supplied mathematical documents in full, and verified their supplied hashes before using them:

1. `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
2. `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md`, SHA256 `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a`.
3. `CANDIDATES/BALANCED_MATRIX_BOUND_v1/PREAUDIT_BRIEF_v2.md`, SHA256 `3781680a68168504e3640fcd3b45828a7e236cf9e4325fde4d809070b72528e4`.

The brief provided no strategy hints. No embedded reference in those inputs was followed. The statement's specialized game reduction was not used as a premise: the entire quantified matrix inequality was reconstructed directly.

## Same-reconstructor generated artifacts

These are original working outputs, not additional supplied mathematical sources:

- `AUDITS/BALANCED_MATRIX_BOUND_v1/RECONSTRUCTION_WORKING_NOTE_v1.md`, SHA256 `844647db99d746980d1e1b1952590f60240dcc94a5f65474a6841fca29367d46`. Written before the full proof, then read during the final serialization inspection. It records the coupling idea and the remaining writing tasks. Its initial inline math delimiters were inadvertently serialized as plain parentheses; it is preserved as a working record and is not the reconstruction submitted for comparison.
- `AUDITS/BALANCED_MATRIX_BOUND_v1/RECONSTRUCTION_DRAFT_v1.md`, SHA256 `a4fafbe592ba9eaa6d5d2045567aab7ec02efcaebbc3e636229185088eb764f6`. Written from scratch, then read in full from disk. The inspected bytes were copied without alteration into the immutable reconstruction output.

## Dependencies and isolation

Promoted dependencies: none. External mathematical sources: none. No candidate proof, author draft, hostile audit, checklist, registry, failure record, promoted-result file, route material, prior brief, source PDF, source LaTeX, other agent content, or public-web content was read. No sibling files were enumerated. No child agent was created. The parent supplied the input allowlist and procedural requirements, with no mathematical mechanism or unpromoted intermediate assertion. No mathematical reply from the parent was received before freezing this reconstruction.

The proof uses elementary countable product probability and integration of bounded measurable functions. Its measurable-version reduction, marginal-law verification, induced partition construction, independent class-bit law, pointwise inequality, and passage to the supremum are included in the reconstruction.

The first attempted reading command failed because the unversioned Python executable was unavailable. The versioned Python executable was then used only for file reads, hashes, and writing this agent's records. No computational experiment or mathematical software calculation was performed.

## Freeze inspection

Before freezing, the reconstructor read the serialized proof draft in full, verified there were no doubled backslashes and no unexpected control characters, and checked the conclusion and conventions against the authorized contract. The reconstruction file was created exclusively, from those inspected bytes, without overwriting an existing version. This is an author-side serialization and completeness check; it does not confer a verifier-backed or independently audited status.
