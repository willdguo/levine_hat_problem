# Version change record — ALL_LOW_CONNECTED v1 to v2

Status: candidate protocol repair. This record is author provenance and is not a proof-blind reconstruction input.

## Exact objection

AUDITS/ALL_LOW_CONNECTED_v1/LEAKAGE_v1.md returned FAIL for the frozen v1 package. It found that the exact claim passed and the reconstruction brief passed, but v1 CLAIM_CONTRACT.md lines28 and30 supplied a proof roadmap and proof-specific referee targets beyond the exact claim. Calling that material an acceptance condition did not preserve proof blindness.

The failure applies to the exact v1 inputs and remains recorded unchanged. It does not assess or refute the mathematics.

Observed preserved input hashes (SHA-256):

| Exact v1 input | Digest |
|---|---|
| AUDITS/ALL_LOW_CONNECTED_v1/LEAKAGE_v1.md | 889cbd23fed4cc0927768cf618567d906b2251268f40c565178494b72cf46233 |
| CANDIDATES/ALL_LOW_CONNECTED_v1/CANDIDATE_PROOF.md | 9432d2ebfe3e23ba5eb1c68700213879dfd4ba25a78815a52b772ef01550a700 |
| CANDIDATES/ALL_LOW_CONNECTED_v1/CLAIM_CONTRACT.md | 80437614d529adbd011c31711cbad23b741e4565227fffdef0fe40a37775b094 |
| CANDIDATES/ALL_LOW_CONNECTED_v1/RECONSTRUCTION_BRIEF.md | 6e3186c722ba578bc26e77681c7268d8eed1f7401632852d750015080c3b0094 |
| CANDIDATES/ALL_LOW_CONNECTED_v1/INPUT_MANIFEST.md | 908277aa2f7e711ec80919e5dc550a0f93995cec473374c8a7b76d93143df7e1 |

## Material repair

The v2 contract deletes the entire proof-object and acceptance-condition section, removes method-specific exclusions and explanatory dependency commentary, and contains only the original domain, necessary definitions, hypotheses, conclusion, scope, promoted dependencies:none and generic candidate status. This changes the information supplied to a reconstruction worker; it is not a cosmetic resubmission of the failed contract.

Nothing from the removed roadmap or referee instructions is moved into the reconstruction brief. The three brief hints that passed the v1 leakage check remain verbatim. Its title changes only from v1 to v2.

## Unchanged mathematics and preserved versions

The candidate proof is copied from v1 with only its title version label changed to v2. Its definitions, theorem, hypotheses, arguments, equations, cases, numerical values and conclusion are unchanged. The exact theorem in the contract remains the same restricted connected all-low-local claim. Promoted dependencies remain none.

All four frozen v1 candidate artifacts and the frozen leakage report are preserved without edits. The v2 package is a new version awaiting a fresh leakage gate; this record does not convert the old FAIL into a PASS and confers no mathematical status change.

The repair's inputs, file comparisons and integrity hashes are recorded by the v2 input manifest and freeze notice.
