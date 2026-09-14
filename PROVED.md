# Promoted results

Revision: P-0008. Exact results promoted at P-0004 have status **independently audited** following the user's external human PASS, recorded in `AUDITS/EXTERNAL_HUMAN_P0004_v1.md`. `CUT-ENVELOPE-OBSTRUCTION-001` v2, `LOCAL-DEFICIT-OBSTRUCTION-001` v1, `LOCAL_HIGH_CATALOGUE_v2`, and `NINE-SEED-EXTENSION-001` v1 have status **promoted**, with no later external audit yet. The exact campaign target remains unresolved. Future versions/promotions do not inherit the prior human endorsement.

## Admitted supplied-source dependencies

The user accepts the existing case reductions in proof_weak.pdf. The following exact source propositions have current status **independently audited** under the user's recorded external human PASS. Their supplied promotion provenance remains unchanged; this campaign does not claim to have rerun the user's audit.

- SRC-SLE14: P-SLE14-001, CANDIDATE_PROOF_v1.md and CLAIM_CONTRACT_v1.md under PROOF_WEAK/propositions/P-SLE14-001/. For every partition with at most fourteen separated complementary pairs, A_4<=171/16. Evidence: that directory's audits and evidence; PROOF_WEAK/PROMOTION_RECORDS.md.
- SRC-SELECTED: P-SELECTED-ONE-001, CANDIDATE_PROOF_v2.md and CLAIM_CONTRACT_v2.md under PROOF_WEAK/propositions/P-SELECTED-ONE-001/. For all-separated partitions with at least one selected sharp restriction, A_4<=171/16. Evidence: that directory's audits; PROOF_WEAK/PROMOTION_RECORDS.md.
- SRC-CATALOG: P-ZSC-FP-001, CANDIDATE_PROOF_v4.md and CLAIM_CONTRACT_v4.md under PROOF_WEAK/propositions/P-ZSC-FP-001/. Exact fixed-plane catalog identity specified in STATEMENT.md. Evidence: that directory's audits; PROOF_WEAK/PROMOTION_RECORDS.md.
- SRC-WEAK: R-ZEROSHARP-AVG-WEAK-001-v2, CANDIDATE_PROOF_v2.md under PROOF_WEAK/verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/. The source supplies the incidence and three-case weaker result and its balanced-matrix reduction. Evidence: exact contract, dependency list, and audits in that bundle.

The rank-three gap theorem A_3<=81/16, equality exactly the sharp catalog, otherwise A_3<=161/32 is cited prior work in the supplied PDF; its code is not included. It is an admitted source theorem, not a new candidate or new promotion. Any proof using it must name this external assumption explicitly.

## COMPONENT-AVERAGING-001 v1

Status: **independently audited**. Every all-separated partition of the thirty S-0001 tokens has its A_4 score equal to a finite rational convex combination of scores of all-separated partitions with connected class graphs and at most sixteen nonempty classes. Sharpness need not be preserved. This removes disconnected class graphs from a later universal all-separated bound once every connected leaf is covered; it does not establish any numerical upper bound.

Exact proof: CANDIDATES/COMPONENT_AVERAGING_v1/CANDIDATE_PROOF_v1.md, SHA256 0fe57e33a462501f7ddbeb0a91f2f8d7405d05133c1cabe3b8b0fb97b5a3d9bb. Contract: CLAIM_CONTRACT_v1.md in the same directory, SHA256 5289efdb4eed18034caebb7b64b253dff59b06107905be06e9bede28095576c8. Promoted dependencies: none.

Full cadence passed: AUDITS/COMPONENT_AVERAGING_v1/LEAKAGE_v1.md; HOSTILE_v1.md (AC-0003); RECONSTRUCTION_v1.md; COMPARISON_v1.md; HOSTILE_SUPPLEMENT_AC0004_v1.md (all seven added items). Current checklist at promotion is AC-0004. Complete hash-bound promotion record: AUDITS/COMPONENT_AVERAGING_v1/PROMOTION_RECORD_v1.md, with its leakage-hash transcription corrected by immutable PROMOTION_RECORD_v2.md. All input versions were rehashed unchanged. The earlier unregistered audit computation is quarantined and excluded from all supporting evidence; the hostile analytic argument stands on its permitted inputs alone.

