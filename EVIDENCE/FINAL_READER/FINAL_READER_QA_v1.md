# Final reader collection administrative QA — version 1

Administrative verdict: **PASS** for the exact bounded packaging checks below. This is an author-side byte-integrity and editorial-status check, not an independent mathematical audit, theorem verification, replay or status advancement. The exact final theorem remains **promoted** under the root's `P-0018` binding. Cross-family/external review has not run for this final version or its newer dependencies.

The checked collection is `EVIDENCE/FINAL_READER/FINAL_v1`. Its complete-manifest SHA256 is `a7e257c817c94a180e76cea4e0732f6c0b6a5dd1a89e3e747fe467840d871904`. The builder was not rerun and no file inside that immutable collection, `BASE_v1`, or any original source was changed.

## Observed checks

- The directory contains exactly `115` regular files and `8320948` bytes: the complete manifest plus its `114` listed files. Every listed SHA256 was recomputed successfully. Directory-entry comparison within this collection found no extra files, missing files or symlinks. No inventory outside the authorized collection was made.
- `SOURCE_MANIFEST.sha256` and `SOURCE_INDEX.json` agree on all `105` byte-exact inputs, their sizes and hashes, totaling `7773352` bytes. The original proof/source/evidence/package selection has `81` entries totaling `7507912` bytes; the other inputs provide status and administrative provenance.
- `PROOF_BOOK.md` is exactly `343673` bytes. All `36` indexed source segments were checked for valid ordered byte offsets, exact lengths, byte-for-byte equality with their included originals, and matching SHA256 values. The segments comprise `15` full proofs, `15` full claim contracts, `4` exact dependency-statement bundles, the fixed statement, and the authoritative nonseparated erratum. Each proof/contract pair agrees with its exact status-packet identity.
- The declared dependency graph contains exactly `15` nodes and `14` edges. Every node status and proof/contract digest agrees with the status packet. Every edge agrees with a declared dependency identity: `8` from final assembly, `6` from all-low, and none from the other `13` theorem nodes. This checks administrative identity agreement, not the mathematical validity of the implications.
- The final root binding, promotion record and immutable final ledger snapshot agree byte-for-byte with their included copies and supplied hashes. `FINAL_ASSEMBLY_v1` is labelled **promoted** in the binding, packet, guide and current-status index. The collection has `11` promoted theorem nodes and `4` independently audited nodes. The final external-audit field is explicitly false with a null external record; the older human attestation is not extended to the final theorem.
- The actual guide, current-status index and book editorial regions contain no unfilled `@@...@@`, `ROOT_MUST_SUPPLY`, `ROOT_SUPPLIED`, `PROMOTION_NOT_SUPPLIED` or `NOT_SUPPLIED` placeholder. The guide and status prose contain no stale claim that the main result is pending, absent or unpromoted. The word “pending” occurs in the guide only in its explanation of a computation runner's pending-count fields. All `42` guide links and `64` current-status-index links resolve to included files.
- The root-approved outside-review priorities appear in their required order and bind their requests to the final proof SHA256 and the exact relevant prerequisite proof versions. The cross-family/external-review disclosure appears prominently in the guide, current-status index and book editorial text.
- The nonseparated source preserves all five original carriage-return bytes at zero-based offsets `3230`, `3750`, `5957`, `6343`, `11304`. Its complete erratum is inserted immediately before its contract/proof chapter. No mathematical body was normalized or rewritten.

No active reader-surface packaging defect was found. The archived administrative templates deliberately retain their template slots, and the copied builder retains its example root-binding placeholders. The copied historical base guide retains its old preparation-time descriptions. These are exact administrative provenance inputs, identified as such by `SOURCE_INDEX.json`; they do not override `READER_GUIDE.md`, `CURRENT_STATUS_INDEX.md` or the rendered book editorial text. Original candidate headers are likewise preserved intentionally inside exact source segments.

## Exact input manifest

The complete finite byte-input selection is exactly the `114` paths and hashes enumerated by `EVIDENCE/FINAL_READER/FINAL_v1/SHA256SUMS.txt`, together with that manifest itself at the bound hash above. Each of those `115` files was read for hashing. Mathematical proof and computation-source bytes were not re-audited or executed. Structured administrative indexes, the rendered guide/status wrappers, selected final status metadata and the build log were inspected for the checks stated here; source excerpts were compared as bytes.

