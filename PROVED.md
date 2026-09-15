# Promoted results

Revision: `P-0019`. Every exact result already promoted in `P-0018` now has status **independently audited**, under the user's explicit publication-request attestation: “You may assume I have manually checked all the promoted results awaiting human/external audits.” Authority and exact source bindings: `AUDITS/EXTERNAL_HUMAN_P0018_v1.json`. This advances the audit status of existing versions only; no proof body, contract or dependency changed. Earlier progress and outstanding-audit descriptions below are historical and superseded by this revision. Future substantive versions do not inherit this attestation.

The exact final theorem and all fourteen required prerequisites are included as complete LaTeX arguments in `PROOF/`, with its compiled PDF and four necessary computation supplements. `PROOF/provenance/SOURCE_MAP.json` records the exact mathematical versions; `PROOF/provenance/PUBLICATION_VALIDATION.json` records editorial fidelity, replay, compilation and layout validation. Publication translation is not a new mathematical claim.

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

Status: **independently audited**. The exact four-class partition with ordered endpoints10,02,12,03,13,23,01,23,10,02,21,03,31,23,01 is all separated, all fifteen restrictions nonsharp, and has E R(D_e)=13/2>51/8. Here D_e is its crossing-frequency set and R(D)=max_z |D intersect Q_z|. Thus the universal orientation-free auxiliary bound E R<=51/8 is false. No actual A4 value, target violation or minimality is asserted.

Exact proof: CANDIDATES/CUT_ENVELOPE_OBSTRUCTION_v2/CANDIDATE_PROOF_v2.md, SHA256 c7775e69ca5d977c4de007e2b9c85c7f5eba98ec2a450befec3bc50c859b5ca1. Contract SHA256 6d0c207b9b6ab22e117d8a2830626d004feec768e570328d4ad47963faa91227. No promoted auxiliary dependencies. Full fresh leakage, hostile AC-0008, blind reconstruction and exact comparison passed. Hash-bound record AUDITS/CUT_ENVELOPE_OBSTRUCTION_v2/PROMOTION_RECORD_v2.md. Current checklist unchanged at promotion. V1 remains retracted and unused.

Historical pre-attestation note, superseded by `P-0019`: **Cross-family/external audit has not run for this new version.** The previous user attestation does not cover it. Outside-referee priorities: all catalog alignments and orientation parity; actual surviving local classes and all fifteen planes; exact original-bit/all-row envelope expectation. The target remains unresolved.

## LOCAL-DEFICIT-OBSTRUCTION-001 v1

Status: **independently audited**. The exact six-class ordered endpoint partition05,42,12,15,10,15,45,04,01,02,53,43,13,23,05 is all separated and none-sharp. Its fifteen local scores in normal order1..15 are (5,79/16,161/32,161/32,161/32,5,161/32,79/16,5,79/16,161/32,5,5,161/32,5), summing to75. Therefore the auxiliary assertion sum<=2397/32 (equivalently total deficit from161/32 at least9/16) is false, with excess3/32. The actual global score is335/32, below171/16 by7/32. No target refutation, optimality, class-count minimality or whole LOCAL_STRUCTURE route closure is asserted.

Exact proof CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CANDIDATE_PROOF_v1.md SHA256 a087181773faf62559d34dd5baa4e745b4098ce74a82ca38a89fc3b3eea5f4fa; contract SHA2564362161e81bedcfad6da1d79db8d514be982bdca7adcec4eaf3440afc4dbf30f. Promoted dependencies: none. Fresh leakage, hostile AC-0008, proof-blind reconstruction argument v2, and exact comparison all passed. Complete bindings and disclosed reconstruction version history: AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/PROMOTION_RECORD_v1.md. Current checklist remained AC-0008.

Historical pre-attestation note, superseded by `P-0019`: **Cross-family/external audit has not run.** Outside-referee priorities: all64 original assignments and16 rows in every score table; actual surviving local classes/all15 nonsharp restrictions; auxiliary versus global threshold arithmetic. The earlier human endorsement does not cover this new result. Campaign target unresolved.