The user's external human PASS covers this exact version; see EXTERNAL_HUMAN_P0004_v1.md for scope. Original candidate and promotion records remain immutable, including historical status-at-creation descriptions.

## FOUR-CLASS-001 v1

Status: **independently audited**. Every all-separated partition of the thirty S-0001 tokens into exactly four nonempty classes satisfies A_4<=171/16, with no sharpness hypothesis. Every orientation, disconnected graph, parallel edge, and all sixteen rows are included. No attainment is asserted, and class counts at least five remain outside this theorem.

Exact proof: CANDIDATES/FOUR_CLASS_v1/CANDIDATE_PROOF_v1.md, SHA256 98c80e8596b3eeea3256faa57a33d1b684fcb7ff6edfc663200955bdd011ad2a. Exact contract: CLAIM_CONTRACT_v1.md in the same directory, SHA256 d582c78554b07e9017e67e38d0f3ad798c68ce655de9feb6343c15f72575a045. Promoted dependencies: none. This proof is independent of the component lemma.

Full cadence: AUDITS/FOUR_CLASS_v1/LEAKAGE_v1.md; HOSTILE_v1.md (AC-0004); RECONSTRUCTION_v1.md; COMPARISON_v1.md with COMPARISON_v1_HASH_CLARIFICATION.md; HOSTILE_SUPPLEMENT_AC0005_v1.md (AC-033). Current checklist AC-0005 matched at promotion. Exact observed hashes and disposition: AUDITS/FOUR_CLASS_v1/PROMOTION_RECORD_v1.md. No executable mathematical computation supports or was needed for this proof.

The user's external human PASS covers this exact version, as recorded in EXTERNAL_HUMAN_P0004_v1.md. It remains supporting progress, not campaign success.

## ATTAINMENT-001 v1

Status: **independently audited**. The explicit six-class endpoint list in CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md defines a valid all-separated partition of all thirty tokens with exact A4=171/16. Hence A4(P4)>=171/16. This removes the previously unidentified matching-lower-bound witness dependency. The missing none-sharp universal upper bound remains unresolved; no sharpness condition is asserted for this witness.

Exact proof CANDIDATES/ATTAINMENT_v1/CANDIDATE_PROOF_v1.md, SHA256 c011e4822d8603b9132b59cb5a584e1c257a2ab3751648daded0545dc724e7df; contract SHA256 50d253cd7784156dd3dd011574faeedca964a39c52eb341ac753562954ad88a7. Promoted dependencies: none. The proof analytically factors the fifteen character terms and computes every row maximum over the entire original six-bit cube.

Full cadence PASS: AUDITS/ATTAINMENT_v1/LEAKAGE_v1.md, HOSTILE_v1.md (all AC-0006 items as applicable), RECONSTRUCTION_v1.md, COMPARISON_v1.md. Complete exact-hash record: AUDITS/ATTAINMENT_v1/PROMOTION_RECORD_v1.md. Checklist AC-0006 unchanged at promotion; no supplement necessary. The user's later external human PASS covers this exact version. This is not campaign completion.

## CUT-ENVELOPE-OBSTRUCTION-001 v2

Status: **promoted**. The exact four-class partition with ordered endpoints10,02,12,03,13,23,01,23,10,02,21,03,31,23,01 is all separated, all fifteen restrictions nonsharp, and has E R(D_e)=13/2>51/8. Here D_e is its crossing-frequency set and R(D)=max_z |D intersect Q_z|. Thus the universal orientation-free auxiliary bound E R<=51/8 is false. No actual A4 value, target violation or minimality is asserted.