The following principal index/editorial inputs use paths relative to the checked `FINAL_v1` directory. This table identifies the exact checked outputs, while the immutable complete manifest supplies the explicit remaining file-by-file selection.

| Exact path within collection | Bytes | SHA256 |
|---|---:|---|
| `SHA256SUMS.txt` | `13653` | `a7e257c817c94a180e76cea4e0732f6c0b6a5dd1a89e3e747fe467840d871904` |
| `SOURCE_MANIFEST.sha256` | `12882` | `0638f3b3dbe4e28a42f80243efd9773b4530f9e9ba17912d68f9036dd2de9c65` |
| `SOURCE_INDEX.json` | `44388` | `c42431b1d0ae3bb7f8d2a165bee29823deb479ecb1527cf8f0f31cf28badcae4` |
| `BOOK_EXCERPT_INDEX.json` | `11811` | `952f808f547af88112b80b21bdaad699a01a0aa8efada08387fe96eebb080d8b` |
| `PROOF_BOOK.md` | `343673` | `d649d6d90d69b64efdc7f54cdf1c08c8a0a887e45646da69eabc971bbf52deae` |
| `DEPENDENCY_DAG.json` | `15766` | `681f318f7bea66c624625edc4883397664b77d0836f7f0f96fbb77b5108630b2` |
| `STATUS_PACKET.json` | `57368` | `64112a78de68c7ff806b0917981c6a13d4c331a8f7d5889c5069f45309050e03` |
| `CURRENT_STATUS_INDEX.md` | `19355` | `c27bc664ae5e9b8557256c98cb36a9b0a41b16d5fbc0d4c94673e222ef4276bd` |
| `READER_GUIDE.md` | `26730` | `b62283897611d76838f5f58d70a7d83980b0845689c7aae94092765fb432bfae` |
| `BUILD_RECEIPT.json` | `1970` | `a6fea2182b9107055f454ae8744745f8512b2f8a0118c81ebaf560f4f34e2c2b` |

The only additional original-path inputs were the following. The first three were compared with their included exact copies. The log records the root's administrative build; it was not regenerated.

| Exact repository-relative path | Bytes | SHA256 |
|---|---:|---|
| `EVIDENCE/FINAL_READER/ROOT_FINAL_BINDING_v1.json` | `2235` | `7153c2bc0c73aaedf4f92615a534cafbf0176655157bd34eda951ed3cbcfe3db` |
| `AUDITS/FINAL_ASSEMBLY_v1/PROMOTION_RECORD_v1.md` | `9012` | `2dee15d5f93d9611e41e84f5d5bdc2fd424cf8d1a8ac0d9983b95dee9bb2d720` |
| `EVIDENCE/FINAL_READER/FINAL_LEDGER_P0018_v1.md` | `27844` | `73697e714514ded85050f630a8af28972bf7fb6a61ca78fa8dcc17ec5f6b3e48` |
| `EVIDENCE/FINAL_READER/FINAL_BUILD_v1.log` | `1361` | `4d096226995a361e990f370d286ab16e9a781efb07d55066181b96906d9b4b3d` |

No reference in a status record was followed to another audit or search artifact. The full supporting leakage/hostile/reconstruction/comparison record sets remain outside the reader selection except for incidental history within the unchanged selected-plane archive. The source archive was hashed as one frozen input and was neither extracted nor executed.

## Bounds and record creation

Before the comprehensive read, the check announced a finite bound of `115` delivered files, at most `24 MiB`, with an expected local administrative runtime below `2` seconds. The combined manifest/excerpt/dependency/status-linkage check completed in approximately `0.030` seconds; this is an administrative timing, not a mathematical runtime. The existing root build log independently records `0.162067334` seconds for its prior administrative assembly.

This QA record was staged as literal UTF-8 text, read back and exclusively created outside the final collection. No source program, compiler, filter, builder or replay was run in this QA assignment. No theorem label or wave credit is conferred.