## `LOCAL_HIGH_CATALOGUE_v2`

Status: **independently audited**. Every all-separated rank-three partition with \(A_3>5\) lies in exactly one of the fourteen labelled orbits stated in `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md`: five sharp orbits at \(81/16\), eight nonsharp orbits at \(161/32\), and one nonsharp orbit at \(321/64\). The complete high set has \(21{,}392\) members; the literal sharp catalogue equals the union of the five sharp orbits; and no all-separated rank-three score exceeds \(81/16\).

Exact proof and full bindings are in `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CANDIDATE_PROOF_v2.md` and `AUDITS/LOCAL_HIGH_CATALOGUE_v2/PROMOTION_RECORD_v1.md`. Leakage, hostile audit at current `AC-0009`, proof-blind reconstruction, and clean exact comparison v2 passed. Promoted dependencies: none. The failed comparison v1 remains excluded.

Historical pre-attestation note, superseded by `P-0019`: **Cross-family/external audit has not run.** Outside-referee priorities: exhaustive generation and symmetry coverage; original shared-bit score evaluation; literal endpoint orientations and sharp-template equality.

## `NINE-SEED-EXTENSION-001` v1

Status: **independently audited**. For each literal seed `M1`–`M6`, `N3`, `N7`, and `U` in `CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md`, every all-separated rank-four extension through every contracted final class count satisfies \(A_4(\pi)\leq171/16\).

Exact proof and reconciled full bindings are in `CANDIDATES/NINE_SEED_EXTENSION_v1/CANDIDATE_PROOF_v1.md` and `AUDITS/NINE_SEED_EXTENSION_v1/PROMOTION_RECORD_v2.md`, SHA256 `1706b0535553e7e57bcb11139ae8f9b2cef5964513e84bd026a2bed218e14746`. The first promotion record's comparison digest did not match its preserved comparison file. Both remain immutable; a fresh isolated comparison version 2 passed and supplies the valid replacement binding. No mathematical failure was found. Leakage, hostile audit at current `AC-0009`, complete proof-blind reconstruction, and this fresh exact comparison passed. Promoted dependencies: none. The temporary reliance hold is resolved.

Historical pre-attestation note, superseded by `P-0019`: **Cross-family/external audit has not run.** Outside-referee priorities: monotone deficit pruning; canonical extension coverage and new-class accounting; exact completeness certificates for all nine seeds and all final class counts.

## `INC-PUNCTURED-TRIANGLE-UNION-001` version 1

Status: **independently audited**. Let \(X=\mathbb F_2^4\setminus\{0,a,b\}\), for distinct nonzero \(a,b\), and let \(f:X\to W\setminus\{0\}\) have spanning image in a finite-dimensional binary vector space of dimension \(r\). For uniform \(\lambda\in W^*\), let \(E_f\) mean that some frequency triangle in \(X\) has all three image evaluations equal to one. Then \(r\geq5\) implies \(\Pr(E_f)\geq1/8\), and \(r\geq6\) implies \(\Pr(E_f)\geq7/32\). Repeated image values are allowed; no graph-realizability hypothesis is imposed.

Exact proof `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CANDIDATE_PROOF.md`, SHA256 `926560b4be9d36482de3ce6d68110d3d0595eb89d6a6eaaca07e7af40c8c3890`; exact contract `CLAIM_CONTRACT.md` in that directory, SHA256 `41211e7a078b7f827a5ca69d0187c2642c38ed577dab2ea5b183c022d62908f9`. Promoted dependencies: none. All lemmas are proved analytically in the candidate. Full leakage, hostile audit at unchanged `AC-0009`, complete blind reconstruction, and exact comparison version 2 passed. All bindings are in `AUDITS/INC_PUNCTURED_TRIANGLE_UNION_v1/PROMOTION_RECORD_v1.md`, SHA256 `7eaff9b633d53e00665b87596e2a5b98d9b31eba3c5a715e0e6c8e12a050db65`.