Exact proof: CANDIDATES/CUT_ENVELOPE_OBSTRUCTION_v2/CANDIDATE_PROOF_v2.md, SHA256 c7775e69ca5d977c4de007e2b9c85c7f5eba98ec2a450befec3bc50c859b5ca1. Contract SHA256 6d0c207b9b6ab22e117d8a2830626d004feec768e570328d4ad47963faa91227. No promoted auxiliary dependencies. Full fresh leakage, hostile AC-0008, blind reconstruction and exact comparison passed. Hash-bound record AUDITS/CUT_ENVELOPE_OBSTRUCTION_v2/PROMOTION_RECORD_v2.md. Current checklist unchanged at promotion. V1 remains retracted and unused.

**Cross-family/external audit has not run for this new version.** The previous user attestation does not cover it. Outside-referee priorities: all catalog alignments and orientation parity; actual surviving local classes and all fifteen planes; exact original-bit/all-row envelope expectation. The target remains unresolved.

## LOCAL-DEFICIT-OBSTRUCTION-001 v1

Status: **promoted**. The exact six-class ordered endpoint partition05,42,12,15,10,15,45,04,01,02,53,43,13,23,05 is all separated and none-sharp. Its fifteen local scores in normal order1..15 are (5,79/16,161/32,161/32,161/32,5,161/32,79/16,5,79/16,161/32,5,5,161/32,5), summing to75. Therefore the auxiliary assertion sum<=2397/32 (equivalently total deficit from161/32 at least9/16) is false, with excess3/32. The actual global score is335/32, below171/16 by7/32. No target refutation, optimality, class-count minimality or whole LOCAL_STRUCTURE route closure is asserted.

Exact proof CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CANDIDATE_PROOF_v1.md SHA256 a087181773faf62559d34dd5baa4e745b4098ce74a82ca38a89fc3b3eea5f4fa; contract SHA2564362161e81bedcfad6da1d79db8d514be982bdca7adcec4eaf3440afc4dbf30f. Promoted dependencies: none. Fresh leakage, hostile AC-0008, proof-blind reconstruction argument v2, and exact comparison all passed. Complete bindings and disclosed reconstruction version history: AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/PROMOTION_RECORD_v1.md. Current checklist remained AC-0008.

**Cross-family/external audit has not run.** Outside-referee priorities: all64 original assignments and16 rows in every score table; actual surviving local classes/all15 nonsharp restrictions; auxiliary versus global threshold arithmetic. The earlier human endorsement does not cover this new result. Campaign target unresolved.

## `LOCAL_HIGH_CATALOGUE_v2`

Status: **promoted**. Every all-separated rank-three partition with \(A_3>5\) lies in exactly one of the fourteen labelled orbits stated in `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md`: five sharp orbits at \(81/16\), eight nonsharp orbits at \(161/32\), and one nonsharp orbit at \(321/64\). The complete high set has \(21{,}392\) members; the literal sharp catalogue equals the union of the five sharp orbits; and no all-separated rank-three score exceeds \(81/16\).

Exact proof and full bindings are in `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CANDIDATE_PROOF_v2.md` and `AUDITS/LOCAL_HIGH_CATALOGUE_v2/PROMOTION_RECORD_v1.md`. Leakage, hostile audit at current `AC-0009`, proof-blind reconstruction, and clean exact comparison v2 passed. Promoted dependencies: none. The failed comparison v1 remains excluded.

**Cross-family/external audit has not run.** Outside-referee priorities: exhaustive generation and symmetry coverage; original shared-bit score evaluation; literal endpoint orientations and sharp-template equality.

## `NINE-SEED-EXTENSION-001` v1

Status: **promoted**. For each literal seed `M1`–`M6`, `N3`, `N7`, and `U` in `CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md`, every all-separated rank-four extension through every contracted final class count satisfies \(A_4(\pi)\leq171/16\).

Exact proof and full bindings are in `CANDIDATES/NINE_SEED_EXTENSION_v1/CANDIDATE_PROOF_v1.md` and `AUDITS/NINE_SEED_EXTENSION_v1/PROMOTION_RECORD_v1.md`. Leakage, hostile audit at current `AC-0009`, complete proof-blind reconstruction, and exact comparison passed. Promoted dependencies: none.

**Cross-family/external audit has not run.** Outside-referee priorities: monotone deficit pruning; canonical extension coverage and new-class accounting; exact completeness certificates for all nine seeds and all final class counts.
