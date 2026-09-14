# Promoted results

Revision: P-0003. COMPONENT-AVERAGING-001 v1 and FOUR-CLASS-001 v1 are promoted below; the exact campaign target remains unresolved.

## Admitted supplied-source dependencies

The user accepts the existing case reductions in proof_weak.pdf. The following exact source propositions have inherited status **promoted**, as reported in the supplied package's promotion records; this campaign does not claim to have rerun their verification or any outside-family audit.

- SRC-SLE14: P-SLE14-001, CANDIDATE_PROOF_v1.md and CLAIM_CONTRACT_v1.md under PROOF_WEAK/propositions/P-SLE14-001/. For every partition with at most fourteen separated complementary pairs, A_4<=171/16. Evidence: that directory's audits and evidence; PROOF_WEAK/PROMOTION_RECORDS.md.
- SRC-SELECTED: P-SELECTED-ONE-001, CANDIDATE_PROOF_v2.md and CLAIM_CONTRACT_v2.md under PROOF_WEAK/propositions/P-SELECTED-ONE-001/. For all-separated partitions with at least one selected sharp restriction, A_4<=171/16. Evidence: that directory's audits; PROOF_WEAK/PROMOTION_RECORDS.md.
- SRC-CATALOG: P-ZSC-FP-001, CANDIDATE_PROOF_v4.md and CLAIM_CONTRACT_v4.md under PROOF_WEAK/propositions/P-ZSC-FP-001/. Exact fixed-plane catalog identity specified in STATEMENT.md. Evidence: that directory's audits; PROOF_WEAK/PROMOTION_RECORDS.md.
- SRC-WEAK: R-ZEROSHARP-AVG-WEAK-001-v2, CANDIDATE_PROOF_v2.md under PROOF_WEAK/verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/. The source supplies the incidence and three-case weaker result and its balanced-matrix reduction. Evidence: exact contract, dependency list, and audits in that bundle.

The rank-three gap theorem A_3<=81/16, equality exactly the sharp catalog, otherwise A_3<=161/32 is cited prior work in the supplied PDF; its code is not included. It is an admitted source theorem, not a new candidate or new promotion. Any proof using it must name this external assumption explicitly.

## COMPONENT-AVERAGING-001 v1

Status: **promoted**. Every all-separated partition of the thirty S-0001 tokens has its A_4 score equal to a finite rational convex combination of scores of all-separated partitions with connected class graphs and at most sixteen nonempty classes. Sharpness need not be preserved. This removes disconnected class graphs from a later universal all-separated bound once every connected leaf is covered; it does not establish any numerical upper bound.

Exact proof: CANDIDATES/COMPONENT_AVERAGING_v1/CANDIDATE_PROOF_v1.md, SHA256 0fe57e33a462501f7ddbeb0a91f2f8d7405d05133c1cabe3b8b0fb97b5a3d9bb. Contract: CLAIM_CONTRACT_v1.md in the same directory, SHA256 5289efdb4eed18034caebb7b64b253dff59b06107905be06e9bede28095576c8. Promoted dependencies: none.

Full cadence passed: AUDITS/COMPONENT_AVERAGING_v1/LEAKAGE_v1.md; HOSTILE_v1.md (AC-0003); RECONSTRUCTION_v1.md; COMPARISON_v1.md; HOSTILE_SUPPLEMENT_AC0004_v1.md (all seven added items). Current checklist at promotion is AC-0004. Complete hash-bound promotion record: AUDITS/COMPONENT_AVERAGING_v1/PROMOTION_RECORD_v1.md, with its leakage-hash transcription corrected by immutable PROMOTION_RECORD_v2.md. All input versions were rehashed unchanged. The earlier unregistered audit computation is quarantined and excluded from all supporting evidence; the hostile analytic argument stands on its permitted inputs alone.

No outside-model-family audit is available or claimed. First outside-referee checks: the full conditional sign-cube bijection and row-independent score correction; the whole-component endpoint exchange; preservation of separation and exact mixture iteration. The exact original candidate file remains immutable, including its historical status-at-creation line; this promotion record supplies its current status.

## FOUR-CLASS-001 v1

Status: **promoted**. Every all-separated partition of the thirty S-0001 tokens into exactly four nonempty classes satisfies A_4<=171/16, with no sharpness hypothesis. Every orientation, disconnected graph, parallel edge, and all sixteen rows are included. No attainment is asserted, and class counts at least five remain outside this theorem.

Exact proof: CANDIDATES/FOUR_CLASS_v1/CANDIDATE_PROOF_v1.md, SHA256 98c80e8596b3eeea3256faa57a33d1b684fcb7ff6edfc663200955bdd011ad2a. Exact contract: CLAIM_CONTRACT_v1.md in the same directory, SHA256 d582c78554b07e9017e67e38d0f3ad798c68ce655de9feb6343c15f72575a045. Promoted dependencies: none. This proof is independent of the component lemma.

Full cadence: AUDITS/FOUR_CLASS_v1/LEAKAGE_v1.md; HOSTILE_v1.md (AC-0004); RECONSTRUCTION_v1.md; COMPARISON_v1.md with COMPARISON_v1_HASH_CLARIFICATION.md; HOSTILE_SUPPLEMENT_AC0005_v1.md (AC-033). Current checklist AC-0005 matched at promotion. Exact observed hashes and disposition: AUDITS/FOUR_CLASS_v1/PROMOTION_RECORD_v1.md. No executable mathematical computation supports or was needed for this proof.

Cross-family audit has not run. First outside-referee checks: singleton saturation and rank cases; forced frequencies and row-difference uniqueness; endpoint-orientation parity contradiction; original score normalization and arbitrary graph edge cases. The bound's proof is promoted, not independently audited, and is supporting progress rather than campaign success.