This removes the punctured-domain probability dependency from a future all-low proof. Its conditional application to the original graph bits and the other graph ranges still require a complete argument.

Historical pre-attestation note, superseded by `P-0019`: **Cross-family/external audit has not run.** Outside-referee priorities: extension across the missing points and zero quotient values; the normal-span rank bound; the quantitative affine-event union in the original uniform dual law.

## `INC-SPARSE-SHORT-CYCLES-001` version 1

Status: **independently audited**. Let \(G=(W,E)\) be any loopless multigraph with no isolated vertices, fifteen edges, at least fourteen distinct unordered endpoint pairs, and \(|W|-\kappa(G)\geq10\). Label its edges bijectively by \(\mathbb F_2^4\setminus\{0\}\). For independent uniform original vertex bits and their crossing-frequency set \(D\), the probability that \(D\) is contained in none of the sets \(Q_z=\{a:a\cdot z=1\}\), \(z\ne0\), is at least \(13/32\). Disconnected graphs and the possible doubled pair are included; no orientation or sharpness condition is imposed.

Exact proof `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CANDIDATE_PROOF_v1.md`, SHA256 `2dc592192e409f861e8b710cb9a1efe156912b4a3a2b5632b916703bbd917869`; exact contract in that directory `CLAIM_CONTRACT_v1.md`, SHA256 `9a9f85084125db86167d205fbb7dd27941bd531fa7e8c3b618cb8353e5d9bc43`. Promoted dependencies: none. The complete new leakage, hostile audit version 2 at unchanged `AC-0009`, blind reconstruction, and exact comparison passed. Full bindings and preserved formatting history are in `AUDITS/INC_SPARSE_SHORT_CYCLES_v1/PROMOTION_RECORD_v1.md`, SHA256 `14cf356a840c5c380e89375d0443d325778981698da4b172ad15e61523c720f4`. No mathematical computation is a premise.

This removes the sparse-graph probability dependency from the future all-low proof. The original sum-free candidate and its nonvalidating comparison remain unchanged; they are not promoted by this new theorem.

Historical pre-attestation note, superseded by `P-0019`: **Cross-family/external audit has not run.** Outside-referee priorities: short even sets with a doubled pair; cycle-vector and frequency-hyperplane incidence; probability normalization with locally isolated vertices.

## `INC_RANK_NINE_TREE_v1`

Status: **independently audited**. For every connected loopless multigraph on ten vertices with fifteen edges and at least fourteen unordered endpoint pairs, every bijective edge labelling by \(\mathbb F_2^4\setminus\{0\}\) has original independent-vertex-bit crossing support contained in none of the sets \(Q_z=\{a:a\cdot z=1\}\), \(z\ne0\), with probability at least \(201/512\). Parallel edges, arbitrary degrees, and the empty-support convention are covered. Promoted dependencies: none.

Exact proof `CANDIDATES/INC_RANK_NINE_TREE_v1/CANDIDATE_PROOF_v1.md`, SHA256 `10421ea89200c83585e2493cc1718730f865dfec97e0088f2ec6ba57187cf163`; contract `CLAIM_CONTRACT_v1.md` in the same directory, SHA256 `9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe`. Fresh leakage, hostile audit at unchanged `AC-0009`, complete blind reconstruction, and exact comparison version 2 passed. Full bindings: `AUDITS/INC_RANK_NINE_TREE_v1/PROMOTION_RECORD_v1.md`, SHA256 `9210e77b460bc4d715bf7e74bb26362863850225e68b5c3441a65829850f6f56`. The earlier distinct rank-nine candidate remains candidate; no verdict transfers from it.

This removes the ten-vertex probability dependency from a future all-low proof. No full score theorem is asserted by this lemma.

Historical pre-attestation note, superseded by `P-0019`: **Cross-family/external audit has not run.** Outside-referee priorities: spanning-tree existence under arbitrary labels and allowed multiplicities; the complete nine-frequency compatible-subset count; original-bit uniformity and the event-inclusion direction.

