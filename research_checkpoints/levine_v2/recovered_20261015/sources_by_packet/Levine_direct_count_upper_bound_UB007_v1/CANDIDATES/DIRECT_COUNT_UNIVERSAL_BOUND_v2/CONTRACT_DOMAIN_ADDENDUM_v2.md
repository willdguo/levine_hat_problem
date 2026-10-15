# Direct-count universal bound: contract-domain addendum v2

2026-10-08 UTC. Administrative pre-audit scope correction only. No mathematics, coefficient, bound, premise, or proof changes. This correction precedes leakage checking and audit; the parent reports that no gate has run on v1. No gate clearance is claimed for either version.

## Authorization and destination

The parent requested that V_d and q_d be defined for every integer d>=1 in the theorem contract, as they already are in Section 5 of the frozen proof, while all direct-count coefficient definitions remain restricted to d>=5. The requested correction also updates the reconstruction brief's contract reference. Every frozen v1 byte must remain unchanged.

The original CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v1 directory and files were frozen read-only. To preserve that freeze, the authorized adjacent-packet route was used: CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2 contains unchanged copies of all ten v1 files, plus CONTRACT_v2.md, BRIEF_v2.md, and this addendum. The copied v1 author manifest remains historical provenance for the v1 production, not a claim that its original destination paths now denote the v2 directory. This addendum documents the administrative v2 delta and its complete output inventory.

Only already authorized frozen outputs were read or copied. No new mathematical source was consulted, no proof was edited, and no numerical or symbolic mathematical execution occurred. Administrative text replacement, byte hashing, textual diff, copying, and filesystem freeze operations were used. Diff returned the ordinary status indicating that the two intended text changes exist; it did not indicate a failed write.

## Exact old and new hashes

All hashes below are complete-byte SHA-256 values.

Old CONTRACT_v1.md:
e31b29d36c6b2e352e682a8cb702a56007aa19992548c170bfb8fb2ce6415ef4

New CONTRACT_v2.md:
956f6fb7d84dd7ad11231420039173caaf8e57a623d7b48f0bff4648f46180cd

Old BRIEF_v1.md:
6386748011a2bd107b04eece75730955962bf26edb9867612c90940ce6e76044

New BRIEF_v2.md:
ec4af10b0d475240434b3b3d0107fbaa9637e64a4a5c1975c413b229093c6de8

## Complete minimal textual delta

CONTRACT_v2.md differs from CONTRACT_v1.md only by these replacements:

1. The title's version label changes from "theorem-only contract v1" to "theorem-only contract v2".

2. The single definition line

    For integers d>=5 set V_d=F_2^d, q_d=2^d-1, k_d=2^(d-1)-1, s_d=2^(d-3), r_d=2^(d-2)-1,

   is replaced by these two paragraphs:

    For every integer d>=1 set V_d=F_2^d and q_d=2^d-1.

    For integers d>=5 set k_d=2^(d-1)-1, s_d=2^(d-3), r_d=2^(d-2)-1,

BRIEF_v2.md differs from BRIEF_v1.md only by changing its title's "reconstruction brief v1" to "reconstruction brief v2" and its single CONTRACT_v1.md reference to CONTRACT_v2.md. It remains a zero-hint reconstruction brief.

No other bytes of either new document differ from its predecessor. The proof, theorem outputs, numerical coefficients, premise authorization, inherited limitations, shared root/W9 provenance, and exact remaining campaign gap are unchanged.

## Unchanged copies and complete packet inventory

The two new documents and this addendum are listed above. The following ten additional files were copied unchanged from the identically named paths in DIRECT_COUNT_UNIVERSAL_BOUND_v1. Their independently obtained post-copy hashes match the frozen v1 receipt:

- PROOF_v1.md
  4b8b330ecd891ddb4d3cd7c9e1511868e11b1049efec5aeb571fb9ad3381aa64
- CONTRACT_v1.md
  e31b29d36c6b2e352e682a8cb702a56007aa19992548c170bfb8fb2ce6415ef4
- BRIEF_v1.md
  6386748011a2bd107b04eece75730955962bf26edb9867612c90940ce6e76044
- AUTHOR_INPUT_MANIFEST_v1.md
  7e12e7c1735d0cbb76d8d7aa4e591264510c8e669dbcab92701fe9096b2ef029
- PREMISES/ODI001_STATEMENT_v1.md
  4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
- PREMISES/UB006_STATEMENT_v1.md
  408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088
- PREMISES/PMT_STATEMENT_v1.md
  0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
- PREMISES/QJD_STATEMENT_v1.md
  7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
- PREMISES/R3S_STATEMENT_v1.md
  5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
- PREMISES/HRP_STATEMENT_v2.md
  cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8

This is the entire thirteen-file v2 packet. This addendum's own complete-byte hash is supplied in the final delivery receipt to avoid a circular self-hash requirement. All v2 files and directories are frozen read-only on delivery. Every original v1 file remains untouched. Any later correction requires another version.