## `BALANCED_MATRIX_BOUND_v1`

Status: **independently audited**. For every positive even \(m\), positive \(n\), and binary \(m\times n\) matrix \(M\) with distinct labelled columns each containing \(m/2\) ones, define \(A_M(\tau)\) by one original independent fair bit per actual column class and the maximum over all labelled rows. Then \(V_2\le n^{-1}\max_{\tau\in\mathcal P_n}A_M(\tau)\). Repeated rows, all partitions, arbitrary unbounded measurable strategies, completed-measure conventions and almost-everywhere strategy versions are included. Promoted dependencies: none.

Exact proof `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CANDIDATE_PROOF_v1.md`, SHA256 `1286f20fb7d0f183080229a88fc30c868534487c40083820dd828f5d73aa3677`; exact contract in the same directory, SHA256 `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a`. Full fresh leakage for accepted hint-free brief version 2, hostile audit at unchanged `AC-0009`, complete blind reconstruction and exact comparison passed. Full bindings: `AUDITS/BALANCED_MATRIX_BOUND_v1/PROMOTION_RECORD_v1.md`, SHA256 `cdcfd2c0eb600ef3a6a5e70abc2ceeff88a1c1433c1bf6ecf702fdfe7d161535`. The original brief's leakage failure remains preserved; no failure was overwritten or transferred.

This removes the general measurable-game reduction dependency from the final assembly. The finite optimum and campaign target still need their complete cadences.

Historical pre-attestation note, superseded by `P-0019`: **Cross-family/external audit has not run.** Outside-referee priorities: conditional original class-bit independence; the pointwise maximum with unbounded selected coordinates; measurable versions and bounded product integration; normalization by the number of columns.

## `INC_DENSE_SUPPORT_v1`

Status: **independently audited**. For every connected loopless multigraph with fifteen edges labelled bijectively by \(\mathbb F_2^4\setminus\{0\}\), the original independent vertex-bit crossing support is contained in none of the sets \(Q_z=\{a:a\cdot z=1\}\), \(z\ne0\), with probability at least \(3/8\), provided the graph has at most thirteen distinct unordered endpoint pairs or at most six vertices. The empty support is good. All multiplicities and label placements are included; no orientation, sharpness or local-score hypothesis is used. Promoted dependencies: none.

Exact proof `CANDIDATES/INC_DENSE_SUPPORT_v1/CANDIDATE_PROOF_v1.md`, SHA256 `4b7f88426b99c7dc0806f2f6f9d9a67185fade10ac2f41891a26509595bc948c`; exact contract in that directory, SHA256 `3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90`. Fresh leakage, hostile audit at unchanged `AC-0009`, complete blind reconstruction and exact comparison version 2 passed. Root read every full record and rehashed all bindings. Immutable record: `AUDITS/INC_DENSE_SUPPORT_v1/PROMOTION_RECORD_v1.md`. The formatting-damaged first comparison remains preserved; no mathematical input or verdict changed in its second version.

This removes the multiplicity/dense-support dependency from the future all-low score theorem. The score assembly and exact campaign target still need their full cadences.

Historical pre-attestation note, superseded by `P-0019`: **Cross-family/external audit has not run.** Outside-referee priorities: affine triangle-event identity and union bounds; repeated endpoint-class exhaustion; the six-vertex even-cut/frequency-space comparison; the adjacent missing/doubled-pair witness and original-bit normalization.

## `INC_CLIQUE_BOUND_v1`

Status: **independently audited**. Every finite connected simple undirected graph with fifteen edges and \(C=7,8,9\) vertices has respectively at most \(9,6,5\) four-cliques, counted by four-element vertex subsets. There are no frequency-label, bit, score or orientation hypotheses. Promoted dependencies: none.

Exact proof `CANDIDATES/INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md`, SHA256 `443547080c7a59ad6e9e827b7dcbd5d0ff3db6e80e373e338e8aaaffbc7b35e4`; exact contract in the same directory, SHA256 `44b4606f6b77bf33ffcdcff8d94e8d7938d95651386173a2b262ab18c350484a`. Leakage, hostile audit at unchanged `AC-0009`, complete blind reconstruction and exact comparison all passed. Root read all complete records and rehashed all bindings. Immutable record: `AUDITS/INC_CLIQUE_BOUND_v1/PROMOTION_RECORD_v1.md`. Every auxiliary fact is proved analytically, without computation.

This removes the unlabelled clique-count dependency from the future all-low theorem. The labelled support-probability statement and the two score assemblies remain to complete their cadences.

Historical pre-attestation note, superseded by `P-0019`: **Cross-family/external audit has not run.** Outside-referee priorities: transfer injection and newness of its images; connectivity and strict termination; all minimum-degree recurrence cases; the exhausted-edge argument for two four-cliques.

## `INC_CLIQUE_PROBABILITY_v1`

Status: **independently audited**. For every finite connected simple fifteen-edge graph on \(C=7,8,9\) vertices, every bijective labelling by \(\mathbb F_2^4\setminus\{0\}\), and the original independent uniform vertex bits, let \(K\) count its actual four-cliques. The probability \(p\) that the crossing-frequency support is contained in none of the sets \(Q_z=\{a:a\cdot z=1\}\), \(z\ne0\), is at least \((41-K)/64,(59-K)/128,(120-2K)/256\), respectively. The empty support is good, with no additional restriction on \(K\). Promoted dependencies: none.

Exact proof `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CANDIDATE_PROOF_v1.md`, SHA256 `012f7a44d8402201d55f7d22b7b27ceccf04f104313437ffcb8aece16ed1cb06`; exact contract in that directory, SHA256 `d8e13c0d5316e4ac96a85ee460c2631b77d647aff134787ae35ce29a503cc49f`. Fresh leakage, hostile audit at unchanged `AC-0009`, complete blind reconstruction and exact comparison all passed. Root read every full record and rehashed all bindings. Complete record: `AUDITS/INC_CLIQUE_PROBABILITY_v1/PROMOTION_RECORD_v1.md`. Every required fact is analytic; no computation or old candidate verdict is a premise.

This removes the last external graph-lemma dependency from the forthcoming all-low score theorem. Its applications and both score assemblies still need their own cadences; this auxiliary promotion does not resolve the target by itself.

Historical pre-attestation note, superseded by `P-0019`: **Cross-family/external audit has not run.** Outside-referee priorities: original cut multiplicities; exact small-cut overlap subtraction; seven-edge component exhaustion; injection using actual frequency labels rather than an unlabelled graph assertion.


## `INC_SINGLE_DOUBLE_v1`

Status: **independently audited**. Every finite connected loopless fifteen-edge graph with exactly fourteen unordered endpoint pairs and any bijective labelling by \(\mathbb F_2^4\setminus\{0\}\) has original independent-vertex-bit support contained in none of the sets \(Q_z=\{a:a\cdot z=1\}\), \(z\ne0\), with probability at least \(3/8\). The empty support is good. No score, orientation, degree or additional vertex-count hypothesis is imposed. Promoted dependencies: none.

Exact proof `CANDIDATES/INC_SINGLE_DOUBLE_v1/CANDIDATE_PROOF_v1.md`, SHA256 `945e880c50b54dd0282c3fd4ccd495684d4f760c110153528bf1f9befc5a0d0c`; exact contract in that directory, SHA256 `db8b812b82ed0ef3aaa729de83ab932e9cdfae1abb70af40335f32c6d771b178`. Full fresh leakage, hostile audit at unchanged `AC-0009`, complete proof-blind reconstruction and exact comparison passed. Root read all complete records and rehashed all bindings. Full immutable record: `AUDITS/INC_SINGLE_DOUBLE_v1/PROMOTION_RECORD_v1.md`.

This removes the single-double dependency from the replacement all-low proof. The previous all-low version-3 comparison remains NONVALIDATING; neither that score theorem nor the final target is promoted by this auxiliary result.

Historical pre-attestation note, superseded by `P-0019`: **Cross-family/external audit has not run.** Outside-referee priorities: seven-edge rank, four containing normals, both quotient membership cases, and exact original-assignment counting.


## `ALL_LOW_CONNECTED_v4`

Status: **independently audited**. Every all-separated partition of the thirty fixed tokens with connected original class multigraph and all fifteen actual local scores at most \(5\) satisfies \(A_4(\pi)\le171/16\). All original independent class bits, sixteen rows, local class disappearances, orientations and multiplicities are included. There is no additional class-count hypothesis.

Exact proof `CANDIDATES/ALL_LOW_CONNECTED_v4/CANDIDATE_PROOF_v4.md`, SHA256 `25502d50a68e872745844647bec830ba08ebe950ead0f06830108865d9627a33`; exact contract in that directory, SHA256 `3eb97fd9d65e898da60d6193bb429edd2b76cdbf548852d98b52b8c0e7923f45`. The six exact promoted dependencies are `INC_SINGLE_DOUBLE_v1`, `INC_CLIQUE_BOUND_v1`, `INC_RANK_NINE_TREE_v1`, `INC_SPARSE_SHORT_CYCLES_v1`, `INC_DENSE_SUPPORT_v1` and `INC_CLIQUE_PROBABILITY_v1`. No punctured or earlier all-low version is a dependency.

Full fresh leakage, hostile audit at unchanged `AC-0009`, complete proof-blind reconstruction and exact comparison passed. Root read all full records and input manifests and rehashed all twenty-seven bindings. Immutable promotion record: `AUDITS/ALL_LOW_CONNECTED_v4/PROMOTION_RECORD_v1.md`, SHA256 `7f6fa3b1cc4c96704d6f0a50c5b5c800be4d556dcccf2e0b70c640795d1cedd3`.

This removes the connected all-low premise from the prepared final assembly. The full none-sharp all-separated result and universal optimum still require the final assembly's own cadence.

Historical pre-attestation note, superseded by `P-0019`: **Cross-family/external audit has not run.** Outside-referee priorities: original-bit local marginals and complementation; the pointwise unit loss on the assignment-dependent plane; exact exhaustive application of the six graph premises.


## `FINAL_ASSEMBLY_v1` — exact campaign conclusion

Status: **independently audited**. For every partition \(\pi\) of the thirty fixed tokens, \(A_4(\pi)\le171/16\); the full optimum is \(A_4(\mathcal P_4)=171/16\), and \(V_2\le57/160\) for all measurable strategies. In particular, the complete all-separated zero-sharp case is resolved, with all original class counts, bits, rows, identifications and actual restrictions.

Exact proof `CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md`, SHA256 `beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f`; exact contract SHA256 `a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf`. The eight direct promoted dependencies are local high catalogue v2, nine-seed extension v1, component averaging v1, attainment v1, selected-plane v2, nonseparated v1, balanced-matrix v1 and all-low connected v4, at the exact contract hashes in that package.

Fresh leakage, hostile audit at unchanged `AC-0009`, complete blind reconstruction and exact comparison all passed. Root read every complete record and input manifest, reconciled all thirty-two hashes, and confirmed no added checklist items. Immutable full promotion record: `AUDITS/FINAL_ASSEMBLY_v1/PROMOTION_RECORD_v1.md`, SHA256 `2dee15d5f93d9611e41e84f5d5bdc2fd424cf8d1a8ac0d9983b95dee9bb2d720`. There is no remaining mathematical dependency or verification-cadence gap for this exact result.

Historical pre-attestation note, superseded by `P-0019`: **Cross-family/external audit has not run for the final version or its newer dependencies.** Status is promoted, not independently audited. Prioritized outside checks are complete local/seed computational coverage; exact ambient lifts and all leaves; all-low range/bit identities and six graph proofs; and the measurable-game matrix specialization. The earlier human endorsement does not extend to this new version.
