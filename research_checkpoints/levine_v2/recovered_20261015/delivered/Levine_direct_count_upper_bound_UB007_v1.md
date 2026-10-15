# Levine infinite hat game: UB007 v1 delivery proof packet

Administrative delivery assembly, 2026-10-08 UTC. Delivery version v1 packages the already-promoted theorem UB007 v2 (P0043), its ODI001 v1 premise package (P0041), and the separate finite HCC001 v1 result (P0042). The theorem's v2 and this delivery's v1 are distinct version labels. No new promotion or mathematical review is performed here.

## Current result and complete measurable scope

The promoted UB007 v2 contract gives the universal bound

v(f,g)<=V_2<=U_new,infinity<U_8,new,
U_8,new=57/160-259/664640-265/2124864-821/31747968-1381/174101760.

Its infinite-series upper expression strictly improves the entire UB006 infinite series: U_new,infinity<U_UB006,infinity. The new expression remains strictly above 7/20, with U_new,infinity>=57/160-4/1085>7/20. These are copied contract conclusions, not numerical calculations by the assembler. The exact target V_2=7/20 remains unresolved. No equality classification, optimality, exact-target completion, new explicit lower-bound witness, or additional reconstruction coefficient equality is promoted by this packet. In particular U_8,new is not asserted to be the exact c-series truncation.

The scope is the full measurable infinite game: independent fair-sign sequences X,Y in S={-1,1}^N with its product sigma-algebra, arbitrary deterministic measurable f,g:S->N with N discrete, and the event X_(f(Y))=Y_(g(X))=1. Strategies may depend on all coordinates and have unbounded ranges. No finite-prefix restriction or attainment assumption is made; null-set changes preserve value. Finite quantities range over all complete token partitions with one independent fair bit per actual class, unrestricted identifications, and every row including zero. The graph model retains arbitrary fixed orientations, distinguishable nonzero-vector labels, actual independent vertex bits, parallel edges, isolated vertices, and disconnected components.

The following definitions and theorem outputs are extracted verbatim from the exact promoted CONTRACT_v2.md. They fix every coefficient, dimensional hypothesis, finite-object condition, and comparison; the full contract is also embedded unchanged below.

### Verbatim promoted definitions and outputs


For every integer d>=1 set V_d=F_2^d and q_d=2^d-1.

For integers d>=5 set k_d=2^(d-1)-1, s_d=2^(d-3), r_d=2^(d-2)-1,

C_d=s_d r_d,
T_d=(2^d-1)(2^d-2)(2^d-4)/168.

For integers j>=1 let lambda(j)=floor(j(j-1)/6)-epsilon(j), where epsilon(j)=1 if 6 divides j(j-1) and j+1 is not a power of two, and epsilon(j)=0 otherwise. Let lambda(0)=0 and, for 0<=j<=k_d,

B_d(j)=min{T_d,C_d j-s_d binom(j,2)+(2s_d-1)lambda(j)}.

Define

K_d={j in {1,...,k_d}:B_d(j)>C_d},
a_d=min_(j in K_d) (ceil(sqrt(j))-1)/(B_d(j)-C_d),
b_d=1-a_d C_d,
D_d=3a_d T_d/16+b_d/2,
gamma_d=D_d/(4q_d k_d).

For k>=2 set alpha_k=min_(2<=j<=k)(ceil(sqrt(j))-1)/(j-1), and for d>=5 set

beta_d=[1/2+alpha_(k_d)(3q_d/112-1/2)]/(4q_d k_d),
c_d=max{beta_d,gamma_d}.

For a subset A of V_d minus {0}, an odd relation is an odd-cardinality subset of distinct vectors with sum zero. Let N(A) count three-dimensional subspaces U for which A intersect U has an odd relation, let tau(A)=min_(f!=0)|A intersect ker(f)| over nonzero linear functionals on V_d, and let I(A)=1[tau(A)>0].

The graph domain in dimension d>=5 consists of any finite loopless multigraph with exactly q_d distinguishable edge objects, bijectively labelled by V_d minus {0}, and any fixed orientation (u_a,v_a) of each edge. Parallel edges, isolated vertices, and disconnected components are allowed. Distinct actual vertices have independent fair bits epsilon_b. Put

c_a(epsilon)=(epsilon_(u_a)-epsilon_(v_a))/2,
F_epsilon(x)=sum_(a!=0)c_a(epsilon)(-1)^(a dot x),
F_(epsilon,H)(x)=sum_(a in H minus {0})c_a(epsilon)(-1)^(a dot x),
R(epsilon)=sum_H range(F_(epsilon,H))-k_d range(F_epsilon),
A(epsilon)={a:epsilon_(u_a)!=epsilon_(v_a)}.

Here H ranges over distinct hyperplanes and every range is max minus min over all x in V_d, including zero.

For every d>=1, a complete partition pi partitions all tokens (V_d minus {0}) times F_2 into nonempty actual classes. Give each distinct actual class C one independent fair bit E_C. Cross-label identifications and within-label identifications are unrestricted. Write

T_pi(x,E)=sum_(a!=0)E_[a,a dot x]_pi,
A_d(pi)=E max_(x in V_d)T_pi(x,E),
P_d=sup_(all complete pi) A_d(pi)/(2q_d).

These P_d are exactly the all-partition quantities denoted B_d in UB006 and PMT; they are distinct from B_d(j). All rows including zero occur in each maximum. Separated means [a,0]_pi != [a,1]_pi for every a.

Let S={-1,1}^N, N={1,2,...}, have the product sigma-algebra and fair product measure. Let X,Y be independent samples. For arbitrary deterministic measurable f,g:S->N, with N discrete, put

v(f,g)=P[X_(f(Y))=Y_(g(X))=1],
V_2=sup_(all such measurable pairs) v(f,g).

There is no bounded-range or finite-prefix restriction and no attainment assumption. Null-set changes to strategies do not affect value.

## Theorem outputs

For every integer d>=5, K_d is nonempty, B_d(k_d)=T_d>C_d, and the finite-minimum coefficients are well defined with

0<a_d<1/C_d, 0<b_d<1, D_d>0, gamma_d>0.

For every deterministic A subset of V_d minus {0} and every real R_0>=ceil(sqrt(tau(A))),

R_0>=a_d N(A)+b_d I(A).

Also a_d B_d(j)+b_d<=ceil(sqrt(j)) for 1<=j<=k_d. In the full original graph-bit model specified above,

E R>=D_d,
D_5>=777/1072, D_6>=265/272,
gamma_5>=777/(1072*1860)>beta_5,
gamma_6>=265/(272*7812)>beta_6.

The complete all-partition quantities satisfy

P_4<=57/160,
P_d<=P_(d-1)-gamma_d and P_d<=P_(d-1)-c_d for every d>=5,
P_D<=57/160-sum_(d=5)^D c_d for every integer D>=5.

Moreover,

0<c_d<=ceil(sqrt(k_d))/(4q_d k_d),
sum_(d>=5)c_d<=4/1085<1/160.

In particular the c_d series converges. Define

U_new,infinity=57/160-sum_(d>=5)c_d,
U_UB006,infinity=57/160-sum_(d>=5)beta_d,
U_8,new=57/160-259/664640-265/2124864-821/31747968-1381/174101760,
U_8,UB006=57/160-179/583296-67/749952-821/31747968-1381/174101760.

Then

P_8<=U_8,new,
v(f,g)<=V_2<=U_new,infinity<U_8,new<U_8,UB006,
U_new,infinity<U_UB006,infinity,
U_new,infinity>=57/160-4/1085>7/20.

These statements do not assert that U_8,new is the exact c-series truncation or that any bound is attained. No equality classification, optimality, explicit lower-bound witness, universal bound V_2<=7/20, or proof or refutation of V_2=7/20 is included.

## Supporting ODI result and separate HCC auxiliary result

ODI001 v1 is the exact arbitrary-hyperplane odd-subspace incidence and binary-line closure theorem for every d>=3, including its deterministic statements and arbitrary-law expectation consequence. Its contract is an admitted UB007 premise and is included with its proof, brief, author manifest, promotion, all four cadence reports, and adjacent gate manifests. ODI alone asserts no graph quantity or game value. It has no mathematical premises.

HCC001 v1 is an auxiliary finite-object theorem, included as a separate promoted result. Its original full-labelled fair-vertex-bit multigraph law and deterministic fixed-set hypotheses remain controlling. It promotes the complete fixed-set concentration chain, necessary heavy-core implications, the simple-graph q/20 conclusion for d>=32 and all-d additive bound, and the multiplicity-counting fixed-degeneracy bound. It has no mathematical premises. It does not give an infinite-game bridge or the q/20 conclusion for unrestricted loopless multigraphs. Dense parallel-core compatibility remains unproved. HCC is not one of UB007's six admitted premises and is not being used to strengthen the displayed game bound.

## Recorded promotion, comparison, and historical wording

Current status for UB007 v2, ODI001 v1, and HCC001 v1 is promoted only. Their exact promotion records bind the frozen packages, leakage checks, hostile reviews, proof-blind reconstructions, comparisons, and manifests under the included current r7 checklist and controlling equivalence amendment. No outside-model-family or human audit has run; none is independently audited. Shared provenance and shared dependencies do not constitute independent corroboration. This assembly checks byte identity and recorded bindings only, not mathematical correctness or audit independence.

All historical headers, status phrases, relative references, source disclosures, and verdicts are retained byte-for-byte. Candidate/no-promotion headers describe original production; the exact later promotion records govern current status. The copied v1 contract, brief, and author manifest are historical provenance within the v2 package. The v2 domain addendum corrects definitions before the first cadence and does not rewrite any frozen v1 body. The unchanged UB006 packet retains its older strongest-bound language; UB007 now supersedes that comparison without retracting UB006. Earlier failed or unpromoted versions mentioned in the records are not promoted by inclusion. References to files outside the input allowlist were not followed.

The HCC comparator's explicitly rejected, nonoperative mistyped digest is retained together with its correction; the operative promotion digests are checked against actual bytes. The UB007 reconstruction's stronger coefficient equality is not a contract output and is not added to the promoted result. Its historical attribution wording about null-set invariance is preserved with the promotion record's explanation. The controlling amendment permits equivalent reorganizations while retaining exact claims, hypotheses, objects, and dependency obligations; no new comparison verdict is issued here.

## Inherited admission and source limits

UB007 admits exactly ODI001, UB006, PMT, QJD, R3S, and HRP through the six unchanged adjacent statements. Every original domain, inherited dependency closure, and retraction/dependent-review obligation remains effective. Root/W9 guidance is provenance rather than an additional mathematical premise. The six statements are cross-bound to the included ODI contract or already archived UB006 bodies, without reopening original predecessor files.

This is not a fully source-closed archive or an independent source-closure check. E4 remains admitted only through its all-separated upper conclusion. Its underlying computational source theorem and D-CATALOG, D-SEEDS, D-LOW, D-COMP, D-SHARP, and D-LOW graph dependencies retain their inherited limits; the underlying E4 source proof/computational archive and six inherited graph-source proofs are not supplied or replayed here. Older unavailable selected-plane separate manifests, the excluded nonseparated mechanism, and missing balanced-transfer brief/author manifest do not enlarge the admitted interface. Historical attestations are provenance, not a current outside-family audit. HRP's R4C/CDP closure and other inherited limitations remain in force. A substantive premise defect requires dependent review or retraction under the preserved records.

## Administrative integrity and reading guide

Every source body below is copied as raw bytes, with its campaign-relative path, byte length, SHA-256, and exact half-open body offsets in the companion manifest. Wrappers are new administrative text; relative references inside source bodies are unchanged. The current frozen statement, r7 checklist, and equivalence amendment are included in full, as are all thirteen UB007 candidate files, all eight UB007 audit records, both twelve-file ODI/HCC packages, and the previous UB006 packet, manifest, and checklist supplement. PROVED.md is a status-only input and is not embedded. The old UB006 assembly source was read as a pattern and hash-bound as recorded; it was not executed.

All operative digests in the three new promotion records are checked against complete allowed current file bytes, including the controls. The UB006 packet is checked against its unchanged manifest; every direct embedded UB006 body and every nested UB005 body is checked against the corresponding archived manifest. The historical UB006 promotion bindings and supplement are also checked using only allowed current controls and archived bodies. These checks establish archive integrity and precise correspondence, not fresh identity of unopened original sources or correctness of mathematics. Other historical source/exposure digests are retained as provenance, without a claim that their original files were reopened.

The original UB006 manifest's statement that the checklist was outside its first assembly scope remains historical. Its unchanged supplement is included, and this assembly independently compares the current allowed checklist bytes with the supplement and promotion digest. No earlier artifact is edited.

Assembly source: EVIDENCE/DELIVERY/assemble_Levine_direct_count_upper_bound_UB007_v2.py.
Companion manifest: EVIDENCE/DELIVERY/Levine_direct_count_upper_bound_UB007_MANIFEST_v1.json.
Execution log: EVIDENCE/DELIVERY/Levine_direct_count_upper_bound_UB007_ASSEMBLY_v2.log.
Expected runtime: 1-3 seconds. Hard timeout: 30 seconds. Exclusive output creation and full read-back verification are required. The complete input allowlist is recorded in the manifest and assembly source. The only program executed for this task is this administrative byte-copy/hash/JSON assembly; it performs no mathematical calculation, search, optimization, proof editing, source replay, network access, upload, or delegation.

## Embedded contents

1. STATEMENT.md
2. AUDIT_CHECKLIST.md
3. PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md
4. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_v2.md
5. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PROOF_v1.md
6. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/BRIEF_v2.md
7. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/AUTHOR_INPUT_MANIFEST_v1.md
8. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_DOMAIN_ADDENDUM_v2.md
9. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_v1.md
10. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/BRIEF_v1.md
11. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/ODI001_STATEMENT_v1.md
12. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/UB006_STATEMENT_v1.md
13. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/PMT_STATEMENT_v1.md
14. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/QJD_STATEMENT_v1.md
15. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/R3S_STATEMENT_v1.md
16. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/HRP_STATEMENT_v2.md
17. AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PROMOTION_v1.md
18. AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/LEAKAGE_v1.md
19. AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/HOSTILE_v1.md
20. AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/HOSTILE_INPUT_MANIFEST_v1.md
21. AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/RECONSTRUCTION_v1.md
22. AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/RECONSTRUCTION_INPUT_MANIFEST_v1.md
23. AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/COMPARISON_v1.md
24. AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/COMPARISON_INPUT_MANIFEST_v1.md
25. CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md
26. CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/PROOF_v1.md
27. CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/BRIEF_v1.md
28. CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/AUTHOR_INPUT_MANIFEST_v1.md
29. AUDITS/ODD_SUBSPACE_INCIDENCE_v1/PROMOTION_v1.md
30. AUDITS/ODD_SUBSPACE_INCIDENCE_v1/LEAKAGE_v1.md
31. AUDITS/ODD_SUBSPACE_INCIDENCE_v1/HOSTILE_v1.md
32. AUDITS/ODD_SUBSPACE_INCIDENCE_v1/HOSTILE_INPUT_MANIFEST_v1.md
33. AUDITS/ODD_SUBSPACE_INCIDENCE_v1/RECONSTRUCTION_v1.md
34. AUDITS/ODD_SUBSPACE_INCIDENCE_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
35. AUDITS/ODD_SUBSPACE_INCIDENCE_v1/COMPARISON_v1.md
36. AUDITS/ODD_SUBSPACE_INCIDENCE_v1/COMPARISON_INPUT_MANIFEST_v1.md
37. CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/CONTRACT_v1.md
38. CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/PROOF_v1.md
39. CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/BRIEF_v1.md
40. CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/AUTHOR_INPUT_MANIFEST_v1.md
41. AUDITS/HEAVY_CORE_CONCENTRATION_v1/PROMOTION_v1.md
42. AUDITS/HEAVY_CORE_CONCENTRATION_v1/LEAKAGE_v1.md
43. AUDITS/HEAVY_CORE_CONCENTRATION_v1/HOSTILE_v1.md
44. AUDITS/HEAVY_CORE_CONCENTRATION_v1/HOSTILE_INPUT_MANIFEST_v1.md
45. AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_v1.md
46. AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
47. AUDITS/HEAVY_CORE_CONCENTRATION_v1/COMPARISON_v1.md
48. AUDITS/HEAVY_CORE_CONCENTRATION_v1/COMPARISON_INPUT_MANIFEST_v1.md
49. EVIDENCE/DELIVERY/Levine_all_dimension_upper_bound_UB006_v1.md
50. EVIDENCE/DELIVERY/Levine_all_dimension_upper_bound_UB006_MANIFEST_v1.json
51. EVIDENCE/DELIVERY/Levine_all_dimension_upper_bound_UB006_CHECKLIST_SUPPLEMENT_v1.json


## Section 1: STATEMENT.md

Source bytes: 3338

SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5

<!-- UB007 BEGIN SOURCE 1 -->
# Statement baseline — frozen S0001

Created: 2026-10-07 UTC
Revision: S0001
Status: frozen for the conventions below, following source clarification supplied by the parent.

## Exact target

> Conjecture. V_2 = 7/20

The setting is the two-player Levine hat problem with the infinite conventions below. This is the exact target supplied by the user; no alternative target has been adopted. The repository's older A4 task is not this campaign's goal.

## User-stated bounds

- Lower bound: 7/20.
- Upper bound: 57/160.

These are unverified user-supplied background statements, not promoted dependencies or findings of this campaign. In particular, the upper bound 57/160 is not needed to define the target.

## Source and frozen conventions

Source: https://github.com/willdguo/levine_hat_problem/blob/main/STATEMENT.md

Source blob: 7e1744a9f28bd98b8c2fb797a09a3963d7838062.

The parent supplied the source clarification and conventions. This scaffolding worker has not independently retrieved or audited the source.

- Let N = {1, 2, 3, ...}.
- Let X = (X_i) and Y = (Y_i) be independent sequences of independent uniform signs in {-1, 1}, on the corresponding product probability space with its product sigma-algebra.
- Player 1 chooses an index f(Y) in N; player 2 chooses an index g(X) in N.
- A strategy pair consists of deterministic measurable maps f and g from {-1, 1}^N to N, with N given its discrete sigma-algebra.
- The winning event is X_{f(Y)} = Y_{g(X)} = 1.
- V_2 is the supremum of the probability of this winning event over all such measurable strategy pairs.
- All strategies on countably infinite sequences are in scope. There is no finite-prefix restriction.
- Modifying strategies on null sets does not affect the value.
- The supremum need not be attained.

The target requires both a universal upper bound of 7/20 for these strategies and an explicit lower-bound witness with proof giving at least 7/20. Prior background bounds do not replace either proof obligation.

## Baseline and search gate

The original draft search gate prohibited mathematical work pending source and convention clarification. That clarification has now been supplied, and this statement is frozen as S0001. This scaffolding worker has performed no mathematical search, route proposal, computation, or verification.

The parent will supply the full campaign protocol and direct subsequent work. Any later change of target or conventions requires an explicit new baseline revision; it must not be introduced silently.

## Success and promotion gate

Success requires a complete proof or a complete refutation of the exact frozen target. Before promotion, the result must pass a leakage check, hostile audit, independent reconstruction, and comparison against the frozen statement and the reconstructed result.

Finite verification, treatment of special classes, and theorem-strength reductions are insufficient by themselves. No weaker or altered target counts as completion.

The user-supplied status labels are: candidate, self-audited, verifier-backed, promoted, independently audited, retracted. Their presence here does not assign any result one of those statuses.

## Current mathematical status

No mathematical search has begun. No proof, refutation, candidate, mathematical finding, or promoted result exists in this scaffold.

<!-- UB007 END SOURCE 1 -->


## Section 2: AUDIT_CHECKLIST.md

Source bytes: 9408

SHA-256: 5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4

<!-- UB007 BEGIN SOURCE 2 -->
# Audit checklist — append-only

Entries are append-only. Corrections and new revisions must be added as new entries rather than replacing earlier records.

## r0 — 2026-10-07 UTC — setup only

No mathematical findings exist. No result audit has been attempted. Every unchecked item below is a future gate, not evidence of a completed check.

- [ ] Confirm the authoritative source and exact conventions.
- [ ] Freeze the exact target and baseline revisions.
- [ ] Establish that a submitted result is a complete proof or refutation of that exact target.
- [ ] Confirm that finite verification, a special-class result, or a theorem-strength reduction is not being substituted for completion.
- [ ] Complete and record the leakage check.
- [ ] Complete and record the hostile audit.
- [ ] Complete and record independent reconstruction.
- [ ] Compare the claimed result and independent reconstruction against the frozen target; resolve discrepancies.
- [ ] Record the evidence and decision supporting any promotion.

Permitted user-supplied status labels: candidate; self-audited; verifier-backed; promoted; independently audited; retracted.

Mathematical findings in r0: none.

## r1 — 2026-10-07 UTC — source clarification and baseline freeze

The parent supplied source clarification from https://github.com/willdguo/levine_hat_problem/blob/main/STATEMENT.md, blob 7e1744a9f28bd98b8c2fb797a09a3963d7838062. This scaffolding worker did not independently retrieve or audit that source.

- Statement baseline frozen: S0001.
- Conventions recorded: independent infinite fair-sign sequences; deterministic measurable index choices; the exact joint winning event; supremum over all countably infinite measurable strategies; no finite-prefix restriction; null modifications irrelevant; attainment not assumed.
- Exact target retained: V_2 = 7/20.
- Required proof obligations retained: universal upper bound and explicit lower-bound witness with proof.
- Background bounds remain unverified and are not promoted dependencies.
- Other baseline revisions are not yet frozen.
- No different-model-family auditor is available.
- Full user protocol will be recorded by the parent.
- No leakage check, hostile audit, independent reconstruction, result comparison, or promotion has occurred.

This entry updates the current status without altering the historical r0 checklist. No mathematical search or computation has been performed. Mathematical findings in r1: none.

## r2 — 2026-10-07 UTC — stable audit item identifiers

These identifiers persist across later revisions. Append status changes and evidence under the same identifier; do not overwrite previous entries or treat an unperformed check as passed.

- AC-001 — Source and conventions: recorded from the parent's clarification, with the source blob in S0001; no independent source audit by this scaffolding worker.
- AC-002 — Exact statement freeze: completed as S0001 for “Conjecture. V_2 = 7/20”.
- AC-003 — Remaining baseline and full protocol freeze: pending parent setup.
- AC-004 — Exact-target completeness: pending; require a complete proof or refutation of S0001.
- AC-005 — Insufficient-result exclusion: pending; finite verification, special classes, and theorem-strength reductions cannot substitute for the full target.
- AC-006 — Leakage check: not performed.
- AC-007 — Hostile audit: not performed.
- AC-008 — Independent reconstruction: not performed.
- AC-009 — Comparison: not performed; compare the claimed result, reconstruction, and frozen target and resolve discrepancies.
- AC-010 — Promotion decision and supporting evidence: none.
- AC-011 — Auditor independence and model-family disclosure: no different-model-family auditor is available; do not represent same-family review as different-family review.
- AC-012 — Historical-source scope separation: historical ledgers under EVIDENCE/SOURCE_BASELINE concern the earlier rank-4 57/160 target, as reported by the parent; they do not automatically establish failure or success for the universal infinite-game target S0001. Historical files remain unchanged.
- AC-013 — Result status integrity: no result currently carries any of the user-supplied status labels; record evidence for every later status transition and any retraction.

Mathematical findings in r2: none. This entry adds procedural identifiers and scope safeguards only.

## r3 — 2026-10-07 — source-labelled mathematical audit checks

These are failure-mode checks, not promoted lemmas. Immature search contexts retain their pinned r2 route snapshots and do not receive this cross-route list.

- AC-014 — Output/observation alignment: different observed triples can occupy four distinct coordinates; verify actual common coordinate set and output range. Source OPERATOR W2.
- AC-015 — First-level objective uses transpose pairing sum a_ij b_ji, not entrywise pairing; justify all infinite rearrangements. Source OPERATOR kill/W1/W2.
- AC-016 — Explicit maps and null fallbacks must be defined on all sequences; selected index need not be a stopping time; freshness comes from a proved deterministic-cut or opposite-sequence independence. Source RENEWAL kill/W1.
- AC-017 — Antipodal collision energy and higher-odd energy are distinct; omitting either can invalidate a stability inequality. Source OPERATOR W1/W2.
- AC-018 — Finite tests cannot establish dimension-uniform claims; exact witness evaluation must be independent of heuristic optimizer correctness. Source OPERATOR W1/W2.
- AC-019 — Auxiliary inequality counterexample is not a game-value counterexample; compute actual winning probability and state exact scope. Source all initial kill checks.
- AC-020 — A claimed symmetry must preserve joint constraints and correlations, not merely marginal distributions. Source EXTREMAL and ORBITS kill.

## r4 — 2026-10-07 — residual and unrestricted-score safeguards
- AC-021 — An unrestricted opponent can choose an input coordinate unused by a finite selector, whose score is zero. Include zero when optimizing over unrestricted coordinate choices; finite-coordinate range alone may differ if all retained scores have the same sign. Source RO001 exact witness and COSET_RECURSION kill.
- AC-022 — Conditioning output colors to agree changes their joint law. Collapsing input coordinates does not justify replacing a conditioned coloring expectation by its unconditional version; label identification must produce and verify a new actual selector and its independent coloring law. Source RO001 and CR-CLOSE-001.

## r5 — 2026-10-07 — inactive coordinates, actual contexts, and transfer safeguards
- AC-023 — A positive-mass capacity-inactive output is not a zero-output label. An equality selector can retain first-character dependence at a coordinate outside the opponent's current output support; activating that coordinate changes both output and comparison terms. Check support-changing perturbations using actual maps and all new moments. Source QUADRANT_ALIGNMENT W3 / QO001.
- AC-024 — Actual one-action-per-context constraints and mean-dependent source laws must survive a relaxation. A signed Hilbert field, an incompatible multi-action vector, or a metric-funding obstruction is not an improving policy. Convexified optimization needs an explicit deterministic-realization or vertex-rounding argument. Sources MULTIMENU_GATES W2, JOINT_GATE_RESPONSE kill, OVERLAPPING_MEMORY W2.
- AC-025 — A symmetry of the underlying fair source need not preserve a residual envelope, score objective, or conditioning law. Before quotienting an exact computation, prove each transformation preserves the exact asserted quantity and reconstruct actual representatives. Source PAIRED_BIN_MODES W3 withdrawn plan v1 and corrected v2.
- AC-026 — Scalar expected-maximum invariance does not imply centroid-matrix transfer. Raw score regularity can disappear in pairwise differences through common-term cancellation; preserve transpose alignment, energy factors, dimensional hypotheses, and countable/nonattainment limits. Source GAUSSIAN_REGULARITY kill.

## r6 — 2026-10-07 — free-mode affine-root safeguard
- AC-027 — The three coarse root shifts need not sum to zero when free-coordinate moments are present. Compute their actual sum before assuming L<=0<=U or using a zero-sum root identity. In the two-bin coherent model the sum is x nu+y xi; the three-bin model also retains the third free term. Check whether every root-range argument or simplification remains valid without the false centering assumption. Source PB001 v2 independent reconstruction v1, Section4 (root-found false sentence; repair pending, no promotion).

## r7 — 2026-10-07 — oriented constraint complement safeguard
- AC-028 — Global complementation of original vertex bits preserves active labels but flips every active oriented right-hand side. It need not preserve the minimum number of violated linear equations. A statewise loss table or symmetry quotient must retain both colorings or prove the exact minimum/maximum correspondence and averaging factor. Check balanced cuts and even expressions separately; do not infer loss invariance from cut-set invariance. Source SIGNED_CIRCUIT_FRUSTRATION preparatory corrected report and EVIDENCE/SIGNED_CIRCUIT_FRUSTRATION/COMPLEMENT_CAUTION_v1.md (candidate failure-mode example, not a promoted theorem).

<!-- UB007 END SOURCE 2 -->


## Section 3: PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md

Source bytes: 2510

SHA-256: bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441

<!-- UB007 BEGIN SOURCE 3 -->
# User-directed equivalence and shared-lemma amendment v1
Effective2026-10-07 19:58UTC. Exact user message Sentinel_b330acae2c0081918a78b01dd2aed8b6:

“If you find that two candidates are centered around lemmas which are truly equivalent reorganizations, then you should group/merge the two candidates together. If one candidate uses an identical lemma to another but it isn't the key novelty that the candidate is aiming for, continue to treat it as a different candidate and allow it to pass. However, in the new candidate, cite the original lemma from the other candidate as a dependency for bookkeeping purposes.”

This latest directive controls interpretation of mechanism comparison. Equivalent local reorganizations establishing the same intermediate fact do not by themselves require FAIL. Group equivalent core-lemma presentations under an explicit immutable group manifest, retaining every original proof, contract, brief, input manifest and verdict. Distinct novel contributions remain separate; identical shared lemmas receive exact statement/version/source links in bookkeeping dependencies. A shared lemma is not silently assumed true: either its proof is complete within the checked argument or its exact promoted statement is an admitted mathematical premise. Bookkeeping provenance alone confers no stronger mathematical status.

Every comparison still checks mathematical correctness, complete hypotheses and quantifiers, actual objects, dependencies, outputs and the central novel mechanism. Genuinely different central claims/mechanisms, missing shared-lemma proofs, changed assumptions, or unproved compatibility remain failures. Do not require identical choice of distinguished vertex, ordering, or equivalent exhaustive case presentation when the mathematical intermediate and core mechanism are the same.

Prior strict-comparison failures remain immutable historical records under their original instructions. A fresh equivalence/grouping comparison under this explicit new user directive may record a new applicable verdict, with the amendment and group inputs named; it is not an unchanged retry under the former interpretation and does not erase the old record. No mathematical failure or retracted premise can be cured by regrouping. Exact candidate bytes retain their other version-bound gates; any mathematical edit still creates a new version and full cadence. No conjecture-completion criterion, isolation requirement, outside-family disclosure or computation rule changes.

<!-- UB007 END SOURCE 3 -->


## Section 4: CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_v2.md

Source bytes: 5801

SHA-256: 956f6fb7d84dd7ad11231420039173caaf8e57a623d7b48f0bff4648f46180cd

<!-- UB007 BEGIN SOURCE 4 -->
# All-dimension direct-count universal bound: theorem-only contract v2

2026-10-08 UTC. New candidate theorem. No promotion, inherited gate clearance, outside audit, independent reconstruction, search-wave credit, or exact-target resolution is asserted.

## Exact admitted statements and retained scope

The only admitted mathematical statements are these unchanged adjacent contracts, under the production authorization that treats the six contracts as promoted:

- ODI001: PREMISES/ODI001_STATEMENT_v1.md; SHA-256 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25.
- UB006: PREMISES/UB006_STATEMENT_v1.md; SHA-256 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088.
- PMT: PREMISES/PMT_STATEMENT_v1.md; SHA-256 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.
- QJD: PREMISES/QJD_STATEMENT_v1.md; SHA-256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.
- R3S: PREMISES/R3S_STATEMENT_v1.md; SHA-256 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.
- HRP: PREMISES/HRP_STATEMENT_v2.md; SHA-256 cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8.

Every statement retains its original domain, historical wording, and authorized inherited limitations and dependency closure, including UB006's restriction of inherited E4 to its all-separated upper conclusion and all archival, computational, reconstruction, retraction, and dependent-review consequences. No additional proof, internal lemma, root-note claim, or W9 claim is a premise. No source replay or fresh verification of the admitted statements is asserted.

## Definitions

For every integer d>=1 set V_d=F_2^d and q_d=2^d-1.

For integers d>=5 set k_d=2^(d-1)-1, s_d=2^(d-3), r_d=2^(d-2)-1,

C_d=s_d r_d,
T_d=(2^d-1)(2^d-2)(2^d-4)/168.

For integers j>=1 let lambda(j)=floor(j(j-1)/6)-epsilon(j), where epsilon(j)=1 if 6 divides j(j-1) and j+1 is not a power of two, and epsilon(j)=0 otherwise. Let lambda(0)=0 and, for 0<=j<=k_d,

B_d(j)=min{T_d,C_d j-s_d binom(j,2)+(2s_d-1)lambda(j)}.

Define

K_d={j in {1,...,k_d}:B_d(j)>C_d},
a_d=min_(j in K_d) (ceil(sqrt(j))-1)/(B_d(j)-C_d),
b_d=1-a_d C_d,
D_d=3a_d T_d/16+b_d/2,
gamma_d=D_d/(4q_d k_d).

For k>=2 set alpha_k=min_(2<=j<=k)(ceil(sqrt(j))-1)/(j-1), and for d>=5 set

beta_d=[1/2+alpha_(k_d)(3q_d/112-1/2)]/(4q_d k_d),
c_d=max{beta_d,gamma_d}.

For a subset A of V_d minus {0}, an odd relation is an odd-cardinality subset of distinct vectors with sum zero. Let N(A) count three-dimensional subspaces U for which A intersect U has an odd relation, let tau(A)=min_(f!=0)|A intersect ker(f)| over nonzero linear functionals on V_d, and let I(A)=1[tau(A)>0].

The graph domain in dimension d>=5 consists of any finite loopless multigraph with exactly q_d distinguishable edge objects, bijectively labelled by V_d minus {0}, and any fixed orientation (u_a,v_a) of each edge. Parallel edges, isolated vertices, and disconnected components are allowed. Distinct actual vertices have independent fair bits epsilon_b. Put

c_a(epsilon)=(epsilon_(u_a)-epsilon_(v_a))/2,
F_epsilon(x)=sum_(a!=0)c_a(epsilon)(-1)^(a dot x),
F_(epsilon,H)(x)=sum_(a in H minus {0})c_a(epsilon)(-1)^(a dot x),
R(epsilon)=sum_H range(F_(epsilon,H))-k_d range(F_epsilon),
A(epsilon)={a:epsilon_(u_a)!=epsilon_(v_a)}.

Here H ranges over distinct hyperplanes and every range is max minus min over all x in V_d, including zero.

For every d>=1, a complete partition pi partitions all tokens (V_d minus {0}) times F_2 into nonempty actual classes. Give each distinct actual class C one independent fair bit E_C. Cross-label identifications and within-label identifications are unrestricted. Write

T_pi(x,E)=sum_(a!=0)E_[a,a dot x]_pi,
A_d(pi)=E max_(x in V_d)T_pi(x,E),
P_d=sup_(all complete pi) A_d(pi)/(2q_d).

These P_d are exactly the all-partition quantities denoted B_d in UB006 and PMT; they are distinct from B_d(j). All rows including zero occur in each maximum. Separated means [a,0]_pi != [a,1]_pi for every a.

Let S={-1,1}^N, N={1,2,...}, have the product sigma-algebra and fair product measure. Let X,Y be independent samples. For arbitrary deterministic measurable f,g:S->N, with N discrete, put

v(f,g)=P[X_(f(Y))=Y_(g(X))=1],
V_2=sup_(all such measurable pairs) v(f,g).

There is no bounded-range or finite-prefix restriction and no attainment assumption. Null-set changes to strategies do not affect value.

## Theorem outputs

For every integer d>=5, K_d is nonempty, B_d(k_d)=T_d>C_d, and the finite-minimum coefficients are well defined with

0<a_d<1/C_d, 0<b_d<1, D_d>0, gamma_d>0.

For every deterministic A subset of V_d minus {0} and every real R_0>=ceil(sqrt(tau(A))),

R_0>=a_d N(A)+b_d I(A).

Also a_d B_d(j)+b_d<=ceil(sqrt(j)) for 1<=j<=k_d. In the full original graph-bit model specified above,

E R>=D_d,
D_5>=777/1072, D_6>=265/272,
gamma_5>=777/(1072*1860)>beta_5,
gamma_6>=265/(272*7812)>beta_6.

The complete all-partition quantities satisfy

P_4<=57/160,
P_d<=P_(d-1)-gamma_d and P_d<=P_(d-1)-c_d for every d>=5,
P_D<=57/160-sum_(d=5)^D c_d for every integer D>=5.

Moreover,

0<c_d<=ceil(sqrt(k_d))/(4q_d k_d),
sum_(d>=5)c_d<=4/1085<1/160.

In particular the c_d series converges. Define

U_new,infinity=57/160-sum_(d>=5)c_d,
U_UB006,infinity=57/160-sum_(d>=5)beta_d,
U_8,new=57/160-259/664640-265/2124864-821/31747968-1381/174101760,
U_8,UB006=57/160-179/583296-67/749952-821/31747968-1381/174101760.

Then

P_8<=U_8,new,
v(f,g)<=V_2<=U_new,infinity<U_8,new<U_8,UB006,
U_new,infinity<U_UB006,infinity,
U_new,infinity>=57/160-4/1085>7/20.

These statements do not assert that U_8,new is the exact c-series truncation or that any bound is attained. No equality classification, optimality, explicit lower-bound witness, universal bound V_2<=7/20, or proof or refutation of V_2=7/20 is included.

<!-- UB007 END SOURCE 4 -->


## Section 5: CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PROOF_v1.md

Source bytes: 22335

SHA-256: 4b8b330ecd891ddb4d3cd7c9e1511868e11b1049efec5aeb571fb9ad3381aa64

<!-- UB007 BEGIN SOURCE 5 -->
# All-dimension direct-count universal bound: proof v1

2026-10-08 UTC. New candidate, production only, zero search-wave credits. Frozen on delivery. No inherited gate clearance, new promotion, external audit, independent reconstruction, or exact-target completion is asserted.

## 1. Authorized premises and notation

The only mathematical premises are the six exact contracts copied unchanged in PREMISES: ODI001 (odd-subspace incidence), UB006 (all-dimension quantized universal bound), PMT (parameterized multiscale transfer), QJD (quantized joint range defect), R3S (rank-three sharp deletion), and HRP (sharp high-rank odd probability). The production authorization treats these six statements as promoted, notwithstanding historical headers preserved in the copies. Their original domains and all inherited limitations remain in force. In particular UB006's inherited E4 restriction is its all-separated upper conclusion, and its computational, archival, reconstruction, dependency, retraction, and dependent-review limitations are not erased. HRP's inherited source dependencies and its graph-only scope are not enlarged. No unexposed source or internal lemma is imported. Their contents beyond the exact displayed contracts have not been opened or assumed anew.

STATEMENT.md fixes the full infinite measurable game. Its background numerical bounds are not independent premises. The root count-chord note and W9 were read as guidance and shared provenance only: neither their claims nor their calculations are assumed. Every bridge and calculation used below is established here from the six contracts and elementary arguments. The separate manifest records all ten authorized inputs and all output hashes, with its own frozen hash in the delivery receipt.

There are two different quantities called B_d in the supplied inputs. To avoid ambiguity, write P_d for the all-partition quantity denoted B_d by PMT and UB006. Retain B_d(j) for the deterministic ODI001 count envelope. These are not interchangeable.

For d>=5 set

q_d=2^d-1, k_d=2^(d-1)-1, s_d=2^(d-3), r_d=2^(d-2)-1,
C_d=s_d r_d,
T_d=(2^d-1)(2^d-2)(2^d-4)/168.

For j>=1 define lambda(j)=floor(j(j-1)/6)-epsilon(j), where epsilon(j)=1 exactly if 6 divides j(j-1) and j+1 is not a power of two, and otherwise epsilon(j)=0. Set lambda(0)=0. For integers 0<=j<=k_d define

B_d(j)=min{T_d,C_d j-s_d binom(j,2)+(2s_d-1)lambda(j)}.

Define the finite index set and coefficients

K_d={j in {1,...,k_d}:B_d(j)>C_d},
a_d=min_(j in K_d) (ceil(sqrt(j))-1)/(B_d(j)-C_d),
b_d=1-a_d C_d,
D_d=3a_d T_d/16+b_d/2,
gamma_d=D_d/(4q_d k_d).

K_d is the set called J_d in the root note; a different letter avoids collision with the token set below. For every integer k>=2 let

alpha_k=min_(2<=j<=k) (ceil(sqrt(j))-1)/(j-1).

Use exactly UB006's coefficient

beta_d=[1/2+alpha_(k_d)(3q_d/112-1/2)]/(4q_d k_d),
c_d=max{beta_d,gamma_d}.

All integer minima here are exact mathematical definitions, not optimization claims or finite computational certifications.

## 2. Well-definedness and signs in every dimension

Fix d>=5 and abbreviate s=s_d, q=q_d, k=k_d, C=C_d, T=T_d. Then s>=4,

q=8s-1, k=4s-1, C=s(2s-1),
T=(8s-1)(4s-1)(2s-1)/21,
T/C=(32s^2-12s+1)/(21s).

The factorization of T follows by factoring 2 and 4 out of its second and third factors and dividing 168 by 8. In particular T>8C/3: the required inequality is

32s^2-12s+1>56s,

and its difference is s(32s-68)+1>0 for s>=4. Hence T>2C>C>0.

Take the deterministic active set A=F_2^d minus {0}. Each three-dimensional subspace contains a binary line {u,v,u+v}, an odd relation, so N(A)=T by ODI001's total-subspace count. Every hyperplane has k nonzero points. ODI001 then gives T<=B_d(k)<=T. Thus B_d(k)=T>C and K_d is nonempty. Since lambda(1)=0, B_d(1)=min(T,C)=C, so 1 is not in K_d. Every ratio in the finite minimum therefore has positive numerator and denominator; a_d exists, is finite, and is strictly positive.

For j=4, lambda(4)=1 and binom(4,2)=6 give

B_d(4)=min{T,4C-6s+2s-1}=min{T,4C-4s-1}.

Moreover

(4C-4s-1)-2C=4s^2-6s-1=s(4s-6)-1>0

for s>=4, while T>2C. Hence B_d(4)>2C, and 4<=k. This index lies in K_d and yields

0<a_d<=1/(B_d(4)-C)<1/C.

Consequently 0<b_d=1-a_d C<1; in particular both requested coefficients are nonnegative. Also D_d>0 and gamma_d>0. The stronger strict sign statements are not needed for the argument.

## 3. The deterministic pointwise count chord

For any subset A of V minus {0}, V=F_2^d, define tau(A) as the minimum of |A intersect ker(f)| over nonzero linear functionals f, let I(A)=1[tau(A)>0], and let N(A) count three-dimensional subspaces whose active labels contain an odd relation. A minimizing functional exists because the indexing set is nonempty and finite. Its choice need not be unique; no subsequent expression depends on a tie-breaking rule.

Suppose R is any real quantity with R>=ceil(sqrt(tau(A))). ODI001 gives 0<=tau<=k and N<=B_d(tau). Put j=tau. If j=0, ODI001 gives N<=Cj=0; hence N=I=0 and R>=0=a_d N+b_d I. If j>0 and B_d(j)<=C, then

a_d N+b_d<=a_d B_d(j)+1-a_d C<=1<=ceil(sqrt(j)).

If j>0 and B_d(j)>C, the defining minimum gives

a_d(B_d(j)-C)<=ceil(sqrt(j))-1,

so again a_d N+b_d<=ceil(sqrt(j)). Thus for every such A and R,

R>=a_d N(A)+b_d I(A).                                      (3.1)

This proof also establishes the envelope inequalities

a_d B_d(j)+b_d<=ceil(sqrt(j)) for every 1<=j<=k.             (3.2)

No probability model or realizability assumption has been used in (3.1).

For completeness, the odd-event interface can be proved without presuming any graph law. If tau=0 then A is contained in {f=1} for some nonzero f, and applying f to a zero sum shows that its cardinality must be even. Conversely, if A has no odd relation, assign to a vector in span(A) the parity of any representation as a sum of members of A. This is well defined: two representations of opposite parity, after cancelling repeated labels in characteristic two, would give an odd subset with sum zero. The assignment is linear and has value one on each member of A. For nonempty A it is nonzero and extends to a nonzero linear functional on V by completing a basis. For empty A choose any nonzero functional directly. Thus A avoids that functional's kernel, tau=0, and

I(A)=1[there is an odd relation in A].                    (3.3)

## 4. Expectation under the original graph law

Take precisely the graph model of QJD in dimension d>=5: a finite vertex set, exactly q distinguishable loopless edge objects bijectively labelled by V minus {0}, arbitrary fixed orientations, and independent fair bits on the distinct actual vertices. Parallel edges, isolated vertices, and disconnected components are permitted. Form c_a=(epsilon_u-epsilon_v)/2, F=sum_a c_a chi_a, and

R=sum_H range(F_H)-k range(F),

with every range evaluated over all of V, including zero. The random active set is A={a:epsilon_u!=epsilon_v}. QJD supplies the pointwise bound R>=ceil(sqrt(tau(A))).

For each three-dimensional U<=V, retain the seven labelled edge objects whose labels lie in U minus {0}. Keep the original entire vertex set and its original bits, including unused vertices. Choose any linear isomorphism F_2^3 -> U to transport labels. It preserves distinctness, sums, and odd subset cardinality. The restricted graph is exactly in R3S's domain. In particular no new vertex bits, conditioning, independent edge law, contractions, or resampling have been introduced. R3S gives probability at least 3/16 for this subspace's odd event. Writing N as the sum of these T indicator variables and using linearity of expectation gives

E N>=3T/16.                                               (4.1)

Dependence among these events is unrestricted. HRP applies to the full original q-edge graph, and (3.3) identifies its event with I=1. Hence

E I=P(I=1)>=1/2.                                          (4.2)

Taking expectations in (3.1), with a_d,b_d nonnegative, now yields

E R>=3a_d T_d/16+b_d/2=D_d.                               (4.3)

This applies to every original graph and every fixed orientation in the contracts' domain. Sharpness assertions in R3S and HRP are not needed, and no claim that their extremizers coincide is made.

## 5. Rebuilt all-partition range bridge

For every d>=1 let V_d=F_2^d, q_d=2^d-1, and let the token set be (V_d minus {0}) times F_2. A complete partition pi consists of nonempty actual classes of all its tokens. Assign one independent fair bit E_C to each distinct actual class. Define, exactly as in PMT and UB006,

T_pi(x,E)=sum_(a!=0) E_[a,a dot x]_pi,
A_d(pi)=E max_(x in V_d) T_pi(x,E),
P_d=sup_pi A_d(pi)/(2q_d).

Every maximum includes every row, especially x=0. Separated means [a,0]_pi != [a,1]_pi for every label a. PMT's stated separation theorem gives P_d as the supremum over separated partitions without imposing any restriction on cross-label identifications.

Fix any separated pi in dimension d>=5. Make an actual graph whose vertices are its classes and whose labelled edge a joins [a,0]_pi to [a,1]_pi. Orient this edge from the first class to the second. Separation makes it loopless; repeated endpoint pairs cause only allowed parallel edges. Its independent vertex bits are exactly the original class bits, not fresh bits for individual token occurrences. Set

M(E)=sum_(a!=0) (E_[a,0]+E_[a,1])/2,
c_a(E)=(E_[a,0]-E_[a,1])/2,
F_E(x)=sum_(a!=0) c_a(E)(-1)^(a dot x).

Directly for either bit b=a dot x,

E_[a,b]=(E_[a,0]+E_[a,1])/2+c_a(-1)^b.

Therefore T_pi(x,E)=M(E)+F_E(x), and E M=q_d/2. Complementing all actual class bits simultaneously preserves their joint distribution and sends F_E to -F_E. Since these are finite random variables,

E max F= -E min F=(1/2) E range(F),
A_d(pi)=q_d/2+(1/2) E range(F).                           (5.1)

No independence of coefficients c_a is required for this identity.

For each distinct hyperplane H<=V_d, restrict pi to its 2k_d tokens with a in H minus {0}; discard empty intersections of classes and keep the other intersections as actual classes. Distinct nonempty intersections correspond to distinct original classes. Their bits remain independent and fair, with the same joint marginal as before. An isomorphism H -> F_2^(d-1) transports these tokens to a complete partition pi_H in dimension d-1. It is separated.

The evaluation rows match exactly, as follows. A row x in V_d acts on H by a -> a dot x. The nondegenerate ambient dot product identifies V_d with its dual. Every linear functional on H extends to V_d by extending a basis, so x -> (a -> a dot x)|_H is surjective onto H*. Its kernel is H-perp, of dimension one, so each functional appears twice. After identifying H with F_2^(d-1), its dual is precisely the set of all dimension-(d-1) dot-product rows. Thus restricting F_E to H labels and taking a range over all ambient x gives exactly the range over all lower-dimensional rows, including the zero functional. The duplication of rows changes neither maximum nor minimum. Keeping the unused original vertex bits has no effect on this restricted polynomial or its expectation. Applying (5.1) in dimension d-1 gives

A_(d-1)(pi_H)=k_d/2+(1/2) E range(F_H).                   (5.2)

There are q_d distinct hyperplanes: each is the kernel of a nonzero functional, and over F_2 distinct nonzero functionals have distinct kernels. Each nonzero label belongs to exactly k_d hyperplanes: its annihilator in the dual has dimension d-1, hence k_d nonzero members. Consequently the constant terms cancel when summing (5.2) and subtracting k_d times (5.1), giving the exact identity

sum_H A_(d-1)(pi_H)-k_d A_d(pi)=(1/2) E R.               (5.3)

Each A_(d-1)(pi_H)<=2k_d P_(d-1), irrespective of whether the supremum is attained. With (4.3), equation (5.3) gives

k_d A_d(pi)<=2q_d k_d P_(d-1)-D_d/2,
A_d(pi)/(2q_d)<=P_(d-1)-D_d/(4q_d k_d).

The uniform inequality holds for every separated pi, so PMT's separation theorem and the elementary order property of suprema imply

P_d<=P_(d-1)-gamma_d for every d>=5.                     (5.4)

No maximizing partition was selected. In particular the proof covers all original complete partitions, not just separated ones, through the stated domination theorem rather than an assumed preservation of their original graph laws.

## 6. Combined recurrence and full measurable game

UB006 states P_4<=57/160 and P_d<=P_(d-1)-beta_d for every d>=5, with exactly the beta_d defined above. Combining this recurrence with (5.4) gives

P_d<=P_(d-1)-max{beta_d,gamma_d}=P_(d-1)-c_d.

Induction yields, for every integer D>=5,

P_D<=57/160-sum_(d=5)^D c_d.                             (6.1)

PMT's stated infinite-game transfer applies to every deterministic measurable pair f,g:{-1,1}^N -> N, with unrestricted coordinate dependence and unbounded ranges. With independent fair product sequences X,Y and

v(f,g)=P[X_(f(Y))=Y_(g(X))=1],
V_2=sup_(all such pairs) v(f,g),

it gives v(f,g)<=V_2<=P_D for every D. Thus no finite-prefix approximation, attainment of V_2, interchange of a supremum and a limit, or countable union of exceptional strategy sets is being presumed. The numerical limit in (6.1), justified next, gives the bound simultaneously for the entire measurable strategy class. Null-set modifications do not affect these probabilities.

## 7. Convergence and a rigorous noncompletion ceiling

Because B_d(k_d)=T_d, (3.2) gives

a_d T_d+b_d<=ceil(sqrt(k_d)).

Nonnegativity of a_d,b_d and 3/16<=1, 1/2<=1 therefore imply

D_d<=a_d T_d+b_d<=ceil(sqrt(k_d)).                         (7.1)

For the old coefficient, 0<alpha_k<=1 follows from its positive finite minimum and the j=2 term. Also its j=k term gives alpha_k(k-1)<=ceil(sqrt(k))-1. Write mu=3q_d/112. Since q_d=2k_d+1 and k_d>=15,

3q_d<=112k_d

is equivalent to 3<=106k_d, so mu<=k_d. Hence the old numerator satisfies

1/2+alpha_k(mu-1/2)
=alpha_k mu+(1-alpha_k)/2
<=alpha_k k+(1-alpha_k)
=1+alpha_k(k-1)
<=ceil(sqrt(k)).                                         (7.2)

It is strictly positive. Equations (7.1)-(7.2) prove

0<c_d<=ceil(sqrt(k_d))/(4q_d k_d).                        (7.3)

For odd d=2m+1, k_d=2^(2m)-1 and ceil(sqrt(k_d))=2^m: it lies strictly above (2^m-1)^2 and below (2^m)^2. For even d=2m, k_d=2^(2m-1)-1<(2^m)^2, so ceil(sqrt(k_d))<=2^m. Thus in all cases the numerator is at most 2^floor(d/2).

For d>=5,

q_d>= (31/32)2^d, k_d>= (15/16)2^(d-1).

Substituting these two inequalities into (7.3) gives

c_d<= (256/465)2^(floor(d/2)-2d).                         (7.4)

Indeed 4(31/32)(15/16)2^d 2^(d-1)=(465/256)2^(2d). For d=5 the right side of (7.4) is 1/465, and for d=6 it is 1/930; their sum is 1/310. Advancing either dimension by two decreases the exponent by three, a factor 1/8. Pairing (5,6), (7,8), and so on therefore yields

sum_(d>=5) c_d <= (1/310) sum_(j>=0)8^(-j)
= (1/310)(8/7)=4/1085<1/160.                             (7.5)

The last strict inequality is 4*160=640<1085. This proves convergence, and also convergence of the dominated beta and gamma series. Define

U_new,infinity=57/160-sum_(d>=5)c_d.

Taking limits of the numerical upper bounds in (6.1) gives

v(f,g)<=V_2<=U_new,infinity,
U_new,infinity>=57/160-4/1085>7/20.                       (7.6)

Here 57/160-1/160=56/160=7/20. The strict last comparison concerns this upper-bound expression; it says nothing about a strict lower bound on the actual game value.

## 8. Internal reconstruction of the proposed rank-five chord

At d=5, q=31, k=15, s=4, r=7, C=28, and

T=(31*30*28)/168=31*5=155.

The ODI001 formula, with lambda(1)=lambda(2)=0 and lambda(3)=lambda(4)=1, gives

B_5(1)=28,
B_5(2)<=56-4=52,
B_5(3)<=84-12+7=79,
B_5(4)<=112-24+7=95,
B_5(j)<=155 for every j.

These envelope bounds prove, for all 1<=j<=15,

(B_5(j)+39)/67<=ceil(sqrt(j)).                            (8.1)

For j=1 the left side is at most 1. For 2<=j<=4 it is at most (95+39)/67=2. For j>=5 it is at most (155+39)/67=194/67<3, while ceil(sqrt(j))>=3. In particular every quantization band has been covered. Together with the j=0 case from Section 3, this independently proves R>=(N+39 I)/67 in the relevant pointwise model.

Since 39/67=1-28/67, inequality (8.1) implies that each defining ratio for a_5 is at least 1/67. Hence a_5>=1/67. In fact the j=4 expression is 95<T and forces equality, but the lower bound suffices.

In every d>=5, write

D_d=1/2+a_d(3T_d/16-C_d/2).

Its coefficient of a_d is positive by T_d>8C_d/3, proved in Section 2. Therefore

D_5>=(3*155/16+39/2)/67
=(465/16+312/16)/67=777/1072,
gamma_5>=777/(1072*1860),                                (8.2)

where 4q_5 k_5=4*31*15=1860.

## 9. Internal reconstruction of the proposed rank-six chord

At d=6, q=63, k=31, s=8, r=15, C=120, and

T=(63*62*60)/168=9*31*5=1395.

Here the same boundary values of lambda give

B_6(1)=120,
B_6(2)<=240-8=232,
B_6(3)<=360-24+15=351,
B_6(4)<=480-48+15=447.

For every integer j the inequality lambda(j)<=binom(j,2)/3 implies directly from the defining expression

B_6(j)<=120j-3 binom(j,2).

For 5<=j<=8 this is at most its value 960-84=876 at j=8, since the increment from j to j+1 is 120-3j>0 throughout that interval. At j=9, lambda(9)=11 instead gives

B_6(9)<=1080-8*36+15*11=1080-288+165=957.

Thus B_6(j)<=957 throughout 5<=j<=9, and always B_6(j)<=1395. These bounds establish, for every 1<=j<=31,

(B_6(j)+305)/425<=ceil(sqrt(j)).                          (9.1)

The j=1 bound equals 1. For 2<=j<=4 it is at most 752/425<2 because 752<850. For 5<=j<=9 it is at most 1262/425<3 because 1262<1275. For j>=10 it is at most (1395+305)/425=4<=ceil(sqrt(j)). This covers all indices, including those with loss five or six. As before the empty case is zero, proving the proposed pointwise graph chord anew.

Since 305/425=1-120/425, (9.1) implies a_6>=1/425. Using the same strictly increasing affine objective as in Section 8 gives

D_6>=(3*1395/16+305/2)/425
=(4185+2440)/(16*425)=6625/6800=265/272,
gamma_6>=265/(272*7812),                                 (9.2)

where 4q_6 k_6=4*63*31=7812. Nothing from W9's conclusions was needed for these reconstructions.

## 10. Exact strict comparisons and rational corollary

For completeness the exact old coefficients are evaluated from UB006's formula rather than inferred from its numerical conclusions. Its stated closed form for k>=15 is

alpha_k=min{1/(n+1),n/(k-1)}, n=floor(sqrt(k)).

For k=15, n=3 and alpha_15=min{1/4,3/14}=3/14, since 12<14. For k=31, n=5 and alpha_31=min{1/6,5/30}=1/6. Thus the old numerators in dimensions five and six are respectively

1/2+(3/14)(93/112-1/2)
=1/2+111/1568=895/1568,

1/2+(1/6)(189/112-1/2)
=1/2+133/672=469/672=67/96.

The exact comparisons with (8.2)-(9.2) are

777*1568=1,218,336>959,440=895*1072,
265*96=25,440>18,224=67*272.

Dividing each strict numerator comparison by its common positive 4q_d k_d proves gamma_5>beta_5 and gamma_6>beta_6. Hence c_d>=beta_d for every d and the inequality is strict at both d=5 and d=6. Since both series converge,

U_new,infinity<57/160-sum_(d>=5)beta_d=U_UB006,infinity.   (10.1)

This is a strict improvement over the full old series, not merely over a finite truncation.

The four exact terms needed for the requested finite corollary are as follows. First

777/(1072*1860)=777/1,993,920=259/664640,
265/(272*7812)=265/2,124,864.

For d=7, q=127, k=63, and n=7. The closed form gives alpha_63=7/62 because 7*8=56<62. Its numerator is

1/2+(7/62)(381/112-1/2)
=1/2+2275/6944=5747/6944=821/992.

The normalizing factor is 4*127*63=32004, giving

beta_7=821/(992*32004)=821/31,747,968.

For d=8, q=255, k=127, and n=11. Now alpha_127=1/12 because 126<132=11*12. The numerator is

1/2+(1/12)(765/112-1/2)
=1/2+709/1344=1381/1344.

The normalizing factor is 4*255*127=129540, giving

beta_8=1381/(1344*129540)=1381/174,101,760.

Thus, defining exactly

U_8,new=57/160-259/664640-265/2124864
                 -821/31747968-1381/174101760,

we have P_8<=U_8,new from (6.1), because c_5,c_6 dominate the first two losses and c_7,c_8 dominate the last two. All c_d are positive, so the convergent tail from d=9 is strictly positive. Consequently

v(f,g)<=V_2<=U_new,infinity<U_8,new.                       (10.2)

For comparison, the old first two finite losses reduce to

(895/1568)/1860=895/2,916,480=179/583296,
(67/96)/7812=67/749952.

The strict comparisons already proved, with identical dimension-seven and dimension-eight losses, give U_8,new<U_8,UB006 for UB006's displayed rational U_8. Every factor and reduction used in the new corollary is displayed above; no numerical execution or approximation was used.

## 11. Scope, remaining gap, and freeze

The generic coefficients and proofs cover every integer d>=5, all allowed finite multigraphs under their original vertex-bit laws, all complete partitions, and every deterministic measurable strategy in the frozen infinite game. Finite minima define the coefficients explicitly. No fixed-dimension computation substitutes for an all-dimension argument. The argument includes empty active sets, minimizing-hyperplane ties, zero local functional rows, original unused vertices, dependent restriction events, parallel edges, all fixed orientations, and nonattained suprema.

The root note's proposed construction, its rank-five/six targets, its requested rational corollary, and its ceiling all hold as stated; no mathematical repair or changed target was necessary. Historical provenance is shared with both the root note and W9. This is a new candidate proof and theorem package, not an independent rediscovery claim or a claim of inherited gate passage. Only administrative reading, writing, copying, hashing, and filesystem freeze operations were executed; no mathematical execution, web access, additional files, other live routes, audits, ledgers, history, team inspection, or delegation were used.

The exact remaining campaign gap is unchanged: no universal bound V_2<=7/20 is proved, and no explicit lower-bound witness with value at least 7/20 is supplied. Indeed this theorem's own universal upper expression is rigorously greater than 7/20 by (7.6). It neither proves nor refutes V_2=7/20. No equality classification, optimality of the new coefficients for actual graph laws, or completion of any promotion/audit/reconstruction gate is claimed. This version and its adjacent premise copies are immutable on delivery; any later correction belongs to a new version.

<!-- UB007 END SOURCE 5 -->


## Section 6: CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/BRIEF_v2.md

Source bytes: 760

SHA-256: ec4af10b0d475240434b3b3d0107fbaa9637e64a4a5c1975c413b229093c6de8

<!-- UB007 BEGIN SOURCE 6 -->
# Direct-count universal bound: reconstruction brief v2

2026-10-08 UTC. New candidate; zero hints.

Independently establish or refute the complete theorem in CONTRACT_v2.md from only its six exact adjacent admitted contracts, preserving every original domain and inherited limitation. Use the frozen measurable-strategy conventions in STATEMENT.md. The contract contains the full definitions and requested outputs.

No proof, root note, W9 deliverable, author manifest, audit, ledger, history, live route, or other mathematical source is part of this reconstruction brief. No promotion, gate clearance, outside audit, or exact-target completion is asserted by this packet. Any correction must be recorded in a new version; this version is frozen on delivery.

<!-- UB007 END SOURCE 6 -->


## Section 7: CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/AUTHOR_INPUT_MANIFEST_v1.md

Source bytes: 7343

SHA-256: 7e12e7c1735d0cbb76d8d7aa4e591264510c8e669dbcab92701fe9096b2ef029

<!-- UB007 BEGIN SOURCE 7 -->
# Direct-count universal bound: author input and output manifest v1

2026-10-08 UTC. Campaign-relative paths below are rooted at /workspace/scratch/460af07d77b1/levine_campaign. This is the complete exposure and output inventory for this production. No promotion, gate inheritance, outside audit, independent reconstruction, search-wave credit, or exact-target resolution is claimed.

## Complete authorized input inventory

Exactly these ten files were read; every SHA-256 below is over the complete raw file bytes.

1. Frozen problem conventions, not a numerical theorem premise:
   STATEMENT.md
   SHA-256 f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5

2. Production authorization and deliverable specification:
   ROUTES/MULTISCALE_RANGE_AMPLIFICATION/DIRECT_COUNT_BOUND_PRODUCTION_BRIEF_v1.md
   SHA-256 357b213e59520e3103756ea5f5b03099c48c3378e3c23fa6d7d5c067c9fde254

3. Shared root guidance/provenance only; not a mathematical premise:
   ROUTES/MULTISCALE_RANGE_AMPLIFICATION/ROOT_ALL_DIMENSION_COUNT_CHORD_v1.md
   SHA-256 7cda603f664b12a0184cbab9d06a8f1a06a9e76ce47b0de93eb1637ec08eb775

4. Shared W9 candidate guidance/provenance only; not a mathematical premise:
   ROUTES/MULTISCALE_RANGE_AMPLIFICATION/SEARCH_DELIVERABLE_W9_v1.md
   SHA-256 59d2dfaf3fec525df7f362a16ced2ae1de91f460a67e9cb78959f49b148ec944

5. Promoted exact contract ODI001:
   CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md
   SHA-256 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25

6. Promoted exact contract UB006:
   CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/CONTRACT_v1.md
   SHA-256 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088

7. Promoted exact contract PMT:
   CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/CONTRACT_v1.md
   SHA-256 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2

8. Promoted exact contract QJD:
   CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/CONTRACT_v1.md
   SHA-256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd

9. Promoted exact contract R3S:
   CANDIDATES/RANK_THREE_SHARP_DELETION_v1/CONTRACT_v1.md
   SHA-256 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d

10. Promoted exact contract HRP:
    CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/CONTRACT_v1.md
    SHA-256 cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8

The production assignment and the ten inputs above are the full source exposure. The input contracts retain their historical status wording verbatim. Their promoted use here is authorized by the production assignment, not inferred from the root note or W9. No separately named file embedded in an input was opened. Inherited dependency closures and their original restrictions remain limitations of the six admitted statements, not newly verified theorems or permission to inspect additional sources. UB006's all-separated E4 limitation and its computational, archival, reconstruction, retraction, and dependent-review consequences remain intact; HRP's source dependencies and graph-only conclusion retain their scope.

## Exposure and derivation record

Both the entire root note and entire W9 deliverable were read. They exposed the finite-minimum construction, proposed rank-five and rank-six chords, expected constants, and the summable ceiling. This package therefore has shared provenance with both and does not claim independent discovery or a leakage-free independent reconstruction. They are not admitted premises. The new proof re-establishes the construction's signs, every pointwise chord and numerical factor, the original-law probabilistic interface, the partition/range restriction identity, recurrence, full-series improvement, and ceiling internally. PMT's exact separation and full measurable-game conclusions and UB006's exact base, recurrence, and scalar-alpha formula are admitted contract outputs, not unexposed internal bridges.

No correction to the proposed mathematics or target was needed. The finite minimum is explicit all-dimension data rather than an optimization conjecture; the argument is not finite-dimensional computational evidence.

## Complete output inventory

All paths in this section are relative to CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v1/. This newly created directory is the exclusive production destination. Exactly four new authored documents and six unchanged adjacent premise copies are delivered.

Authored documents:

- PROOF_v1.md
  SHA-256 4b8b330ecd891ddb4d3cd7c9e1511868e11b1049efec5aeb571fb9ad3381aa64
- CONTRACT_v1.md
  SHA-256 e31b29d36c6b2e352e682a8cb702a56007aa19992548c170bfb8fb2ce6415ef4
- BRIEF_v1.md
  SHA-256 6386748011a2bd107b04eece75730955962bf26edb9867612c90940ce6e76044
- AUTHOR_INPUT_MANIFEST_v1.md
  Its SHA-256 is supplied in the final delivery receipt after this complete file is frozen. A file cannot include its own ordinary complete-byte hash without a recursive fixed-point requirement; no placeholder is represented as an actual hash. The receipt and this manifest together supply exact hashes of all ten outputs without changing any delivered file.

Unchanged adjacent copies, with explicit source mapping:

- PREMISES/ODI001_STATEMENT_v1.md
  Source: input 5 above.
  SHA-256 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
- PREMISES/UB006_STATEMENT_v1.md
  Source: input 6 above.
  SHA-256 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088
- PREMISES/PMT_STATEMENT_v1.md
  Source: input 7 above.
  SHA-256 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
- PREMISES/QJD_STATEMENT_v1.md
  Source: input 8 above.
  SHA-256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
- PREMISES/R3S_STATEMENT_v1.md
  Source: input 9 above.
  SHA-256 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
- PREMISES/HRP_STATEMENT_v2.md
  Source: input 10 above.
  SHA-256 cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8

All six output-copy hashes were obtained separately after copying and match their source hashes. The contract includes no unpromoted intermediate assumptions or proof-order instructions. The reconstruction brief supplies zero mathematical hints beyond directing reconstruction of the complete theorem from its exact admitted statements.

## Administrative operations and freeze

Only targeted administrative file reads, exclusive directory/file creation, six byte-preserving copies, SHA-256 hashing, and write-permission removal for the finished output files and directories were used. No numerical or symbolic mathematical execution, generated calculation table, script-based optimization, web access, broad directory listing, team/history inspection, live-route exploration, other audit/ledger reads, or delegation occurred. No source input or other campaign file was edited. The author's mathematical review is part of production and is not an outside audit or promotion gate.

The final delivery receipt records this manifest's complete-byte SHA-256 and the freeze. No post-delivery edits to this version are authorized; a later correction requires a new version. The package remains a candidate pending whatever new cadence is separately required. It proves neither V_2<=7/20 nor an explicit lower-bound witness at 7/20, and its new universal upper expression is itself strictly above 7/20.

<!-- UB007 END SOURCE 7 -->


## Section 8: CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_DOMAIN_ADDENDUM_v2.md

Source bytes: 4665

SHA-256: 211d8c1528303d4c49b5918aeed14bfc39062a3a78d26646a1a06204f2d9190a

<!-- UB007 BEGIN SOURCE 8 -->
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

<!-- UB007 END SOURCE 8 -->


## Section 9: CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_v1.md

Source bytes: 5770

SHA-256: e31b29d36c6b2e352e682a8cb702a56007aa19992548c170bfb8fb2ce6415ef4

<!-- UB007 BEGIN SOURCE 9 -->
# All-dimension direct-count universal bound: theorem-only contract v1

2026-10-08 UTC. New candidate theorem. No promotion, inherited gate clearance, outside audit, independent reconstruction, search-wave credit, or exact-target resolution is asserted.

## Exact admitted statements and retained scope

The only admitted mathematical statements are these unchanged adjacent contracts, under the production authorization that treats the six contracts as promoted:

- ODI001: PREMISES/ODI001_STATEMENT_v1.md; SHA-256 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25.
- UB006: PREMISES/UB006_STATEMENT_v1.md; SHA-256 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088.
- PMT: PREMISES/PMT_STATEMENT_v1.md; SHA-256 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.
- QJD: PREMISES/QJD_STATEMENT_v1.md; SHA-256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.
- R3S: PREMISES/R3S_STATEMENT_v1.md; SHA-256 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.
- HRP: PREMISES/HRP_STATEMENT_v2.md; SHA-256 cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8.

Every statement retains its original domain, historical wording, and authorized inherited limitations and dependency closure, including UB006's restriction of inherited E4 to its all-separated upper conclusion and all archival, computational, reconstruction, retraction, and dependent-review consequences. No additional proof, internal lemma, root-note claim, or W9 claim is a premise. No source replay or fresh verification of the admitted statements is asserted.

## Definitions

For integers d>=5 set V_d=F_2^d, q_d=2^d-1, k_d=2^(d-1)-1, s_d=2^(d-3), r_d=2^(d-2)-1,

C_d=s_d r_d,
T_d=(2^d-1)(2^d-2)(2^d-4)/168.

For integers j>=1 let lambda(j)=floor(j(j-1)/6)-epsilon(j), where epsilon(j)=1 if 6 divides j(j-1) and j+1 is not a power of two, and epsilon(j)=0 otherwise. Let lambda(0)=0 and, for 0<=j<=k_d,

B_d(j)=min{T_d,C_d j-s_d binom(j,2)+(2s_d-1)lambda(j)}.

Define

K_d={j in {1,...,k_d}:B_d(j)>C_d},
a_d=min_(j in K_d) (ceil(sqrt(j))-1)/(B_d(j)-C_d),
b_d=1-a_d C_d,
D_d=3a_d T_d/16+b_d/2,
gamma_d=D_d/(4q_d k_d).

For k>=2 set alpha_k=min_(2<=j<=k)(ceil(sqrt(j))-1)/(j-1), and for d>=5 set

beta_d=[1/2+alpha_(k_d)(3q_d/112-1/2)]/(4q_d k_d),
c_d=max{beta_d,gamma_d}.

For a subset A of V_d minus {0}, an odd relation is an odd-cardinality subset of distinct vectors with sum zero. Let N(A) count three-dimensional subspaces U for which A intersect U has an odd relation, let tau(A)=min_(f!=0)|A intersect ker(f)| over nonzero linear functionals on V_d, and let I(A)=1[tau(A)>0].

The graph domain in dimension d>=5 consists of any finite loopless multigraph with exactly q_d distinguishable edge objects, bijectively labelled by V_d minus {0}, and any fixed orientation (u_a,v_a) of each edge. Parallel edges, isolated vertices, and disconnected components are allowed. Distinct actual vertices have independent fair bits epsilon_b. Put

c_a(epsilon)=(epsilon_(u_a)-epsilon_(v_a))/2,
F_epsilon(x)=sum_(a!=0)c_a(epsilon)(-1)^(a dot x),
F_(epsilon,H)(x)=sum_(a in H minus {0})c_a(epsilon)(-1)^(a dot x),
R(epsilon)=sum_H range(F_(epsilon,H))-k_d range(F_epsilon),
A(epsilon)={a:epsilon_(u_a)!=epsilon_(v_a)}.

Here H ranges over distinct hyperplanes and every range is max minus min over all x in V_d, including zero.

For every d>=1, a complete partition pi partitions all tokens (V_d minus {0}) times F_2 into nonempty actual classes. Give each distinct actual class C one independent fair bit E_C. Cross-label identifications and within-label identifications are unrestricted. Write

T_pi(x,E)=sum_(a!=0)E_[a,a dot x]_pi,
A_d(pi)=E max_(x in V_d)T_pi(x,E),
P_d=sup_(all complete pi) A_d(pi)/(2q_d).

These P_d are exactly the all-partition quantities denoted B_d in UB006 and PMT; they are distinct from B_d(j). All rows including zero occur in each maximum. Separated means [a,0]_pi != [a,1]_pi for every a.

Let S={-1,1}^N, N={1,2,...}, have the product sigma-algebra and fair product measure. Let X,Y be independent samples. For arbitrary deterministic measurable f,g:S->N, with N discrete, put

v(f,g)=P[X_(f(Y))=Y_(g(X))=1],
V_2=sup_(all such measurable pairs) v(f,g).

There is no bounded-range or finite-prefix restriction and no attainment assumption. Null-set changes to strategies do not affect value.

## Theorem outputs

For every integer d>=5, K_d is nonempty, B_d(k_d)=T_d>C_d, and the finite-minimum coefficients are well defined with

0<a_d<1/C_d, 0<b_d<1, D_d>0, gamma_d>0.

For every deterministic A subset of V_d minus {0} and every real R_0>=ceil(sqrt(tau(A))),

R_0>=a_d N(A)+b_d I(A).

Also a_d B_d(j)+b_d<=ceil(sqrt(j)) for 1<=j<=k_d. In the full original graph-bit model specified above,

E R>=D_d,
D_5>=777/1072, D_6>=265/272,
gamma_5>=777/(1072*1860)>beta_5,
gamma_6>=265/(272*7812)>beta_6.

The complete all-partition quantities satisfy

P_4<=57/160,
P_d<=P_(d-1)-gamma_d and P_d<=P_(d-1)-c_d for every d>=5,
P_D<=57/160-sum_(d=5)^D c_d for every integer D>=5.

Moreover,

0<c_d<=ceil(sqrt(k_d))/(4q_d k_d),
sum_(d>=5)c_d<=4/1085<1/160.

In particular the c_d series converges. Define

U_new,infinity=57/160-sum_(d>=5)c_d,
U_UB006,infinity=57/160-sum_(d>=5)beta_d,
U_8,new=57/160-259/664640-265/2124864-821/31747968-1381/174101760,
U_8,UB006=57/160-179/583296-67/749952-821/31747968-1381/174101760.

Then

P_8<=U_8,new,
v(f,g)<=V_2<=U_new,infinity<U_8,new<U_8,UB006,
U_new,infinity<U_UB006,infinity,
U_new,infinity>=57/160-4/1085>7/20.

These statements do not assert that U_8,new is the exact c-series truncation or that any bound is attained. No equality classification, optimality, explicit lower-bound witness, universal bound V_2<=7/20, or proof or refutation of V_2=7/20 is included.

<!-- UB007 END SOURCE 9 -->


## Section 10: CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/BRIEF_v1.md

Source bytes: 760

SHA-256: 6386748011a2bd107b04eece75730955962bf26edb9867612c90940ce6e76044

<!-- UB007 BEGIN SOURCE 10 -->
# Direct-count universal bound: reconstruction brief v1

2026-10-08 UTC. New candidate; zero hints.

Independently establish or refute the complete theorem in CONTRACT_v1.md from only its six exact adjacent admitted contracts, preserving every original domain and inherited limitation. Use the frozen measurable-strategy conventions in STATEMENT.md. The contract contains the full definitions and requested outputs.

No proof, root note, W9 deliverable, author manifest, audit, ledger, history, live route, or other mathematical source is part of this reconstruction brief. No promotion, gate clearance, outside audit, or exact-target completion is asserted by this packet. Any correction must be recorded in a new version; this version is frozen on delivery.

<!-- UB007 END SOURCE 10 -->


## Section 11: CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/ODI001_STATEMENT_v1.md

Source bytes: 2294

SHA-256: 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25

<!-- UB007 BEGIN SOURCE 11 -->
# Odd-subspace incidence: theorem-only contract v1

## Definitions and domain

Let d be any integer with d>=3, V=F_2^d, and A any subset of V minus {0}. An odd relation means a subset of distinct vectors of odd cardinality whose sum in V is zero. Let N(A) be the number of three-dimensional linear subspaces U<=V such that A intersect U contains an odd relation.

A binary line is the three nonzero vectors of a two-dimensional linear subspace. For every hyperplane H<=V set D=A intersect H, j=|D|, and let L(D) be the number of binary lines contained in D. Put

s=2^(d-3), r=2^(d-2)-1, k=2^(d-1)-1,
T=(2^d-1)(2^d-2)(2^d-4)/168.

For nonnegative integers j define lambda(0)=0. For j>=1 define lambda(j)=floor(j(j-1)/6)-epsilon(j), where epsilon(j)=1 exactly when 6 divides j(j-1) and j+1 is not a power of two, and epsilon(j)=0 otherwise. For 0<=j<=k put

B_d(j)=min{T, srj-s binom(j,2)+(2s-1)lambda(j)}.

Define tau(A) as the minimum of |A intersect ker(f)| over all nonzero linear functionals f:V->F_2.

## Deterministic conclusions

The number of three-dimensional subspaces of V is T. For every A and every hyperplane H, with no minimizing requirement, 0<=j<=k and

N(A)<=srj-s binom(j,2)+(2s-1)L(D),
L(D)<=lambda(j)<=floor(j(j-1)/6),
N(A)<=B_d(j),
N(A)<=srj-((s+1)/3)binom(j,2)<=srj.

The boundary values of lambda are lambda(0)=lambda(1)=lambda(2)=0, lambda(3)=1, lambda(4)=1, and lambda(9)=11; the domain of a particular hyperplane size remains 0<=j<=k.

The quantity tau(A) equals the minimum over all hyperplanes H and equals the minimum over nonzero coordinate vectors t in F_2^d of |A intersect {x:sum_i t_i x_i=0}|. It satisfies 0<=tau(A)<=k, N(A)<=B_d(tau(A)), and N(A)<=sr tau(A). Moreover tau(A)=0 if and only if A has no odd relation.

## Arbitrary-law conclusion

Let A be a random subset of V minus {0} with any probability law, and let p in [0,1]. Suppose for every three-dimensional U<=V the probability that A intersect U contains an odd relation is at least p, evaluated under this same law. Then

E[tau(A)]>=p(2^d-1)(2^(d-1)-1)/(21*2^(d-3)).

In particular the conclusion is E[tau]>=p at d=3 and E[tau]>=5p/2 at d=4. No independence, symmetry, graph realization, or other support assumption is imposed. There is no conclusion concerning any graph quantity or game value.

<!-- UB007 END SOURCE 11 -->


## Section 12: CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/UB006_STATEMENT_v1.md

Source bytes: 3780

SHA-256: 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088

<!-- UB007 BEGIN SOURCE 12 -->
# All-dimension quantized universal bound: theorem contract v1

2026-10-08. New candidate theorem only; no promotion, outside audit, search-wave credit, or exact-target resolution.

## Domain and definitions

For each integer d>=1 let V_d=F_2^d with the usual dot product, q_d=2^d-1, and J_d=(V_d\{0}) times F_2. A complete partition pi partitions all tokens of J_d into nonempty actual classes, without restrictions on class sizes or token identifications. Give each distinct actual class C one independent uniform bit E_C in {0,1}, shared by all its occurrences. With [a,b]_pi denoting the actual class of the token (a,b), define

T_pi(x,E)=sum_(a in V_d\{0}) E_[a,a dot x]_pi,
A_d(pi)=E max_(x in V_d) T_pi(x,E),
B_d=sup_(complete partitions pi of J_d) A_d(pi)/(2q_d).

Every maximum includes every row, including zero. A partition is separated when [a,0]_pi and [a,1]_pi are different for every a; cross-label identifications remain unrestricted.

For each integer k>=2 define

alpha_k=min_(integers 2<=j<=k) (ceil(sqrt(j))-1)/(j-1).

For each integer d>=5 put k_d=2^(d-1)-1 and

beta_d=[1/2+alpha_(k_d)(3q_d/112-1/2)]/(4q_d k_d).

Let S={-1,1}^N, N={1,2,...}, carry its product sigma-algebra and fair product probability measure. Let X,Y be independent samples. For deterministic measurable f,g:S->N, with N discrete, define

v(f,g)=P[X_(f(Y))=Y_(g(X))=1],
V_2=sup_(all such measurable f,g) v(f,g).

Strategies may depend on all coordinates and have unbounded ranges. No supremum is assumed attained; null-set modifications do not change value.

## Exact admitted premises

Exactly the following six unchanged adjacent statements, including their authorized inherited dependency closures and original domains, are admitted:

- E4: PREMISES/E4_STATEMENT_v1.md; SHA-256 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc.
- PMT: PREMISES/PMT_STATEMENT_v1.md; SHA-256 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.
- QJD: PREMISES/QJD_STATEMENT_v1.md; SHA-256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.
- R3S: PREMISES/R3S_STATEMENT_v1.md; SHA-256 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.
- SDA: PREMISES/SDA_STATEMENT_v1.md; SHA-256 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83.
- HRP: PREMISES/HRP_STATEMENT_v2.md; SHA-256 cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8.

E4 is restricted to its admitted all-separated upper conclusion. All historical status wording, archival limitations, computational and reconstruction inheritance, dependency closures, and retraction/dependent-review consequences are retained. No fresh source replay, independently repeated premise verification, or outside-family audit is asserted. No internal lemma of the predecessor half-quantized packet is admitted as a premise.

## Theorem

For every integer k>=15, writing n=floor(sqrt(k)),

alpha_k=min{1/(n+1),n/(k-1)}.

The complete all-partition quantities satisfy

B_4<=57/160,
B_d<=B_(d-1)-beta_d for every integer d>=5,
B_D<=57/160-sum_(d=5)^D beta_d for every integer D>=5.

Every beta_d is strictly positive, and sum_(d=5)^infinity beta_d converges. Set

U_infinity=57/160-sum_(d=5)^infinity beta_d,
U_8=57/160-179/583296-67/749952-821/31747968-1381/174101760,
U_old=57/160-179/583296-67/749952-821/31747968-9/1605632.

Then B_8<=U_8, and for every deterministic measurable strategy pair in the full infinite game,

v(f,g)<=V_2<=U_infinity<U_8<U_old.

Here U_old is the exact upper-bound expression recorded in HALF_QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md (UB005), used only to specify the numerical comparison. The closed form is not asserted for k=2. No equality characterization, lower-bound witness, optimality, or proof or refutation of V_2=7/20 is asserted.

<!-- UB007 END SOURCE 12 -->


## Section 13: CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/PMT_STATEMENT_v1.md

Source bytes: 4579

SHA-256: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2

<!-- UB007 BEGIN SOURCE 13 -->
# Parameterized multiscale transfer: theorem contract v1

2026-10-07. Candidate theorem only; no promotion, wave credit, or exact-target resolution is asserted.

## Definitions

For every integer d>=1 put V_d=F_2^d with its usual dot product, V_d*=V_d\{0}, q_d=2^d-1, and J_d=V_d* times F_2. A complete partition pi partitions all 2q_d tokens (a,b) into nonempty actual classes, without restrictions on class sizes or token identifications. In particular (a,0) and (a,1) may lie in the same class. Each distinct actual class C receives one independent uniform bit E_C in {0,1}; every occurrence of that class uses that same bit. For all x in V_d, including zero, define

T_pi(x,E)=sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi)=E[max_{x in V_d}T_pi(x,E)],
B_d=sup_{complete partitions pi of J_d} A_d(pi)/(2q_d).

The notation [a,b]_pi denotes the actual class of (a,b). A partition is separated when [a,0]_pi != [a,1]_pi for every label a. Identifications between different labels remain unrestricted.

Let S={-1,1}^N have its product sigma-algebra and fair product measure, with N={1,2,...}. Let X,Y be independent samples. Define

v(f,g)=P[X_{f(Y)}=Y_{g(X)}=1],
V_2=sup_{deterministic measurable f,g:S->N}v(f,g),

where N is discrete. Strategies may depend on all coordinates and have unbounded ranges. No supremum is assumed attained.

For an integer r>=2 and p in [0,1], L(r,p) means the following universal graph hypothesis. Take any finite undirected loopless multigraph with exactly 2^r-1 edge occurrences, bijectively labelled by F_2^r\{0}, allowing parallel edges, disconnected components, and isolated vertices. Assign independent uniform bits to its distinct actual vertices. A label is active precisely when its edge has unequal endpoint bits. The probability that there exists an odd-cardinality subset of active labels with vector sum zero in F_2^r is at least p. No edge-activation independence is assumed. L(r,p) is an explicit hypothesis, not a claimed numerical probability theorem.

## Conclusions

For every d>=1 and every complete partition pi of J_d, there exists a separated partition rho of the same token set with A_d(pi)<=A_d(rho). Therefore

B_d=sup_{separated rho} A_d(rho)/(2q_d).

For every d>=1 and every measurable strategy pair in the stated infinite game,

v(f,g)<=V_2<=B_d.

For every integer r>=2 and every real p in [0,1] satisfying L(r,p), and every integer d>=max(r,2),

B_d<=B_(d-1)-p/[4(2^r-1)(2^(d-1)-1)^(3/2)].

For every such r,p, every integer s>=r, and every real M satisfying the exact all-partition base bound B_s<=M, for all integers d>=s,

B_d<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2).

The sum is zero for d=s. Moreover the series below converges and the full measurable infinite game satisfies

V_2<=M-p/[4(2^r-1)] sum_{n=s}^{infinity}(2^n-1)^(-3/2).

The statements include p=0 and r=2. L(2,p) can hold only for p=0. No positive local-probability hypothesis or numerical base bound is asserted here. No equality classification, lower-bound witness, optimality, or proof or refutation of V_2=7/20 is asserted.

## Mathematical interfaces permitted as premises

Only the following two general inequalities are imported. Everything in the conclusions beyond them must be established within the proof.

Weighted range inequality: For every integer d>=2, let V=F_2^d, let A be any subset of V\{0}, including the empty subset, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero. Put F(x)=sum_{a in A}c_a(-1)^(a dot x). For every distinct linear hyperplane H of V put F_H(x)=sum_{a in A intersect H}c_a(-1)^(a dot x). For any real function G on V let range(G)=max_{x in V}G(x)-min_{x in V}G(x). Every range is taken over all of V, including for F_H, and empty sums are zero. Then

sum_H range(F_H)-(2^(d-1)-1)range(F)
>=2 sqrt(min_{t in V\{0}} sum_{a in A, a dot t=0}c_a^2).

This includes identically zero F and imposes no graph or probability hypothesis.

Arbitrary-law subspace inequality: For integers d>=r>=2, let V=F_2^d and V*=V\{0}. Let A be a random subset of V* on any probability space, with each event {a in A} measurable. For p in [0,1], suppose every r-dimensional linear subspace U of V satisfies

P(there exists B subset of A intersect U with |B| odd and sum_{b in B} b=0)>=p.

For t!=0 put t-perp={a in V:a dot t=0}, and define tau(A)=min_{t in V*}|A intersect t-perp|. Then

E tau(A)>=p(2^d-1)/(2^r-1).

There is no additional independence, uniformity, finite-probability-space, graph, coefficient-sign, or common-subset hypothesis. This interface asserts only its displayed auxiliary inequality.

<!-- UB007 END SOURCE 13 -->


## Section 14: CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/QJD_STATEMENT_v1.md

Source bytes: 2341

SHA-256: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd

<!-- UB007 BEGIN SOURCE 14 -->
# Quantized joint range defect: theorem contract v1

Let d >= 4 be an integer, V = F_2^d with its standard dot product, V* = V minus {0}, q = 2^d - 1, and k = 2^(d-1) - 1. Let G be any finite loopless multigraph with vertex set B and exactly q distinguishable edge objects E. Parallel edges, isolated vertices, and disconnected components are allowed. Fix a bijection ell: E -> V* and an arbitrary fixed orientation (u_e,v_e) of each edge, with u_e != v_e.

Assign independent uniform bits epsilon_b in {0,1} to all vertices b in B. Interpret these bits as ordinary integers when defining, for a=ell(e),

    c_a(epsilon) = (epsilon_{u_e} - epsilon_{v_e})/2,
    chi_a(x) = (-1)^(a dot x),                         x in V,
    F_epsilon(x) = sum_{a in V*} c_a(epsilon) chi_a(x).

The vertex incidence row is

    f_b(x) = (1/2) [sum_{e: u_e=b} chi_{ell(e)}(x)
                         - sum_{e: v_e=b} chi_{ell(e)}(x)],

so that F_epsilon = sum_b epsilon_b f_b. An evaluation row means an index x in V. All sums count edge objects individually and empty sums are zero.

Let H range over all distinct codimension-one linear subspaces of V. Define

    F_{epsilon,H}(x) = sum_{a in H minus {0}} c_a(epsilon) chi_a(x),
    range(G) = max_{x in V} G(x) - min_{x in V} G(x),
    R(epsilon) = sum_H range(F_{epsilon,H}) - k range(F_epsilon),
    A(epsilon) = {ell(e): epsilon_{u_e} != epsilon_{v_e}},
    t-perp = {a in V: a dot t = 0},                    t in V*,
    tau(epsilon) = min_{t in V*} |A(epsilon) intersect t-perp|.

All ranges, including those of F_{epsilon,H}, are over the full set V. For every integer m >= 2 define

    alpha_m = min_{integers j with 2 <= j <= m}
                  (ceil(sqrt(j)) - 1)/(j - 1),

where sqrt is the nonnegative real square root and ceil is the least integer greater than or equal to its argument. Let 1_{tau>0} denote the indicator of the event tau>0.

Then for every bit assignment,

    R(epsilon) >= ceil(sqrt(tau(epsilon)))
        >= alpha_k tau(epsilon) + (1-alpha_k) 1_{tau(epsilon)>0}.

Moreover, for expectation with respect to the original independent fair vertex bits,

    E[R] >= alpha_k (3(2^d - 1)/112) + (1-alpha_k)(3/8).

The exact values alpha_7=1/3, alpha_15=3/14, and alpha_31=1/6 hold. In particular,

    d=4: E[R] >= 43/112,
    d=5: E[R] >= 741/1568,
    d=6: E[R] >= 19/32.

<!-- UB007 END SOURCE 14 -->


## Section 15: CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/R3S_STATEMENT_v1.md

Source bytes: 999

SHA-256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d

<!-- UB007 BEGIN SOURCE 15 -->
# Frozen theorem contract v1

Let G be any finite loopless undirected graph with exactly seven distinguishable edge occurrences, allowing parallel edges, disconnected components, and isolated vertices. Bijectionally label its edges by L=F_2^3 \ {0}. Give every vertex an independent fair bit. Let A be the set of labels whose edge endpoints have different bits. Let O be the event that A contains an odd-cardinality subset with vector sum zero. For the usual dot product over F_2, define

tau(A)=min_(t in F_2^3 \ {0}) |{a in A : t dot a=0}|.

The claimed conclusions are

P(O) >= 3/16 and E[tau(A)] >= 3/16.

Both constants are sharp simultaneously: there exists a graph and a label bijection within this same model for which P(O)=E[tau(A)]=3/16.

These conclusions concern exactly the joint law induced by the independent vertex bits, with no independence assumption on different edges. No classification of all equality cases, minimum number of vertices, or infinite-game conclusion is asserted.

<!-- UB007 END SOURCE 15 -->


## Section 16: CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/HRP_STATEMENT_v2.md

Source bytes: 1812

SHA-256: cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8

<!-- UB007 BEGIN SOURCE 16 -->
# Modular sharp high-rank odd-relation theorem: contract v1

Status: new candidate only; no inherited verification or promotion.

## Exact admitted premises

R4C001: PREMISES/R4C001_STATEMENT_v1.md, copied unchanged from CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTED_STATEMENT_v1.md; SHA-256 6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334.

CDP001: PREMISES/CDP001_STATEMENT_v2.md, copied unchanged from CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/CONTRACT_v1.md; SHA-256 79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58.

These are the only assumed mathematical statements. Their premise authorization is the modular production brief; historical wording in the copied statements is preserved.

## Domain and definitions

For every integer d>=5, let B be a finite vertex set and E exactly 2^d-1 edge objects, each having two distinct endpoints in B. Distinct objects may share an unordered endpoint pair. Disconnected components, isolated vertices, and arbitrary orientations are permitted. Let ell:E -> F_2^d minus {0} be a bijection. Nondistinguished edges, if present, have no role.

Assign independent uniform F_2 bits epsilon_b to all original vertices. An edge xy is active when epsilon_x+epsilon_y=1. Let D(epsilon) be the set of labels of active edges, and O the event that some S subset of D(epsilon) has odd cardinality and sum_{a in S} a=0. The empty active label set does not satisfy O.

## Final outputs

For every graph and bijection specified above, Pr(O)>=1/2 under the original independent fair vertex-bit law.

For each integer d>=5, there exists an actual graph and bijection satisfying these hypotheses with Pr(O)=1/2. Consequently the constant is sharp in every such dimension.

No equality classification or game-value conclusion is part of this contract.

<!-- UB007 END SOURCE 16 -->


## Section 17: AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PROMOTION_v1.md

Source bytes: 4949

SHA-256: 116bed670c55b04e58890a7d73253350b2fdffa6f0e7d933bfc7fb1488cbd849

<!-- UB007 BEGIN SOURCE 17 -->
# UB007 v2 — promotion
2026-10-08 01:23 UTC. Status: promoted. No outside-model-family or human audit has run; not independently audited. Stronger universal upper bound only; exact V2=7/20 remains unresolved.

Exactly CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_v2.md is promoted: every d>=5 explicit finite-minimum positive count-chord coefficients, deterministic chord, original graph-law expected range-defect lower bound, all-partition gamma and max(beta,gamma) recurrence, convergence and full measurable infinite-game bound. The exact rational corollary is
V2<=U_new,infinity<U8new=57/160-259/664640-265/2124864-821/31747968-1381/174101760.
The new infinite-series upper expression strictly improves UB006's infinite series. Its sum loss is<=4/1085<1/160, so the expression remains strictly above7/20. No additional exact coefficient equalities from the reconstruction are silently promoted as contract outputs.

Frozen packet hashes:
- PROOF_v1.md 4b8b330ecd891ddb4d3cd7c9e1511868e11b1049efec5aeb571fb9ad3381aa64
- CONTRACT_v2.md 956f6fb7d84dd7ad11231420039173caaf8e57a623d7b48f0bff4648f46180cd
- BRIEF_v2.md ec4af10b0d475240434b3b3d0107fbaa9637e64a4a5c1975c413b229093c6de8
- AUTHOR_INPUT_MANIFEST_v1.md 7e12e7c1735d0cbb76d8d7aa4e591264510c8e669dbcab92701fe9096b2ef029
- CONTRACT_DOMAIN_ADDENDUM_v2.md 211d8c1528303d4c49b5918aeed14bfc39062a3a78d26646a1a06204f2d9190a
Original v1 bytes remain unchanged; v2 corrects definition domains before first cadence, and its full new exact-version gates are below.

Sole six mathematical premises, unchanged adjacent statements with all original domains and inherited dependency/source limitations:
- ODI001_STATEMENT_v1.md 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
- UB006_STATEMENT_v1.md 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088
- PMT_STATEMENT_v1.md 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
- QJD_STATEMENT_v1.md 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
- R3S_STATEMENT_v1.md 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
- HRP_STATEMENT_v2.md cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8
All are recorded promoted inPROVED. No root/W9guidance used as an unproved premise. E4's inherited admission remains its all-separated upper conclusion, without fresh source replay/reconstruction or outside audit. Shared dependencies are not independent corroboration. Retraction of any mathematical premise requires dependent review/retraction under the campaign rules.

Exact passed gates in this audit directory:
- LEAKAGE_v1.md f5081d709601605232569874c14469e3c72cd5603be5be8bc2a420b23b3c2019 PASS, zero hints, complete embedded manifest.
- HOSTILE_v1.md 1ff663b386462c8f898e9f6d78924a2068c6ffd2a57309cbb28829ca1c5f676e PASS conditional on six exact statements; every r7item assessed.
- HOSTILE_INPUT_MANIFEST_v1.md 127f56425c815166c4a757a9034483e79b88797e502de5c9cc9fc8f82cf2271f
- RECONSTRUCTION_v1.md 4038a98c9c36f4fe3a8a3a7e774f22266f55a97e156a15126d85e05dd1413ebc complete proof-blind argument.
- RECONSTRUCTION_INPUT_MANIFEST_v1.md 8e89318260fb906569c962ad654276ac575c22d4d2637ce448532daddb36ddb5
- COMPARISON_v1.md 22d1a6be6a57cdc2b082574995ac597c9aab48dd3f518591bab54f7b238c6fc8 PASS exact output/quantifier/object/dependency/core-mechanism correspondence.
- COMPARISON_INPUT_MANIFEST_v1.md 00d99e2f8ece3a4ee02286776ef07373456ffdb3c7eb4f111fd0833a609feaa0

Root fully read all packet files, six premise statements, every gate and manifest, and rehashed all operative exactversions immediately before promotion. Current checklist r7 SHA5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4 matches hostile review; no supplement pending. S0001 SHA f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5 and equivalence amendment bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441 unchanged.

Comparison explicitly verifies the identical central count-envelope chord and rebuilt partition bridge. Unused-vertex marginalization, local ceiling-band arrangement and geometric ceiling presentation are equivalent supporting variations. Reconstruction's stronger a6 equality is not a substitute for any required step. Its attribution of null-set invariance to PMT rather than S0001/UB006 is a non-substantive wording issue, with invariant itself immediate from the actual probability domain; record preserved unchanged. No failed mathematical version was resubmitted or erased.

No mathematical program executed. No proof/refutation of exacttarget, equality classification, optimality, or new lower witness follows. Outside-referee risk order: inherited E4/source admission and dependency scope; ODI's hyperplane incidence/closure; original class-bit restriction and full measurable PMT bridge; finite-minimum signs and quantized bands; tail/strict numerical comparisons. No outside reviewer available, so promoted status only.

<!-- UB007 END SOURCE 17 -->


## Section 18: AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/LEAKAGE_v1.md

Source bytes: 9414

SHA-256: f5081d709601605232569874c14469e3c72cd5603be5be8bc2a420b23b3c2019

<!-- UB007 BEGIN SOURCE 18 -->
# DIRECT_COUNT_UNIVERSAL_BOUND_v2: leakage audit v1

Date: 2026-10-08 UTC.
Verdict: **PASS**.

This is a fresh, exact-version leakage check of CONTRACT_v2.md and BRIEF_v2.md against the authorized PROOF_v1.md, frozen baseline S0001, and the six exact adjacent premise statements. The verdict applies only to the bytes identified below. Any altered contract, brief, proof, or premise requires a new check. This report is write-once, frozen on delivery, and must not be edited; corrections belong in a new version.

## Scope and decision rule

The checked reconstruction packet must state its theorem self-containedly, admit only the six named statements with their retained domains and limitations, and supply at most three one-sentence hints. It must not transmit unpromoted intermediate claims as assumed material, an ordered derivation, case splits, calculations, witnesses, or a paraphrase of the proof. Genuine theorem outputs and the definitions needed to state those outputs are permitted. Renaming proof guidance as a requested output would not make it permissible.

Only the ten files in the input manifest below were opened. No author material, addendum, other version, route, audit, registry, team/history/listing content, or recursively referenced source was opened. References to such material inside the permitted files were not followed. The candidate proof was read as the authorized comparison source for leakage, not as input authorized for an independent reconstruction. No mathematical execution, web access, source replay, promotion, hostile mathematical audit, or reconstruction was performed. Tools were used only for administrative reading, line numbering, hashing, report creation, and a read-only filesystem freeze.

## Evidence and findings

### 1. Exact version and premise boundary: PASS

All three supplied candidate hashes match, and all six adjacent premise hashes match the exact hashes in CONTRACT_v2.md lines 9-14. STATEMENT.md identifies itself as frozen S0001 at lines 1-5; its byte hash is included below.

CONTRACT_v2.md lines 7-16 limit admitted mathematics to six exact statements, preserve original domains and inherited limitations, restrict inherited E4 to its all-separated upper conclusion, and exclude any extra proof, internal lemma, root-note claim, or W9 claim as a premise. The historical candidate headers inside admitted statements are not silently rewritten. This audit uses the admission authorization stated in the assignment and packet; it does not independently establish promotion status or replay dependency closures. The referenced descendants in UB006 and HRP are not additional inputs to this check.

### 2. Self-contained theorem statement: PASS

CONTRACT_v2.md lines 20-42 define the dimension parameters, deterministic envelope, finite-minimum coefficients, old coefficient, and combined coefficient. Lines 44-54 define the set statistics, original finite multigraph/vertex-bit model, range defect, and the evaluation domain. Lines 56-62 define complete partitions, their random variables, all-partition suprema, and separation, while distinguishing the two uses of B notation. Lines 64-69 explicitly specify the full deterministic measurable-strategy game, unrestricted coordinate dependence and ranges, no attainment assumption, and null-set convention.

Lines 73-111 then state the complete requested conclusions: well-definedness and signs; the pointwise inequality and envelope inequality; the expectation and dimension-five/six bounds; all-partition recurrences; convergence and the series ceiling; and the finite and infinite universal comparisons. Every new quantity needed for those conclusions is specified within the contract. The definitions of the four U expressions are at lines 101-104. No missing conclusion is delegated to the proof or to an unprovided root note. The retained six-statement premise boundary is explicit rather than an instruction to inspect other sources.

The game conventions agree with the frozen scope at STATEMENT.md lines 28-36. CONTRACT_v2.md line 113 expressly excludes an exact-target proof or refutation, the 7/20 universal bound, and a lower-bound witness. Consequently the packet does not present its weaker universal bound as completion of S0001.

### 3. Brief hint budget and content: PASS

BRIEF_v2.md line 3 states zero hints, and inspection confirms zero mathematical hints. Line 5 asks for independent establishment or refutation of the complete theorem from the six exact statements and the frozen conventions. It supplies no intermediate assertion, suggested operation, ordering of proof steps, case split, calculation, witness, or mathematical shortcut. Line 7 excludes outside mathematical material and records scope and version discipline. The procedural instructions and source exclusions are not mathematical hints. The budget of at most three one-sentence hints is therefore met without using any of the allowance.

### 4. No disguised proof guidance in the contract: PASS

The substantive assertions at CONTRACT_v2.md lines 73-111 are explicitly quantified theorem deliverables, not facts the reconstructor is told to assume. In particular the pointwise statement at lines 77-79 is an independent deterministic conclusion over every eligible set and real R_0; the envelope at line 81, graph expectation at line 83, and all-partition recurrences at lines 90-92 are separately stated conclusions for their specified domains. The numerical bounds at lines 84-86 and 96-111 are exact requested outputs and comparisons. Their formulas do not include worked arithmetic or instructions for obtaining them. The definitions at lines 33-42 specify the objects the theorem concerns; they do not furnish a derivation or an extremizing witness.

Comparison with the authorized proof makes the separation concrete. The contract and brief do not reproduce the index selection and well-definedness calculation in PROOF_v1.md lines 44-70; the case split in lines 76-90; the restricted-graph expectation derivation in lines 106-116; the partition-to-range identities and transfer steps in lines 130-164; the dimension-parity pairing and series calculation in lines 211-224; or the rank-five/six band calculations and rational arithmetic in lines 239-368. They also omit the proof's auxiliary odd-event argument at lines 94-96 and its actual graph/partition construction at lines 130-138. Thus the packet provides no ordered recipe for connecting the stated conclusions. Listing theorem components in a conventional progression is not itself a derivation: there is no instruction to infer one output from another and no explanatory bridge supplied as established mathematics.

The existing theorem interfaces, constants, and conclusions inside the six admitted statements are authorized premise content, not new leakage introduced by this packet. No unpromoted intermediate claim is imported through the brief or treated as a seventh premise. No proof paraphrase, case split, calculation, or witness was found in the reviewed reconstruction-facing contract and brief.

## What the verdict does and does not establish

PASS establishes only that this exact reconstruction-facing contract/brief pair meets the stated leakage and self-containment rules relative to the authorized inputs. It does not certify any mathematical conclusion, correctness of PROOF_v1.md, independent discoverability, premise validity, promotion eligibility, or success on V_2 = 7/20. Reading the proof for this leakage comparison does not make this checker an independent reconstructor.

## Complete input manifest

All paths below are relative to /workspace/scratch/460af07d77b1/levine_campaign. Hash algorithm: SHA-256. All ten hashes were rechecked immediately before this report was created.

- STATEMENT.md
  SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PROOF_v1.md
  SHA-256: 4b8b330ecd891ddb4d3cd7c9e1511868e11b1049efec5aeb571fb9ad3381aa64
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_v2.md
  SHA-256: 956f6fb7d84dd7ad11231420039173caaf8e57a623d7b48f0bff4648f46180cd
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/BRIEF_v2.md
  SHA-256: ec4af10b0d475240434b3b3d0107fbaa9637e64a4a5c1975c413b229093c6de8
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/ODI001_STATEMENT_v1.md
  SHA-256: 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/UB006_STATEMENT_v1.md
  SHA-256: 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/PMT_STATEMENT_v1.md
  SHA-256: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/QJD_STATEMENT_v1.md
  SHA-256: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/R3S_STATEMENT_v1.md
  SHA-256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/HRP_STATEMENT_v2.md
  SHA-256: cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8

## Freeze record

Created exclusively at AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/LEAKAGE_v1.md without overwriting an existing report; filesystem write bits are removed at delivery. The delivery receipt reports this file's final SHA-256.

<!-- UB007 END SOURCE 18 -->


## Section 19: AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/HOSTILE_v1.md

Source bytes: 23117

SHA-256: 1ff663b386462c8f898e9f6d78924a2068c6ffd2a57309cbb28829ca1c5f676e

<!-- UB007 BEGIN SOURCE 19 -->
# Fresh hostile audit: DIRECT_COUNT_UNIVERSAL_BOUND_v2

Date: 2026-10-08 UTC.

## Decision and exact scope

**PASS: every mathematical output of CONTRACT_v2.md is supported by PROOF_v1.md, conditional on precisely the six authorized admitted statements, with their original domains and inherited limitations retained.** No counterexample, invalid bridge, missing quantifier case, incorrect displayed constant, or circular new inference was found.

This decision applies only to:

- PROOF_v1.md, SHA-256 `4b8b330ecd891ddb4d3cd7c9e1511868e11b1049efec5aeb571fb9ad3381aa64`.
- CONTRACT_v2.md, SHA-256 `956f6fb7d84dd7ad11231420039173caaf8e57a623d7b48f0bff4648f46180cd`.
- STATEMENT.md S0001 and AUDIT_CHECKLIST.md through r7, at the exact hashes recorded in the adjacent input manifest.
- The six adjacent premise copies at the exact authorized hashes recorded there.

**S0001 exact-target completion: NOT ESTABLISHED.** This candidate neither proves nor refutes V_2=7/20. Its own upper-bound expression remains strictly above 7/20, and it supplies no lower-bound witness. That is an explicitly declared limit of the candidate, not a defect in its narrower contract. There is no promotion, source replay, independent reconstruction, comparison with another reconstruction, or different-model-family certification in this report.

This was a fresh, isolated hostile reading. Only the ten authorized campaign files were opened. No mathematical code, numerical search, web access, delegation, directory listing, other audit, author report, production brief, addendum, provenance note, route, ledger, or history was inspected. The proof itself mentions unexposed historical guidance; those mentions were not treated as premises or evidence. Full input and exposure accounting is in HOSTILE_INPUT_MANIFEST_v1.md.

## 1. Premise interfaces and dependency discipline

The following are the exact used interfaces, not newly verified source theorems:

1. ODI001: the total number T_d of rank-three subspaces; deterministic N(A)<=B_d(tau(A)), N(A)<=C_d tau(A), and 0<=tau<=k_d. Its lambda bounds and boundary values agree with the new definitions.
2. QJD: for every bit assignment in the stated loopless labelled multigraph model, R>=ceil(sqrt(tau)). Only this pointwise conclusion is needed; the weaker expectation conclusion is not silently substituted for HRP.
3. R3S: the odd-relation probability is at least 3/16 for any seven-edge actual graph with the original independent vertex bits. Only its lower bound is used, not simultaneous sharpness or an equality description.
4. HRP: in each dimension d>=5 the full actual graph has odd-relation probability at least 1/2. Its sharpness claim and underlying proofs are not used.
5. PMT: every complete partition is dominated by a separated partition; and V_2<=P_d for the entire deterministic measurable infinite-strategy class. Its parameterized recurrence is not needed for the new decrement.
6. UB006: P_4<=57/160, the all-partition beta recurrence, and the stated alpha closed form for k>=15. The closed form is used only at k=15,31,63,127.

The P_d here is exactly the all-partition B_d of PMT and UB006, not the count envelope B_d(j). The models, factor 2q_d, original class-bit law, and inclusion of the zero row match literally. The baseline's unverified background numerical bounds are not used as independent facts.

Visible dependency flow is acyclic: ODI001 plus elementary finite arguments produce the count chord; QJD/R3S/HRP produce its expectation; an explicit partition identity plus PMT separation produce gamma; UB006 supplies the independent beta recurrence and base; PMT transfers the resulting bounds to the infinite game. Reusing HRP, QJD, and PMT both directly and through UB006 introduces shared dependence, not circularity or independent corroboration. No new conclusion is assumed to establish a premise. Nothing from the unexposed root note or W9 is necessary for any inference checked below.

This does not recertify unexposed premise proofs or their full internal dependency graphs. In particular UB006's E4 use remains restricted to its admitted all-separated upper conclusion, and all archival, computational, reconstruction, retraction, and dependent-review limitations remain attached. The promoted-treatment authorization for the six statements does not erase their preserved historical headers or create inherited clearance for this new candidate.

## 2. All-dimension coefficient definitions and pointwise outputs

### 2.1 Nonempty minimum and strict signs: PASS

For d>=5, s=2^(d-3)>=4, q=8s-1, k=4s-1, C=s(2s-1), and

T=(8s-1)(4s-1)(2s-1)/21,
T/C=(32s^2-12s+1)/(21s).

Thus T>8C/3 because 32s^2-68s+1=s(32s-68)+1>0. This proves T>2C>0 in every allowed dimension, not just in tested dimensions.

Take A=V_d minus {0}. Every rank-three U contains a binary line, so N(A)=T, while tau(A)=k. ODI001 gives T<=B_d(k)<=T. Hence B_d(k)=T>C and K_d is nonempty. This deterministic A need not be a likely graph outcome; the invoked premise is deterministic for all A.

Lambda(1)=0 gives B_d(1)=C, excluding j=1 from K_d. Every remaining numerator is strictly positive and every included denominator is strictly positive. The minimum is over a nonempty finite set, so a_d exists and is positive.

At j=4, lambda(4)=1 and

B_d(4)=min(T,4C-4s-1)>2C,

since (4C-4s-1)-2C=4s^2-6s-1>0. Therefore j=4 belongs to K_d and a_d<=1/(B_d(4)-C)<1/C. It follows that 0<b_d=1-a_d C<1, D_d>0, and gamma_d>0. All denominators are positive. There is no attainment or uniqueness assumption beyond an ordinary finite minimum.

### 2.2 Universal chord and envelope: PASS

For arbitrary A, choose any minimizing hyperplane and set j=tau(A). ODI001 gives j in {0,...,k} and N<=B_d(j). All three cases are covered:

- j=0: N<=Cj=0, hence N=I=0, while every permitted R_0 is nonnegative.
- j>0 and B_d(j)<=C: a_d B_d(j)+b_d<=1<=ceil(sqrt(j)).
- j>0 and B_d(j)>C: j belongs to K_d, whose defining minimum gives a_d(B_d(j)-C)<=ceil(sqrt(j))-1.

These establish both R_0>=a_d N+b_d I for every real R_0 above the stated threshold and a_d B_d(j)+b_d<=ceil(sqrt(j)) for every integer 1<=j<=k. The latter covers even j that are not realized as a particular tau; no realizability premise is needed. Minimizing-hyperplane ties are harmless because only its minimal cardinality enters.

The auxiliary identity I(A)=1[an odd relation exists] is also correct. Tau=0 supplies a functional equal to one on A, excluding odd zero sums. Conversely absence of odd relations makes the parity of a representation well defined on span(A); it is linear, has value one on A, and for nonempty A extends to a nonzero ambient functional. The empty set is handled separately by any nonzero functional. No choice of stopping time or random independence is embedded in this deterministic argument.

## 3. Original graph-bit law and all-partition bridge

### 3.1 Expected count and expected defect: PASS

For each rank-three U the seven retained labelled edge objects still have distinct endpoints individually, and the same actual original vertices with the same independent fair bits. Parallel edges, isolated vertices, disconnected components, and unused original vertices are explicitly allowed by R3S. A linear label isomorphism preserves distinctness, sums, and odd cardinality. Thus each local odd event has probability at least 3/16 under the original common law. Linearity of a finite sum gives E N>=3T/16; independence among different U events is neither true in general nor needed.

HRP applies to the full graph for every d>=5. Its event is exactly I=1 by the deterministic identity above, giving E I>=1/2. QJD applies pointwise with the identical coefficients, fixed orientations, and full evaluation-row domain. Since both a_d and b_d are positive, taking expectations yields E R>=3a_d T_d/16+b_d/2=D_d.

This reasoning survives the extreme dependence of all edges sharing one endpoint pair; it never replaces vertex-induced activity by independent edge bits. Arbitrary orientations affect coefficients but not the applicability of QJD or the two odd-event probability statements. No common extremizer for these separate inequalities is asserted.

### 3.2 Exact graph-to-partition identity: PASS

For a separated complete partition, its actual classes are the graph vertices and each label joins its two distinct classes. Cross-label identification gives permitted shared vertices or parallel edges, not independent copies. The class bits are precisely the graph's vertex bits.

The identity T_pi(x,E)=M(E)+F_E(x) is exact for b=a dot x equal to either 0 or 1, with E M=q/2. Global complementation of all actual class bits is measure preserving and sends F to -F. Hence E max F=-E min F, giving

A_d(pi)=q/2+(1/2) E range(F).

The factor 1/2 is essential and correct. The proof does not claim that a signed equation-violation minimum is complement invariant. It uses the correct maximum/minimum correspondence, so the r7 complement safeguard is satisfied.

Restricting a partition to a hyperplane removes empty intersections and keeps one bit per distinct remaining original class. Two disjoint nonempty original classes do not become equal merely by restriction. Their inherited bits remain independent and fair; no conditioning, splitting into fresh bits, or merging occurs.

The row correspondence is valid even when the ambient dot product restricted to H is degenerate: the map V_d to H* is surjective with a one-dimensional kernel. All lower-dimensional functional rows occur, each twice, including zero. No orthonormal or dot-product-preserving basis of H is assumed. Therefore

A_(d-1)(pi_H)=k/2+(1/2) E range(F_H).

There are q distinct hyperplanes and each nonzero label belongs to k of them. The constant terms cancel exactly, leaving

sum_H A_(d-1)(pi_H)-k A_d(pi)=(1/2) E R.

Bounding each summand by 2k P_(d-1) and dividing by 2qk produces gamma_d=D_d/(4qk), with no missing multiplicity or normalization factor. The inequality is uniform over separated partitions. PMT's actual separation domination then extends it to P_d over all complete partitions, including within-label identifications. It does not assert that arbitrary loop-containing graphs have the separated graph's law.

### 3.3 Recurrences and finite bounds: PASS

The newly proved P_d<=P_(d-1)-gamma_d and the admitted UB006 beta recurrence have the same left side and the same P_(d-1). Taking the larger decrement gives c_d=max(beta_d,gamma_d). With the admitted all-partition P_4<=57/160, ordinary finite induction proves

P_D<=57/160-sum_(d=5)^D c_d

for every integer D>=5. No maximizing partition is chosen and no supremum is presumed attained. All partition maxima and expectations are finite.

## 4. Uniform summability and the full infinite strategy class

### 4.1 Coefficient upper bound and convergence: PASS

The envelope at k, where B_d(k)=T, gives a_d T+b_d<=ceil(sqrt(k)). Nonnegative coefficients and 3/16,1/2<=1 imply D_d<=ceil(sqrt(k)).

For beta, 0<alpha_k<=1 follows from its finite minimum and j=2, while alpha_k(k-1)<=ceil(sqrt(k))-1 follows from j=k. With mu=3q/112, q=2k+1 gives mu<=k because 3<=106k. Consequently

0<alpha_k mu+(1-alpha_k)/2
<=alpha_k k+(1-alpha_k)
<=ceil(sqrt(k)).

Both gamma and beta, hence c, satisfy the asserted positive upper bound ceil(sqrt(k))/(4qk).

For odd d=2m+1, k=2^(2m)-1 lies strictly between (2^m-1)^2 and (2^m)^2, so its square-root ceiling is 2^m. For even d=2m, the ceiling is at most 2^m. Thus the numerator is at most 2^floor(d/2). The uniform denominator estimates q>=(31/32)2^d and k>=(15/16)2^(d-1) are valid for all d>=5 and give

c_d<=(256/465)2^(floor(d/2)-2d).

The bounds at dimensions five and six are 1/465 and 1/930; their sum is 1/310. Each two-dimension shift multiplies the bound by 1/8. The paired geometric sum is therefore (1/310)(8/7)=4/1085. The strict comparison with 1/160 is exactly 640<1085. This establishes convergence without numerical extrapolation. Beta and gamma are nonnegative and dominated by c, so their series converge as well.

### 4.2 Infinite model, null sets, and nonattainment: PASS

PMT's admitted V_2<=P_D already quantifies over every deterministic measurable pair with arbitrary coordinate dependence and unbounded output range on the full product space. The new proof does not reduce that class or introduce a finite-prefix approximation. For every D the same real number V_2 is bounded by the finite c-sum expression; ordinary convergence of these numerical expressions then bounds V_2 by U_new,infinity. No exchange of a supremum and a limit and no strategy-dependent exceptional-set argument is required.

Changing f or g on a null set changes the winning event only when the corresponding observed input lies in that null set, a product-probability-zero event. No everywhere-defined witness is constructed or required for this upper-bound theorem. The supremum need not be attained.

The tail bound gives U_new,infinity>=57/160-4/1085>57/160-1/160=7/20. This lower bound is for the numerical upper-bound expression only; it is not a lower bound on the actual V_2. The proof makes this distinction correctly.

## 5. Exact constants, bands, and strict comparisons

All arithmetic below was checked symbolically by reading and hand reasoning; no mathematical execution or search was used.

### 5.1 Dimension five: PASS

q=31, k=15, C=28, T=155. The first four envelopes are 28,52,79,95, and every B_5(j)<=155. The proposed chord (B_5(j)+39)/67 is at most 1 at j=1, at most 2 for j=2,3,4, and at most 194/67<3 for every j>=5. This covers the entire declared domain 1<=j<=15, including all later square-root bands.

It gives a_5>=1/67; j=4 in fact gives equality. Since 3T/16-C/2>0, substitution is in the correct direction:

D_5>=(465/16+312/16)/67=777/1072,
gamma_5>=777/(1072*1860)=259/664640.

The normalizer 1860 is exactly 4*31*15.

### 5.2 Dimension six: PASS

q=63, k=31, C=120, T=1395. The first four envelopes are 120,232,351,447. Lambda(j)<=binom(j,2)/3 gives B_6(j)<=120j-3 binom(j,2) on the declared domain. For 5<=j<=8 its largest bound is 876 at j=8 because each increment is 120-3j>0. At j=9, the correct exceptional lambda(9)=11 gives 957. Hence the entire band 5<=j<=9 is bounded by 957, and all remaining B values by 1395.

The chord (B_6(j)+305)/425 is 1 at j=1, at most 752/425<2 for j=2,3,4, at most 1262/425<3 for j=5,...,9, and at most 4 for every j>=10. This includes j=16 and all j with square-root ceiling 5 or 6; no omitted quantization boundary remains. The empty case is separately zero.

Thus a_6>=1/425, and the positive objective slope gives

D_6>=(4185+2440)/(16*425)=6625/6800=265/272,
gamma_6>=265/(272*7812)=265/2124864.

The normalizer 7812 is exactly 4*63*31. Section 9's phrase 'for every integer j' is read on B_6's explicitly declared domain 0<=j<=31; no output extends B_6 to undefined integer arguments.

### 5.3 Old coefficients and strict improvement: PASS

UB006's closed form is applicable at all four k values used. It gives

alpha_15=3/14, alpha_31=1/6, alpha_63=7/62, alpha_127=1/12.

The first two old numerators are 895/1568 and 67/96. The proof's strict cross-products are correct:

777*1568=1218336>959440=895*1072,
265*96=25440>18224=67*272.

After division by the common positive dimensional normalizers these show that the displayed lower bounds for gamma_5 and gamma_6 already strictly exceed beta_5 and beta_6. Thus c_d>=beta_d for all d and strictness holds at both specified dimensions. Convergence makes the strict full-series comparison legitimate; it does not rely on comparing two unevaluated divergent series.

The exact normalized losses checked are

beta_5=179/583296,
beta_6=67/749952,
beta_7=821/31747968,
beta_8=1381/174101760.

For dimension seven the numerator is 5747/6944=821/992 and 4qk=32004. For dimension eight the numerator is 1381/1344 and 4qk=129540. Their products are exactly the denominators displayed above. The new first-two loss reductions are 777/1993920=259/664640 and 265/2124864. No rounding enters any comparison.

### 5.4 Finite rational corollary and all final chains: PASS

The recurrence at D=8 subtracts the actual c_5,...,c_8, which dominate respectively the two new lower losses and beta_7,beta_8. Therefore P_8<=U_8,new; equality between that rational expression and the actual c-series truncation is not assumed.

Every c_d is positive. In particular the convergent tail from d=9 is strictly positive. Consequently

U_new,infinity < 57/160-sum_(d=5)^8 c_d <= U_8,new.

The exact dimension-five and dimension-six strict comparisons, with identical dimension-seven and dimension-eight rational terms, give U_8,new<U_8,UB006. Termwise dominance with strictness at dimension five already gives U_new,infinity<U_UB006,infinity. Combining these facts with PMT and the verified tail bound proves every final chain and inequality in the contract for every permitted f,g.

## 6. Complete r7 checklist disposition

The following are this review's dispositions, not edits to the append-only campaign checklist and not assertions that unperformed campaign gates have passed.

- AC-001: Conventions match S0001 exactly. External authoritative-source verification was not performed; the recorded source blob remains the baseline's supplied provenance.
- AC-002: Exact frozen target V_2=7/20 is preserved. No replacement target was adopted.
- AC-003: Other baseline/protocol freeze history was outside this authorized read set and is not certified here.
- AC-004: Exact-target completeness is not established. Neither the required 7/20 universal upper bound nor a lower-bound witness is supplied.
- AC-005: Satisfied as a scope safeguard. The theorem expressly identifies itself as a stronger upper bound short of completion; no finite result or reduction is substituted for S0001.
- AC-006: No separate campaign leakage gate was performed or inherited. This auditor's own exposures are fully limited and recorded; author-process assertions in the proof are not independently certified.
- AC-007: This exact-version hostile audit is completed with the conditional PASS specified above.
- AC-008: No independent reconstruction was performed or inspected. The proof author's sections titled 'Internal reconstruction' do not count as this separate gate.
- AC-009: The contract was compared with its proof and S0001. Comparison against an independent reconstruction remains unperformed.
- AC-010: No promotion decision is made and no promotion evidence beyond this audit is claimed.
- AC-011: Fresh-context isolation is recorded. No different-model-family audit is claimed; no verified different-family identity was supplied. Same-family review must not be represented as different-family review.
- AC-012: Historical-source scope is preserved. The exact rank-four upper conclusion is inherited only through admitted UB006; no historical ledger is imported as proof of the infinite-game conjecture.
- AC-013: This report records an exact-version audit result only. It neither changes the candidate's promotion status nor erases historical or inherited limitations.
- AC-014: Actual token classes and output rows are preserved. Hyperplane rows are checked through V_d to H* with multiplicity two, rather than assuming that ambient and lower-dimensional coordinates coincide.
- AC-015: No first-level operator objective, entrywise/transpose replacement, or infinite coefficient rearrangement is used. The only infinite operation is a proved convergent nonnegative numerical series.
- AC-016: No selected-index construction, stopping-time argument, or unproved freshness assertion occurs. The full measurable strategy interface is the exact admitted PMT conclusion; null-set invariance is valid.
- AC-017: No antipodal-collision or higher-odd energy stability inequality is invoked. The proof counts actual odd relations and uses QJD's stated pointwise defect interface.
- AC-018: All-dimension claims have symbolic uniform proofs. Finite minima are definitions; no optimizer output, finite test, or witness computation establishes the general result.
- AC-019: The upper-bound expression being greater than 7/20 is not reported as a game-value counterexample. No actual winning-probability witness or conjecture refutation is asserted.
- AC-020: The only new probabilistic symmetry is global complementation of all actual independent class bits; the proof explicitly checks its joint action F to -F. Linear relabelling preserves the exact odd-event constraints.
- AC-021: All partition and polynomial optimizations include the zero functional row. Unrestricted coordinate choices and unused-coordinate issues are covered by the admitted full PMT transfer, not by a newly restricted finite score maximization.
- AC-022: No conditioning of output colors is used. Restrictions keep actual original class bits and their unchanged joint marginal law. Complete-to-separated domination is used as a theorem rather than as an invalid conditioning identity.
- AC-023: No equality-selector or support-changing perturbation is used. Arbitrary complete partitions and unrestricted measurable strategies remain within the declared upper-bound domains.
- AC-024: The proof builds an actual graph from actual partition classes. There is no convexified, signed-field, or incompatible multi-action object claimed to be a realizable policy. Relaxed envelopes are used only in the valid upper-bound direction.
- AC-025: No computational symmetry quotient is performed. Every employed relabelling or complement action preserves the exact quantity needed, with maximum/minimum correspondence stated explicitly.
- AC-026: No centroid-matrix transfer or inference from scalar invariance to matrix regularity occurs. The scalar partition identity is exact, its factor 1/2 and final factor 4qk are checked, and infinite/nonattainment limits are handled separately.
- AC-027: No free-coordinate root sum or false zero-centering premise is invoked. M is retained in T=M+F and removed only using its explicitly calculated expectation q/2. The range identity does not require unproved coarse-root centering.
- AC-028: Complementation flips F and exchanges its maximum with the negative minimum. The proof uses this exact law and the resulting averaging factor, not cut-set invariance to infer an oriented violation minimum. There is no statewise loss table or balanced-cut quotient needing an omitted partner state.

## 7. Final limits of the decision

No repair is required for the mathematical outputs of this exact contract and proof under the authorized premise treatment. This PASS is conditional on those admitted statements, not a fresh certification of their hidden sources, archived computations, or dependency history. Statements in the proof about how its author worked or what unexposed historical notes said were not independently verified and play no part in the mathematical PASS.

The independent reconstruction, separate leakage gate, subsequent comparison, and any promotion remain separate work. The original exact-target gap remains unchanged: V_2<=7/20 and an explicit value-at-least-7/20 witness are not delivered by this candidate.

<!-- UB007 END SOURCE 19 -->


## Section 20: AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/HOSTILE_INPUT_MANIFEST_v1.md

Source bytes: 7216

SHA-256: 127f56425c815166c4a757a9034483e79b88797e502de5c9cc9fc8f82cf2271f

<!-- UB007 BEGIN SOURCE 20 -->
# Fresh hostile audit input and exposure manifest v1

Date: 2026-10-08 UTC.
Audit subject: DIRECT_COUNT_UNIVERSAL_BOUND_v2, PROOF_v1.md with CONTRACT_v2.md.
Campaign root: /workspace/scratch/460af07d77b1/levine_campaign.

## Authorized campaign inputs: exhaustive list

The following ten files are the complete campaign-file input set exposed to this auditor. Paths are relative to the campaign root. SHA-256 values are hashes of the exact file bytes read, not summaries or reconstructed statements.

1. `STATEMENT.md`
   - Revision: S0001.
   - SHA-256: `f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5`.
   - Role: frozen exact target and infinite-model conventions. Background numerical bounds were not treated as premises.
   - The assignment pinned S0001 by revision; this digest records the observed exact bytes.
2. `AUDIT_CHECKLIST.md`
   - Through revision r7.
   - SHA-256: `5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4`.
   - Role: audit criteria AC-001 through AC-028, not mathematical lemmas.
   - Matches the assignment's pinned digest.
3. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PROOF_v1.md`
   - SHA-256: `4b8b330ecd891ddb4d3cd7c9e1511868e11b1049efec5aeb571fb9ad3381aa64`.
   - Role: exact submitted proof under review.
   - Matches the assignment's pinned digest.
4. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_v2.md`
   - SHA-256: `956f6fb7d84dd7ad11231420039173caaf8e57a623d7b48f0bff4648f46180cd`.
   - Role: exact outputs, definitions, domains, and permitted premise list.
   - Matches the assignment's pinned digest.
5. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/ODI001_STATEMENT_v1.md`
   - SHA-256: `4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25`.
   - Role: admitted deterministic odd-subspace count statement, used only within its original domain.
   - Matches the contract's pinned digest.
6. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/UB006_STATEMENT_v1.md`
   - SHA-256: `408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088`.
   - Role: admitted all-partition base, beta recurrence, and alpha closed form.
   - Matches the contract's pinned digest. All inherited limitations, including the E4 upper-only restriction, remain in force.
7. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/PMT_STATEMENT_v1.md`
   - SHA-256: `0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2`.
   - Role: admitted complete-partition separation and full measurable infinite-game transfer.
   - Matches the contract's pinned digest.
8. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/QJD_STATEMENT_v1.md`
   - SHA-256: `7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd`.
   - Role: admitted pointwise quantized range defect in the original oriented graph-bit model.
   - Matches the contract's pinned digest.
9. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/R3S_STATEMENT_v1.md`
   - SHA-256: `5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d`.
   - Role: admitted rank-three original-graph odd-event probability lower bound.
   - Matches the contract's pinned digest.
10. `CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/HRP_STATEMENT_v2.md`
    - SHA-256: `cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8`.
    - Role: admitted d>=5 original-graph odd-event probability lower bound.
    - Matches the contract's pinned digest. The file's preserved internal title and historical status wording were not silently changed.

Thus nine supplied SHA-256 pins match exactly, and the tenth file is identified by the specified S0001 revision plus its observed digest. The initial short progress message's phrase 'all ten ... match the pinned versions' refers to these ten authorized versions; it should not be read as claiming that the handoff supplied a separate SHA-256 pin for STATEMENT.md.

## Actual exposure sequence

1. Read the current campaign path with `pwd`; hashed the four top-level/boundary inputs; read CONTRACT_v2, S0001, the r7 checklist, and PROOF_v1 in one administrative command. The combined returned output was truncated within the proof.
2. Re-read PROOF_v1 alone to obtain its full text without truncation.
3. Hashed all six exact named adjacent premise copies; read ODI001, QJD, R3S, and HRP fully.
4. Read UB006 and PMT fully.
5. Re-read S0001, the r7 checklist, and CONTRACT_v2 fully, eliminating any uncertainty from the first combined return.
6. Created only the two exclusive audit outputs named below, using no-clobber file creation. Hashed the completed audit and performed final byte-hash checks of the authorized input and output paths.

Repeated reads did not add new source versions. The final receipt supplies the manifest's own SHA-256; it is not inserted into this file, avoiding a self-referential digest claim.

## Excluded exposures and methodological limits

- No author report, production brief, addendum, input manifest belonging to the author, leakage report, other hostile audit, reconstruction, team listing, route, ledger, campaign history, unlisted premise proof, or dependency source file was opened.
- No directory listing or recursive search was performed. All source reads named the exact allowed paths.
- No web retrieval, external source verification, browser use, mathematical execution, finite enumeration, optimizer, calculator script, theorem-prover run, or delegation was performed.
- Administrative shell operations were limited to the working-directory query, exact-path reads, directory creation for the requested outputs, no-clobber writes, existence checks for those output names, and SHA-256 hashing.
- Mathematical checking consisted of reading and symbolic reasoning. The audit is not a computational certificate.
- Non-file task context was the fresh hostile-audit assignment and ordinary environment/time metadata. No mathematical findings from a second worker, author, or prior audit were received.
- Mentions of historical guidance, source filenames, old audits, and dependency hashes occurring inside the ten authorized texts were passive textual exposures only. Those referenced items were not followed, opened, or adopted as additional premises.
- The six contracts were treated as admitted statements exactly as authorized, with all inherited restrictions. Their preserved candidate-status headers were not construed as cancelling that task-specific premise authorization, and that authorization was not construed as erasing inherited limitations.
- No different-model-family identity or independent source-verification provenance was established. Fresh-context isolation is the extent of the independence claim.

## Exclusive outputs and receipt

1. `AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/HOSTILE_v1.md`
   - SHA-256: `1ff663b386462c8f898e9f6d78924a2068c6ffd2a57309cbb28829ca1c5f676e`.
   - Result: exact-version mathematical PASS under the six admitted statements; S0001 remains unresolved; no promotion.
2. `AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/HOSTILE_INPUT_MANIFEST_v1.md`
   - This manifest. Its exact final hash is supplied in the delivery receipt outside the file.

No candidate, premise, checklist, baseline, or other audit file was modified.

<!-- UB007 END SOURCE 20 -->


## Section 21: AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/RECONSTRUCTION_v1.md

Source bytes: 15996

SHA-256: 4038a98c9c36f4fe3a8a3a7e774f22266f55a97e156a15126d85e05dd1413ebc

<!-- UB007 BEGIN SOURCE 21 -->
# Independent reconstruction of DIRECT_COUNT_UNIVERSAL_BOUND_v2

Version: RECONSTRUCTION_v1. Date: 2026-10-08 UTC.

## Result and scope

Every mathematical output of CONTRACT_v2.md follows from the six exact admitted statement contracts, with their authorized inherited limitations retained. This is a proof-blind reconstruction of the stated theorem, not a verdict on any unseen candidate proof and not a promotion or an exact-target resolution. No proof, audit, route, registry, author material, or other candidate material was consulted. No mathematical program, enumeration, web source, or additional worker was used.

The argument below treats the six statement contracts as admitted, exactly as authorized. It does not reverify their proofs or their inherited dependencies. In particular, UB006's inherited E4 remains restricted to the all-separated upper conclusion, and all inherited archival, computational, reconstruction, retraction, and dependent-review limitations remain in force. The frozen S0001 measurable-strategy conventions are unchanged.

Notation is that of the target contract. Its all-partition quantity P_d is the B_d of PMT and UB006. Its numerical function B_d(j) is a different object throughout this reconstruction.

## 1. The coefficients and the deterministic bound

Fix d >= 5 and abbreviate

s = 2^(d-3), r = 2s-1, k = 4s-1, q = 8s-1,
C = s(2s-1), T = q k (2s-1)/21.

Thus s >= 4 and T/C = qk/(21s). The formula for T is obtained directly from the contract's formula by writing 2^d-2 = 2k and 2^d-4 = 4r.

Apply ODI001 to A = V_d minus {0}. Every three-dimensional subspace contains a binary line, namely {u,v,u+v} for independent u,v, and therefore has an odd relation. Consequently N(A)=T. Every hyperplane intersects A in exactly k labels. ODI001 gives T <= B_d(k), whereas the definition of B_d gives B_d(k) <= T. Therefore

B_d(k)=T.

Furthermore

qk-42s = 32s^2-54s+1 > 0   (s >= 4),

so T > 2C, in particular T > C. Thus k belongs to K_d and K_d is nonempty.

The boundary values of lambda in ODI001 give B_d(1)=C and

B_d(4)=min{T,4C-4s-1}.

Both terms of this last minimum exceed 2C: this was just proved for T, while

(4C-4s-1)-2C = 4s^2-6s-1 > 0.

Hence 4 belongs to K_d. All elements of K_d are at least 2, so all numerators and denominators in its finite minimum defining a_d are strictly positive. Also the j=4 term gives

0 < a_d <= 1/(B_d(4)-C) < 1/C.

It follows that 0 < b_d=1-a_d C < 1. Since T is positive, both D_d and gamma_d are strictly positive and all the defined coefficients are well defined.

For 1 <= j <= k there are two cases. If B_d(j) <= C, then

a_d B_d(j)+b_d <= a_d C+b_d = 1 <= ceil(sqrt(j)).

If B_d(j)>C, the definition of a_d gives

a_d(B_d(j)-C) <= ceil(sqrt(j))-1,

which yields the same claimed inequality. Thus, for every such j,

a_d B_d(j)+b_d <= ceil(sqrt(j)).                 (1)

Now take any deterministic A subset of V_d minus {0} and write j=tau(A). ODI001 gives 0 <= j <= k and N(A) <= B_d(j). If j=0, it also gives N(A)=0, and I(A)=0 by definition. Hence any R_0 >= ceil(sqrt(j)) is at least a_d N(A)+b_d I(A). If j>=1, then I(A)=1, so by (1) and a_d>0,

a_d N(A)+b_d I(A) <= a_d B_d(j)+b_d <= ceil(sqrt(j)) <= R_0.

This proves the full deterministic claim, including the zero case and every real R_0 in its stated domain.

## 2. Expectation in the original graph-bit model

Fix any graph, edge labelling, and orientation in the target contract, with its original independent fair bits on distinct actual vertices. No independence of edge activations is used.

For each three-dimensional subspace U, keep its seven labelled edge objects and the vertices incident to them. This remains a loopless multigraph with parallel edges allowed. Under any linear identification U with F_2^3, the labels satisfy the exact R3S domain. The marginal law on the retained actual vertices is still the independent fair-bit law. The R3S statement therefore gives

P(A(epsilon) intersect U has an odd relation) >= 3/16.

There are T such subspaces by ODI001. Summing their indicators gives

E N(A(epsilon)) >= 3T/16.                       (2)

ODI001 states that tau(A)=0 exactly when A has no odd relation. Hence I(A(epsilon)) is exactly the full graph's odd-relation event. The HRP statement, applied to the original full graph in dimension d>=5, gives

E I(A(epsilon)) >= 1/2.                         (3)

QJD applies to the same graph, orientation, bit law, and full-row ranges and gives pointwise

R(epsilon) >= ceil(sqrt(tau(A(epsilon)))).

Use this R(epsilon) as R_0 in Section 1. Taking expectations, and then using (2), (3), and positivity of a_d,b_d, proves

E R >= a_d E N+b_d E I >= 3a_d T/16+b_d/2 = D_d. (4)

All restrictions above are marginal restrictions of the same original bit law; no conditioning, resampling, or substitution of a different graph law occurs.

## 3. The explicit dimensions 5 and 6

### Dimension 5

Here s=4, C=28, k=15, q=31, and T=155. From the stated lambda values and its definition,

B_5(1)=28, B_5(2)=52, B_5(3)=79, B_5(4)=95.

For j=2,3,4 the respective ratios defining a_5 are

1/24, 1/51, 1/67.

For every j>=5 that belongs to K_5, the numerator is at least 2 and B_5(j)-C <= 155-28=127. Its ratio is therefore at least 2/127 > 1/67. Thus

a_5=1/67, b_5=39/67,
D_5 = (3*155)/(16*67)+(39/67)/2 = 777/1072.       (5)

### Dimension 6

Here s=8, C=120, k=31, q=63, and T=1395. The elementary upper bound lambda(j) <= j(j-1)/6, already stated in ODI001, gives for all j in range

B_6(j) <= 120j-3 binom(j,2).                    (6)

The right side increases from j=2 through j=8: its successive difference from j to j+1 is 120-3j>0 there.

For 2<=j<=4, (6) gives B_6(j)-120 <= 462-120=342<425, while ceil(sqrt(j))-1=1. For 5<=j<=8, it gives B_6(j)-120 <= 876-120=756<850, while the numerator is 2. At j=9 the admitted value lambda(9)=11 gives

B_6(9)=1080-288+165=957,
B_6(9)-120=837<850,

and again the numerator is 2. These facts show that every ratio for j=2,...,9 that occurs in K_6 exceeds 1/425.

For all j>=10 in K_6 the numerator is at least 3 and its denominator is at most T-C=1275. Hence its ratio is at least 3/1275=1/425. Finally, lambda(16)=39: here 16*15/6=40 and 17 is not a power of two, so the epsilon correction is 1. Therefore

B_6(16)=min{1395,1920-960+15*39}=1395.

The j=16 ratio is exactly 3/1275=1/425. It follows that

a_6=1/425, b_6=61/85,
D_6 = (3*1395)/(16*425)+(61/85)/2 = 265/272.     (7)

Thus both requested lower estimates in fact hold with equality for the defined D_d.

The admitted alpha values, or equivalently UB006's closed form, yield

alpha_15=3/14, alpha_31=1/6.

Writing delta_d=4q_d k_d beta_d gives

delta_5 = 1/2+(3/14)(93/112-1/2)=895/1568,
delta_6 = 1/2+(1/6)(189/112-1/2)=67/96.

We have 777/1072 > 7/10 > 3/5 > 895/1568, and 265/272 > 9/10 > 7/10 > 67/96. Since gamma_d and beta_d have the same positive denominator 4q_d k_d, this proves

gamma_5=777/(1072*1860)>beta_5,
gamma_6=265/(272*7812)>beta_6.                   (8)

Here 4q_5k_5=1860 and 4q_6k_6=7812. For subsequent use, reducing the fractions gives

gamma_5=259/664640, gamma_6=265/2124864,
beta_5=179/583296, beta_6=67/749952.             (9)

## 4. From graph defect to all-partition decrement

This section proves the transfer needed for the new gamma bound directly; no unstated internal lemma of an admitted result is used.

Fix a separated complete partition pi in dimension d>=5. Its distinct actual classes are vertices of a graph. For every nonzero label a, make one oriented edge from [a,0]_pi to [a,1]_pi. Separation makes the graph loopless; identifications across labels simply allow shared vertices and parallel edges. This graph lies in the exact domain of Section 2. Set epsilon_C=E_C and

M(E)=sum_(a!=0) (E_[a,0]+E_[a,1])/2.

Then for every x in the full V_d,

T_pi(x,E)=M(E)+F_epsilon(x),
E M=q_d/2.

Complementing all the vertex bits sends F_epsilon to -F_epsilon and preserves their joint law. Consequently

E max_x F_epsilon(x) = -E min_x F_epsilon(x)
                         = (1/2) E range(F_epsilon),

where every x, including zero, is present. Therefore

A_d(pi)=q_d/2+(1/2) E range(F_epsilon).          (10)

For any hyperplane H, restrict pi to the tokens with label in H minus {0}; intersect the original classes with this token set and discard empty classes. Each remaining distinct class is still one original actual class and receives its original bit. These bits remain independent and fair. A linear identification of H with F_2^(d-1) identifies this restriction with a complete separated partition in dimension d-1. Every linear functional on H extends to V_d, so restricting rows indexed by all x in V_d produces exactly the full set of evaluation rows in dimension d-1, possibly with repetition. Thus the relevant maximum and range are unchanged.

Call the resulting expected maximum A_H. Since H has k_d nonzero labels, the same complement argument gives

A_H=k_d/2+(1/2) E range(F_(epsilon,H)),
A_H <= 2k_d P_(d-1).                           (11)

There are q_d distinct hyperplanes: over F_2 each nonzero linear functional has a different kernel. Each fixed nonzero label lies in k_d hyperplanes, since its annihilator in the dual has dimension d-1. In particular the definition of the defect uses precisely the same k_d as in (10)-(11).

Substituting (10)-(11) into the definition of R and cancelling the constant terms gives the exact identity

E R = 2 sum_H A_H - 2k_d A_d(pi).              (12)

Together with (4) and (11), this implies

2k_d A_d(pi) <= 4q_d k_d P_(d-1)-D_d,
A_d(pi)/(2q_d) <= P_(d-1)-D_d/(4q_d k_d)
                 = P_(d-1)-gamma_d.           (13)

PMT states that every complete partition is dominated in A_d by some separated partition, with unrestricted cross-label identifications retained. Taking the supremum over separated partitions in (13) therefore gives the full all-partition statement

P_d <= P_(d-1)-gamma_d.                         (14)

UB006, with its admitted scope and inherited limitations unchanged, separately supplies

P_4 <= 57/160,
P_d <= P_(d-1)-beta_d   (d>=5).                 (15)

Combining (14) and (15), using c_d=max{beta_d,gamma_d}, yields

P_d <= P_(d-1)-c_d.

Induction starting at P_4 proves for every finite integer D>=5

P_D <= 57/160-sum_(d=5)^D c_d.                 (16)

All maxima and all partition suprema used here are in the original all-row and all-partition domains. No equality case or attainment is assumed.

## 5. Uniform upper bounds and convergence

Let m_d=ceil(sqrt(k_d)) and t_d=m_d/(4q_d k_d). Applying (1) at j=k_d and using B_d(k_d)=T_d gives

a_d T_d+b_d <= m_d.

Because a_d T_d and b_d are positive,

D_d=3a_d T_d/16+b_d/2 <= a_d T_d+b_d <= m_d,

and hence 0<gamma_d<=t_d.

For alpha=alpha_(k_d), the defining finite minimum gives 0<alpha<=1 and

1+alpha(k_d-1) <= m_d.

Since q_d=2k_d+1, we have 3q_d/112<=k_d. Thus

4q_d k_d beta_d
 = alpha(3q_d/112)+(1-alpha)/2
 <= alpha k_d+(1-alpha)
 <= m_d.

Its left side is strictly positive (also an admitted UB006 conclusion). We conclude

0<c_d<=t_d.                                   (17)

For every d>=5, k_d=2^(d-1)-1 is 3 modulo 4, so it is not a square. Since m_d is an integer this implies k_d<=m_d^2-1. Furthermore

k_(d+2)=4k_d+3 <= 4m_d^2-1,
q_(d+2)=4q_d+3.

Therefore m_(d+2)<=2m_d, while

q_(d+2) k_(d+2)>16q_d k_d.

It follows that

t_(d+2)<t_d/8.                                (18)

The first two terms are

t_5=4/1860=1/465,
t_6=6/7812=1/1302 <= 1/930=t_5/2.

Grouping the odd and even dimensions and summing the geometric majorant from (18) now gives

sum_(d>=5) c_d <= sum_(d>=5) t_d
 <= (8/7)(t_5+t_6)
 <= (8/7)(3/2)(1/465)
 = 4/1085 < 1/160.                            (19)

The final strict comparison is simply 640<1085. In particular the c_d series converges. The beta_d series also converges because 0<beta_d<=c_d (as well as by UB006).

## 6. Finite numerical bounds and the full infinite game

For k=63, UB006's closed form has n=7 and gives

alpha_63=min{1/8,7/62}=7/62.

For k=127, it has n=11 and gives

alpha_127=min{1/12,11/126}=1/12.

Substituting in the definition of beta gives

4q_7k_7 beta_7
 = 1/2+(7/62)(381/112-1/2)
 = 821/992,
4q_7k_7=4*127*63=32004,
beta_7=821/31747968;

4q_8k_8 beta_8
 = 1/2+(1/12)(765/112-1/2)
 = 1381/1344,
4q_8k_8=4*255*127=129540,
beta_8=1381/174101760.                         (20)

By (8), c_5=gamma_5 and c_6=gamma_6. Also c_7>=beta_7 and c_8>=beta_8. Combining (9), (16), and (20) yields

P_8 <= 57/160-gamma_5-gamma_6-beta_7-beta_8
     = 57/160-259/664640-265/2124864
                -821/31747968-1381/174101760
     = U_8,new.                               (21)

This deduction does not require c_7=beta_7 or c_8=beta_8, so it makes no assertion that U_8,new is the exact c-series truncation.

For every deterministic measurable strategy pair in the full frozen infinite-game domain, PMT gives

v(f,g)<=V_2<=P_D

for every dimension D. Combining with (16) and taking the limit of its convergent numerical right side proves

v(f,g)<=V_2<=57/160-sum_(d>=5)c_d
           =U_new,infinity.                   (22)

The PMT statement explicitly includes strategies depending on infinitely many coordinates, unbounded index ranges, null-set modifications, and a possibly unattained supremum. We do not introduce a finite-prefix or bounded-range assumption, or need a limit theorem for the sequence P_D itself.

Every c_d is strictly positive. Hence the positive terms from d=9 onward, together with the lower estimates on c_5,...,c_8 in (21), show

U_new,infinity<U_8,new.

Equations (8)-(9) show that both the d=5 and d=6 decrements in U_8,new strictly exceed their counterparts in U_8,UB006; the d=7 and d=8 displayed terms agree. Therefore

U_8,new<U_8,UB006.

Likewise c_d>=beta_d for every d, and c_5>beta_5. Convergence of both nonnegative series therefore gives

U_new,infinity<U_UB006,infinity.

Finally (19) gives

U_new,infinity>=57/160-4/1085>7/20,

because 57/160-7/20=1/160 and 4/1085<1/160. This proves every infinite and finite comparison in the target contract.

## 7. Dependency and limitation accounting

- S0001 supplies the exact infinite-game conventions and target only. Its user-stated numerical background bounds are not used as proof premises.
- ODI001 supplies T, the bounds N(A)<=B_d(tau(A)), lambda's upper bound and boundary values, and the equivalence between tau(A)=0 and absence of an odd relation. Section 1 independently establishes the new coefficients and affine bound.
- R3S supplies only the original-bit-law local odd-relation probability >=3/16, applied to each three-dimensional restriction. Its sharpness conclusion is unnecessary.
- HRP supplies only the original full-graph odd-relation probability >=1/2 in dimensions d>=5. Its sharpness conclusion is unnecessary.
- QJD supplies only its pointwise bound R>=ceil(sqrt(tau)). No stronger expectation claim is silently substituted.
- PMT supplies all-partition domination by separated partitions and V_2<=P_d for the full measurable infinite game. Section 4 proves the specific gamma-decrement transfer directly.
- UB006 supplies the admitted base P_4<=57/160, the beta-decrement, and its stated alpha closed form in its permitted k>=15 domain. Its inherited E4, SDA, and other dependencies were not opened or expanded, and their authorized limitations are retained.

There is no missing step in the reconstruction of the requested outputs from these admitted premises. This conclusion concerns this independently written argument only. It does not evaluate an unseen candidate proof, establish fresh verification of admitted premises, supply a lower-bound witness, prove optimality, or prove or refute V_2=7/20. No promotion is requested or asserted.

## Administrative record

The complete exact input hashes and exposure inventory are in the adjacent RECONSTRUCTION_INPUT_MANIFEST_v1.md. These two version-1 outputs were created exclusively with no-overwrite file creation and are frozen on delivery; any correction must be a new version.

<!-- UB007 END SOURCE 21 -->


## Section 22: AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/RECONSTRUCTION_INPUT_MANIFEST_v1.md

Source bytes: 6136

SHA-256: 8e89318260fb906569c962ad654276ac575c22d4d2637ce448532daddb36ddb5

<!-- UB007 BEGIN SOURCE 22 -->
# Exact-input and exposure manifest

Version: RECONSTRUCTION_INPUT_MANIFEST_v1. Date: 2026-10-08 UTC.

## Assignment and scope

Fresh proof-blind reconstruction of all mathematical outputs in CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_v2.md. The assignment authorized only the frozen S0001 statement, that exact target contract and its brief, and the six exact adjacent admitted statement files named below. It authorized administrative file I/O and hashing, prohibited mathematical execution, web access, delegation, and all excluded campaign sources, and required an independent argument or an exact gap. The six premise contracts were treated as promoted statements only under that assignment, with all original domains, authorized inherited limitations, and dependency closure retained.

The result does not classify or pass judgment on an unseen candidate proof and does not promote a result.

All paths in this manifest are relative to /workspace/scratch/460af07d77b1/levine_campaign.

## Exact mathematical input files

All nine files below were read in full. SHA-256 was computed with the administrative sha256sum utility. The target contract and brief matched the hashes supplied in the assignment. Each of the six premise files matched the hash printed in the target contract.

1. STATEMENT.md
   Revision: frozen S0001.
   SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5

2. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_v2.md
   SHA-256: 956f6fb7d84dd7ad11231420039173caaf8e57a623d7b48f0bff4648f46180cd

3. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/BRIEF_v2.md
   SHA-256: ec4af10b0d475240434b3b3d0107fbaa9637e64a4a5c1975c413b229093c6de8

4. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/ODI001_STATEMENT_v1.md
   SHA-256: 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25

5. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/UB006_STATEMENT_v1.md
   SHA-256: 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088

6. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/PMT_STATEMENT_v1.md
   SHA-256: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2

7. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/QJD_STATEMENT_v1.md
   SHA-256: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd

8. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/R3S_STATEMENT_v1.md
   SHA-256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d

9. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/HRP_STATEMENT_v2.md
   SHA-256: cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8

## Complete exposure inventory

- The assignment text, its administrative restrictions, the environment context, and general tool/assistant instructions were visible.
- The exact nine mathematical input files above were the only campaign-source contents opened or read.
- The first administrative read displayed S0001, the target contract, and its brief. It also hashed the target contract and brief.
- The second administrative read hashed S0001 and the six exact admitted statements and displayed all six statements.
- References, dependency names, historical labels, source URLs, and hash strings appearing inside those authorized files were visible solely as part of those files. No linked, referenced, historical, or inherited source was opened. No URL was retrieved.
- No source proof, author material, addendum, checklist, audit, leakage report, route, registry, failed packet, other candidate, team-history content, campaign directory listing, or similar excluded material was read.
- No search, mathematical code, numerical script, symbolic program, exhaustive enumeration, web lookup, browser operation, or delegation was performed.
- Mathematical reasoning and the displayed arithmetic were developed in this reconstruction from the admitted statements; they were not generated or checked by mathematical execution.
- Two short progress reports were sent to the assigning parent. They reported only findings from this reconstruction; no further source or mathematical hint was received from the parent.
- The only newly created campaign files are the two reconstruction outputs at the exact assigned audit paths. Directory creation, exclusive no-overwrite output writes, read-only file modes, and output hashes are administrative operations.

## Dependency restrictions

The six admitted statements were used with their original domains and inherited limitations. Their proofs and dependency files were not consulted or independently reverified. In particular, the restriction of UB006's inherited E4 to its all-separated upper conclusion, and all admitted archival, computational, reconstruction, retraction, and dependent-review consequences, remain unchanged. Neither the target's historical status wording nor historical wording inside an admitted statement is independently reclassified by this reconstruction.

S0001's user-stated background lower and upper bounds were not used as proof premises. Its frozen measurable-strategy domain was retained in full. The theorem proved remains strictly weaker than the exact-target conjecture and does not provide a new lower-bound witness.

## Frozen deliverables

1. AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/RECONSTRUCTION_v1.md
   SHA-256: 4038a98c9c36f4fe3a8a3a7e774f22266f55a97e156a15126d85e05dd1413ebc
   Result: complete independent derivation of all target-contract outputs from the admitted statements, including exact a_5=1/67 and a_6=1/425, the graph expectation, all-partition decrement, summability bound, and infinite-game comparisons.

2. AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/RECONSTRUCTION_INPUT_MANIFEST_v1.md
   This exact manifest. Its SHA-256 is computed after the exclusive write and reported in the delivery message; a file does not embed its own hash.

Both outputs were created with shell no-clobber semantics and made read-only. They are frozen on delivery. Any correction must be recorded as a new version, not an overwrite. No promotion, gate clearance, exact-target completion, or evaluation of an unseen candidate proof is asserted.

<!-- UB007 END SOURCE 22 -->


## Section 23: AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/COMPARISON_v1.md

Source bytes: 18682

SHA-256: 22d1a6be6a57cdc2b082574995ac597c9aab48dd3f518591bab54f7b238c6fc8

<!-- UB007 BEGIN SOURCE 23 -->
# Exact-version comparison: DIRECT_COUNT_UNIVERSAL_BOUND_v2

Date: 2026-10-08 UTC. Version: COMPARISON_v1.

## Verdict

**PASS** for mathematical correctness of the supplied reconstruction and its comparison with the exact candidate proof, theorem-only contract v2, and accepted reconstruction brief v2, under PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md.

Every required theorem output is established by both arguments from the six authorized admitted statements with their original domains and inherited limitations. The central novel mechanism is the same: the deterministic odd-subspace count envelope yields the finite-minimum count chord; original-law local and global odd-event probabilities give its expected range defect; an internally proved partition/range identity transfers that defect to all partitions and then the full measurable game. No missing bridge, changed mathematical assumption, or different central argument was found.

This verdict is exact-version comparison only. It grants no promotion, other gate clearance, fresh premise verification, outside-family audit status, search credit, or resolution of V_2=7/20. Additional reconstructed equalities are not automatically added to the candidate's contracted outputs.

## 1. Exact versions and accepted scope

The four supplied assignment hashes were independently checked and match:

- Candidate PROOF_v1.md: 4b8b330ecd891ddb4d3cd7c9e1511868e11b1049efec5aeb571fb9ad3381aa64.
- Candidate CONTRACT_v2.md: 956f6fb7d84dd7ad11231420039173caaf8e57a623d7b48f0bff4648f46180cd.
- RECONSTRUCTION_v1.md: 4038a98c9c36f4fe3a8a3a7e774f22266f55a97e156a15126d85e05dd1413ebc.
- RECONSTRUCTION_INPUT_MANIFEST_v1.md: 8e89318260fb906569c962ad654276ac575c22d4d2637ce448532daddb36ddb5.

The exact BRIEF_v2.md hash is ec4af10b0d475240434b3b3d0107fbaa9637e64a4a5c1975c413b229093c6de8. It requests the complete contract theorem from only the six adjacent admitted statements, preserving every original domain and inherited limitation and the frozen measurable-game conventions. It supplies no proof-order hints. The reconstruction's declared nine-file mathematical input inventory is exactly S0001, contract v2, brief v2, and those six statements. The exposure manifest reports no candidate proof or author material exposure. This comparison checks that inventory against the authorized documents; it is not a substitute for an independent leakage investigation.

CONTRACT_DOMAIN_ADDENDUM_v2.md explains why the unchanged proof and historical author manifest occur in the v2 packet: V_d and q_d are defined for every d>=1, while direct-count coefficient definitions stay at d>=5. Candidate proof Section 5 already uses the correct all-dimension partition domain. The reconstruction explicitly adopts the v2 contract notation. No low-dimensional object needed by P_4 or P_(d-1) is left undefined. Historical v1 destination references in the author manifest do not identify the current comparison target as v1.

All fifteen actual input hashes and the complete exposure record are in COMPARISON_INPUT_MANIFEST_v1.md. References to other campaign sources inside these permitted documents were not followed.

## 2. Objects, hypotheses, quantifiers, and premise map

Section references below use P for candidate PROOF_v1 and R for RECONSTRUCTION_v1.

### 2.1 Deterministic objects

- V_d=F_2^d and q_d=2^d-1 have domain d>=1; s_d, r_d, k_d, C_d, T_d, B_d(j), K_d, a_d, b_d, D_d, gamma_d, beta_d and c_d have the contracted direct-count domain d>=5. P Sections 1 and 5 and R's notation statement and Section 1 preserve these domains.
- The exact floor/epsilon definition of lambda is unchanged. Its nonnegative integer argument, the power-of-two exception, and the range 0<=j<=k_d for B_d(j) are preserved. P Sections 1-3 and R Section 1 use precisely ODI001's envelope, including its outer minimum with T_d.
- K_d uses all integers 1<=j<=k_d with B_d(j)>C_d. Both proofs exclude j=1 correctly rather than dividing by B_d(1)-C_d. The finite minimum, square-root ceiling, and b_d=1-a_d C_d are identical.
- A is any deterministic subset of V_d minus zero, not only a graph-realizable one. Odd relations are odd-cardinality subsets of distinct vectors with zero sum. N counts three-dimensional subspaces with that event; tau minimizes over all nonzero linear functionals; I is the indicator tau>0. Coordinate-vector and functional formulations of tau coincide by the nondegenerate dot product.
- Every real R_0>=ceil(sqrt(tau(A))) is covered. The chord is not restricted to integer R_0, a special minimizer, or a probability law. Empty A, tau=0, and nonunique minimizing hyperplanes are included in P Section 3 and R Section 1.
- alpha_k retains its definition for all k>=2. UB006's closed form is used only for k>=15, namely k_d in dimensions d>=5. The all-partition P_d is never confused with the count envelope B_d(j).

### 2.2 Graph objects and probability law

Both P Section 4 and R Section 2 quantify over every finite loopless multigraph with exactly q_d distinguishable edge objects, a bijection to the nonzero labels, and any fixed orientation. Parallel edges, isolated vertices, and disconnected components are permitted. Bits belong to distinct actual vertices and are independent fair {0,1} bits, interpreted as ordinary integers for c_a=(epsilon_u-epsilon_v)/2. The active set is defined by unequal endpoints. All ranges, including restricted ranges, use every ambient row x, including zero.

QJD's coordinate tau equals the contract's functional tau. Neither proof imposes independent edge activations. Every three-dimensional restriction retains the original seven labelled edge objects and original marginal vertex bits, transports labels linearly, and preserves odd zero-sum subsets. P keeps unused vertices; R removes vertices unused by the restriction. Marginalizing unused independent bits does not change any restriction event or its probability, and both graphs satisfy R3S. The full graph, not a restricted or conditioned graph, is the input to HRP. No resampling, contraction, conditioning, or simultaneous-extremizer assumption appears.

### 2.3 Partition and strategy objects

P Sections 5-6 and R Sections 4 and 6 use complete partitions of all 2q_d tokens into nonempty actual classes. The same class bit is used at every occurrence. Arbitrary within-label and cross-label identifications are allowed in the original domain. Separation means only the two tokens of each label differ in class; it adds no cross-label restriction. PMT's domination conclusion justifies taking the supremum over separated partitions without assuming that nonseparated graphs are loopless or have the same law after modification.

Every maximum includes zero. Hyperplane restrictions intersect original classes with the restricted token set and discard empty intersections, with no merger of distinct nonempty classes. All lower-dimensional dual rows are realized by ambient rows. No optimum partition or attained supremum is used.

The game remains exactly S0001: independent fair product sign sequences X,Y; all deterministic measurable maps f,g from {-1,1}^N to discrete N; success X_(f(Y))=Y_(g(X))=1; V_2 the supremum of all such probabilities. Infinite coordinate dependence, unbounded output indices, null-set modifications, and a possibly unattained supremum are retained. The limit is taken only in a numerical upper bound, not through a supremum or an unproved limit of P_d.

### 2.4 Admitted statements and actual uses

1. ODI001, d>=3: its total subspace count T, deterministic N<=B_d(tau) and N<=C_d tau, lambda bounds/boundary values, and tau=0 iff no odd relation. P Sections 2-4, 8-9 and R Sections 1-3 use these in d>=5. P additionally proves the parity-functional equivalence internally; R legitimately uses ODI001's stated equivalence. No hidden lemma is required by either.
2. QJD, graph domain d>=4: only the pointwise R>=ceil(sqrt(tau)) is needed for the new defect. Both use it in d>=5 with identical coefficients and all-row ranges. Its expectation conclusion is not substituted for the new argument.
3. R3S, exactly seven labelled edges in rank three: only the original-bit-law odd-event probability >=3/16 is used on each restriction. Its sharpness and expected-tau claims are unnecessary.
4. HRP, d>=5: only the original full-graph odd-event probability >=1/2 is used. Its sharpness and inherited source proofs are not imported as new facts.
5. PMT: the stated separation domination and full measurable-game V_2<=P_d are admitted. The new gamma-decrement bridge is proved internally. PMT's parameterized recurrence and its internal proof are not silently used for gamma.
6. UB006: the stated all-partition base P_4<=57/160, beta-decrement, and alpha closed form on k>=15 are admitted. Its inherited E4 remains restricted to the all-separated upper conclusion; all authorized archival, computational, reconstruction, retraction, and dependent-review consequences and dependency closure remain attached. No inherited source was opened or newly verified.

S0001 supplies conventions, not its user-stated numerical background bounds as premises. The author manifest discloses shared root/W9 provenance; those references confer no mathematical premise status. Historical candidate/status wording inside admitted contracts is not independently reclassified by this comparison.

## 3. Correctness and required-output mapping

### 3.1 Well-definedness and the chord: PASS

Required outputs: K_d nonempty; B_d(k_d)=T_d>C_d; 0<a_d<1/C_d; 0<b_d<1; D_d,gamma_d>0; the envelope inequality for every 1<=j<=k_d; and R_0>=a_d N(A)+b_d I(A) for every contracted A,R_0.

P Sections 2-3 and R Section 1 establish all of these. With s>=4, q=8s-1, k=4s-1, C=s(2s-1), T=qk(2s-1)/21. Applying ODI001 to all nonzero labels gives B_d(k)=T. R proves T>2C from qk-42s=32s^2-54s+1>0. P proves the stronger T>8C/3 from qk-56s=s(32s-68)+1>0. Both are valid.

B_d(1)=C and B_d(4)=min(T,4C-4s-1)>2C, since the second entry minus 2C is 4s^2-6s-1>0. The j=4 ratio is 1/(B_d(4)-C), so 0<a_d<1/C. All finite-minimum denominators and numerators are positive. These facts give the stated remaining signs.

For B_d(j)<=C, a_d B_d(j)+b_d<=1. For B_d(j)>C, the defining minimum gives the required square-root-ceiling bound. At tau=0, ODI001 forces N=0 and I=0. For positive tau, monotonicity in N and the envelope inequality give the universal deterministic chord. No realizability or unproved compatibility assumption enters.

### 3.2 Original-law expectation: PASS

Required output E R>=D_d is proved by P Section 4 and R Section 2. The count N is the sum of T restriction-event indicators. R3S and linearity of expectation give E N>=3T/16 even with dependent indicators. ODI001's odd-event equivalence and HRP give E I>=1/2. QJD and the deterministic chord apply pointwise. Nonnegative a_d,b_d then give E R>=3a_d T/16+b_d/2 exactly. All normalizations are preserved.

### 3.3 Dimension-five and dimension-six improvements: PASS

P Sections 8-10 and R Section 3 prove every required lower estimate and strict comparison.

For d=5, C=28, T=155, and B_5(1),...,B_5(4) are 28,52,79,95. The j=4 ratio is 1/67. For j>=5, any ratio is at least 2/127>1/67. The candidate's equivalent three ceiling bands establish a_5>=1/67 and note the saturating j=4. Thus D_5>=777/1072 and gamma_5>=777/(1072*1860)=259/664640.

For d=6, C=120 and T=1395. The bound B_6(j)<=120j-3 binom(j,2) gives at j=4 the upper bound 462 and at j=8 the upper bound 876. The special lambda(9)=11 gives B_6(9)=957. These provide the required ratios at least 1/425 for j<=9; for j>=10 the numerator is at least 3 and the denominator at most 1275. P uses sharper small-j bounds but the same ceiling-band chord. Its D=1/2+a(3T/16-C/2) is increasing in a because its earlier T>8C/3 was proved. Thus its lower estimate is justified, not inferred by substituting a lower bound into an unchecked objective. Both arguments give D_6>=265/272 and gamma_6>=265/(272*7812)=265/2124864.

UB006's alpha values give old unnormalized decrements 895/1568 and 67/96. The exact comparisons 777/1072>895/1568 and 265/272>67/96 are correct; R's intervening rational comparisons are also correct. Dividing by the same positive normalizers 1860 and 7812 proves both strict gamma>beta assertions. The reduced old coefficients are 179/583296 and 67/749952.

Additional reconstructed output: R shows lambda(16)=39 and B_6(16)=min(1395,1545)=1395, so j=16 attains the ratio 1/425. Therefore its a_6=1/425 and corresponding D_6 and gamma_6 equalities are mathematically valid. The candidate contract requires only the displayed lower estimates. This comparison does not silently upgrade its theorem outputs to those extra equalities or promote them.

### 3.4 All-partition recurrence: PASS

Required outputs P_4<=57/160, P_d<=P_(d-1)-gamma_d, P_d<=P_(d-1)-c_d, and every finite-D partial-sum bound are proved by P Sections 5-6 and R Section 4.

The common internally established identity is

sum_H A_(d-1)(pi_H)-k_d A_d(pi)=(1/2) E R.

For a separated partition, T_pi=M+F with E M=q_d/2. Complementing every actual class bit preserves the joint law and sends F to -F, yielding A_d=q_d/2+(1/2)E range(F). The same argument on each hyperplane gives A_(d-1)(pi_H)=k_d/2+(1/2)E range(F_H). Ambient evaluation rows restrict onto all functionals on H, including zero; multiplicity does not affect extrema. There are q_d hyperplanes, so the constants cancel in the displayed identity. All restricted class laws are legitimate original marginals.

Using A_(d-1)(pi_H)<=2k_d P_(d-1), then dividing by 2q_d k_d, produces precisely gamma_d=D_d/(4q_d k_d). PMT's separation domination extends the resulting supremum bound to all complete partitions. UB006 supplies the base and beta bound. Taking the stronger decrement max(beta_d,gamma_d) and inducting proves the required finite-D statement.

### 3.5 Ceiling, convergence, and noncompletion: PASS

P Section 7 and R Section 5 first establish the identical ceiling t_d=ceil(sqrt(k_d))/(4q_d k_d). The j=k_d envelope gives a_d T_d+b_d<=ceil(sqrt(k_d)), hence D_d is bounded by that ceiling's numerator. For beta, 0<alpha<=1, alpha(k_d-1)<=ceil(sqrt(k_d))-1, and 3q_d/112<=k_d give the same bound. Thus 0<c_d<=t_d.

P bounds t_d by (256/465)2^(floor(d/2)-2d), whose first paired values are 1/465 and 1/930 and whose two-step ratio is 1/8. R instead notes that k_d is 3 modulo 4 and nonsquare, so m_d=ceil(sqrt(k_d)) satisfies k_d<=m_d^2-1. Consequently m_(d+2)<=2m_d while q_(d+2)k_(d+2)>16q_d k_d, and hence t_(d+2)<t_d/8. Its initial values are t_5=1/465 and t_6=1/1302<=1/930. Both valid geometric majorants give

sum_(d>=5)c_d<=4/1085<1/160.

This is a different elementary presentation of the same supporting ceiling/paired-geometric argument, not a different central novel mechanism. Both prove convergence of the c-series and the needed dominated beta-series. Both then derive U_new,infinity>=57/160-4/1085>7/20. This comparison concerns the upper-bound expression; it does not imply V_2>7/20.

### 3.6 Finite rational and full-game comparisons: PASS

P Sections 6-7 and 10 and R Section 6 establish all remaining outputs. UB006's permitted closed form gives alpha_63=7/62 and alpha_127=1/12. Substitution yields beta_7=821/31747968 and beta_8=1381/174101760. Together with the two new lower losses, the partial-sum recurrence gives the exact contracted rational U_8,new and P_8<=U_8,new. No equality c_7=beta_7 or c_8=beta_8 is presumed.

PMT gives v(f,g)<=V_2<=P_D for every measurable pair and every D. Passing to the limit of the convergent numerical partial-sum upper bounds gives V_2<=U_new,infinity. Positivity of the tail from d=9 implies U_new,infinity<U_8,new. The two strict coefficient improvements give U_8,new<U_8,UB006. Domination c_d>=beta_d in all dimensions, strict already at d=5, and convergence give U_new,infinity<U_UB006,infinity. All four U expressions have exactly the contract definitions.

Minor attribution precision: R Section 6 says PMT explicitly includes null-set modifications. PMT's displayed text does not separately state that phrase; S0001 and UB006 do, and invariance also follows directly from the measurable-strategy probability definition. Thus the scope retained by R is correct and no additional premise or missing proof is involved. This wording does not change the verdict or require repair of a mathematical step.

## 4. Central-mechanism comparison under the amendment

The central sequence is identical in P Sections 2-6 and R Sections 1-4:

1. ODI001 bounds the odd-subspace count by B_d(tau).
2. The same finite minimum chooses the positive slope of a chord anchored by b_d=1-a_d C_d.
3. The chord lower-bounds quantized defect through a_d N+b_d I.
4. Original-law R3S and HRP provide the same two moment lower bounds, without any independence or joint-sharpness claim.
5. The same exact range/partition identity yields the normalized gamma decrement.
6. UB006's existing decrement is combined by a maximum, and PMT transfers the resulting numerical bounds to the full infinite game.

The candidate's parity-functional proof versus R's admitted ODI001 equivalence, retention versus marginal removal of unused restriction vertices, ceiling-band organization, the additional saturating j=16, and the two equivalent summability presentations do not change this central sequence or any hypothesis. All needed compatibility and bridge steps are present. The equivalence amendment permits these reorganizations; it does not need to excuse a different central argument or an unproved shared lemma here. No additional candidate grouping, registry change, or provenance update is performed by this comparison.

## 5. Final disposition and freeze

Mathematical reconstruction correctness: PASS.
Candidate-to-contract output coverage: PASS.
Reconstruction-to-accepted-brief scope: PASS.
Hypotheses, objects, quantifiers, dependencies, and central mechanism: PASS.

No required output is missing, and no additional reconstructed result is treated as an automatic candidate promotion. The exact-target gap remains: no universal upper bound V_2<=7/20 and no explicit lower-bound witness at least 7/20 is supplied by this packet. Its own new upper expression is strictly greater than 7/20.

Only targeted permitted-file reads, text display, complete-byte hashing, exclusive creation of the two assigned comparison files, and read-only permission setting were performed. No mathematical execution, web access, delegation, source replay, excluded audit, leakage report, route, registry, history, team inspection, broad listing, or other source read occurred. This version is frozen on delivery; any later correction requires a new version.

<!-- UB007 END SOURCE 23 -->


## Section 24: AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/COMPARISON_INPUT_MANIFEST_v1.md

Source bytes: 8257

SHA-256: 00d99e2f8ece3a4ee02286776ef07373456ffdb3c7eb4f111fd0833a609feaa0

<!-- UB007 BEGIN SOURCE 24 -->
# Exact input and exposure manifest: comparison v1

Date: 2026-10-08 UTC. Version: COMPARISON_INPUT_MANIFEST_v1.

## Assignment and verdict scope

Fresh exact-version comparison of DIRECT_COUNT_UNIVERSAL_BOUND_v2, including an independent correctness check of the supplied reconstruction, a complete mapping of hypotheses, objects, quantifiers, admitted statements and required outputs, and central-mechanism comparison under the authorized equivalence amendment. The assignment permits mathematical reasoning and administrative I/O/hashing only. It prohibits mathematical execution, web access, delegation, excluded campaign sources, broad listings, and promotion.

The resulting verdict is PASS for the exact versions identified below. This does not grant promotion, inherited or separate gate clearance, independent premise verification, outside-family status, search credit, or exact-target completion. The reconstruction's additional exact dimension-six equalities are assessed as correct but do not automatically expand or promote the candidate theorem.

All paths below are relative to /workspace/scratch/460af07d77b1/levine_campaign.

## Complete actual input inventory

Exactly these fifteen campaign-source files were opened and read. All hashes are complete raw-byte SHA-256 values obtained administratively with sha256sum.

1. STATEMENT.md
   SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
   Role: frozen S0001 target and measurable-strategy conventions. Its background numerical bounds are not proof premises.

2. PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md
   SHA-256: bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441
   Role: controlling equivalence/shared-lemma comparison policy. No additional group or registry source was consulted or changed.

3. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PROOF_v1.md
   SHA-256: 4b8b330ecd891ddb4d3cd7c9e1511868e11b1049efec5aeb571fb9ad3381aa64
   Role: exact candidate proof. Matches the assignment hash.

4. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_v2.md
   SHA-256: 956f6fb7d84dd7ad11231420039173caaf8e57a623d7b48f0bff4648f46180cd
   Role: exact target theorem and sole specification of required outputs. Matches the assignment hash.

5. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/BRIEF_v2.md
   SHA-256: ec4af10b0d475240434b3b3d0107fbaa9637e64a4a5c1975c413b229093c6de8
   Role: accepted zero-hint reconstruction brief.

6. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/AUTHOR_INPUT_MANIFEST_v1.md
   SHA-256: 7e12e7c1735d0cbb76d8d7aa4e591264510c8e669dbcab92701fe9096b2ef029
   Role: disclosed historical author exposure and shared provenance. No referenced root, W9, production-brief, historical candidate, or source file was opened.

7. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_DOMAIN_ADDENDUM_v2.md
   SHA-256: 211d8c1528303d4c49b5918aeed14bfc39062a3a78d26646a1a06204f2d9190a
   Role: administrative v2 domain clarification and unchanged-proof provenance. Historical v1 files named within it were not opened.

8. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/ODI001_STATEMENT_v1.md
   SHA-256: 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
   Role: exact authorized admitted odd-subspace incidence statement.

9. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/UB006_STATEMENT_v1.md
   SHA-256: 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088
   Role: exact authorized admitted base, beta-decrement, and alpha closed-form statement, retaining every inherited limitation.

10. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/PMT_STATEMENT_v1.md
    SHA-256: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
    Role: exact authorized admitted all-partition separation and full measurable-game transfer statement.

11. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/QJD_STATEMENT_v1.md
    SHA-256: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
    Role: exact authorized admitted pointwise quantized graph-defect statement.

12. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/R3S_STATEMENT_v1.md
    SHA-256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
    Role: exact authorized admitted rank-three original-law local odd-event probability statement.

13. CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/HRP_STATEMENT_v2.md
    SHA-256: cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8
    Role: exact authorized admitted high-rank original-law global odd-event probability statement.

14. AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/RECONSTRUCTION_v1.md
    SHA-256: 4038a98c9c36f4fe3a8a3a7e774f22266f55a97e156a15126d85e05dd1413ebc
    Role: exact independent reconstruction being checked. Matches the assignment hash.

15. AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/RECONSTRUCTION_INPUT_MANIFEST_v1.md
    SHA-256: 8e89318260fb906569c962ad654276ac575c22d4d2637ce448532daddb36ddb5
    Role: exact reconstruction exposure and output inventory. Matches the assignment hash.

All six adjacent premise hashes match their names and hashes in CONTRACT_v2.md. Their original statement domains, historical wording, authorized inherited dependency closure, and limitations remain in force. In particular UB006's E4 use remains restricted to the all-separated upper conclusion, with all inherited archival, computational, reconstruction, retraction, and dependent-review consequences. No source replay or fresh premise-proof verification is claimed.

## Complete exposure and operation record

- The assignment, environment context, and general assistant/tool instructions were visible.
- Only the fifteen source files listed above were opened. They were displayed using targeted cat and sed operations; the candidate proof's sections were also reread in targeted chunks to ensure the initially truncated combined display did not omit material.
- Paths, historical labels, source links, hash strings, and dependency names embedded in these permitted sources were visible only as part of those sources. No embedded reference was followed, no URL was retrieved, and no additional file content was read.
- The reconstruction manifest was checked as a declared exposure record. The comparator did not inspect process history or other sources to make a separate leakage judgment.
- Two short progress messages were sent to the assigning parent: one reported matching version hashes and the observed shared central mechanism; the other reported the completed mathematical PASS before output preparation. No mathematical guidance or further source material was received from the parent during the comparison.
- All proof checks and arithmetic assessments were performed by mathematical reasoning from the displayed documents. No numerical script, computer algebra, enumeration, optimization, mathematical execution, web search, browser action, or delegation was used.
- No hostile audit, leakage report, route, registry, campaign history, team listing, broad filesystem listing, other candidate, or other excluded campaign file was read.
- Only the two assigned comparison outputs were created. No candidate input, reconstruction input, shared registry, status file, or other campaign artifact was edited. Output creation used shell no-clobber semantics, followed by read-only file modes and complete-byte hashing. These are administrative operations.

## Exclusive frozen output inventory

1. AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/COMPARISON_v1.md
   SHA-256: 22d1a6be6a57cdc2b082574995ac597c9aab48dd3f518591bab54f7b238c6fc8
   Result: exact-version PASS, including complete object/hypothesis/premise/output mapping, independent reconstruction correctness evidence, equivalent-central-mechanism analysis, treatment of extra reconstructed output, and scope limitations.

2. AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/COMPARISON_INPUT_MANIFEST_v1.md
   This exact manifest. Its hash is computed after its exclusive write and included in the delivery receipt. No self-referential hash is asserted inside the file.

Both files are immutable versioned outputs, created exclusively and made read-only on delivery. Any correction requires a new version. The final receipt supplies both output hashes. No promotion is performed or asserted.

<!-- UB007 END SOURCE 24 -->


## Section 25: CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md

Source bytes: 2294

SHA-256: 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25

<!-- UB007 BEGIN SOURCE 25 -->
# Odd-subspace incidence: theorem-only contract v1

## Definitions and domain

Let d be any integer with d>=3, V=F_2^d, and A any subset of V minus {0}. An odd relation means a subset of distinct vectors of odd cardinality whose sum in V is zero. Let N(A) be the number of three-dimensional linear subspaces U<=V such that A intersect U contains an odd relation.

A binary line is the three nonzero vectors of a two-dimensional linear subspace. For every hyperplane H<=V set D=A intersect H, j=|D|, and let L(D) be the number of binary lines contained in D. Put

s=2^(d-3), r=2^(d-2)-1, k=2^(d-1)-1,
T=(2^d-1)(2^d-2)(2^d-4)/168.

For nonnegative integers j define lambda(0)=0. For j>=1 define lambda(j)=floor(j(j-1)/6)-epsilon(j), where epsilon(j)=1 exactly when 6 divides j(j-1) and j+1 is not a power of two, and epsilon(j)=0 otherwise. For 0<=j<=k put

B_d(j)=min{T, srj-s binom(j,2)+(2s-1)lambda(j)}.

Define tau(A) as the minimum of |A intersect ker(f)| over all nonzero linear functionals f:V->F_2.

## Deterministic conclusions

The number of three-dimensional subspaces of V is T. For every A and every hyperplane H, with no minimizing requirement, 0<=j<=k and

N(A)<=srj-s binom(j,2)+(2s-1)L(D),
L(D)<=lambda(j)<=floor(j(j-1)/6),
N(A)<=B_d(j),
N(A)<=srj-((s+1)/3)binom(j,2)<=srj.

The boundary values of lambda are lambda(0)=lambda(1)=lambda(2)=0, lambda(3)=1, lambda(4)=1, and lambda(9)=11; the domain of a particular hyperplane size remains 0<=j<=k.

The quantity tau(A) equals the minimum over all hyperplanes H and equals the minimum over nonzero coordinate vectors t in F_2^d of |A intersect {x:sum_i t_i x_i=0}|. It satisfies 0<=tau(A)<=k, N(A)<=B_d(tau(A)), and N(A)<=sr tau(A). Moreover tau(A)=0 if and only if A has no odd relation.

## Arbitrary-law conclusion

Let A be a random subset of V minus {0} with any probability law, and let p in [0,1]. Suppose for every three-dimensional U<=V the probability that A intersect U contains an odd relation is at least p, evaluated under this same law. Then

E[tau(A)]>=p(2^d-1)(2^(d-1)-1)/(21*2^(d-3)).

In particular the conclusion is E[tau]>=p at d=3 and E[tau]>=5p/2 at d=4. No independence, symmetry, graph realization, or other support assumption is imposed. There is no conclusion concerning any graph quantity or game value.

<!-- UB007 END SOURCE 25 -->


## Section 26: CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/PROOF_v1.md

Source bytes: 15618

SHA-256: acfc4a71c37a6a4921b579add582e49b58fd0a25b08f66cdbb580a25dc359811

<!-- UB007 BEGIN SOURCE 26 -->
# Direct odd-subspace incidence theorem v1

Date: 2026-10-08 UTC. New generic candidate packet; no promoted premises, inherited gates, independent-audit claim, or promotion. Frozen on delivery; corrections require new versions.

## Complete theorem

Let d >= 3 be an integer and V = F_2^d. For A contained in V minus {0}, let N(A) be the number of three-dimensional linear subspaces U of V for which A intersect U contains a subset of distinct vectors having odd cardinality and sum zero. A binary line means the three nonzero vectors of a two-dimensional linear subspace. For every hyperplane H of V, put D = A intersect H, j = |D|, and let L(D) be the number of binary lines contained in D. Define

s = 2^(d-3), r = 2^(d-2)-1, k = 2^(d-1)-1,
T = (2^d-1)(2^d-2)(2^d-4)/168.

Then, for every such A and every such H, without a minimizing assumption,

N(A) <= srj - s binom(j,2) + (2s-1)L(D).                 (1)

Here 0 <= j <= k. For any nonnegative integer j define lambda(0)=0, and for j >= 1 define

lambda(j) = floor(j(j-1)/6) - epsilon(j),

epsilon(j) = 1 if 6 divides j(j-1) and j+1 is not a power of two,
and epsilon(j) = 0 otherwise.

For every D as above,

L(D) <= lambda(j) <= floor(j(j-1)/6).                     (2)

In particular lambda(0)=lambda(1)=lambda(2)=0, lambda(3)=1, lambda(4)=1, and lambda(9)=11. Values exceeding the available domain j <= k are merely values of the universal line bound, not extra possible sizes in H. Consequently, with

B_d(j) = min{T, srj - s binom(j,2) + (2s-1)lambda(j)},

one has

N(A) <= B_d(j),
N(A) <= srj - ((s+1)/3) binom(j,2) <= srj.               (3)

Define

tau(A) = min_{f: V -> F_2 linear, f != 0} |A intersect ker(f)|.

This is also the minimum over all hyperplanes H, and also the minimum over nonzero t in F_2^d of |A intersect {x: sum_i t_i x_i = 0}|. In addition, tau(A)=0 if and only if A has no odd-cardinality zero-sum subset of distinct vectors.

Now let A be a random subset with any probability law on the finite set of subsets of V minus {0}, and let p in [0,1]. If, for every three-dimensional U <= V, the odd-relation event defining N has probability at least p under this same law, then

E[tau(A)] >= pT/(sr)
          = p(2^d-1)(2^(d-1)-1)/(21*2^(d-3)).             (4)

There is no assumption of independence, symmetry, graph realizability, or a special support of the law. In dimension three (4) is E[tau] >= p; in dimension four it is E[tau] >= 5p/2. The coefficient in (4) is retained exactly in every dimension.

## 1. Elementary finite-space facts and the local odd event

A space with a basis of n vectors over F_2 has 2^n vectors, since the binary coefficients of a basis expansion are unique. A one-dimensional subspace over F_2 has exactly one nonzero vector. For a subspace W of a space X, the subspaces of X containing W are in bijection with subspaces of X/W: taking an image and taking the inverse image are inverse operations, and an extension of W by one independent vector corresponds to a one-dimensional quotient subspace. These facts follow directly from basis expansion and will justify each incidence count below.

In a three-dimensional U there are seven nonzero vectors. Their sum is zero: relative to a basis, each coordinate occurs as 1 in precisely four of them. A subset of these nonzero vectors of odd size has size 1, 3, 5, or 7. Size 1 cannot have sum zero. Size 3 has sum zero exactly when its points are {a,b,a+b}; distinct nonzero a,b are independent over F_2, so this is a binary line. Size 5 cannot have sum zero: the complementary pair would have sum zero, contrary to its points being distinct. Size 7 contains a binary line by taking any two distinct nonzero vectors and their sum. Conversely a binary line is itself an odd zero-sum subset. Thus

U is counted by N(A) if and only if A intersect U contains a complete binary line.  (5)

This statement concerns each deterministic restriction and does not change any probability law.

## 2. Incidences with an arbitrary hyperplane

Fix A and any hyperplane H, without requiring it to minimize anything. A basis of H can be extended by a vector outside H to a basis of V. Define f to vanish on the former basis and to equal 1 on that extra vector, and extend linearly. Then f is nonzero and H=ker(f).

For a nonzero a in H, two-dimensional subspaces W of H containing a correspond to one-dimensional subspaces of H/span(a). The quotient has dimension d-2, so their number is 2^(d-2)-1=r. Two distinct points a,b of H minus {0} belong to exactly one binary line, namely the nonzero part of span(a,b). Let n_m be the number of binary lines in H having exactly m selected points in D, for m=0,1,2,3. Counting point-line incidences and selected pairs gives, respectively,

rj = n_1 + 2n_2 + 3n_3,
binom(j,2) = n_2 + 3n_3,
L(D) = n_3.

Therefore the number M of binary lines of H that meet D is

M = n_1+n_2+n_3 = rj - binom(j,2) + L(D).                (6)

These identities also hold when D is empty.

For a three-space U not contained in H, the restriction f|_U is nonzero. Choose u in U with f(u)=1; every element of U can be written uniquely as w+cu with w in ker(f|_U) and c in F_2. Hence W=U intersect H has dimension two. If U is counted by N(A), apply f to any odd zero-sum subset S witnessing the event. The number of points of S outside H is even. Thus S contains an odd and in particular positive number of points in H. Accordingly W meets D.

For any fixed two-dimensional W <= H, the three-spaces U with U intersect H=W correspond to the one-dimensional subspaces of V/W not contained in H/W. Because the field is binary, these are precisely the nonzero quotient vectors outside H/W. There are

2^(d-2) - 2^(d-3) = 2^(d-3) = s

such vectors. Each resulting extension has intersection exactly W with H because its quotient line is outside H/W. The number of counted U outside H is therefore at most sM.

For a three-space U contained in H, f|_U is the zero functional and is not used as a nonzero local functional. By (5), any counted such U contains a binary line wholly in D. For each two-dimensional W whose line is wholly in D, the three-spaces of H containing W correspond to one-dimensional subspaces of H/W. Their number is 2^(d-3)-1=s-1. Counting pairs (complete line, containing three-space), with overlaps allowed, bounds the number of counted U contained in H by (s-1)L(D). When d=3 this count is zero, exactly as required because H then has dimension two.

Adding the two disjoint classes and using (6) gives

N(A) <= sM+(s-1)L(D)
     = srj - s binom(j,2) + (2s-1)L(D),

proving (1) for the entire stated domain. Equivalently, substitution of binom(j,2)=n_2+3n_3 gives

N(A) <= srj - s n_2 - (s+1)n_3.                         (7)

The two displayed forms are algebraically identical; neither is an extra assumed inequality.

## 3. Pair bound and the exact closure correction

Each complete binary line in D uses exactly three unordered pairs of distinct points in D. No pair belongs to two different lines, by uniqueness of span(a,b). Thus 3L(D) <= binom(j,2), which gives the floor bound in (2).

Suppose j >= 1, j(j-1) is divisible by 6, and equality holds in the unrounded bound L(D)=j(j-1)/6. All pairs in D are then used by complete lines. Hence, for any distinct x,y in D, the vector x+y lies in D. The set E=D union {0} is closed under addition: this assertion treats distinct nonzero summands; equal summands add to zero; and addition with zero preserves the other summand. It contains zero and is closed under both scalar multiplications over F_2, so E is a linear subspace. To see directly that its size must be a power of two, choose a maximal independent list in E. Such a list exists by finiteness. Every point of E is in its span, since otherwise it could be appended while retaining independence. Its binary sums are distinct and exhaust E, giving |E|=2^h for the size h of that list. Consequently j+1 must be a power of two.

If it is not, equality is impossible, and integrality of L gives L <= j(j-1)/6-1. This proves precisely the correction defining lambda. The empty case is separate: L=0, and lambda(0)=0, with no subtraction. For j=1,2 there are no triples and the bound is 0. For j=3 the uncorrected value is 1 and j+1=4 is a power of two. For j=4, the uncorrected value is 2, but 5 is not a power of two, giving 1. For j=9, the uncorrected value is 12, but 10 is not a power of two, giving 11. The corrected expression is nonnegative: a subtracted case cannot have j=1,2,3, while j>=4 has floor(j(j-1)/6)>=2. This verifies the small-j boundary and the definition's full integer domain without asserting attainability for every size.

Since s>=1, the coefficient 2s-1 is positive. Inserting (2) into (1) therefore preserves the inequality. Alternatively inserting L <= binom(j,2)/3 into (1) gives

N(A) <= srj + [-s+(2s-1)/3]binom(j,2)
     = srj - ((s+1)/3)binom(j,2) <= srj.                 (8)

The total-space cap T used in B_d will now be counted directly.

## 4. Total counts, nonzero functionals, and the zero-deletion boundary

Count ordered independent triples of V: the first vector has 2^d-1 choices; the second avoids its two-element span and has 2^d-2 choices; the third avoids their four-element span and has 2^d-4 choices. Each triple spans a unique three-space. In a fixed three-space the same procedure gives (8-1)(8-2)(8-4)=168 ordered bases. Therefore the total number of three-spaces is exactly T as defined in the theorem. Since N counts some of them, N<=T, finishing the proof of all assertions in (3).

For a nonzero linear f, choose u with f(u)=1. The unique decomposition x=(x+f(x)u)+f(x)u shows that its kernel has codimension one. Conversely every hyperplane is the kernel of a nonzero functional constructed from an extended basis, as in Section 2. In standard coordinates, put t_i=f(e_i) for the standard basis e_i. Linearity gives f(x)=sum_i t_i x_i. Nonzero f has nonzero t, and conversely nonzero t gives a functional nonzero on some e_i. Thus all three definitions of tau agree. The possible choices are finite and nonempty, so the minimum is attained without any selection issue. Each kernel contains exactly k nonzero vectors, and hence 0<=tau<=k. Applying (8) to a minimizing hyperplane gives

N(A) <= sr tau(A).                                     (9)

For clarity, the global zero-deletion equivalence also has an internal proof. If tau=0, a nonzero f equals 1 on every point of A. Applying it to any zero-sum subset forces the cardinality of that subset to be even. Conversely suppose A has no odd zero-sum subset. Every vector in span(A) can be represented by a sum of distinct points of A, since repeated summands cancel. Assign to that vector the parity of the number of summands. Two such representations differ by their symmetric difference, a zero-sum subset of A. The assumption forces that difference to have even cardinality, so the assigned parity is well defined. Symmetric difference of representations shows that it is additive, hence F_2-linear, and it takes value 1 on A. Extend a basis of span(A) to a basis of V and assign any values, say zero, to the additional basis vectors. This extends the functional to V. When A is nonempty it remains nonzero. When A is empty choose instead any nonzero coordinate functional on V. In both cases A misses the resulting kernel, so tau=0. The argument includes empty A and does not assume that globally odd relations must be confined to a three-space.

## 5. Arbitrary-law consequence without changing the law

All quantities are bounded functions on the finite set of possible A, so their expectations and finite sums are defined for every probability law. Write pi(B)=P(A=B). Then for any quantity g(A), E[g(A)]=sum_B pi(B)g(B). Distributing this finite sum proves linearity of expectation; termwise comparison proves monotonicity. Thus no independence or limiting theorem is needed.

Let I_U(A) be the indicator of the odd-relation event for a fixed three-space U. Pointwise N(A)=sum_U I_U(A). Every I_U is evaluated on the same original random A, with no conditional law, resampling, choice of orientation, or local replacement. The hypothesis and finite linearity give E[N]>=pT. Taking expectations in (9) gives E[N]<=sr E[tau]. Since d>=3, both s>=1 and r>=1, so division is legitimate and yields E[tau]>=pT/(sr).

Finally 2^d-2=2(2^(d-1)-1) and 2^d-4=4(2^(d-2)-1)=4r. Consequently

T = (2^d-1)(2^(d-1)-1)r/21,
T/(sr) = (2^d-1)(2^(d-1)-1)/(21*2^(d-3)),

which proves (4), including p=0 and p=1. No graph or game theorem has been used.

## 6. Dimension-three and dimension-four boundary checks

For d=3, s=r=T=1 and k=3. For a fixed H, j=0,1,2,3. The respective complete-line counts are L=0,0,0,1, since H itself has exactly three nonzero points. Formula (1) has respective right-hand sides 0,1,1,1. There are no three-spaces contained in H and exactly one three-space in V, in agreement with all incidence counts. The arbitrary-law coefficient is 7*3/21=1; hence E[tau]>=p. This case needs neither a weakening nor a d>=4 proviso.

For d=4, s=2, r=3, k=7 and T=15, obtained also from 15*14*12/168=15. Formula (1) becomes N<=6j-2 binom(j,2)+3L. For j=0,1,2,3,4, the universal line bounds give right-hand sides 0,6,10,15,15 respectively, all before imposing the total-space cap. In particular the closure correction at j=4 is accounted for. The exact expectation coefficient is T/(sr)=15/6=5/2, equivalently 15*7/42=5/2.

For comparison only, the difference between the exact coefficient in (4) and (2^d-1)/6 equals

(2^d-1)(s-2)/(42s),

because 2^(d-1)=4s. Thus these coefficients coincide at d=4 and the exact coefficient is larger for every d>4. At d=3 the difference is negative, and the proved coefficient is still exactly 1. No weaker constant is substituted into the theorem.

## 7. Source grouping, exposure, and scope

Two exact direct-count presentations were exposed and are recorded as equivalent-source bookkeeping:

- ROUTES/MULTISCALE_RANGE_AMPLIFICATION/SEARCH_DELIVERABLE_W9_v1.md, Section 3, SHA-256 59d2dfaf3fec525df7f362a16ced2ae1de91f460a67e9cb78959f49b148ec944: the form (1), stated there for a minimizing hyperplane in dimension at least four.
- AUDITS/REFINED_DELETION_INCIDENCE_v1/RECONSTRUCTION_v1.md, Section 2, SHA-256 175ffabdad91580af860edd251318406965b77439fb7c4050603dc86c9c87695: the form (7), stated there for an arbitrary hyperplane in dimension at least four.

Their equivalence is the internally proved selected-pair identity in Section 2. The exact grouping record read was CANDIDATES/ODD_SUBSPACE_INCIDENCE_GROUP_v1/GROUP_MANIFEST_v1.md, SHA-256 2ecd748c19053ba032e8e365065aad457a85006d4a22e8435db209007e701fbd. This records shared mechanism and prior exposure, not independent novelty, mathematical authority, or inherited verification. W9 also exposed the closure correction; the reconstruction exposed the arbitrary-law interface. The present proof is not proof-blind. All ingredients used here are proved internally, including the stronger d>=3 domain and the unreduced coefficient. No graph contracts, source dependencies named inside exposed files, root notes, or other proof artifacts were opened or admitted as premises.

The companion manifest records every input and output digest and all exposure. This packet is a new candidate with zero production credits or promoted premises. No leakage gate, hostile audit, independent reconstruction, comparison result, or promotion transfers from either source or the grouping. It neither concludes the frozen Levine conjecture nor changes any campaign status outside these four new files. No mathematical execution was used.

<!-- UB007 END SOURCE 26 -->


## Section 27: CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/BRIEF_v1.md

Source bytes: 1265

SHA-256: 7254c8b9f3c8c4f560fecb8a85cdea6556023456d004c06de8084aea2cc7f2f0

<!-- UB007 BEGIN SOURCE 27 -->
# Independent reconstruction brief v1

Reconstruct, or identify a precise failure of, the entire theorem in CONTRACT_v1.md over its full stated domain. Supply a self-contained mathematical argument using no promoted or external mathematical premises. Treat the contract solely as the statement to establish, not as evidence of truth. Report any unresolved conclusion or domain restriction explicitly.

For the independent reconstruction, the only admissible existing campaign files are STATEMENT.md, CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md, and this BRIEF_v1.md. Do not read the author proof, author manifest, source grouping, routes, audits, other contracts, ledgers, notes, broad listings, team history, or external sources. No delegation or mathematical execution is authorized. Administrative file I/O and hashing are permitted. Record the complete input and non-file exposure and exact input and output hashes. Use new exclusively created versioned deliverables at destinations assigned by the commissioning parent; do not modify this packet. Any correction requires a new version.

This is a fresh reconstruction task. No gate result or promotion is inherited. No campaign or game-value conclusion is requested beyond the contract's stated scope.

<!-- UB007 END SOURCE 27 -->


## Section 28: CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/AUTHOR_INPUT_MANIFEST_v1.md

Source bytes: 5885

SHA-256: fb0590ca2b7e4e996a2d5e7fc25b4c8a2feee6fd8987f106046e69cde72fd26c

<!-- UB007 BEGIN SOURCE 28 -->
# Author input, output, and exposure manifest v1

Date: 2026-10-08 UTC. Packet: ODD_SUBSPACE_INCIDENCE_v1. Status: new candidate; zero production credits; no promoted premises or inherited gates. All four outputs are frozen upon delivery, and corrections require new versions.

## Authorized scope and actual exposure

The parent supplied the campaign root, the exact production brief path and its exclusive allowlist, the four output destinations, and instructions requiring a self-contained stronger-domain generic theorem, theorem-only contract, zero-hint brief, exact hashes/exposures, no gate inheritance, and no promotion. Standard system/runtime/tool/environment instructions were also visible. No mathematical findings or proofs from another active worker were received.

The complete list of pre-existing campaign files read is the seven files below. All were read in full. The production brief supplied the target inequality, domain, line correction requirement and exact expectation coefficient. STATEMENT.md supplied campaign context only; its background bounds and status language were not mathematical premises. The two exact direct-count source proofs, both corresponding exposure manifests, and their grouping record were read. This production was therefore source-exposed, not proof-blind. Source-manifest references, dependency names, historical promoted-premise claims, source input hashes, and descriptions of other work were visible as text within those allowed files; the referenced files were not opened, verified, or adopted as premises.

W9 exposed the direct count, line-closure correction and additional graph-law/quantized-loss claims. The reconstruction exposed the equivalent direct count and arbitrary-law mean argument. The grouping exposed the equivalence bookkeeping and its descriptions of earlier work. These are provenance exposures only: this packet proves every mathematical ingredient it uses internally and imports no graph or game theorem. Neither source nor the grouping confers an inherited gate, audit verdict, promotion, or novelty credit. The exact equivalence is explained within the new proof, rather than assumed from the grouping.

## Complete input SHA-256 list

- STATEMENT.md
  SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
- ROUTES/MULTISCALE_RANGE_AMPLIFICATION/ODD_INCIDENCE_PRODUCTION_BRIEF_v1.md
  SHA-256: e0afcb0615de616776dcec1f36f6026e3b1ac9e1a6961dfc14401c8aa1fa54b5
- ROUTES/MULTISCALE_RANGE_AMPLIFICATION/SEARCH_DELIVERABLE_W9_v1.md
  SHA-256: 59d2dfaf3fec525df7f362a16ced2ae1de91f460a67e9cb78959f49b148ec944
- ROUTES/MULTISCALE_RANGE_AMPLIFICATION/SEARCH_INPUT_MANIFEST_W9_v1.md
  SHA-256: aa5aa379bea9aadd52bef4630e904a4affc67b0af0af2ad933aaa487cbec0e90
- AUDITS/REFINED_DELETION_INCIDENCE_v1/RECONSTRUCTION_v1.md
  SHA-256: 175ffabdad91580af860edd251318406965b77439fb7c4050603dc86c9c87695
- AUDITS/REFINED_DELETION_INCIDENCE_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
  SHA-256: 748221701ea58c9d266af97a7f89e5baafbc24263eacd6c503e12c42509559a1
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_GROUP_v1/GROUP_MANIFEST_v1.md
  SHA-256: 2ecd748c19053ba032e8e365065aad457a85006d4a22e8435db209007e701fbd

The above bytes were hashed after the full input reads and rehashed administratively at creation of this manifest. The source-proof hashes agree with the exact grouped versions cited in the production proof. No version or premise was silently substituted.

## Complete output list and SHA-256 values

- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/PROOF_v1.md
  SHA-256: acfc4a71c37a6a4921b579add582e49b58fd0a25b08f66cdbb580a25dc359811
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md
  SHA-256: 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/BRIEF_v1.md
  SHA-256: 7254c8b9f3c8c4f560fecb8a85cdea6556023456d004c06de8084aea2cc7f2f0
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/AUTHOR_INPUT_MANIFEST_v1.md
  This exact manifest's SHA-256 is reported in the delivery message, outside the hashed file, to avoid a self-referential digest. Together the embedded output digests and that delivery digest cover all four complete immutable artifacts.

## Execution and communication exposure

Only administrative shell file reads, exact-path SHA-256 hashing, directory creation for the exclusive output destination, and text file creation were executed. Python was used only for file creation and hash/manifest administration. No mathematical computation, enumeration, arithmetic evaluator, solver, simulation, symbolic check, graph execution, web research, delegation, broad listing, team/history query, unlisted campaign-file read, or external audit was performed. Mathematical derivations and dimension checks were done analytically. Outbound coordination before delivery was a concise parent update that the stronger domain includes d=3 with coefficient p and d=4 with coefficient 5p/2, and that the packet was being written; no mathematical reply was consumed.

## Freeze and result

The four files were created in exclusive-create mode, which rejects overwriting an existing file. No other campaign file was written or changed. The proof establishes the arbitrary-hyperplane count and full closure correction for every d>=3, the nonzero-functional interface, and the arbitrary-law expectation bound with its exact dimension-dependent coefficient. The contract contains only definitions, hypotheses, and conclusions. The reconstruction brief gives no mathematical proof hints and admits only the statement context, contract, and brief to a future reconstruction worker.

The packet is frozen upon delivery. No independent reconstruction, leakage check, hostile audit, comparison, promotion, or game conclusion is claimed or inherited. No live route, audit, ledger, grouping, or source was edited. There is no remaining authorized production work after delivery.

<!-- UB007 END SOURCE 28 -->


## Section 29: AUDITS/ODD_SUBSPACE_INCIDENCE_v1/PROMOTION_v1.md

Source bytes: 3326

SHA-256: 322f04deadfc9446f2c064bda8f0ea71028f36c7f6954a483afd9aef3abecd6c

<!-- UB007 BEGIN SOURCE 29 -->
# ODI001 v1 — promotion
2026-10-08 00:54 UTC. Status: promoted. No outside-model-family or human audit has run; not independently audited. No graph/game consequence or exact-target completion is promoted here.

Exactly CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md is promoted: all d>=3, arbitrary subsets and hyperplanes, the deterministic odd-three-space count, complete binary-line closure correction and consequences, nonzero-functional/global-odd equivalence, and arbitrary-law E tau>=p(2^d-1)(2^(d-1)-1)/(21*2^(d-3)). There are no mathematical premises.

Frozen package hashes:
- PROOF_v1.md acfc4a71c37a6a4921b579add582e49b58fd0a25b08f66cdbb580a25dc359811
- CONTRACT_v1.md 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
- BRIEF_v1.md 7254c8b9f3c8c4f560fecb8a85cdea6556023456d004c06de8084aea2cc7f2f0
- AUTHOR_INPUT_MANIFEST_v1.md fb0590ca2b7e4e996a2d5e7fc25b4c8a2feee6fd8987f106046e69cde72fd26c

Exact passed gates under this audit directory:
- LEAKAGE_v1.md a5f4916f942f84a24866115aab10215f68da890a2680889b57246bcbb6643111, PASS, complete embedded exposure manifest, zero hints.
- HOSTILE_v1.md 480b51a55d8014bfc233ee78c2d8efe24abfc2c3cd2c74eb91c8ac448b4a3a77, PASS, every r7 item assessed.
- HOSTILE_INPUT_MANIFEST_v1.md d3df44a79dbe1a1f7c95a64169eaf1ff435b9b3a29e68b2ffbeaf163a9731ce7
- RECONSTRUCTION_v1.md 4f1acb258c26e163647936cf880c8f13e1d35795afb1ce67c49088ae2aa9f3bb, complete proof-blind argument.
- RECONSTRUCTION_INPUT_MANIFEST_v1.md b24d9d5f0e83c8f6cf432987657a043f0005809cc7dc860d8ac2d72ea2f9f2c4
- COMPARISON_v1.md 3a70e4f645b42093f5e768d92ddd779ef40b7aee15a0780be4adf48c3dfc4089, PASS, exact domains/objects/dependencies/outputs and common direct incidence mechanism checked.
- COMPARISON_INPUT_MANIFEST_v1.md a3d2727b313149d0abdfe8829a7da143c1df8a94a5cf24c522dfac0dbf1493d3

Root read every proof, contract, brief and complete gate/manifest body and rehashed all exact versions immediately before promotion. Checklist r7 SHA5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4 is unchanged from hostile review, so no supplemental check pending. S0001 remainsf3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5. Comparator explicitly accepted exhaustive versus minimal-odd-witness local equivalence and equivalent line incidence bookkeeping under the user amendment; no central step was bypassed.

Source grouping ODD_SUBSPACE_INCIDENCE_GROUP_v1 links the equivalent MRA W9 and earlier blind-reconstruction direct-count cores. Their source exposure is disclosed, not a premise or novelty credit. The failed REFINED_DELETION_INCIDENCE_v1 rank-four-lift comparison remains unchanged and that earlier author version is not promoted by this record. This is a new stronger theorem and full new cadence, not gate inheritance.

No mathematical program or external source was executed or relied upon. Outside-referee priorities: (1) both inside/outside-hyperplane counts and multiplicities, especially d3; (2) binary-line equality/closure correction; (3) distinction between local line events and global odd relations; (4) arbitrary-law normalization and all nonzero-functional cases. No outside reviewer is available. This theorem removes the direct incidence dependency for a future stronger universal bound; no such bound follows as an unrecorded promotion.

<!-- UB007 END SOURCE 29 -->


## Section 30: AUDITS/ODD_SUBSPACE_INCIDENCE_v1/LEAKAGE_v1.md

Source bytes: 7349

SHA-256: a5f4916f942f84a24866115aab10215f68da890a2680889b57246bcbb6643111

<!-- UB007 BEGIN SOURCE 30 -->
# Odd-subspace incidence v1: leakage audit v1

Date: 2026-10-08 UTC
Verdict: PASS, bound exclusively to the four input byte sequences below.

This is a contract/brief leakage finding only. It is not a correctness audit, independent reconstruction, proof of the frozen game-value target, dependency promotion, or transfer of any prior gate result. No promoted premises were admitted.

## Evidence and scope of the finding

- CONTRACT_v1.md lines 5–16 give the objects, parameter domain, notation, and functions appearing in the proof's complete theorem. They contain no chosen examples, witness construction, or method for deriving a conclusion.
- Contract lines 20–29 and 33–37 state obligations to establish: the total count, universal incidence and line bounds, numerical boundary conclusions, equivalent definitions and bounds for tau, zero-relation equivalence, and arbitrary-law expectation bound. These are theorem conclusions, not supplied facts that a reconstruction may assume. BRIEF_v1.md line 3 explicitly requires reconstruction of the entire contract and says to treat it as a statement to establish, not evidence of truth.
- The count T, the tau range, and N(A)<=sr tau(A) also occur in proof section 4; their appearance in the contract is as expressly quantified output conclusions, not as intermediate premises. N(A)<=B_d(tau(A)) states the same universal bound at the defined minimum; the contract provides no derivation or minimizing-hyperplane recipe. Their inclusion does not instruct the reconstructor to assume them or to use them in a prescribed proof order.
- The listed lambda and dimension-three/four values are final numerical conclusions already specified in the proof's complete theorem, not their calculations. No enumeration, arithmetic derivation, or witness accompanies them. This distinction applies the permission for full theorem conclusions while excluding calculations.
- The contract does not transmit proof-specific local event equivalence (5), selected-point line-count identities (6), the auxiliary n_m quantities, the partition into subspaces inside/outside H, quotient counts, closure argument, functional construction, or indicator-sum derivation. The brief does not add any of them. This comparison concerns their absence from the permitted reconstruction packet; it does not endorse those proof steps.
- Neither document supplies ordered proof steps or a case analysis. The contract's organization into definitions, deterministic conclusions, and a probabilistic conclusion is a statement structure. The brief's remaining content (lines 5–7) specifies isolation, evidence recording, and output restrictions.

Strategy hints: 0. Thus the limit of at most three one-sentence hints is met without relying on an expansive interpretation of that allowance. No unpromoted intermediate assertion is offered as an assumption or premise. The full contract remains to be established independently.

## Complete campaign-file input and exposure record

All four files below were read in full. Exact SHA-256 digests, recomputed before exclusive output creation:

- `STATEMENT.md`: `f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5`
- `CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/PROOF_v1.md`: `acfc4a71c37a6a4921b579add582e49b58fd0a25b08f66cdbb580a25dc359811`
- `CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md`: `4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25`
- `CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/BRIEF_v1.md`: `7254c8b9f3c8c4f560fecb8a85cdea6556023456d004c06de8084aea2cc7f2f0`

The canonical input manifest is the four lines `SHA256`, two ASCII spaces, relative path, LF, in the order above, including the final LF. Its SHA-256 is `fec045e68ad57c2d5da32d4e15c0efd191555c0747443df17366507db4b85ac0`.

No other campaign file was opened, listed, searched, or hashed. Additional administrative output consisted solely of line-numbered contract/brief text and selected proof headings/lines from these same inputs. Administrative hash verification was the only computation; no mathematical execution, web access, delegation, or team/history inspection occurred.

Embedded exposure is not omitted: proof section 7 itself names two source records and one grouping record, with quoted SHA-256 strings 59d2dfaf3fec525df7f362a16ced2ae1de91f460a67e9cb78959f49b148ec944, 175ffabdad91580af860edd251318406965b77439fb7c4050603dc86c9c87695, and 2ecd748c19053ba032e8e365065aad457a85006d4a22e8435db209007e701fbd. Those records were not opened or independently hashed; their embedded names, hashes, and descriptions were exposed only as part of the authorized proof bytes. The statement likewise contains a source URL and source-blob identifier 7e1744a9f28bd98b8c2fb797a09a3963d7838062, not fetched or treated as authority. Hashes of this embedded exposure are covered by the complete containing-file hashes above; the quoted external hashes are not verified input hashes.

## Non-file exposure and reproducibility

This fresh checker received the commissioning assignment below and ordinary platform/tool/environment instructions, including the working directory, UTC clock, and filesystem permissions. There was no inherited mathematical conversation, worker report, prior gate result, or other mathematical non-file input. The assignment is reproduced verbatim below; its SHA-256 is `1a2e131627cc7e6b4a2cd880826c0b32eb80a416129d4ca6b2eac36c98b580b4`, computed over UTF-8 bytes without a terminating newline. Runtime administrative instructions are not mathematical premises and are not presented as independently hashed campaign artifacts.

Fresh isolated leakage checker. Campaign root /workspace/scratch/460af07d77b1/levine_campaign. Read ONLY STATEMENT.md and CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/PROOF_v1.md, CONTRACT_v1.md, BRIEF_v1.md. No other files, author/source/grouping/route/audit/ledger, broad listings/team/history, web/delegation or mathematical execution. No promoted premises. Check contract and brief against proof: full theorem definitions/conclusions permitted; at most three one-sentence strategy hints, no unpromoted intermediate claims, ordered derivations/cases, calculations/witnesses or proof paraphrases disguised as assumptions. Give exact version-bound PASS/FAIL with evidence and complete input/exposure hashes. Write only immutable AUDITS/ODD_SUBSPACE_INCIDENCE_v1/LEAKAGE_v1.md. No correctness/promotion claim. Administrative I/O and hashing allowed. Report useful results right away, before scratch notes. If work remains, use collaboration.send_message; otherwise return the result. Keep status short; complete deliverable fully. If authorization is missing or denied, pause and report exact action, target and blocker. If I provide transcript evidence authorizing it, proceed or retry the same denied call once, without adding evidence to arguments. If insufficient or denied again, stop and report. Forward authorization unchanged if delegating.

## Output handling

This file was created exclusively at AUDITS/ODD_SUBSPACE_INCIDENCE_v1/LEAKAGE_v1.md and must not be edited in place. Corrections require a new version. Its final-byte SHA-256 is reported to the commissioning parent after creation; no self-referential output digest is claimed inside the file. Any change to an input invalidates this version-bound verdict and requires a fresh check.

<!-- UB007 END SOURCE 30 -->


## Section 31: AUDITS/ODD_SUBSPACE_INCIDENCE_v1/HOSTILE_v1.md

Source bytes: 16366

SHA-256: 480b51a55d8014bfc233ee78c2d8efe24abfc2c3cd2c74eb91c8ac448b4a3a77

<!-- UB007 BEGIN SOURCE 31 -->
# Hostile audit of ODD_SUBSPACE_INCIDENCE_v1

Date: 2026-10-08 UTC.

## Exact version-bound verdict

PASS: no mathematical defect or counterexample found in the deterministic and arbitrary-law conclusions of CONTRACT_v1.md, SHA-256 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25, as proved by PROOF_v1.md, SHA-256 acfc4a71c37a6a4921b579add582e49b58fd0a25b08f66cdbb580a25dc359811.

This is a hostile review of precisely those finite-space assertions, for every integer d>=3. It is not promotion, independent reconstruction, a different-model-family audit, a leakage-gate certification, or any conclusion about the Levine game or frozen target S0001. No mathematical premise was accepted from outside the two submitted mathematical files: the arguments were checked from their elementary definitions. The source narratives and claimed past exposures in PROOF Section 7 were read as disclosures, not independently verified facts or authorities. No finite computation, mathematical execution, web search, delegation, or other audit was used.

## 1. Refutation attempts and claim-by-claim evidence

### Local odd event

PROOF Section 1 correctly exhausts odd cardinalities 1,3,5,7 in the seven-point nonzero part of a three-space. The full seven-point sum is zero. A five-point zero-sum set would leave a distinct two-point zero-sum complement, which is impossible over F_2. A three-point zero-sum set is exactly a binary line, and the seven-point set contains one. Thus the local odd event is exactly presence of a complete binary line. This does not assert that arbitrary global odd relations contain a line.

A useful adversarial distinction is A={e1,e2,e3,e4,e1+e2+e3+e4} in F_2^4. Its only nonempty dependence is the five-point relation, so N(A)=0 although tau(A)=1: a functional taking value 1 on three basis vectors and 0 on the fourth takes value 1 on the sum and leaves just one zero. The packet correctly does not infer tau=0 from N=0, or global absence of odd relations from local absence. This was a deductive example, not an executed computation.

### Incidences in an arbitrary hyperplane

PROOF Section 2 does not need H to minimize j. For each nonzero point of H the quotient H/span(a) has dimension d-2; its nonzero vectors identify precisely r=2^(d-2)-1 binary lines through that point. Distinct nonzero a,b are independent, so each unordered selected pair determines exactly one line. Consequently rj=n1+2n2+3n3, binom(j,2)=n2+3n3 and L=n3. Their stated combination M=rj-binom(j,2)+L counts meeting lines exactly, also at j=0.

For U outside H, the restriction of its defining functional is nonzero, so W=U intersect H has dimension two. Applying that functional to an odd zero-sum witness forces an even number of outside points, hence a positive odd number of inside points. It follows that W meets D. The converse is not asserted or needed. For fixed W, V/W has dimension d-2 and H/W dimension d-3. Exactly 2^(d-2)-2^(d-3)=s quotient points lie outside H/W. Over the binary field each such point is a different quotient line and yields exactly one three-space with intersection W. Different intersections W partition the outside three-spaces. Thus the upper bound sM has neither an omitted multiplicity nor an invalid independence assumption.

For U inside H, the restricted functional is zero; the proof explicitly avoids using it as a nonzero local functional. Every counted U has a complete selected binary line, by the local equivalence. Each fixed two-space W in H is contained in exactly 2^(d-3)-1=s-1 three-spaces of H. Counting (line,U) pairs is an upper bound, because a counted U has at least one such line; multiple lines can only increase that bound. At d=3 the quotient has dimension zero and contributes no such U. The inside and outside classes are disjoint and exhaustive.

Adding gives N<=srj-s binom(j,2)+(2s-1)L. Substituting the selected-pair identity gives exactly N<=srj-s n2-(s+1)n3. Signs and both multiplicities agree. There is no unproved equality replacing an upper bound.

### Line bound and closure correction

Every complete line consumes three different unordered pairs, and no two different lines share a pair. This gives 3L<=binom(j,2). If j(j-1) is divisible by 6 and this inequality is equality, every selected pair has its third point in D. Then D union {0} is closed under addition: distinct nonzero summands use pair coverage, equal summands give zero, and summands involving zero are immediate. Scalar closure over F_2 is automatic. A basis then proves that its cardinality j+1 is a power of two.

Hence when divisibility holds but j+1 is not a power of two, integer L is at most j(j-1)/6-1. Otherwise the ordinary floor bound suffices. This implication is all that is needed; the proof never claims equality is attainable at every size or that the correction is optimal. lambda(0)=0 is separately defined. For j=1,2,3,4,9 the claimed values 0,0,1,1,11 follow exactly. The subtracted cases begin at j=4, so lambda never becomes negative. The unrestricted definition of lambda on nonnegative integers does not enlarge the possible hyperplane sizes.

Since s>=1, 2s-1 is positive, so substituting lambda in the incidence upper bound is legitimate. Substituting L<=binom(j,2)/3 gives coefficient -s+(2s-1)/3=-(s+1)/3, exactly as stated. The subsequent omission of this nonpositive term is valid. Thus all three successive upper bounds hold for every admissible H, not just a minimizer.

### Total count, cap, and minimization

The numerator (2^d-1)(2^d-2)(2^d-4) counts ordered independent triples. Every three-space has exactly 7*6*4=168 ordered bases, so T is precisely the total number of three-spaces. Therefore N<=T and the minimum defining B_d is a valid cap. There is no extrapolation from a finite test to general d.

A nonzero functional has a codimension-one kernel, and every hyperplane is such a kernel. Coordinate representations f(x)=sum t_i x_i run through exactly the nonzero functionals when t is nonzero. The finite nonempty collection of such kernels ensures a minimizing hyperplane exists. Its size of nonzero points is k, so 0<=tau<=k. Substituting a minimizing H into the already proved bounds gives both N<=B_d(tau) and N<=sr tau. The former is explicit in the contract and follows directly from the proof even though Section 4 singles out the latter.

### Zero-deletion equivalence and empty cases

If A misses ker(f), every selected point has f-value 1, so every zero-sum subset has even cardinality. Conversely, absence of odd relations makes the parity of any representation by distinct selected vectors well defined on span(A): the symmetric difference of two representations is a zero-sum subset and must be even. Symmetric difference also proves additivity. Extending a basis extends this parity functional to V. For nonempty A its value 1 somewhere ensures it is nonzero. For empty A the proof separately chooses a nonzero coordinate functional, available because d>=3. Thus tau=0 if and only if there is no global odd relation, with no accidental reliance on the local three-space characterization.

For A empty, D empty in every H, N=tau=L=0, and all deterministic bounds have zero right-hand side except the harmless total cap. If merely D is empty in some H, the outside parity argument rules out every local odd event and the inside class contains no selected line; the global functional argument rules out every odd relation as well. The zero functional is excluded from the minimization and explicitly handled when a restriction becomes zero.

### Arbitrary probability law and exact coefficient

The sample space of possible subsets A is finite; no measurable-selection issue or limiting operation arises. For every state, N=sum_U I_U and N<=sr tau. All indicators are evaluated on the same original random subset. The per-U hypothesis gives E[N]>=pT by finite linearity, while the deterministic bound gives E[N]<=sr E[tau]. No independence, exchangeability, graph realization, orientation symmetry, conditioning, or change of law is used. Since s,r>=1, division is valid.

Factoring 2^d-2=2(2^(d-1)-1) and 2^d-4=4r gives T=(2^d-1)(2^(d-1)-1)r/21 and T/(sr)=(2^d-1)(2^(d-1)-1)/(21s). No factor is lost. At p=0 the conclusion is simply E[tau]>=0; at p=1 the same argument applies without any endpoint division or strictness assumption. An arbitrary law satisfying the hypothesis is the only premise.

## 2. Dimension boundaries and adversarial endpoints

At d=3, s=r=T=1 and k=3. The possible pairs (j,L) are (0,0),(1,0),(2,0),(3,1). The first incidence bound has respective right-hand sides 0,1,1,1. lambda equals the corresponding L throughout this domain, so B_3 has the same values. The quadratic upper bound has respective right-hand sides 0,1,4/3,1, all consistent; it is not claimed to equal the integer count. The inside-kernel count s-1 vanishes, and exactly one outside three-space extends the unique two-space H. The expected-tau coefficient is exactly 1. All j, empty, and zero-restriction boundaries therefore survive in the smallest stated dimension.

At d=4, s=2,r=3,k=7,T=15 and the exact expected-tau coefficient is 15/6=5/2. The expression is 6j-2 binom(j,2)+3L. The lambda values for j=0 through 7 are 0,0,0,1,1,3,4,7, giving substituted upper expressions 0,6,10,15,15,19,18,21 before the cap. These are compatible with the total cap, including the j=4 and j=6 corrections. No impossible assertion that every lambda is attained is needed.

For the endpoint j=k, D is all nonzero points of H and L=k(k-1)/6=kr/3 because k-1=2r. The incidence expression becomes kr(2s-1)/3, a nonnegative upper bound. For A=V minus {0}, N=T; this endpoint is not contradicted: the outside count is exact and the inside count is an overcount by complete-line incidences (exactly zero inside at d=3). This also confirms that treating the inside-line count as an equality would be wrong, whereas the submitted argument treats it correctly.

The comparison-only coefficient identity is also correct: subtracting (2^d-1)/6 from (2^d-1)(4s-1)/(21s) gives (2^d-1)(s-2)/(42s). It is negative at d=3, zero at d=4, and positive for d>4. The submitted theorem always retains its exact coefficient.

## 3. Every stable audit-checklist item

The checklist read was r7 at SHA-256 5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4. Historical unchecked entries are not retroactively changed by this report.

- AC-001: S0001 source/conventions read as the authorized baseline; the linked source and blob were not independently retrieved. No source-verification claim.
- AC-002: Exact frozen target V_2=7/20 is retained. Nothing in this packet changes it.
- AC-003: Remaining baseline/protocol artifacts were excluded from this task and not certified. The explicit input restrictions were followed.
- AC-004: This packet is not a complete proof or refutation of S0001. It is correctly scoped as a finite-space theorem.
- AC-005: No special-class, finite-space, or reduction result is substituted for campaign completion. Scope limitation is explicit in proof, contract, and this verdict.
- AC-006: No independent leakage gate was performed. Full actual input exposure is recorded in the companion manifest, including indirect source descriptions read inside the allowed proof and checklist.
- AC-007: This report performs the requested hostile audit of the exact pinned packet. Its pass is version-bound and limited to the stated assertions.
- AC-008: Independent reconstruction was not assigned or performed. Reading and auditing the proof is not proof-blind reconstruction.
- AC-009: Proof versus contract comparison passes; all contract conclusions are covered. Comparison against S0001 establishes only non-completion. No unseen reconstruction was compared.
- AC-010: No promotion decision or inherited promotion evidence is supplied.
- AC-011: Fresh task context and four-file isolation are the independence limits. No different-family or outside-family reviewer claim is made; no other auditor or team history was inspected.
- AC-012: Historical-source files were not read. No older rank-4 or 57/160 result is used or carried over.
- AC-013: No campaign-wide status changes are made. The word PASS here is an audit verdict, not assignment of promotion or production credit. Source disclosures confer no status.
- AC-014: No selectors, observed triples, or output coordinate ranges occur. The analogous local-domain issue is checked: U has dimension three; outside intersections have dimension two; A excludes zero and relations use distinct vectors.
- AC-015: No first-level matrices, transpose pairing, or infinite rearrangement occurs. All sums are finite and their indices explicitly match the counted objects.
- AC-016: No strategy maps, stopping times, freshness, or null fallbacks occur. Functional construction is total, the minimization has a finite nonempty domain, and empty A receives a valid nonzero functional.
- AC-017: No collision or Fourier-energy inequality occurs. No energy term is dropped. Both inside- and outside-hyperplane contributions are included in the actual incidence bound.
- AC-018: Dimension-uniform claims have direct basis/quotient counting proofs for arbitrary d>=3. Boundary arithmetic is illustrative rather than the basis of the proof. No optimizer or mathematical execution is used.
- AC-019: There is no auxiliary counterexample promoted to a game-value conclusion. The deductive five-point example above only tests a possible mistaken converse, which the packet does not claim.
- AC-020: No probabilistic symmetry quotient is used. Quotient-space bijections count actual subspaces and do not replace a joint law by marginal data.
- AC-021: No opponent optimization or unused-coordinate score exists. The relevant zero-functional and empty-domain hazards are expressly handled, not silently included or discarded.
- AC-022: No color identification, conditioning, or replacement selector occurs. Each local indicator uses the same original A under its original law.
- AC-023: No support-changing game perturbation or inactive output label occurs. A and D remain their actual specified subsets; arbitrary H is allowed from the outset.
- AC-024: No policy relaxation or convexified action menu occurs. The minimizing functional is an actual member of a finite deterministic collection; the random-law argument averages already valid pointwise inequalities.
- AC-025: No state symmetry, residual envelope, or symmetry-based computation occurs. Quotient-space enumeration is a proved bijection for the exact counted quantity.
- AC-026: No expected-maximum/centroid transfer, energy normalization, or countable/nonattainment limit occurs. The finite expectation inequality and exact factors T,s,r are verified directly.
- AC-027: No affine-root centering or assumed zero-sum root shifts occurs. Zero-sum statements concern literal vector sums, with their parity consequences proved using an actual linear functional.
- AC-028: No global bit complementation, oriented equation-loss table, balanced-cut quotient, or statewise loss invariance is used. Odd witnesses and every local indicator retain the original subset A. The coefficient is obtained by direct counting and averaging, not complement pairing.

## 4. Exposure and reproducibility limits

Only STATEMENT.md, AUDIT_CHECKLIST.md, PROOF_v1.md, and CONTRACT_v1.md were opened. The first read computed SHA-256 digests and returned their full text. The expected proof, contract, and checklist hashes matched. Administrative directory creation, exclusive output writes, and output hashing were used afterward. No candidate manifest, brief, author notes, grouping file, route/source file, root notes, ledgers, leakage report, other audit, broad listing, team/history query, external URL, or delegation was accessed.

The allowed proof itself names two earlier presentations and a grouping manifest, with hashes and exposure descriptions; the checklist itself names historical failure modes and sources. Those inline descriptions were necessarily visible. They were not followed, treated as premises, or silently omitted from the exposure accounting. This is a proof-informed hostile review, not proof-blind work. The companion input manifest records exact input digests and the output digest of this report. There are no requested corrections to this pinned packet.

<!-- UB007 END SOURCE 31 -->


## Section 32: AUDITS/ODD_SUBSPACE_INCIDENCE_v1/HOSTILE_INPUT_MANIFEST_v1.md

Source bytes: 4271

SHA-256: d3df44a79dbe1a1f7c95a64169eaf1ff435b9b3a29e68b2ffbeaf163a9731ce7

<!-- UB007 BEGIN SOURCE 32 -->
# Hostile audit input manifest v1

Date: 2026-10-08 UTC. Immutable first version; this file and the companion report were created with exclusive-create writes, not replacement writes.

## Assignment and scope

Fresh isolated hostile audit of the exact ODD_SUBSPACE_INCIDENCE_v1 proof and theorem-only contract. Check deterministic outputs, arbitrary-law consequence, all d=3 boundaries, empty sets, nonzero and zero-restricted functionals, line correction, inside/outside counts, exact coefficients, and every r7 checklist item. No mathematical premises admitted. No promotion or outside-family claim.

## Complete file inputs, each read in full

1. STATEMENT.md
   SHA-256 f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
   Role: frozen S0001 target and conventions; baseline context only. The underlying external source was not retrieved.
2. AUDIT_CHECKLIST.md
   SHA-256 5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4
   Role: authorized r7 procedural/failure-mode checklist. Supplied hash matched.
3. CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/PROOF_v1.md
   SHA-256 acfc4a71c37a6a4921b579add582e49b58fd0a25b08f66cdbb580a25dc359811
   Role: submitted proof, fully visible and hostile-reviewed. Supplied hash matched.
4. CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md
   SHA-256 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
   Role: exact theorem outputs to audit. Supplied hash matched.

## Non-file context and indirect exposures

The task supplied the authorized root, these four permitted paths, three expected hashes, review questions, write destinations, and isolation prohibitions. General runtime/tool instructions and the environment/date were visible. No previous conversation history, other mathematical work product, or task-specific mathematical premise was inherited.

The proof itself disclosed these earlier files without this reviewer opening them:
- ROUTES/MULTISCALE_RANGE_AMPLIFICATION/SEARCH_DELIVERABLE_W9_v1.md, Section 3; printed SHA-256 59d2dfaf3fec525df7f362a16ced2ae1de91f460a67e9cb78959f49b148ec944.
- AUDITS/REFINED_DELETION_INCIDENCE_v1/RECONSTRUCTION_v1.md, Section 2; printed SHA-256 175ffabdad91580af860edd251318406965b77439fb7c4050603dc86c9c87695.
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_GROUP_v1/GROUP_MANIFEST_v1.md; printed SHA-256 2ecd748c19053ba032e8e365065aad457a85006d4a22e8435db209007e701fbd.
Their paths, printed hashes, described equivalence, prior scope, and source-exposure narrative were visible only through PROOF Section 7; none was independently verified or used as mathematical authority. The checklist's inline source labels and historical failure-mode statements were likewise visible only as part of the authorized checklist. STATEMENT.md exposed its external source URL and blob identifier without external retrieval.

## Operations and exclusions

The sole input-read shell command ran sha256sum on the four specified inputs and cat on exactly those four files. Subsequent Python performed administrative output directory creation, exclusive creation of the two requested audit files, and SHA-256 hashing of report bytes. No mathematical program, finite enumeration, symbolic manipulation, optimizer, test harness, or other mathematical execution was run. All mathematics in the report was deductive review.

No broad filesystem listing, web access, delegation, team/history inspection, other audit, brief, author record, grouping file, route/source record, root notes, ledger, or leakage artifact was read. Embedded descriptions in permitted files are accounted for above. No independent leakage audit or proof-blind reconstruction is claimed.

## Output

AUDITS/ODD_SUBSPACE_INCIDENCE_v1/HOSTILE_v1.md
SHA-256 480b51a55d8014bfc233ee78c2d8efe24abfc2c3cd2c74eb91c8ac448b4a3a77
Verdict: PASS, no defect found in the exact two pinned mathematical files, restricted to their finite-space deterministic and arbitrary-law statements. No promotion, outside-family status, or frozen-target completion.

AUDITS/ODD_SUBSPACE_INCIDENCE_v1/HOSTILE_INPUT_MANIFEST_v1.md
This manifest cannot contain its own ordinary SHA-256 digest without a circular definition. Its digest is computed after creation and reported with the handoff. No later write is authorized to insert it.

<!-- UB007 END SOURCE 32 -->


## Section 33: AUDITS/ODD_SUBSPACE_INCIDENCE_v1/RECONSTRUCTION_v1.md

Source bytes: 11957

SHA-256: 4f1acb258c26e163647936cf880c8f13e1d35795afb1ce67c49088ae2aa9f3bb

<!-- UB007 BEGIN SOURCE 33 -->
# Independent reconstruction: odd-subspace incidence, v1

## Scope and result

This is a proof-blind reconstruction of every conclusion in the supplied theorem-only contract, for all integers d >= 3 and all subsets A of F_2^d minus {0}, including the arbitrary-law conclusion. All conclusions follow from the elementary arguments below. There is no unresolved gap or additional domain restriction. This document does not evaluate any unseen candidate proof, assign promotion status, or make any graph or game-value claim.

The only existing campaign inputs read were STATEMENT.md, the designated CONTRACT_v1.md, and its BRIEF_v1.md. No author proof, external source, other campaign material, mathematical computation, or delegated mathematical work was used. The contract is the statement to prove, not a premise. The statement baseline's unverified game bounds are not dependencies.

## 1. Definitions and elementary counting facts

Fix d >= 3, V = F_2^d, and A contained in V minus {0}. An odd relation is an odd-cardinality subset of distinct vectors with zero sum. Let N(A) count the three-dimensional linear subspaces U of V for which A intersect U contains an odd relation. A binary line is the set of three nonzero vectors of a two-dimensional linear subspace.

For a hyperplane H, put D = A intersect H and j = |D|; let L(D) count binary lines contained in D. Set

s = 2^(d-3), r = 2^(d-2)-1, k = 2^(d-1)-1,
T = (2^d-1)(2^d-2)(2^d-4)/168.

All vector-space facts used here can be obtained by selecting a maximal independent list: such a list spans; a list of n independent vectors has precisely 2^n distinct binary linear combinations; and an independent list can be extended to a basis by adding vectors outside its span. Thus an n-dimensional binary space has 2^n elements. Quotienting by an m-dimensional subspace reduces dimension by m, as seen by extending its basis. Subspaces containing a fixed subspace correspond bijectively to subspaces of the quotient, by image and inverse image. We use these elementary facts explicitly below.

An ordered independent triple in V can be selected in (2^d-1)(2^d-2)(2^d-4) ways: exclude respectively the span of zero, one, and two previously selected independent vectors. Each triple spans exactly one three-dimensional subspace. Each such subspace has (8-1)(8-2)(8-4) = 168 ordered bases. Dividing proves that the number of three-dimensional subspaces is exactly T. Consequently 0 <= N(A) <= T.

Every hyperplane has 2^(d-1) elements, so 0 <= j <= k.

## 2. Odd relations in dimension three

In any subset of a three-dimensional binary space that omits zero, an odd relation exists if and only if a binary line is contained in the subset.

One direction is immediate: the nonzero vectors of a two-dimensional space are a, b, a+b, whose sum is zero. For the converse, choose an odd relation R of smallest cardinality. It has no nonempty proper zero-sum subset S: if |S| is odd, S is a smaller odd relation; if |S| is even, R minus S is a smaller nonempty odd relation. Therefore every proper subset of R is linearly independent. Indeed, any dependence over F_2 is a nonempty zero-sum subset. Deleting one vector from R leaves an independent set of size |R|-1 in a space of dimension three. Hence |R| <= 4. Its size is odd and cannot be one because zero is excluded, so |R| = 3. Three distinct nonzero vectors summing to zero are exactly a binary line.

## 3. Hyperplane incidence bound

Fix any hyperplane H. No minimizing property is imposed. Choose a nonzero linear functional f with H = ker(f): choose a basis of H, extend it by one vector, assign f the value zero on the former basis and one on the added vector, and extend linearly.

Every three-dimensional U not contained in H meets H in a two-dimensional subspace W. To see this, f restricted to U is nonzero; choose u in U with f(u)=1 and express U as its kernel plus the one-dimensional span of u. Thus its kernel has dimension two.

If A intersect U contains an odd relation, that relation must contain a vector of H. Otherwise each of its odd number of terms has f-value one, so its sum has f-value one and cannot be zero. Therefore every such U counted by N(A) and not contained in H satisfies D intersect W nonempty.

For each fixed two-dimensional W contained in H, exactly s three-dimensional U satisfy U intersect H = W. In V/W these U correspond to one-dimensional subspaces outside H/W. Over F_2 each one-dimensional subspace has a unique nonzero vector. There are 2^(d-2)-2^(d-3) = s vectors outside H/W. This proves the count, including d=3.

Count the two-dimensional subspaces W of H meeting D. Put m_W = |D intersect W|, which is one of 0, 1, 2, 3. Directly for these four possibilities,

1_{m_W > 0} = m_W - binom(m_W,2) + 1_{m_W=3}.

Each nonzero a in D belongs to exactly r two-dimensional subspaces of H. Such subspaces correspond to the one-dimensional subspaces of H/span(a), of which there are 2^(d-2)-1 = r. Each unordered pair of distinct members of D spans a unique two-dimensional subspace of H, since distinct nonzero vectors over F_2 are independent. Finally m_W=3 holds exactly when the binary line W minus {0} is contained in D. Summing the displayed identity gives

#{W <= H: dim W=2, D intersect W nonempty}
= rj - binom(j,2) + L(D).

It follows that the number of relevant U not contained in H is at most

s r j - s binom(j,2) + s L(D).

For U contained in H, Section 2 shows that every U counted by N(A) contains a binary line of D. A fixed binary line spans a two-dimensional W contained in H. Three-dimensional U contained in H and containing W correspond to one-dimensional subspaces of H/W, and their number is 2^(d-3)-1 = s-1. This remains zero when d=3. Counting incidences with such lines, which can only overcount these U, bounds their number by (s-1)L(D).

Adding the two disjoint cases proves, for every H,

N(A) <= s r j - s binom(j,2) + (2s-1)L(D).                 (1)

## 4. Line bound and its integer improvement

Each binary line in D uses three unordered pairs from D. A pair of distinct nonzero vectors determines its line uniquely, so these sets of pairs are disjoint for distinct lines. Thus

3 L(D) <= binom(j,2),
L(D) <= floor(j(j-1)/6).                                (2)

If equality 3 L(D) = binom(j,2) holds, every pair of distinct vectors x,y in D has x+y in D. It follows that D union {0} is closed under addition: pairs involving zero are immediate, equal pairs sum to zero, and distinct nonzero pairs were just covered. Scalar closure over F_2 is automatic. Hence D union {0} is a linear subspace. Its size j+1 must be a power of two, by the elementary basis count in Section 1.

Define lambda(0)=0. For j>=1 define

lambda(j) = floor(j(j-1)/6) - epsilon(j),

where epsilon(j)=1 precisely when 6 divides j(j-1) and j+1 is not a power of two, and otherwise epsilon(j)=0. When epsilon(j)=1, equality in (2)'s unrounded bound would imply that j+1 is a power of two, a contradiction. Since L(D) is an integer and j(j-1)/6 is then an integer, its bound improves by at least one. In all other cases (2) suffices. For j=0 the line count is zero. Therefore in every case

L(D) <= lambda(j) <= floor(j(j-1)/6).                    (3)

The stipulated boundary values follow directly: j=0,1,2 give zero; j=3 gives floor(6/6)=1 with epsilon=0 because 4 is a power of two; j=4 gives 12/6-1=1; and j=9 gives 72/6-1=11 because 10 is not a power of two. These evaluations of lambda do not assert that every listed j occurs in every dimension.

Since s>=1, the coefficient 2s-1 in (1) is positive. Substitute (3) into (1), and combine with N(A)<=T, to obtain

N(A) <= B_d(j)
= min{T, s r j - s binom(j,2) + (2s-1)lambda(j)}.

Alternatively use L(D)<=binom(j,2)/3 in (1). The coefficient of binom(j,2) becomes -s+(2s-1)/3 = -(s+1)/3, proving

N(A) <= s r j - ((s+1)/3)binom(j,2) <= s r j.           (4)

The last inequality uses binom(j,2)>=0. This establishes all deterministic bounds for arbitrary hyperplanes.

## 5. The minimum tau and absence of odd relations

Define tau(A) as the minimum of |A intersect ker(f)| over nonzero linear functionals f:V->F_2. Every such kernel is a hyperplane, and every hyperplane is such a kernel by the basis construction in Section 3. In standard coordinates, every functional has the form f(x)=sum_i t_i x_i, with t_i=f(e_i); it is nonzero exactly when the coordinate vector t is nonzero. This proves both alternative descriptions of the minimum.

There are finitely many such functionals and at least one, so the minimum is attained. Every intersection size lies between zero and k. Taking a minimizing hyperplane in the already proved bounds gives

0 <= tau(A) <= k,
N(A) <= B_d(tau(A)),
N(A) <= s r tau(A).

If tau(A)=0, there is a nonzero f with f(a)=1 for all a in A. Applying f to the sum of an odd number of distinct members of A gives one, so A has no odd relation.

Conversely, suppose A has no odd relation. For A empty, every hyperplane intersection is empty, so tau(A)=0. For A nonempty, define a map h on span(A) as follows: represent v as the sum of a subset S of A, and set h(v)=|S| modulo two. This is well-defined. If S and S' represent the same vector, their symmetric difference is a zero-sum subset of A; it has even size because odd relations were excluded. Thus |S| and |S'| have the same parity. The symmetric difference of representations represents their vector sum, which also shows that h is additive, hence linear over F_2. For every a in A, h(a)=1. Extend a basis of span(A) to a basis of V and extend h linearly, assigning arbitrary values, for example zero, on the additional basis vectors. The resulting f is nonzero because A is nonempty and f(a)=1. Its kernel misses A, so tau(A)=0. This proves the claimed equivalence in all cases.

## 6. Arbitrary probability laws

Let A have any probability law on the finite set of subsets of V minus {0}, and let p in [0,1]. Assume that for every three-dimensional U the probability that A intersect U has an odd relation, under this same law, is at least p. For each U let I_U(A) be the indicator of that event. Pointwise N(A)=sum_U I_U(A). Finite additivity of expectation and the exact subspace count give

E[N(A)] = sum_U P(I_U(A)=1) >= p T.

The pointwise deterministic bound in Section 5 gives E[N(A)] <= s r E[tau(A)]. Since d>=3 implies s>=1 and r>=1, division is legitimate, and

E[tau(A)] >= p T/(s r).

Use 2^d-2=2(2^(d-1)-1) and 2^d-4=4r to simplify:

T = (2^d-1)(2^(d-1)-1)r/21,
E[tau(A)] >= p(2^d-1)(2^(d-1)-1)/(21*2^(d-3)).

For d=3 the coefficient is 7*3/21=1; for d=4 it is 15*7/42=5/2. No independence, symmetry, graph realization, or support assumption was used. All random variables are bounded functions on a finite sample set, so there is no integrability or measurability qualification.

## 7. Dependencies, exposure, and limits

The proof is self-contained apart from elementary definitions of finite-dimensional binary vector spaces, integers, subsets, and finite probability laws; the needed counting and structural facts are proved above. No numerical experiment or mathematical software execution was performed. Administrative shell/Python usage only read the three admissible inputs, calculated cryptographic hashes, and created these two versioned deliverables exclusively.

Exact input SHA-256 hashes:

- STATEMENT.md: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md: 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/BRIEF_v1.md: 7254c8b9f3c8c4f560fecb8a85cdea6556023456d004c06de8084aea2cc7f2f0

The companion input manifest records non-file exposure and the hash of this reconstruction. The exact hash of the manifest itself is supplied separately in the completion report, avoiding a self-referential hash requirement. This work proves the specified incidence contract only; it does not settle the frozen Levine-game conjecture.

<!-- UB007 END SOURCE 33 -->


## Section 34: AUDITS/ODD_SUBSPACE_INCIDENCE_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md

Source bytes: 3626

SHA-256: b24d9d5f0e83c8f6cf432987657a043f0005809cc7dc860d8ac2d72ea2f9f2c4

<!-- UB007 BEGIN SOURCE 34 -->
# Independent reconstruction input/exposure manifest, v1

## Assignment and isolation

The commissioning parent assigned a fresh proof-blind reconstruction of the entire ODD_SUBSPACE_INCIDENCE_v1 theorem-only contract, forbidding all other existing campaign files, external sources, delegation, and mathematical execution. The exact parent-specified contract and brief hashes match the bytes read. No prior mathematical premises or prior candidate/gate results were supplied or relied upon.

Only the three files listed below were read as existing campaign inputs. They were read in a single cat invocation, with SHA-256 calculated by sha256sum in that same administrative command. No broad directory listing, author proof, author manifest, source grouping, route, audit, checklist, ledger, notes, team/history, or other contract was inspected.

## Complete file-input inventory (SHA-256)

- STATEMENT.md — f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md — 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/BRIEF_v1.md — 7254c8b9f3c8c4f560fecb8a85cdea6556023456d004c06de8084aea2cc7f2f0

All paths are relative to /workspace/scratch/460af07d77b1/levine_campaign.

## Complete non-file exposure inventory

- System/developer instructions governing tool use, communication, safety, and agent operation; these contained no theorem-specific mathematical premise.
- The environment context identifying the working directory, shell, date, timezone, network restrictions, and filesystem permissions; no mathematical content.
- The commissioning parent's task message naming the three admissible inputs, two expected input hashes, required immutable output destinations, proof-blind restrictions, full-domain proof obligation, and reporting instructions. It supplied no mathematical premise beyond identifying the target packet.
- Automatic current-time reminders; no mathematical content.
- Administrative command output containing the complete text of the three listed inputs and their hashes, plus execution metadata.
- An outbound progress message to the parent stating the independently found incidence approach. No mathematical feedback or new premise was received from the parent before creation of these deliverables.
- This worker's own independently generated proof and administrative output writes/hash calculations.

No web, external mathematical source, delegated agent, mathematical execution, or unseen candidate content was consulted. The statement baseline includes a public source URL and game-value background bounds, but that source was not retrieved and those bounds were not used.

## Outputs and creation protocol

Both deliverables were created using exclusive-create mode, so a pre-existing version would cause creation to fail rather than be overwritten. They are marked read-only after successful creation. Corrections, if needed, require new versioned files.

- AUDITS/ODD_SUBSPACE_INCIDENCE_v1/RECONSTRUCTION_v1.md — SHA-256: 4f1acb258c26e163647936cf880c8f13e1d35795afb1ce67c49088ae2aa9f3bb
- AUDITS/ODD_SUBSPACE_INCIDENCE_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md — its exact SHA-256 is calculated after final creation and supplied in the separate completion report; a file cannot practically contain its own exact content hash.

The reconstruction covers every contract conclusion for every stated domain without additional hypotheses. It records no remaining proof gap, makes no verdict about an unseen candidate proof, and asserts no promotion or outside-family result.

<!-- UB007 END SOURCE 34 -->


## Section 35: AUDITS/ODD_SUBSPACE_INCIDENCE_v1/COMPARISON_v1.md

Source bytes: 14355

SHA-256: 3a70e4f645b42093f5e768d92ddd779ef40b7aee15a0780be4adf48c3dfc4089

<!-- UB007 BEGIN SOURCE 35 -->
# Odd-subspace incidence: exact-version comparison v1

Date: 2026-10-08 UTC.

## Verdict and scope

PASS under PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md for the exact candidate proof, theorem-only contract, and independent reconstruction identified by the SHA-256 inventory below. The reconstruction is mathematically correct and establishes every contract conclusion over its entire stated domain. The author argument also establishes that contract, and both use the same central direct hyperplane-incidence mechanism. Their differing local proofs and incidence bookkeeping are equivalent reorganizations under the amendment, not failures.

This is a comparison verdict only. It assigns no promotion, inherited gate, independent-novelty or outside-family credit; it does not validate unseen source or grouping files, and does not conclude the frozen Levine-game target. No mathematical premise was admitted. A changed byte sequence requires a fresh applicable assessment.

## Complete hypothesis, object, and quantifier correspondence

The contract's definitions and domain map to the author's Complete theorem and Sections 1–5 and the reconstruction's Sections 1–6 as follows.

1. The integer d is arbitrary with d>=3, and V is exactly F_2^d in all three documents. No dimension-four restriction is introduced. A ranges over every subset of V minus {0}. V is finite; A is not assumed to come from a graph, strategy, support family, or random construction.
2. An odd relation is a subset of distinct vectors of odd cardinality whose sum is zero. This excludes multiplicity and includes the requirement that all its members belong to the relevant restriction A intersect U. Neither proof changes this event. U ranges over all three-dimensional linear subspaces of V; N(A) is their event count, not a number of lines, witnesses, or independent samples.
3. A binary line is the three nonzero points of a two-dimensional linear subspace W. Both proofs correctly move between W and its nonzero points because D excludes zero. H is an arbitrary hyperplane at the incidence step, D=A intersect H, j=|D|, and L(D) counts complete binary lines in D. No minimality is needed or used until the later specialization to tau.
4. Both use exactly s=2^(d-3), r=2^(d-2)-1, k=2^(d-1)-1, and T=(2^d-1)(2^d-2)(2^d-4)/168. A hyperplane has k nonzero points, giving 0<=j<=k. T counts all three-spaces, not a normalized density. All coefficients and the total-space cap are identical.
5. Lambda is defined on all nonnegative integers with a separate zero case. For j>=1 the same epsilon is subtracted only when 6 divides j(j-1) and j+1 is not a power of two. The displayed values at 0,1,2,3,4,9 match. Evaluating lambda outside 0<=j<=k does not assert that such a j occurs in that H. B_d uses precisely the minimum of T and the corrected polynomial on 0<=j<=k.
6. Tau minimizes |A intersect ker(f)| over every nonzero linear f:V->F_2. Both proofs establish equality with minimization over all hyperplanes and over every nonzero coordinate vector t. They never use a zero global functional as an admissible minimizer. The minimizer exists because the index set is finite and nonempty. A restriction f|_U may be zero only in the separately handled U contained in H case.
7. In the probabilistic statement A has any law on the finite set of subsets of V minus {0}, p is any real in [0,1], and the lower probability bound is required separately for every three-space U under this same law. Both proofs preserve the order: choose d and a law satisfying all local bounds, apply deterministic inequalities pointwise, and then take expectations. There is no exchange with a supremum, random reorientation, conditioning, independence assumption, or change of law.

## Reconstruction correctness and dependency-by-dependency comparison

### Elementary structure and the total count

Author Sections 1, 2, 4 and reconstruction Sections 1, 3, 5 supply the needed finite binary-space facts: basis expansions, quotient dimensions, image/inverse-image correspondence, and the kernel description of a hyperplane. Counting ordered independent triples and dividing by the 168 ordered bases of each three-space proves T exactly. Counting vectors in H proves the domain bound. These are self-contained elementary steps, not imported lemmas.

### Local odd relation if and only if a complete line

Author Section 1 exhausts possible odd sizes 1,3,5,7 among the seven nonzero points. Size one is impossible; size three is precisely a line; size five would leave a distinct complementary pair of sum zero because the sum of all seven points is zero; size seven contains a line. Each step is correct.

Reconstruction Section 2 instead chooses an odd relation R of minimal cardinality. A proper nonempty zero-sum subset of odd size contradicts minimality directly; one of even size leaves a smaller nonempty odd zero-sum complement. Thus every proper subset of R is independent. Deleting one vector gives |R|-1<=3, so the odd size, excluding one, must be three. This is valid even when the original restriction contains five or seven points: R is the chosen witness, not necessarily the whole restriction. Conversely a complete line is an odd zero-sum witness.

These arguments prove exactly the same deterministic equivalence for exactly the same three-space restriction. They differ in exhaustive presentation versus minimal dependent witness, not in the intermediate fact or central mechanism. The amendment expressly permits equivalent local reorganizations; no failure is warranted here.

### Arbitrary-hyperplane outside count

Author Section 2 and reconstruction Section 3 both construct f with H=ker(f). For U not contained in H, f|_U is nonzero and its kernel W=U intersect H has dimension two. Applying f to an odd zero-sum witness shows that an odd positive number of its terms lies in H; the reconstruction uses the equivalent contradiction if none lies there. Hence W meets D. This is a necessary condition only, used in the upper-bound direction.

For any W of dimension two in H, extensions U intersecting H exactly in W correspond to the one-dimensional quotient subspaces of V/W outside H/W. Binary one-dimensional spaces have a unique nonzero vector, giving exactly 2^(d-2)-2^(d-3)=s extensions. Different intersections W partition the outside U, so the bound sM has no undercounting risk.

The author introduces n_m for lines with m selected points, obtaining rj=n_1+2n_2+3n_3, binom(j,2)=n_2+3n_3, L=n_3. The reconstruction sums the identity 1_{m>0}=m-binom(m,2)+1_{m=3}, valid for m=0,1,2,3. Term by term these are the identical selected-point and selected-pair counts. Each point belongs to r lines by quotienting H by its span; each pair determines a unique line. Both obtain M=rj-binom(j,2)+L(D).

### Inside count and main inequality

For U contained in H, both use the proved local equivalence to obtain a complete line in D. Each such line is contained in s-1 three-spaces of H, by quotienting H by its two-dimensional span. Multiple complete lines in one U cause harmless overcounting. The count is zero when d=3, correctly covering a two-dimensional H. Adding the disjoint inside and outside classes gives in both arguments

N(A)<=sM+(s-1)L(D)=srj-s binom(j,2)+(2s-1)L(D).

The author's alternative form srj-s n_2-(s+1)n_3 follows by the two displayed incidence identities. It is algebraically the same bound, not an additional assumption or a genuinely different central claim. This shared direct outside/inside incidence decomposition is the central mechanism.

### Closure correction and deterministic consequences

Author Section 3 and reconstruction Section 4 count three pairs per complete line and use uniqueness of the line through a pair. Therefore 3L<=binom(j,2). If equality holds, every distinct pair x,y in D has x+y in D; after adding zero, equal and zero summands are also covered. D union {0} is a binary subspace, so j+1 is a power of two. When the unrounded pair bound is integral and this power-of-two condition fails, integrality improves it by one. The separate j=0 case is handled correctly. No converse equality/attainability claim is required or made. The author additionally checks nonnegativity of the corrected formula; there is no unmatched contract obligation arising from that explanatory check.

Because 2s-1>0, substituting lambda preserves the upper-bound direction. Combining with N<=T gives B_d. Substituting L<=binom(j,2)/3 yields the exact coefficient -(s+1)/3, and nonnegativity of binom(j,2) yields N<=srj. No sign reversal or dropped domain occurs.

### Nonzero-functional interface and global zero boundary

Author Section 4 and reconstruction Section 5 prove both directions of the hyperplane/kernel equivalence and the coordinate-vector representation of each functional. Finite minimization gives 0<=tau<=k. Substitution of a minimizing H into the bounds already proved for every H gives N<=B_d(tau) and N<=sr tau. The author does not separately display the B_d(tau) specialization, but its proved arbitrary-H inequality and attained minimum establish it immediately, with no further lemma or compatibility condition. This is an explicit verified specialization, not an unproved required step.

For tau=0 a nonzero functional equals one on every a in A, excluding every global odd relation. Conversely, if no global odd relation exists, assigning to a vector in span(A) the parity of a subset representation is well-defined: symmetric differences of representations are zero-sum subsets and must have even size. The same symmetric-difference identity gives additivity. Extending this functional to V preserves value one on nonempty A, hence nonzeroness. Empty A is treated separately in both proofs. This establishes the full global equivalence, without asserting that every global odd relation is contained in a three-space.

### Arbitrary-law consequence and boundaries

Author Section 5 and reconstruction Section 6 use identical indicator variables I_U for the unchanged local event. Pointwise N=sum_U I_U, so finite linearity gives E[N]>=pT. Pointwise N<=sr tau gives E[N]<=sr E[tau]. Every random variable is bounded on a finite set. Since s,r>=1 for d>=3, division is valid. Simplifying T/(sr) gives exactly (2^d-1)(2^(d-1)-1)/(21*2^(d-3)), hence E[tau]>=p at d=3 and >=5p/2 at d=4. The endpoints p=0,1 require no different argument.

Author Section 6 additionally checks the small-dimensional deterministic coefficients and compares the exact mean coefficient with (2^d-1)/6. These explanatory calculations are correct by substitution: the difference is (2^d-1)(s-2)/(42s). They do not replace the contract coefficient or impose a new hypothesis. The reconstruction proves the exact coefficient, so its omission of this optional comparison is no mismatch.

## Output and dependency accounting

Every contract output has been accounted for: exact total count T; the arbitrary-H incidence bound and j range; lambda and its listed values; B_d and the quadratic and linear relaxations; all three tau descriptions and its range; both minimized bounds; both directions of the global zero boundary; the arbitrary-law exact coefficient and its d=3,4 values. There is no missing claim, weakening, added hypothesis, or required unproved step.

The dependency graph is: elementary binary-space facts feed T and incidence counts; local odd/line equivalence feeds the inside count; quotient extensions and selected-pair bookkeeping feed the outside count; those two counts feed the main inequality; pair uniqueness and equality closure feed lambda; main inequality, lambda and T feed B_d; the pair relaxation feeds N<=srj; the nonzero-functional interface permits minimization; indicator linearity and pointwise minimization feed the mean bound. The global zero-boundary equivalence has its own parity-extension proof and is not silently inferred from N=0. Every node needed for the contract is proved internally in each argument.

Author Section 7 and its manifest name source presentations, source manifests, and a grouping artifact. Their paths, hashes, and historical descriptions were exposed as text in the allowed inputs only. They are bookkeeping provenance, not mathematical premises; none was opened or independently verified. This comparison adjudicates equivalence between the current author proof and current reconstruction. It does not independently certify the unseen historical presentations or alter their group manifest. The amendment governs the equivalence standard used here; it does not cure mathematical gaps, and none was found in these checked arguments.

## Frozen-statement boundary

STATEMENT.md defines V_2 using all deterministic measurable strategies on infinite sign sequences and requires a universal 7/20 upper bound plus an explicit lower witness. The compared theorem concerns finite binary subspace incidence and arbitrary finite-set probability laws. Neither proof supplies the missing bridge to that game or either target proof obligation. This comparison PASS is therefore not a proof or refutation of V_2=7/20 and does not change the campaign baseline.

## Exact input bindings

- STATEMENT.md
  SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
- PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md
  SHA-256: bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/PROOF_v1.md
  SHA-256: acfc4a71c37a6a4921b579add582e49b58fd0a25b08f66cdbb580a25dc359811
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md
  SHA-256: 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/BRIEF_v1.md
  SHA-256: 7254c8b9f3c8c4f560fecb8a85cdea6556023456d004c06de8084aea2cc7f2f0
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/AUTHOR_INPUT_MANIFEST_v1.md
  SHA-256: fb0590ca2b7e4e996a2d5e7fc25b4c8a2feee6fd8987f106046e69cde72fd26c
- AUDITS/ODD_SUBSPACE_INCIDENCE_v1/RECONSTRUCTION_v1.md
  SHA-256: 4f1acb258c26e163647936cf880c8f13e1d35795afb1ce67c49088ae2aa9f3bb
- AUDITS/ODD_SUBSPACE_INCIDENCE_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
  SHA-256: b24d9d5f0e83c8f6cf432987657a043f0005809cc7dc860d8ac2d72ea2f9f2c4

All eight input files were read only within the allowlist. The two reconstruction digests match the commissioning values exactly. The companion manifest records complete exposures and creation details.

<!-- UB007 END SOURCE 35 -->


## Section 36: AUDITS/ODD_SUBSPACE_INCIDENCE_v1/COMPARISON_INPUT_MANIFEST_v1.md

Source bytes: 5197

SHA-256: a3d2727b313149d0abdfe8829a7da143c1df8a94a5cf24c522dfac0dbf1493d3

<!-- UB007 BEGIN SOURCE 36 -->
# Comparison input and exposure manifest v1

Date: 2026-10-08 UTC. Exact packet: ODD_SUBSPACE_INCIDENCE_v1.

## Isolation and complete input inventory

The commissioning parent authorized only the following eight existing campaign files. No premises were admitted. The complete byte digests were calculated with SHA-256 and rechecked administratively during artifact creation. The two supplied reconstruction hashes matched exactly.

- STATEMENT.md
  SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
- PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md
  SHA-256: bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/PROOF_v1.md
  SHA-256: acfc4a71c37a6a4921b579add582e49b58fd0a25b08f66cdbb580a25dc359811
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/CONTRACT_v1.md
  SHA-256: 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/BRIEF_v1.md
  SHA-256: 7254c8b9f3c8c4f560fecb8a85cdea6556023456d004c06de8084aea2cc7f2f0
- CANDIDATES/ODD_SUBSPACE_INCIDENCE_v1/AUTHOR_INPUT_MANIFEST_v1.md
  SHA-256: fb0590ca2b7e4e996a2d5e7fc25b4c8a2feee6fd8987f106046e69cde72fd26c
- AUDITS/ODD_SUBSPACE_INCIDENCE_v1/RECONSTRUCTION_v1.md
  SHA-256: 4f1acb258c26e163647936cf880c8f13e1d35795afb1ce67c49088ae2aa9f3bb
- AUDITS/ODD_SUBSPACE_INCIDENCE_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
  SHA-256: b24d9d5f0e83c8f6cf432987657a043f0005809cc7dc860d8ac2d72ea2f9f2c4

All paths are relative to /workspace/scratch/460af07d77b1/levine_campaign.

## Complete exposure record

- System/developer instructions, tool schemas, environment context, and automatic current-time reminders were visible. They provided operational guidance and no theorem-specific mathematical premise.
- The commissioning parent supplied the eight-file allowlist, exact reconstruction and reconstruction-manifest hashes, comparison and equivalence obligations, forbidden sources/actions, exclusive output paths, and reporting requirements. No earlier thread, team history, other worker report, audit verdict, or mathematical premise was supplied.
- The first administrative cat read all eight allowed files. Its displayed tool output was truncated in the candidate packet region. A second command reread the complete contract, brief, and author manifest, and computed all eight input hashes. A sed request beyond the proof's end returned no text; a tail request then recovered the final proof section and source-bookkeeping text. These were reads of the same allowed file only. All substantive text of the eight inputs was available across those outputs.
- References to source proofs, production brief, historical reconstruction, source manifests, grouping records, and their hashes/status descriptions appeared inside allowed files. This is indirect textual exposure, fully acknowledged; none of those referenced files or URLs was followed, opened, verified, or admitted as a mathematical premise. The statement's public source URL and unverified game bounds were similarly not used as dependencies.
- One outbound parent progress message reported that the reconstruction is correct on the full contract domain, identified the equivalent local proof variants and shared incidence mechanism, and announced the intended version-bound PASS without game conclusion. No reply supplying mathematical information was consumed before these artifacts were written.
- The comparator's own analytic reasoning and the administrative read/hash/write outputs are the remaining exposure. No web access, delegation, mathematical program execution, symbolic arithmetic, enumeration, simulation, solver, broad directory listing, team/history access, forbidden audit, source/group file, route, ledger, notes, or unlisted campaign-file read occurred.

## Execution and immutability

Shell commands performed only exact-path text reads and cryptographic hashing. Python was used only for exact-path reading for SHA-256, digest comparisons, text assembly, exclusive-create writes, read-only permissions on the two newly created outputs, and output hashing. No mathematical computation was delegated to an execution tool. Mathematical validation and coefficient checks were analytical.

Each output was opened in exclusive-create mode; a pre-existing version would cause failure rather than overwrite. Each was set read-only after creation. No other campaign artifact was written or modified. These outputs are frozen; corrections require a new version.

## Outputs

- AUDITS/ODD_SUBSPACE_INCIDENCE_v1/COMPARISON_v1.md
  SHA-256: 3a70e4f645b42093f5e768d92ddd779ef40b7aee15a0780be4adf48c3dfc4089
- AUDITS/ODD_SUBSPACE_INCIDENCE_v1/COMPARISON_INPUT_MANIFEST_v1.md
  This manifest's exact SHA-256 is reported separately in the completion message, avoiding a self-referential digest.

## Result and limits

The exact-version comparison is PASS under the named user amendment. The reconstruction and candidate establish the full contract with equivalent central incidence mechanisms and no admitted mathematical premise. This result carries no promotion, gate inheritance, outside-family or independent-novelty claim, source/group certification, or Levine-game conclusion.

<!-- UB007 END SOURCE 36 -->


## Section 37: CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/CONTRACT_v1.md

Source bytes: 3296

SHA-256: 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7

<!-- UB007 BEGIN SOURCE 37 -->
# Theorem contract: full-labelled finite graphs

Version 1. Candidate theorem statement only. All logarithms are natural.

## Domain and definitions

Let d>=1 be an integer, N=2^d, q=N-1, A=F_2^d\{0}, and V any finite vertex set. For each a in A there is exactly one labelled oriented edge with ordered distinct endpoints (u_a,v_a) in V. Different labels may share an unordered endpoint pair. Orientations are arbitrary and fixed. Degrees and counts of edges include multiplicity. Isolated vertices are allowed.

Let (e_v)_{v in V} be independent fair F_2 bits. For every row x in the full space F_2^d, including zero, put

    L_e(x)=sum_{a in A}1{e_{u_a}=a dot x and e_{v_a}=1+a dot x},
    delta_e=min_{x in F_2^d}L_e(x).

Bit operations use F_2. E delta always means expectation of this realized minimum under the uniform distribution on all vertex-bit patterns. It is not a minimum of expectations.

For any fixed H subset V, selected independently of the random bits, let B, C, and M count edges with respectively two, one, and zero endpoints in H; thus B+C+M=q. Let S be the set of the C labels on crossing edges. Let D_v for v outside H be its degree after deleting only the B internal edges, equivalently its original degree. Set

    T=sum_{v outside H}D_v^2,
    W(S)=max_{t in F_2^d}|{a in S:a dot t=1}|,
    D(S)=|S|-W(S).

In particular W(empty)=D(empty)=0. For real z define z_+=max(z,0).

A graph is simple if at most one labelled edge has any given unordered endpoint pair. It is k-degenerate with multiplicities if every nonempty induced subgraph has a vertex of degree at most k within that subgraph, counting parallel edges separately.

## Universal fixed-set bound

For every object in the domain and every fixed H as defined above,

    E delta >= [M+D(S)]/4-sqrt(T log N/2)
             >= [M+(C-N/2)_+]/4-sqrt(T log N/2)
             >= (q-1)/8-B/4-sqrt(T log N/2).

These statements include T=0, empty H or S, repeated restricted row words, and all d>=1.

## Necessary core for low expectation

For every such object, E delta<q/20 implies, for every fixed H,

    B+sqrt(8T log N)>3q/10-1/2.

Define deterministically

    H_400={v in V:deg_G(v)>q/(400 log N)},
    B_400=|{a in A:u_a in H_400 and v_a in H_400}|.

Always |H_400|<800 log N. If E delta<q/20 then B_400>q/10-1/2. If r>0 and E delta<=q/20-r then B_400>=q/10-1/2+4r. These are necessary conditions, not sufficient ones. The core-edge counts include multiplicity.

## Simple-graph conclusions

Every simple object in this domain, with no degeneracy or maximum-degree hypothesis, satisfies E delta>=q/20 whenever d>=32. In every d>=1, it satisfies

    E delta>=q/20-(2^31-1)/20.

## Fixed-degeneracy conclusion

For each integer k>=1, every object in the domain that is k-degenerate with multiplicities satisfies, in every d>=1,

    E delta>=q/20-C(k),
    C(k)=200k[log(8000k)-1]+3/20.

This includes the usual k-degenerate simple graphs. For multigraphs, degeneracy of the underlying simple support alone is not the stated hypothesis.

## Boundary

These are finite-object claims. They assert neither the q/20 bound for unrestricted loopless multigraphs nor a correspondence to an infinite game. They confer no audit or promotion status. No expression involving log N in this contract is asserted for d=0.

<!-- UB007 END SOURCE 37 -->


## Section 38: CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/PROOF_v1.md

Source bytes: 17016

SHA-256: 50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823

<!-- UB007 BEGIN SOURCE 38 -->
# Heavy-core concentration for full-labelled finite graphs

Version 1. 2026-10-08 UTC. Candidate finite-object packet; no audit, promotion, gate inheritance, or claim about an infinite game. Frozen on delivery. The candidate search source is exposed guidance, not a mathematical premise. All mathematical ingredients used in this proof are established below.

## 1. Objects, probability law, and theorem

Let d be any integer at least 1, let N=2^d and q=N-1, and let A=F_2^d\{0}. All logarithms are natural. Let V be a finite set. For each a in A choose an ordered pair (u_a,v_a) of distinct elements of V. This is a loopless oriented multigraph with exactly one edge of each nonzero label a. Different labels can have the same unordered endpoint pair; orientations are arbitrary and fixed. Degrees and edge counts always count multiplicity. Vertices with no incident edge are allowed.

Give every vertex v an independent uniform bit e_v in F_2. For every x in the entire ambient space F_2^d, including zero, define

    L_e(x) = sum_{a in A} 1{e_{u_a}=a dot x and e_{v_a}=1+a dot x},
    delta_e = min_{x in F_2^d} L_e(x).

Dot products and bit expressions are over F_2; counts, distances, and inequalities are real or integer expressions as appropriate. Every expectation below is under the original uniform law on all 2^{|V|} vertex-bit patterns. The minimum defining delta is taken separately for each realized pattern, before expectation.

For a fixed deterministic H subset V, let B be the number of edges with both endpoints in H, C the number with exactly one endpoint in H, and M the number with neither endpoint in H. Thus B+C+M=q. Let S subset A be the labels of the C crossing edges. Delete only the B internal edges. For v outside H, let D_v be its degree in this retained graph; equivalently D_v=deg_G(v). Define

    T = sum_{v outside H} D_v^2,
    W(S) = max_{t in F_2^d} |{a in S: a dot t=1}|,
    D(S) = |S|-W(S).

For the empty set S, these definitions give W(S)=D(S)=0. For any real r write r_+=max(r,0).

The following conclusions hold.

1. For every such fixed H,

    E delta >= [M+D(S)]/4 - sqrt(T log N/2)
             >= [M+(C-N/2)_+]/4 - sqrt(T log N/2)
             >= (q-1)/8 - B/4 - sqrt(T log N/2).                (1)

2. If E delta<q/20, every fixed H satisfies

    B+sqrt(8T log N)>3q/10-1/2.                               (2)

In particular, the graph-determined set

    H_400={v in V: deg_G(v)>q/(400 log N)}

has fewer than 800 log N vertices and spans more than q/10-1/2 edges. The spanned-edge count includes all parallel labels. More quantitatively, if E delta<=q/20-r with r>0, H_400 spans at least q/10-1/2+4r edges.

3. If the graph is simple, meaning no two labelled edges have the same unordered pair of endpoints, then E delta>=q/20 for every d>=32. For every d>=1 such a simple graph satisfies

    E delta >= q/20-(2^31-1)/20.                              (3)

4. Let k>=1 be an integer. If every nonempty induced subgraph has a vertex whose degree within it, counting parallel edges, is at most k, then in every d>=1,

    E delta >= q/20-C(k),
    C(k)=200k[log(8000k)-1]+3/20.                             (4)

This includes simple k-degenerate graphs and also multigraphs with this multiplicity-counting degeneracy. Degeneracy of the simple support alone does not meet the hypothesis for a multigraph.

No conclusion E delta>=q/20 is asserted for all loopless multigraphs. No game bridge is asserted.

## 2. Conditioning and exact crossing-label mean

Fix H before sampling any vertex bits. It may depend on the deterministic graph, labels, and orientations. Let L'_e(x) be the loss after deleting the B edges internal to H and let delta'_e=min_x L'_e(x). Every summand deleted is nonnegative, so, for each e and x,

    L_e(x)>=L'_e(x), and consequently delta_e>=delta'_e.       (5)

Condition on the complete heavy-bit vector h=(e_v)_{v in H}. For any specified h and light-bit vector l, the original product probability of (h,l) is 2^{-|H|}2^{-|V\H|}. Consequently h has its original uniform distribution, and conditional on h all light bits are still independent fair bits. This remains true with isolated vertices, empty H, or empty V\H.

A light-light edge has distinct endpoints, so for a fixed row its conditional expected loss is 1/4. For a crossing edge a, let j(a) be its endpoint in H, and let r_a be zero for orientation from H to V\H and one for the reverse orientation. Put b=a dot x. In the first orientation the loss requires h_{j(a)}=b and a prescribed fair light bit; in the second it requires h_{j(a)}=1+b and a prescribed fair light bit. Thus both cases give conditional mean

    (1/2)1{b=h_{j(a)}+r_a}.

Define the target word z_h in F_2^S by

    z_h(a)=1+h_{j(a)}+r_a,

and the restricted row word c_x|S by c_x(a)=a dot x. Let dist be Hamming distance. Since two bits agree with h+r precisely when they disagree with 1+h+r, linearity of expectation gives the exact identity

    mu_h(x):=E[L'_e(x)|h]
            =M/4+(1/2)dist(z_h,c_x|S).                        (6)

This uses no independence between distinct edges. In particular shared light endpoints, shared heavy endpoints, and parallel edges do not change it.

The map h -> h+1_H complements every heavy bit and is a bijection of equally likely heavy patterns. It sends z_h to its coordinatewise complement. Hence the distribution of z_h is complement invariant. If S is empty its unique word equals its complement, so the same assertion remains valid, including when H is empty. Orientations have not changed. This is a fact about the conditional-mean target words, not an invariance assertion for the realized losses L_e.

## 3. Restricted-code estimate, established directly

Let C_S={c_x|S:x in F_2^d}. Distinct ambient rows may give identical restricted words. All ambient rows remain allowed, and this possible repetition makes no difference to a minimum distance. For w in F_2^S define d(w,C_S)=min_x dist(w,c_x|S).

If bar(c_y|S) denotes the complementary word, then

    dist(c_x|S,bar(c_y|S))
      =|S|-|{a in S:a dot (x+y)=1}|.

Indeed, at each coordinate the two displayed words differ exactly when a dot x=a dot y. Every t in F_2^d occurs as x+y (take x=t,y=0). Therefore the smallest distance between a word in C_S and a complemented word from C_S equals D(S).

For any w, choose codewords p,r attaining d(w,C_S) and d(bar w,C_S), which is possible because these sets are finite and nonempty. At each coordinate where p differs from bar r, either p differs from w or w differs from bar r. Counting coordinates yields

    D(S)<=dist(p,bar r)
          <=dist(p,w)+dist(w,bar r)
          =d(w,C_S)+d(bar w,C_S).                            (7)

For a complement-invariant random word Z, averaging (7) gives

    E d(Z,C_S)>=D(S)/2.                                     (8)

For any nonzero t choose a coordinate where t is one. Adding that coordinate's unit vector pairs every vector a in F_2^d with a vector having the opposite value of a dot t. Exactly N/2 vectors therefore have a dot t=1, and none of those is zero. For t=0 none has value one. Since S subset A, this proves

    W(S)<=min(C,N/2), and D(S)>=(C-N/2)_+.                   (9)

Using (6), then (8) for the actual z_h distribution, gives

    E_h min_x mu_h(x)=M/4+(1/2)E_h d(z_h,C_S)
                    >=[M+D(S)]/4.                          (10)

Also M+(C-N/2)_+>=M+C-N/2=q-B-N/2. Since N=q+1,

    [M+D(S)]/4 >=[M+(C-N/2)_+]/4
                >=(q-1)/8-B/4.                             (11)

These arguments cover empty S, restrictions that identify rows, and d=1 without any exceptional code hypothesis.

## 4. Conditional concentration with the exponential constant proved

We first establish the exponential estimate needed here. If a finite-support random variable U has mean zero and is contained in an interval of length c, set psi(s)=log E exp(sU). Differentiating the finite sum shows that psi'(s) is the mean of U under probabilities proportional to exp(sU), and psi''(s) is its variance under those probabilities. For any variable Y in an interval [a,b], with midpoint m, expansion of the square gives

    E[(Y-m)^2]=Var(Y)+(EY-m)^2>=Var(Y).

The left side is at most (b-a)^2/4. The tilted variable still lies in the same interval, so psi''(s)<=c^2/4. Since psi(0)=psi'(0)=0, for s>=0 two integrations yield

    log E exp(sU)=int_0^s (s-t)psi''(t)dt<=s^2 c^2/8.         (12)

The same bound for negative s follows by applying the nonnegative case to -U. The argument also works for conditional finite-support distributions and for c=0.

Fix h and a row x. Enumerate the light vertices v_1,...,v_m, including isolated vertices if present, and reveal their independent bits in that order. Let F=L'_e(x), Z_i=E[F|h,e_{v_1},...,e_{v_i}], and U_i=Z_i-Z_{i-1}, with Z_0=mu_h(x). Conditional on a prefix, E[U_i|prefix,h]=0 by averaging the next bit. Changing just e_{v_i} can affect only indicators for edges incident to v_i; each changes by at most one, so the change in F has absolute value at most D_{v_i}. Coupling the remaining independent bits identically for the two choices of e_{v_i} shows that their two conditional means differ by at most D_{v_i}. Thus, given the prefix, U_i has range length at most D_{v_i}.

Apply (12) conditionally to -U_i. Repeatedly average over the last increment and then the preceding ones. Because sum_i U_i=F-mu_h(x), this gives, for lambda>0,

    E[exp(lambda(mu_h(x)-L'_e(x)))|h]
       <=exp(lambda^2 T/8).                                 (13)

For completeness the logarithmic averaging step can be derived directly. The inequality log u<=u-1 for u>0 follows by integrating 1/t between 1 and u: for u>=1 the integrand is at most 1, and for u<=1 it is at least 1 with the limits reversed. Thus for any positive finite-support Y,

    E log Y-log EY=E log(Y/EY)<=E(Y/EY-1)=0.                  (14)

Let A_x=mu_h(x)-L'_e(x) and let Y=sum_{x in F_2^d} exp(lambda A_x). Pointwise, lambda max_x A_x<=log Y. Applying (14) conditionally and then (13), using exactly N ambient rows, yields

    E[max_x A_x|h]
      <=(1/lambda)log sum_x E[exp(lambda A_x)|h]
      <=log N/lambda+lambda T/8.                            (15)

There is no independence assumption between rows. For T>0, choose lambda=sqrt(8 log N/T); the right side becomes sqrt(T log N/2). This choice is valid since d>=1 implies log N>0. For T=0 all D_v vanish; no retained edge exists, since each retained edge has at least one light endpoint. In particular L'_e(x)=mu_h(x)=0 and every A_x=0. The same bound holds directly. More generally the martingale has zero increments in this case.

For every coloring and every row,

    L'_e(x)=mu_h(x)-A_x>=min_y mu_h(y)-max_y A_y.

Taking the minimum on the left, averaging over the light bits conditional on h, and then averaging over h, proves

    E delta >=E delta'
             >=E_h min_x mu_h(x)-sqrt(T log N/2).             (16)

Combining (16), (10), and (11) proves all three lines of (1). This order of operations retains the original minimum before expectation. No exchange of a random minimum with an expectation has been assumed.

## 5. Threshold estimates and necessary core

Let K>0 be any real number, and set

    Delta=q/(K log N),   H_K={v:deg_G(v)>Delta}.

Here Delta>0. Every loopless edge contributes one to each endpoint's degree, even with multiplicity, so the total degree is 2q. If H_K is nonempty, summing the strict threshold inequalities gives |H_K|Delta<2q. If H_K is empty, |H_K|=0<2K log N directly. Hence always

    |H_K|<2K log N.                                         (17)

Every light vertex has D_v=deg_G(v)<=Delta, and the sum of light degrees is C+2M<=2q. Therefore

    T<=Delta sum_{v outside H_K}D_v<=2qDelta,
    sqrt(T log N/2)<=q/sqrt K.                              (18)

No assumption Delta>=1 is used. If it is less than one, all nonisolated vertices are heavy and T=0, consistently with these formulas. Isolated vertices contribute zero everywhere.

For an arbitrary fixed H, if E delta<q/20, the last line of (1) is strictly less than q/20. Rearranging and multiplying by four yields

    B+4sqrt(T log N/2)>3q/10-1/2.

As 4sqrt(T log N/2)=sqrt(8T log N), this proves (2). Specializing to H_K and using (18) gives the necessary condition

    B>(3/10-4/sqrt K)q-1/2.                                 (19)

Taking K=400 gives (17) with 800 log N and (19) with q/10-1/2, exactly the asserted necessary core. If E delta<=q/20-r, the same rearrangement uses a non-strict inequality and yields B>=q/10-1/2+4r. The core conditions are necessary only; nothing in the proof constructs low-loss colorings or violating objects from these conditions.

## 6. Multiplicity-counting degeneracy bound

Suppose every nonempty induced subgraph has a vertex with internal degree at most k, counting multiplicity. Any induced subgraph on h vertices has at most kh edges: remove such a vertex, charge to it all edges incident to it that remain, and continue until there are no vertices. Each edge is charged once, when its first endpoint is removed, and each removed vertex receives at most k charges. This argument also covers h=0 and disconnected or isolated vertices.

Apply this to the induced graph on H_K. It gives B<=k|H_K|<=2kK log N. Substituting this and (18) into (1), using non-strict relaxations, gives

    E delta >=(q-1)/8-(kK/2)log N-q/sqrt K.

For K=400 this is

    E delta >=3q/40-1/8-200k log(q+1).                        (20)

Set a=200k>0 and A=40a=8000k. Applying the already proved inequality log u<=u-1 to u=(q+1)/A gives

    a log(q+1)<=a(log A-1)+(q+1)/40.

Using this in (20) proves

    E delta >=q/20-a(log A-1)-(1/8+1/40)
             =q/20-{200k[log(8000k)-1]+3/20},

which is (4). This is a finite inequality in all dimensions d>=1, not an asymptotic estimate with unchecked small cases. Simple-support degeneracy cannot replace the stated hypothesis because the charging argument counts each parallel edge separately. A multiplicity-counting 0-degenerate loopless graph has no edges: otherwise take its induced subgraph on all vertices incident to an edge, each of which has degree at least one. Thus k=0 is impossible for the present q>=1 objects and is not needed in (4).

## 7. All simple graphs and explicit small dimensions

Now assume only simplicity, with no degeneracy bound. Write h=|H_400|. The h vertices have h(h-1)/2 unordered pairs, at most one edge per pair, so

    B<=h(h-1)/2<=h^2/2<320000(log N)^2.                      (21)

The strict final inequality follows from (17) and log N>0; it holds also for h=0. Combining (21), (18) with K=400, and (1), and relaxing a strict inequality if necessary, yields

    E delta >=3q/40-1/8-80000(log N)^2.                      (22)

We verify a sufficient dimension threshold by elementary integer comparisons. Since log 2=int_1^2 dt/t<1, (log N)^2=(d log 2)^2<d^2. For all integer d>=32,

    2^d>=3200000d^2+6.                                      (23)

At d=32 this is the direct integer comparison 4294967296>=3276800006. To establish the inductive step, for d>=3 we have 2d^2>=(d+1)^2, since d^2-2d-1=(d-1)^2-2>=2. Thus doubling the right side of (23) is at least 3200000(d+1)^2+6. Induction proves (23) for every d>=32. In that range q=2^d-1>=3200000d^2+5, whence

    q/40>=80000d^2+1/8>=80000(log N)^2+1/8.

Equation (22) gives E delta>=q/20. For 1<=d<=31, every realized loss and minimum is nonnegative and q<=2^31-1. Therefore

    E delta>=0>=q/20-(2^31-1)/20.

For d>=32 the stronger conclusion already proved implies the same additive inequality. This establishes (3) for all d>=1. No small-dimensional enumeration, numerical computation, or asymptotic premise is used.

The theorem's domain begins at d=1. If one separately adopts the empty d=0 convention, A is empty and L_e(x)=delta_e=0; threshold expressions involving log N are then undefined and are not asserted. This convention is unnecessary for any result above.

## 8. Scope and evidence boundary

The proof has retained all original vertex-bit patterns with their probabilities, every ambient row, arbitrary fixed orientations, parallel-edge multiplicity where permitted, empty restricted label sets, isolated vertices, T=0, and every dimension in the stated domain. The only complement symmetry invoked was proved for the conditional crossing-target distribution. Concentration was derived from the actual conditional product law.

The exposed W4 candidate source supplied guidance about the conclusions and a proposed approach. It is not a dependency of any assertion: deletion, conditional mean, restricted-code inequality, exponential constant, threshold estimate, degeneracy count, and dimension threshold have all been proved in this document. The source's historical references and next-test suggestions are not adopted as premises or claims. This packet proves only the stated generic finite-object results. It supplies no infinite-game bridge, unrestricted multigraph target theorem, production credit, independent audit, or promotion.

<!-- UB007 END SOURCE 38 -->


## Section 39: CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/BRIEF_v1.md

Source bytes: 792

SHA-256: f44dc6b9b5cf27087102f8fc791e2a8852c29593fde2e427054b8443371c2d46

<!-- UB007 BEGIN SOURCE 39 -->
# Independent reconstruction brief

Version 1. Generic finite-object candidate, frozen on delivery.

Use only CONTRACT_v1.md as the mathematical specification. Independently establish or refute its statements, with a complete self-contained argument covering exactly its quantified domain and all its conclusions. Do not read the accompanying proof, author manifest, source material, or other campaign files as part of a zero-hint reconstruction.

Return the independent result and any precise failure of the contract. Do not assume any prior verification, imported lemma, promotion, or game correspondence. This brief supplies no proof plan, intermediate lemma, method, or mathematical hint. It does not itself authorize a reconstruction, external access, execution, audit, or further task.

<!-- UB007 END SOURCE 39 -->


## Section 40: CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/AUTHOR_INPUT_MANIFEST_v1.md

Source bytes: 5765

SHA-256: 222afd687e2e79fb9bb6a928cc25601d81504ad9f961842570dbda50796632eb

<!-- UB007 BEGIN SOURCE 40 -->
# Author input and exposure manifest

Version 1. 2026-10-08 UTC. Candidate packet only. Frozen on delivery; any correction must use a new version. This record reports author exposure and byte provenance, not independent verification or promotion.

## Authorized and actually read campaign inputs

Exactly these four pre-existing campaign files were read. SHA-256 values are for their exact bytes as encountered in this production task.

1. STATEMENT.md
   SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
   Role: frozen campaign baseline and scope boundary. Its background bounds, source URL/blob, and gate descriptions are not mathematical premises of this packet. The external URL was not opened.

2. ROUTES/ENDPOINT_CONCENTRATION/HEAVY_CORE_PRODUCTION_BRIEF_v1.md
   SHA-256: f6f03b01ea91ebfb94498949d3f19496735e1c2706719cf46c80f33a2bffcaab
   Role: production assignment, required conclusions, scope, and output restrictions. It explicitly directed use of the heavy-core candidate source and required every ingredient to be proved internally.

3. ROUTES/ENDPOINT_CONCENTRATION/SEARCH_DELIVERABLE_W4_v1.md
   SHA-256: e031770df06238d17f5209ef74cdb41dabbad77ef50a982cf94d1fd8e9190057
   Role: exposed candidate mathematical source. The author saw its entire proof and conclusions: deletion and heavy-bit conditioning; crossing-target complement symmetry; partial restricted-code separation; conditional bounded differences and its exponential constant; threshold estimates; multiplicity-counting degeneracy; explicit necessary core; simple-graph dimension threshold; scope discussion and suggested next test. This exposure is guidance, not a promoted premise. Every mathematical ingredient used in the new packet is proved in PROOF_v1.md.

4. ROUTES/ENDPOINT_CONCENTRATION/SEARCH_INPUT_MANIFEST_W4_v1.md
   SHA-256: 91c1ffdd313ab4227b1238a044902558bd56bda4c98bcedfe28285f868b1f1f1
   Role: candidate source's own provenance/exposure record. Its listed historical inputs, paths, hashes, and reports were visible as text in this one authorized input. None of the files merely named there was opened, and those historical assertions were not independently checked or imported as premises.

The exact candidate mathematical source is item 3. The complete production input set is items 1–4; there are no additional mathematical source files.

## Assignment and other exposure

The parent's task message named the campaign root, this production brief, and the four exclusive outputs. It required the original law and full internal reproving, forbade promoted premises, other routes/audits/ledgers, broad listings, team/history inspection, web, delegation, mathematical execution, game bridges, gate inheritance, promotion, and outside audit. It allowed administrative I/O and hashing and required exact provenance and a freeze on delivery.

The author received no further mathematical finding from another worker. The author sent the parent one progress message reporting that the requested conclusions appeared supported and that standalone files were being written. No collaborators or subagents were spawned. General environment/tool instructions were present but supplied no mathematical premise. The author's reconstruction is not blind or independent of W4 exposure; BRIEF_v1.md is a zero-hint request for a potential separate reconstruction, not a claim that one has occurred.

## Method and access boundary

All mathematics in this task was analytical reasoning. Tool operations were limited to reading the four authorized inputs; computing their SHA-256 hashes; creating the named candidate directory and four exclusive output files with shell noclobber; and administrative output hashing/byte-count checks. There was no mathematical execution, enumeration, symbolic engine, numerical experiment, web request, external-source retrieval, broad listing, team/history lookup, outside audit, or additional campaign-file read. No source file, route record, audit, or ledger was modified. The four candidate files are new exclusive files.

The proof preserves independent fair vertex bits, conditional probabilities, the full ambient row set, min-before-expectation order, orientation offsets, code restrictions, isolated vertices, multiplicities, T=0, and small dimensions. Candidate-source discussion of other routes or future tests is not part of the theorem. There is no generic multigraph target claim or infinite-game bridge.

## Exact outputs and hash convention

The exclusive output directory is CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/. It contains only the following files authored in this task:

- PROOF_v1.md
  SHA-256: 50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823
  Complete self-contained finite-object theorem and proof, with candidate scope.

- CONTRACT_v1.md
  SHA-256: 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7
  Theorem-only definitions, hypotheses, outputs, and scope, without a proof-order dependency.

- BRIEF_v1.md
  SHA-256: f44dc6b9b5cf27087102f8fc791e2a8852c29593fde2e427054b8443371c2d46
  Zero-hint specification for a potential separate independent reconstruction. No reconstruction was commissioned or performed by this author.

- AUTHOR_INPUT_MANIFEST_v1.md
  This file. Its exact SHA-256 is computed after creation and supplied in the final delivery message together with all other output hashes. It is deliberately not embedded in its own bytes, avoiding a self-referential hash. That delivery is the complete four-output hash inventory; no fifth manifest/checksum file is created.

All four files are frozen at delivery. Later corrections require new versions. No status beyond candidate is assigned, and no inherited or external gate is claimed to have passed.

<!-- UB007 END SOURCE 40 -->


## Section 41: AUDITS/HEAVY_CORE_CONCENTRATION_v1/PROMOTION_v1.md

Source bytes: 3525

SHA-256: 80aa6acbc2c2a4b3301727defb7775468dae85b432162010fb91754ffe0a584c

<!-- UB007 BEGIN SOURCE 41 -->
# HCC001 v1 — promotion
2026-10-08 01:20 UTC. Status: promoted. No outside-model-family or human audit has run; not independently audited. The exact finite contract only is promoted, with no infinite-game bridge, unrestricted multigraph q/20 conclusion or exact-target resolution.

Exact packet:
- PROOF_v1.md 50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823
- CONTRACT_v1.md 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7
- BRIEF_v1.md f44dc6b9b5cf27087102f8fc791e2a8852c29593fde2e427054b8443371c2d46
- AUTHOR_INPUT_MANIFEST_v1.md 222afd687e2e79fb9bb6a928cc25601d81504ad9f961842570dbda50796632eb
No promoted mathematical premises. Every substantive finite ingredient internally proved.

Exact gates in this audit directory:
- LEAKAGE_v1.md b315c7abc17b843b387611acf73043fba5bccb1fec27fb6c6401b177e8837cdf PASS, zero hints, embedded complete exposure manifest.
- HOSTILE_v1.md 7b7600f2562b33e6686a79ee24e75ef72605e67f25ba12d7d21f2ceb0be9313a PASS every r7 item assessed.
- HOSTILE_INPUT_MANIFEST_v1.md 2c576797b5728e0e13d41d13072126fb65240c5dce55f5c72f8e3e86fbb420bb
- RECONSTRUCTION_v1.md 79c1b238c8754baf6799d39878fb6888a373451d0311106297d16a7febdca609 complete proof-blind argument.
- RECONSTRUCTION_INPUT_MANIFEST_v1.md b9882d7d91b1651ecdf6015628825375a5526171d7aba62f1fc24fc92f8032ca
- COMPARISON_v1.md f04de72a1a5a37a469a613556f1d839f0d60fa3beb62349a434f91c0dc4b1033 PASS correctness and exact core-mechanism equivalence.
- COMPARISON_INPUT_MANIFEST_v1.md e5e105c09a6a2aa9e0b8f2aa7e3002ee492177b8a6541d8ae0a8ca59266fc4a9

Root fully read all packet bodies, gates and input manifests, and rehashed all exact versions immediately before promotion. Current checklist r7 SHA5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4 is unchanged from hostile review; no supplemental item is pending. S0001 SHA f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5; controlling equivalence amendment bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441.

Comparator provides exact identity dist(z_h,c_x)=(C+F_h(x))/2 mapping the author's complementary-code lemma to reconstruction's character diameter. Centered deviations are identical whether internal edges are deleted before conditioning or dropped after it; all quantified contract outputs match. The explicit within-packet group record preserves both presentations. Comparator's first bullet contains an explicitly rejected nonoperative mistyped hash, immediately followed by the correct operative digest; manifest and actual bytes agree. This editorial disclosure is retained, not silently repaired, and creates no object ambiguity or substantive failure.

Promoted scope: every d>=1 original fair-bit full-labelled loopless oriented multigraph and deterministic H, the complete fixed-set chain, necessary heavy-core implications with K400, every simple graph at d>=32 and its all-d additive bound, and fixed multiplicity-counting k-degeneracy bound C(k). No average is replaced by an optimizer under a changed law. This removes the generic heavy-core/simple-graph dependency; dense parallel-core compatibility remains unproved. No mathematical execution or external source used.

Outside-referee priorities, in order: conditional crossing-target complement law and orientation offsets; min-before-expectation concentration constant and T=0; repeated endpoint multiplicities and degeneracy charging; exact core/simple threshold constants. No outside reviewer was available, so status is promoted only.

<!-- UB007 END SOURCE 41 -->


## Section 42: AUDITS/HEAVY_CORE_CONCENTRATION_v1/LEAKAGE_v1.md

Source bytes: 5316

SHA-256: b315c7abc17b843b387611acf73043fba5bccb1fec27fb6c6401b177e8837cdf

<!-- UB007 BEGIN SOURCE 42 -->
# Leakage audit: HEAVY_CORE_CONCENTRATION_v1

Audit version: LEAKAGE_v1.
Decision: **PASS**, bound exclusively to the four exact inputs below.
Scope: fresh leakage and theorem-contract self-containment check. This is not a mathematical-validity audit, independent reconstruction, promotion, or infinite-game bridge.

## Exact input manifest

SHA-256 of each complete input file, including its original bytes:

- `STATEMENT.md` — revision S0001 — `f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5`
- `CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/PROOF_v1.md` — version 1 — `50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823`
- `CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/CONTRACT_v1.md` — version 1 — `90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7`
- `CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/BRIEF_v1.md` — version 1 — `f44dc6b9b5cf27087102f8fc791e2a8852c29593fde2e427054b8443371c2d46`

The three candidate-file hashes match the supplied expected hashes. STATEMENT.md identifies itself as frozen revision S0001. No other file contents, directory listings, team activity, or conversation history were inspected. File reading, hashing, and report creation were administrative operations; no mathematical execution or web access was performed.

## 1. Theorem-contract self-containment: PASS

The contract defines the complete finite-object domain: integer dimension d>=1, N and q, the nonzero label set, finite vertex set, distinct endpoints, one oriented edge per label, permitted parallel endpoint pairs, fixed orientations, multiplicity conventions, and isolated vertices. It specifies independent fair vertex bits, the loss for every ambient row including zero, and expectation of the realized minimum under the original uniform law.

Every auxiliary quantity occurring in a required bound is defined in the contract: fixed H, B/C/M, S, D_v, T, W(S), D(S), positive part, H_400, B_400, r, and C(k). Simplicity and multiplicity-counting degeneracy are explicitly defined. Quantifiers, dimension restrictions, strict versus non-strict inequalities, and the distinction between necessary and sufficient core conditions are stated. Its boundary expressly disclaims an unrestricted multigraph q/20 theorem and any infinite-game correspondence.

No proof file, exposed source, imported lemma, prior status, or game bridge is needed to interpret the specification. Ordinary field, graph, and probability notation does not constitute an unstated mathematical premise.

## 2. Required outputs versus concealed guidance: PASS

The contract's fixed-set chain of inequalities, necessary-core conclusions, simple-graph conclusions, and fixed-degeneracy conclusion are expressly required theorem outputs. They also appear in the candidate proof's opening theorem statement, section 1. Their presence in the contract is permitted under the audit rule allowing required theorem outputs. The contract supplies no argument deriving one output from another and does not present any output as an already established lemma that reconstruction may assume.

In particular, the contract does not transmit the proof's conditional-mean identity, complementary-word estimate, conditional exponential estimate, derivation of its constants, general threshold-parameter argument, edge-charging argument, or dimension-threshold verification. The H-dependent quantities and the specific H_400 threshold define the conclusions being requested; no instruction to use them in a particular proof sequence is supplied.

The phrase “repeated restricted row words” occurs only in a scope clarification and supplies no asserted identity or inference involving them. The d>=32 threshold and explicit additive constants are required numerical outputs, not supplied verification calculations. No witness or candidate-proof paraphrase is provided as reconstruction guidance.

## 3. Reconstruction-brief leakage: PASS

Mathematical hints supplied: **0**. This meets the maximum of three one-sentence hints.

The operative specification is: “Use only CONTRACT_v1.md as the mathematical specification.” The brief then requests independent establishment or refutation with a complete self-contained argument covering the contract's quantified domain and conclusions. Its restrictions exclude the accompanying proof, author manifest, source material, and other campaign files from a zero-hint reconstruction. Its final paragraph rejects reliance on prior verification, imported lemmas, promotion, or game correspondence.

Those sentences concern the assignment, input boundary, and evidentiary standard. None supplies an intermediate assertion, derivation, case split, calculation, witness, proof technique, or paraphrase of the candidate proof. The brief's own assertion that it supplies no mathematical hint agrees with its actual content; the decision does not rely on that assertion alone.

## Version-bound conclusion

**PASS — HEAVY_CORE_CONCENTRATION_v1, CONTRACT_v1.md and BRIEF_v1.md at the hashes recorded above, checked against the specified PROOF_v1.md and frozen S0001 input.** Any byte change to an input requires a new check; this report grants no inherited result to another version. No conclusion about mathematical correctness or campaign completion follows from this leakage PASS.

<!-- UB007 END SOURCE 42 -->


## Section 43: AUDITS/HEAVY_CORE_CONCENTRATION_v1/HOSTILE_v1.md

Source bytes: 21288

SHA-256: 7b7600f2562b33e6686a79ee24e75ef72605e67f25ba12d7d21f2ceb0be9313a

<!-- UB007 BEGIN SOURCE 43 -->
# Hostile audit: HEAVY_CORE_CONCENTRATION_v1

Audit version: HOSTILE_v1. Date: 2026-10-08 UTC.

## Exact decision

**PASS — the finite theorem in CONTRACT_v1.md is supported by PROOF_v1.md, at the exact versions hashed below.** No false conclusion, missing hypothesis, invalid exchange of minimum and expectation, incorrect concentration constant, circular mathematical dependency, or unhandled in-domain edge case was found in this hostile review.

This is a version-bound mathematical audit decision for the finite-object packet. It is not a proof or refutation of S0001, an infinite-game bridge, a leakage clearance, an independent-reconstruction certificate, a promotion, or a claim of different-model-family review. The files reviewed expressly exclude those stronger claims. No candidate or campaign status was changed.

The permitted input manifest is HOSTILE_INPUT_MANIFEST_v1.md in this audit directory. The mathematical inputs to this decision are exactly:

- STATEMENT.md, S0001: SHA-256 f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5.
- AUDIT_CHECKLIST.md, through r7: SHA-256 5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4.
- CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/CONTRACT_v1.md: SHA-256 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7.
- CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/PROOF_v1.md: SHA-256 50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823.

The three hashes pinned explicitly in the assignment matched. S0001's hash was measured locally and its revision header was checked; no prior expected hash for S0001 was supplied in this audit assignment.

## Review method and independence boundary

The audit was performed from the four permitted files and the parent's task instruction, with no inherited mathematical premises. I attempted to invalidate each conclusion by challenging its quantifiers, conditioning law, orientation conventions, constants, strict inequalities, and extreme cases. No web lookup, mathematical execution, enumeration, optimizer, symbolic computation, or numerical experiment was used. Shell activity was limited to input reading, hashing, and administrative creation of these audit records.

No brief, leakage report, author report, reconstruction, route file, registry, history file, team report, source repository, or other candidate file was inspected. The provided checklist itself contains source-labelled historical cautions, and the provided proof itself mentions exposed W4 guidance. Those mentions were necessarily visible but were not followed or adopted as mathematical premises. In particular, this review does not determine whether that guidance satisfies any separate leakage gate.

This was a fresh native-agent review. A different-model-family reviewer was neither supplied nor independently established. Same-family independence must not be described as different-family independence. No work was delegated.

## 1. Domain and conclusion matching

The contract and proof agree on the required domain: integer d >= 1; N = 2^d; q = N - 1; precisely one edge for every nonzero label in F_2^d; finite vertex set; distinct endpoints for each edge; arbitrary fixed orientation; parallel edges allowed except for the simple-graph conclusions; degrees and degeneracy counting multiplicity. Isolated vertices are permitted. The probability law is the uniform product law on vertex bits. All N rows, including zero, participate in the realized minimum before expectation.

Each claimed conclusion is proved at this domain and with the contract's constants:

1. The three successive fixed-H lower bounds in contract order: proof Sections 2–4, equations (5)–(16).
2. The necessary inequality for every fixed H: Section 5, equation (2) as derived there.
3. The deterministic H_400 size bound, strict low-expectation core bound, and non-strict r-improvement: Section 5, equations (17)–(19) and the final paragraph.
4. The simple-graph d >= 32 bound and the all-d additive loss (2^31 - 1)/20: Section 7, equations (21)–(23) and the small-d argument.
5. The all-d multiplicity-counting k-degeneracy bound with C(k) = 200k[log(8000k) - 1] + 3/20: Section 6, equation (20) and the logarithmic majorization.

No contract conclusion is silently weakened. Conversely, proof Section 8 does not supply an additional infinite-game or unrestricted-multigraph conclusion. The finite theorem is not enough to settle S0001, and is not presented as enough.

## 2. Adversarial checks of the fixed-set inequality

### Deleting edges and the order of extrema

For every coloring and every row, removing the B internal edges subtracts nonnegative summands. Thus L >= L' pointwise and min L >= min L'. A potentially dangerous reversal does not occur. The later comparison is likewise pointwise: L'(x) >= min_y mu_h(y) - max_y[mu_h(y) - L'(y)]. Taking the minimum and then expectations is legitimate. The proof never replaces E min L' by min E L'.

### Conditional law and orientation

A fixed H is chosen from deterministic graph data before bits are sampled. Conditioning on its full bit vector leaves all remaining bits independent and fair, including when H or its complement is empty. This is essential and correctly proved from the product mass. There is no conditioning on color agreement or on a loss event.

For an edge oriented heavy-to-light, its conditional mean is one half times 1{a dot x = h_j}. For light-to-heavy it is one half times 1{a dot x = 1 + h_j}. The proof's r_a convention matches both. Therefore z_h(a) = 1 + h_j + r_a gives exactly half the Hamming disagreement from the restricted row. Each light-light edge has mean 1/4 because its two endpoints are distinct and fair. Neither assertion assumes independence among edges. Shared endpoints and opposite orientations of parallel edges therefore do not invalidate equation (6).

### Complement pairing and restricted code

Complementing all heavy bits is a bijection of their original uniform law and complements every crossing target bit. This gives complement invariance of the target-word distribution even though its coordinates can be arbitrarily correlated. It does not assert that any realized minimum is invariant under complementing original vertex bits.

For restricted row code C_S, the distance from c_x to the complement of c_y equals C minus the number of a in S satisfying a dot (x+y) = 1. Every t is available as x+y because zero is an allowed row. Hence the minimum distance between C_S and its complement is exactly D(S). The triangle inequality with separate nearest words for w and its complement gives d(w,C_S) + d(bar w,C_S) >= D(S); complement invariance then yields the required average at least D(S)/2. This remains true if the two codes intersect, if D(S) = 0, or if different ambient rows restrict to the same word. The proof does not require the complement of a codeword to be a codeword.

For nonzero t exactly N/2 ambient labels have dot product one; zero is not one of them. The unique-label hypothesis implies W(S) <= min(C,N/2). This use of the full-labelled domain would not survive arbitrary repeated labels, but such objects are excluded explicitly. Combining the inequalities gives [M+D(S)]/4 and its two stated relaxations. In the last relaxation, M + (C-N/2)_+ >= M+C-N/2 and N=q+1 give exactly (q-1)/8-B/4. Negative lower bounds cause no logical problem.

### Concentration and its constant

For a fixed row and heavy pattern, changing one light bit changes at most its multiplicity-counting degree D_v summands, each by at most one. Coupling all other light bits identically bounds the difference of the two conditional means by D_v. The centered Doob increment thus has range length at most D_v, not 2D_v. The asserted range length, which controls the eventual constant, is valid.

The finite-support exponential estimate is derived: the tilted logarithmic second derivative is a variance at most c^2/4, so the logarithmic moment-generating function of a centered variable is at most s^2 c^2/8. The proof applies this conditionally and iterates expectations, giving exp(lambda^2 T/8) for each row. No independence between rows is used. Log-sum-exp over all N ambient rows, together with the established logarithmic averaging inequality, gives log N/lambda + lambda T/8. For T>0 its stated choice of lambda gives exactly sqrt(T log N/2). All sums are finite and log N>0 throughout the domain.

For T=0, all outside degrees vanish, so no retained edge exists. Thus C=M=0 and L'=mu_h=0 identically. The proof handles this case without dividing by T. Equations (10), (11), and (16) consequently prove every line of the fixed-set bound.

## 3. Adversarial checks of core and structural conclusions

### Necessary condition for every fixed H

Writing s = sqrt(T log N/2), the last lower bound and E delta < q/20 imply B+4s > 3q/10-1/2. The identity 4s = sqrt(8T log N) is exact. Strictness follows from the strict expectation hypothesis, not from an unjustified strengthening of a weak estimate. A fixed H can be any deterministic subset; no optimizing choice is needed. This is not a statement about a subset chosen adaptively from the random bits.

### Degree threshold and quantitative r condition

For K>0, Delta=q/(K log N)>0. Handshaking gives total degree 2q with multiplicity. The strict threshold implies |H_K|<2K log N, with the empty set treated separately. On the complement, D_v<=Delta and the total outside degree is C+2M<=2q. Therefore T<=2qDelta and s<=q/sqrt K. These bounds remain true when Delta<1, in which case every nonisolated vertex is heavy and T=0.

For K=400, 4q/sqrt K=q/5; subtracting this from 3q/10 gives q/10. Thus B_400>q/10-1/2 under the strict hypothesis. Under E delta<=q/20-r, rearrangement first gives B+4s>=3q/10-1/2+4r, then the same upper bound on s yields B_400>=q/10-1/2+4r. There is no unwarranted strictness in the r conclusion. If the expectation hypothesis itself is impossible because its right side is negative, the implication is simply vacuous.

### Multiplicity-counting degeneracy

The removal argument for an induced h-vertex graph charges each parallel edge exactly once, when its first endpoint is removed, and at most k edges to each removed vertex. Hence B<=kh. This uses the full stated induced-subgraph degeneracy and does not follow from degeneracy of the simple support. Substitution at K=400 yields 3q/40-1/8-200k log(q+1), as written.

With a=200k and A=40a=8000k, log u<=u-1 at u=(q+1)/A yields a log(q+1)<=a(log A-1)+(q+1)/40. Substitution leaves q/20 and constant a(log A-1)+1/8+1/40, namely C(k). This works in every d>=1 and k>=1; there is no unverified finite range. The optional observation that multiplicity-counting k=0 is impossible for a graph with q>=1 is also valid.

### Simple graphs and dimension threshold

Simplicity gives B<=h(h-1)/2<=h^2/2. The bound h<800 log N then gives B<320000(log N)^2, including h=0. Dividing by four in the fixed-set inequality and using s<=q/20 yields equation (22) with coefficient 80000 and residual 3q/40-1/8.

The numerical base comparison in the text is correct by direct integer arithmetic: at d=32, the asserted right side is 3276800006 and the left side is 4294967296. For d>=3, 2d^2 >= (d+1)^2, so doubling the preceding lower bound propagates the claimed inequality, including its additive 6. Consequently q/40 >= 80000d^2+1/8. Since log 2<1, this absorbs 80000(log N)^2+1/8 and proves E delta>=q/20 for every d>=32. This is an analytic induction, not a finite numerical test standing in for a uniform theorem.

For 1<=d<=31, q<=2^31-1 and delta>=0 prove the stated additive bound immediately. The large-d result supplies the other cases. Neither a maximum-degree nor a degeneracy hypothesis was inadvertently introduced into this simple-graph conclusion.

## 4. Explicit edge-case inventory

- d=1: N=2, q=1, log N>0; all definitions, row enumeration, and thresholds remain valid. No small-d exact q/20 claim is made for simple graphs.
- d=0: excluded by the contract; the optional empty convention does not purport to define thresholds dividing by log N.
- Too few vertices for an edge: there is no object satisfying the domain when distinct endpoints cannot be supplied; universal claims over such nonexistent objects are vacuous.
- H empty: S empty, B=0, M=q; all conditioning, distance, and concentration arguments still apply.
- H all vertices: C=M=T=0, B=q; retained losses vanish and all bound relaxations remain valid.
- Isolated vertices: degree zero, no loss dependence, zero Doob increments, never threshold-heavy; their presence can enlarge the coloring space but does not alter any assertion.
- S empty or repeated restricted words: the unique empty word and/or duplicate row words do not affect minima or the N-row upper bound.
- T=0 and empty light set: separately and correctly handled, without a singular optimizing parameter.
- Arbitrary repeated endpoint pairs and fixed orientations: supported by the conditional-mean and bounded-differences arguments; only the separately labelled simple-graph conclusion excludes repeats.
- Shared heavy or light endpoints: target-word and edge correlations remain in the actual probability law; independence is required only for distinct original vertex bits.
- Threshold below one, threshold exactly equal to an integer degree, or heavy set empty: the strict > threshold definition and weak <= complement definition are consistent with every estimate.
- k larger than relevant graph degrees, disconnected induced subgraphs, or h=0: the charging proof and constants remain valid.
- Strict low-loss versus non-strict quantitative hypotheses: treated with the correct inequality direction; necessary conditions are not claimed sufficient.

## 5. Complete checklist disposition

The statuses below distinguish this finite mathematical audit from campaign gates that are outside the permitted inputs or task. A gate marked NOT PERFORMED is not silently passed.

- AC-001 — SOURCE/CONVENTIONS: CHECKED LOCALLY; INDEPENDENT SOURCE AUDIT NOT PERFORMED. Read S0001 and verified its recorded infinite-game conventions and source identifier. No source URL was fetched. The finite packet does not rely on that source for its mathematical inequalities.
- AC-002 — EXACT STATEMENT FREEZE: CHECKED. S0001 retains V_2=7/20 with all countably infinite measurable strategies; the candidate does not alter it.
- AC-003 — REMAINING BASELINE/FULL PROTOCOL: NOT PERFORMED. No other baseline or protocol file was permitted; this audit makes no freeze-completion claim.
- AC-004 — EXACT-TARGET COMPLETENESS: NOT SATISFIED BY THIS FINITE PACKET; OUTSIDE ITS CLAIM. It supplies neither the universal game upper bound nor the game lower witness. This does not negate the version-bound PASS for its expressly finite contract.
- AC-005 — INSUFFICIENT-RESULT EXCLUSION: PASS AS A SCOPE SAFEGUARD. The contract boundary and proof Sections 1 and 8 explicitly prevent treating these finite results as S0001 completion.
- AC-006 — LEAKAGE CHECK: NOT PERFORMED. No leakage artifact was opened and no leakage clearance is asserted.
- AC-007 — HOSTILE AUDIT: PERFORMED, PASS for the four-hash input identity above. This document records the evidence and scope.
- AC-008 — INDEPENDENT RECONSTRUCTION: NOT PERFORMED AS A SEPARATE GATE. No reconstruction artifact was read or produced; this hostile verification must not be renamed that gate.
- AC-009 — COMPARISON: PARTIAL/SCOPE-LIMITED. Contract-to-proof conclusion comparison and finite-versus-S0001 scope comparison are recorded above. No claimed-result/reconstruction/frozen-target three-way comparison was performed.
- AC-010 — PROMOTION: NONE. This audit does not authorize or record a promotion decision.
- AC-011 — AUDITOR INDEPENDENCE/FAMILY: DISCLOSED. Fresh restricted-input native-agent audit, with no established different-model-family reviewer. No different-family claim.
- AC-012 — HISTORICAL SOURCE SEPARATION: PASS AS A SCOPE SAFEGUARD. No historical source files or old rank-4 bounds were imported. S0001's user-stated background bounds were not premises.
- AC-013 — RESULT STATUS INTEGRITY: PASS AS A SCOPE SAFEGUARD. The verdict is version-bound to this audit; no candidate, registry, historical record, or promotion status was changed.
- AC-014 — OUTPUT/OBSERVATION ALIGNMENT: CHECKED; THE NAMED GAME FAILURE MODE IS INAPPLICABLE. The actual finite coordinate set is exactly S for the code argument and all N ambient rows remain choices. The domain's endpoints, labels, and restrictions are used consistently; no observed-triple/output reduction is asserted.
- AC-015 — TRANSPOSE PAIRING/INFINITE REARRANGEMENTS: INAPPLICABLE, WITH SCOPE CHECKED. No first-level matrix objective or infinite sum occurs. All probability and row sums are finite, so no entrywise-for-transpose substitution or infinite rearrangement is hidden.
- AC-016 — TOTAL MAPS/NULL FALLBACKS/FRESHNESS: CHECKED IN FINITE FORM. Every coloring and every ambient row has an explicit loss, and the finite minimum is attained. No null pattern is dropped and no stopping-time assumption is made. Conditional freshness is proved from the original product law.
- AC-017 — ANTIPODAL VERSUS HIGHER-ODD ENERGIES: INAPPLICABLE. No energy-stability inequality is asserted. The complement argument is a directly proved Hamming-distance inequality, without dropping either sort of energy term.
- AC-018 — DIMENSION-UNIFORM CLAIMS/FINITE TESTS: PASS. The fixed-set theorem is analytic for all d>=1; the simple threshold uses an explicit inductive integer comparison; all remaining small dimensions follow from nonnegativity. No optimizer or finite test supplies a theorem premise.
- AC-019 — AUXILIARY COUNTEREXAMPLE VERSUS GAME VALUE: PASS AS A SCOPE SAFEGUARD. No game counterexample or game value is claimed or inferred. The proved object is the finite expectation of a realized row minimum.
- AC-020 — JOINT-CONSTRAINT SYMMETRY: PASS. The only probabilistic symmetry needed is h->h+1_H under the full uniform heavy-bit law. It complements the whole correlated target word; no marginal-only symmetry is substituted for the joint law.
- AC-021 — UNRESTRICTED OPPONENT/ZERO COORDINATE: INAPPLICABLE TO THIS FINITE CONTRACT. The proof does retain the ambient zero row, which is used in realizing every x+y=t. It does not restrict or optimize an unrestricted game opponent or omit an outside zero-score action.
- AC-022 — CONDITIONAL COLORING LAW/LABEL IDENTIFICATION: PASS. There is no conditioning on equal output colors and no identification of input vertices. Conditioning on fixed heavy bits explicitly retains the original light-bit product law and then averages the original heavy law. Coincident restricted row words are duplicates of actual rows, not a replacement selector.
- AC-023 — CAPACITY-INACTIVE OUTPUTS/SUPPORT CHANGES: INAPPLICABLE, WITH DEGREE ACCOUNTING CHECKED. There is no selector perturbation or inactive-capacity argument. Every outside original degree, including crossing and light-light incidences with multiplicity, is retained; only truly isolated vertices contribute zero.
- AC-024 — ACTUAL ACTIONS/RELAXATION REALIZATION: PASS FOR THE ACTUAL FINITE MINIMUM. Both the loss and conditional mean are minimized over genuine full-space rows; their comparison is a one-sided pointwise inequality. No signed Hilbert field, incompatible multi-action vector, convexified policy, or deterministic realization claim is introduced.
- AC-025 — EXACT QUANTITY UNDER SYMMETRY: PASS. No statewise loss quotient or representative reconstruction is used. Only the explicitly justified target-word expectation is paired with its complement, and no loss invariance is inferred from source symmetry.
- AC-026 — CENTROID TRANSFER/GAUSSIAN REGULARITY/COUNTABLE LIMITS: INAPPLICABLE. No centroid transfer, Gaussian approximation, energy-factor transfer, or countable/nonattainment passage is made. Finite concentration has its own proved constant and dimensional dependence.
- AC-027 — FREE-MODE ROOT CENTERING: INAPPLICABLE. There are no affine roots, free-coordinate moments, root ranges, or zero-sum identity in the theorem or proof.
- AC-028 — ORIENTED COMPLEMENT SAFEGUARD: PASS. The orientation bit r_a is checked in both edge directions. The proof does not say complementing original vertex bits preserves delta, violated-equation counts, or a statewise loss table. It pairs conditional target words through the distance-to-complement-code estimate and averages with the correct factor 1/2. Thus the cited cut-set-versus-oriented-loss failure does not occur.

The historical r0 checklist obligations correspond to AC-001 through AC-010 and are explicitly accounted for above. Historical r1/r2 status statements are not treated as current mathematical premises or as evidence that later gates have been completed.

## Final version-bound finding

PASS for every mathematical conclusion of CONTRACT_v1.md at SHA-256 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7, as proved by PROOF_v1.md at SHA-256 50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823. No repair is required by this audit. The verdict expires for any changed version and provides no unperformed campaign gate or stronger-target conclusion.

<!-- UB007 END SOURCE 43 -->


## Section 44: AUDITS/HEAVY_CORE_CONCENTRATION_v1/HOSTILE_INPUT_MANIFEST_v1.md

Source bytes: 4908

SHA-256: 2c576797b5728e0e13d41d13072126fb65240c5dce55f5c72f8e3e86fbb420bb

<!-- UB007 BEGIN SOURCE 44 -->
# Hostile audit input manifest: HEAVY_CORE_CONCENTRATION_v1

Manifest version: HOSTILE_INPUT_MANIFEST_v1.
Audit date: 2026-10-08 UTC.
Repository root: /workspace/scratch/460af07d77b1/levine_campaign.
Auditor: fresh restricted-input native agent assigned to the finite HEAVY_CORE_CONCENTRATION_v1 packet.

## Version-bound decision

PASS for the finite mathematical conclusions of the contract and proof versions identified below. The full reasoning and complete AC-001 through AC-028 disposition are in AUDITS/HEAVY_CORE_CONCENTRATION_v1/HOSTILE_v1.md.

This PASS is not a leakage clearance, separate independent-reconstruction certificate, S0001 completion, infinite-game bridge, different-model-family review, or promotion. No other result status is changed by this manifest.

## Entire mathematical input exposure

1. STATEMENT.md
   - Revision read: S0001, frozen statement baseline.
   - SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5.
   - Expected hash: no hash supplied in the assignment; S0001 was the supplied revision identity.
   - Exposure: entire file, read locally. Source URL and blob identifier were visible as file contents only; no source was retrieved.
   - Use: exact-target and scope boundary only. The recorded user-supplied background bounds were not mathematical premises.

2. AUDIT_CHECKLIST.md
   - Revision read: historical entries r0 through current r7.
   - SHA-256: 5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4.
   - Supplied expected hash: identical; MATCH.
   - Exposure: entire file, including source-labelled cautions and historical procedural status text.
   - Use: explicit adversarial checklist; neither its source labels nor historical remarks were taken as theorem dependencies.

3. CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/CONTRACT_v1.md
   - Revision read: Version 1.
   - SHA-256: 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7.
   - Supplied expected hash: identical; MATCH.
   - Exposure: entire file.
   - Use: exact finite claim, hypotheses, constants, quantifiers, and excluded conclusions.

4. CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/PROOF_v1.md
   - Revision read: Version 1, dated 2026-10-08 UTC.
   - SHA-256: 50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823.
   - Supplied expected hash: identical; MATCH.
   - Exposure: entire file, including its statements that W4 source guidance was exposed to the candidate and not used as a mathematical premise.
   - Use: hostile verification of every contract conclusion. No referenced guidance, source file, or suggested next test was opened.

All four input hashes were measured before review and checked again at completion. They were unchanged. There are no additional mathematical input files or inherited mathematical premises in this audit.

## Administrative and conversational exposure

The auditor received the parent's assignment identifying this packet, allowed filenames and hashes, finite-theorem scope, prohibition on other files, no-web/no-mathematical-execution restriction, required output paths, and no-delegation instruction. Standard session/environment metadata and tool instructions were also visible. None supplies a mathematical premise.

The auditor sent one preliminary status report to the parent stating that the permitted hashes matched and no gap had yet been found. No mathematical reply, counterexample, reconstruction, or other worker result was received or used before this verdict.

## Excluded inputs and activities

- No brief, author report, leakage report, reconstruction, route file, registry, history file, team material, or additional candidate file was read.
- No directory inventory was used to inspect such material.
- No external citation or web page was retrieved.
- No mathematical program, enumeration, numerical test, optimizer, theorem prover, or symbolic computation was executed.
- No worker was delegated any portion of the audit.
- Administrative tool use consisted of working-directory reporting, reading the four allowed files, SHA-256 hashing, creating the authorized audit directory and exclusive output files, and setting the output files read-only.

## Output identity and immutability convention

- Audit output: AUDITS/HEAVY_CORE_CONCENTRATION_v1/HOSTILE_v1.md.
- Audit SHA-256: 7b7600f2562b33e6686a79ee24e75ef72605e67f25ba12d7d21f2ceb0be9313a.
- Manifest output: AUDITS/HEAVY_CORE_CONCENTRATION_v1/HOSTILE_INPUT_MANIFEST_v1.md (this file).
- Both outputs were created exclusively with shell noclobber semantics, rather than overwriting any prior audit artifact, and set read-only on completion. This is the audit-record immutability convention; no filesystem-level immutable-bit capability is claimed.
- No input file, existing audit, status ledger, or registry was modified. Any future correction requires a new versioned artifact rather than alteration of these files.

<!-- UB007 END SOURCE 44 -->


## Section 45: AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_v1.md

Source bytes: 12699

SHA-256: 79c1b238c8754baf6799d39878fb6888a373451d0311106297d16a7febdca609

<!-- UB007 BEGIN SOURCE 45 -->
# Independent reconstruction of the heavy-core concentration contract

Version: 1. Date: 2026-10-08 UTC.

## Scope and result

This is a fresh reconstruction from the frozen finite-object contract, not a review or verdict on any accompanying proof. Every assertion in CONTRACT_v1.md follows from the argument below. There is no remaining mathematical gap in this reconstruction. No conclusion about the infinite Levine game, unrestricted multigraph q/20 bounds, audit status, or promotion follows from this document.

The only campaign files read were:

- STATEMENT.md, frozen S0001, SHA-256 f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5.
- CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/CONTRACT_v1.md, SHA-256 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7.
- CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/BRIEF_v1.md, SHA-256 f44dc6b9b5cf27087102f8fc791e2a8852c29593fde2e427054b8443371c2d46.

The statement supplies context only. Its background bounds are not premises. The contract is the mathematical specification, and its conclusions are proved rather than assumed. All substantive probabilistic and graph estimates used below are proved here. There were no external sources, mathematical execution, or further delegation.

## 1. Setup

Fix an integer d >= 1. Put N = 2^d, q = N - 1, and A = F_2^d minus {0}. For each a in A there is one oriented edge (u_a, v_a), with distinct endpoints in a finite vertex set V. Parallel edges with different labels and isolated vertices are permitted. All edge counts and degrees below count multiplicity. Give the vertices independent fair bits e_v.

For x in the full row set F_2^d, define

L_e(x) = sum over a in A of 1{e_{u_a} = a dot x and e_{v_a} = 1 + a dot x},

delta_e = min over x in F_2^d of L_e(x).

Fix a deterministic H subset V. Let B, C, and M be the numbers of edges with respectively two, one, and zero endpoints in H. Let S subset A be the labels of the C crossing edges. Thus B + C + M = q and |S| = C. For each v outside H let D_v be its original degree, and put

T = sum over v outside H of D_v^2.

For t in F_2^d write w_S(t) = |{a in S: a dot t = 1}|, and set

W(S) = max over t of w_S(t),     D(S) = C - W(S).

Every expectation is with respect to the independent fair vertex bits. In particular E delta is the expectation of the realized minimum.

## 2. A finite bounded-difference minimum estimate

We first prove the needed probability estimate directly. Let Z_1, ..., Z_m be independent fair bits and let f_j(Z), indexed by a finite set J of cardinality n >= 2, be real-valued functions. Suppose changing coordinate i changes f_j by at most c_i, for every j. Put R = sum_i c_i^2 and mu_j = E f_j.

Then

E min_j f_j >= min_j mu_j - sqrt(R log n / 2).

Here is a proof, including R = 0. Fix j and reveal the bits successively. The Doob martingale for f_j has differences Delta_i. Given the first i-1 bits, let b_0 and b_1 be the two conditional expectations obtained by setting Z_i to 0 and 1 and averaging over the remaining bits. Pairing identical remaining-bit configurations shows |b_1 - b_0| <= c_i. Since Z_i is fair, Delta_i takes the two values +(b_1-b_0)/2 and -(b_1-b_0)/2 with equal conditional probabilities. Therefore, for every real lambda,

E[exp(lambda Delta_i) | Z_1, ..., Z_{i-1}]
= cosh(lambda(b_1-b_0)/2)
<= exp(lambda^2 c_i^2 / 8).

The elementary inequality cosh u <= exp(u^2/2) follows, for example, by comparing power-series terms: (2r)! >= 2^r r! for every integer r >= 0. Iterating the displayed conditional estimate gives

E exp(lambda(mu_j - f_j)) <= exp(lambda^2 R / 8).

For lambda > 0, the exponential of a maximum is at most the sum of the exponentials. Jensen's inequality consequently gives

E max_j(mu_j-f_j)
<= (1/lambda) log E exp(lambda max_j(mu_j-f_j))
<= (log n)/lambda + lambda R/8.

Pointwise, min_j f_j >= min_j mu_j - max_j(mu_j-f_j). If R > 0, choose lambda = sqrt(8 log n / R). The two error terms then sum to sqrt(R log n / 2), proving the estimate.

If R = 0, every c_i is zero. A function unchanged under each single-coordinate flip is constant on the finite bit cube, so f_j = mu_j for every j. The claimed estimate holds with equality. This also covers m = 0.

## 3. Conditional means and restricted-row diameter

Condition on a fixed configuration h = (e_v)_{v in H}. The remaining vertex bits are still independent and fair. Write

mu_h(x) = E[L_e(x) | (e_v)_{v in H} = h].

Changing a bit at v outside H changes at most D_v edge indicators, each by at most one. Thus the lemma in Section 2, with the N rows as its indices, yields

E[delta_e | h] >= min_x mu_h(x) - sqrt(T log N / 2).      (1)

This is valid for every h, including when T = 0. The internal-edge terms depend only on h and x and are unchanged by any outside-bit flip.

Let I_h(x) be the number of successful edges internal to H at row x. It is nonnegative. An edge with no endpoint in H has conditional success probability 1/4, since its two endpoints are distinct independent fair bits.

For a crossing label a, let p(a) be its unique endpoint in H. Define b_a = 0 if p(a) = u_a, and b_a = 1 if p(a) = v_a. The bit at the endpoint in H must equal a dot x + b_a. If it does, the independent outside bit meets its requirement with probability 1/2. Define

sigma_a(h) = (-1)^(e_{p(a)} + b_a),
F_h(x) = sum over a in S of sigma_a(h)(-1)^(a dot x).

Linearity of expectation, which does not require different crossing edges to have different outside endpoints, now gives

mu_h(x) = I_h(x) + M/4 + C/4 + F_h(x)/4.

Hence

min_x mu_h(x) >= M/4 + C/4 + (1/4) min_x F_h(x).      (2)

For any rows x and y, their characters at label a differ precisely when a dot (x+y) = 1. Each such label contributes a difference of absolute value two to F_h(x)-F_h(y); other labels contribute zero. It follows that

|F_h(x)-F_h(y)| <= 2 w_S(x+y) <= 2 W(S),

and therefore

max_x F_h(x) - min_x F_h(x) <= 2 W(S).      (3)

Complement every bit in H. This is a measure-preserving bijection of the uniform configurations h, and changes every crossing coefficient sigma_a(h) to its negative. Thus F_h is changed to -F_h, and

E_h min_x F_h(x) = -E_h max_x F_h(x).

Combining this identity with (3),

2 E_h min_x F_h(x)
= E_h[min_x F_h(x) - max_x F_h(x)]
>= -2 W(S).

Consequently E_h min_x F_h(x) >= -W(S). If S is empty, F_h is identically zero, and every identity remains valid. In particular when H is empty its unique bit configuration causes no problem: then S is empty as well. No distinctness assumption on the restricted row words has been used.

Taking expectations in (1) and (2) proves

E delta >= [M + C - W(S)]/4 - sqrt(T log N / 2)
        = [M + D(S)]/4 - sqrt(T log N / 2).      (4)

## 4. The two simplified fixed-set bounds

For t = 0, w_S(t) = 0. For nonzero t, choose a coordinate j with t_j = 1. The involution a -> a + e_j on F_2^d pairs one vector with dot product zero with one vector with dot product one. Exactly N/2 vectors have dot product one. None is zero, so exactly N/2 labels in A have dot product one. As S is a set of distinct labels,

W(S) <= min(C, N/2).

Thus

D(S) = C - W(S) >= (C - N/2)_+.

Also

M + (C-N/2)_+
= M+C - min(C,N/2)
>= q-B-N/2
= (q-1)/2-B.

Substitution in (4) establishes the entire claimed chain:

E delta >= [M+D(S)]/4-sqrt(T log N/2)
        >= [M+(C-N/2)_+]/4-sqrt(T log N/2)
        >= (q-1)/8-B/4-sqrt(T log N/2).      (5)

In the middle line, the notation means [M+(C-N/2)_+]/4 minus the square-root term. These arguments apply to every d >= 1 and every fixed H, without any restriction on orientations or multiplicities.

## 5. Necessary core inequalities

Suppose E delta < q/20. The last line of (5) gives

(q-1)/8-B/4-sqrt(T log N/2) < q/20.

Multiplying by four and rearranging proves, for every fixed H,

B + sqrt(8 T log N) > 3q/10 - 1/2.      (6)

For later use, the same rearrangement with E delta <= q/20-r gives

B + sqrt(8 T log N) >= 3q/10 - 1/2 + 4r.      (7)

Now put tau = q/(400 log N) and define deterministically

H_400 = {v: deg_G(v) > tau}.

Both q and log N are positive because d >= 1. Let h = |H_400|. The sum of all degrees, with multiplicity, is 2q. If h > 0, the strict defining inequality for membership gives

h tau < sum over v in H_400 of deg_G(v) <= 2q,

so h < 800 log N. If h = 0, the same conclusion follows from log N > 0. This proves the unconditional size assertion.

For a vertex outside H_400, D_v <= tau. Consequently

T <= tau sum over v outside H_400 of D_v
  <= 2q tau
  = q^2/(200 log N).

In particular,

sqrt(8 T log N) <= q/5,
sqrt(T log N/2) <= q/20.      (8)

Apply (6) and (8) to this deterministic H. If E delta < q/20, then

B_400 > q/10 - 1/2.

Similarly, (7) and (8) show that for every r > 0,

E delta <= q/20-r  implies  B_400 >= q/10 - 1/2 + 4r.

These are necessary conditions only. The proof has counted parallel edges separately throughout.

## 6. Simple graphs in dimension at least 32

Suppose the graph is simple. With h = |H_400|, there is at most one edge for each unordered pair of core vertices. Therefore

B_400 <= h(h-1)/2 <= h^2/2 < 320000 (log N)^2.

The last strict inequality also holds when h = 0, since log N > 0. Using log 2 < 1, we obtain

B_400 < 320000 d^2.      (9)

The inequality log 2 < 1 follows by integrating 1/t < 1 from 1 to 2.

For all integers d >= 32,

2^d - 6 >= 3200000 d^2.      (10)

For completeness, at d = 32 the left side is 4,294,967,290 and the right side is 3,276,800,000. If (10) holds for d >= 32, then

2^(d+1)-6 = 2(2^d-6)+6
          >= 6400000 d^2+6
          >= 3200000 (d+1)^2,

because 2d^2 >= (d+1)^2 for d >= 3. This proves (10) by induction.

By (9) and (10),

B_400 < (2^d-6)/10 = q/10-1/2.

If E delta < q/20, Section 5 would give the opposite strict inequality B_400 > q/10-1/2. That is impossible. Therefore every simple graph in the contract satisfies

E delta >= q/20 whenever d >= 32.

For 1 <= d <= 31, every L_e(x) is a nonnegative count, so E delta >= 0, while q <= 2^31-1. Hence

E delta >= q/20-(2^31-1)/20.

For d >= 32 the already proved stronger bound implies this same inequality. It consequently holds for every d >= 1.

## 7. Fixed degeneracy, including multiplicities

Assume k >= 1 is an integer and the multigraph is k-degenerate with multiplicities in the precise sense of the contract. Any induced subgraph on h vertices has at most kh edges counted with multiplicity. Indeed, remove a vertex of current degree at most k, then repeat on the remaining induced subgraph. Each edge is counted exactly once, when its first endpoint is removed, so summing the removed degrees gives at most kh. When h = 0 the assertion holds with both sides zero.

Apply this to H_400. Its induced edge count satisfies

B_400 <= k |H_400| < 800k log N.

In particular B_400 <= 800k log N. The last line of (5), followed by (8), gives

E delta >= (q-1)/8-B_400/4-q/20
        = 3q/40-1/8-B_400/4
        >= 3q/40-1/8-200k log N.

Equivalently, using q = N-1,

q/20-E delta
<= 200k log N-q/40+1/8
 = 200k log N-N/40+3/20.      (11)

For every positive real u, log u <= u-1. This follows, for instance, since u-1-log u has derivative 1-1/u, is decreasing up to u = 1, increasing after u = 1, and equals zero there. Set u = N/(8000k), which is positive. Then

200k log N-N/40
= 200k[log(8000k)+log u-u]
<= 200k[log(8000k)-1].

Combining with (11) proves, in every d >= 1,

E delta >= q/20-C(k),
C(k) = 200k[log(8000k)-1]+3/20.

This argument genuinely uses degrees counted with multiplicity in the removal step. Degeneracy of the underlying simple support alone does not supply that estimate and is not a premise here.

## 8. Coverage and limitations

The arguments establish all conclusions of the supplied contract, with the exact constants and strict versus non-strict inequalities stated there. They cover empty H, empty S, T = 0, repeated restricted row words, isolated vertices, arbitrary fixed orientations, parallel edges where the claim permits them, d = 1, and all larger dimensions. All minima and maxima are over the full finite row set, including the zero row. The finite vertex set and row set make every conditional expectation and extremum well-defined; no interchange of a minimum with expectation has been assumed.

H was fixed independently of the random bits throughout. H_400 satisfies this requirement because it is defined only from the graph. The argument does not assert a formula at d = 0, where the contract expressly makes no claim involving log N.

This is an independent finite-object reconstruction only. It provides neither an infinite-game correspondence nor a universal q/20 estimate for arbitrary loopless multigraphs. No unseen proof was read, evaluated, or given a verdict, and no result was promoted.

<!-- UB007 END SOURCE 45 -->


## Section 46: AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md

Source bytes: 5559

SHA-256: b9882d7d91b1651ecdf6015628825375a5526171d7aba62f1fc24fc92f8032ca

<!-- UB007 BEGIN SOURCE 46 -->
# Independent reconstruction input manifest

Version: 1. Date: 2026-10-08 UTC.

## Assignment and isolation

The parent assigned a fresh, proof-blind independent reconstruction of every conclusion of the finite-object CONTRACT_v1.md, with no imported premises and no verdict on any unseen proof. The assignment authorized reading exactly the three pre-existing campaign files listed below and writing only the two named reconstruction outputs in AUDITS/HEAVY_CORE_CONCENTRATION_v1. It prohibited proof/author/audit/checklist/leakage/routes/registry/failed/history/team or directory-listing reads, mathematical execution, external access, further delegation, and promotion.

The worker did not inspect any such prohibited content. No other worker's mathematical findings or proof hints were received. The parent's task description supplied the candidate name, input/output paths, exact expected input hashes, scope, restrictions, and reporting instructions; it supplied no additional mathematical premise or proof plan.

## Exact allowlisted file inputs

All paths below are relative to /workspace/scratch/460af07d77b1/levine_campaign. Each hash was computed locally before the file content was read, and matched the parent-supplied value.

1. STATEMENT.md
   - Revision: frozen S0001.
   - SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5.
   - Exposure: entire file.
   - Role: campaign context and boundaries only. The user-supplied game bounds and any other historical/status language in this file were not used as mathematical premises.
   - Its GitHub URL and source-blob identifier were seen as text only; neither was opened or otherwise retrieved.

2. CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/CONTRACT_v1.md
   - Revision: version 1.
   - SHA-256: 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7.
   - Exposure: entire file.
   - Role: sole mathematical specification. Its definitions and quantified hypotheses define the objects; every claimed conclusion is independently derived in the reconstruction rather than treated as an established result.

3. CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/BRIEF_v1.md
   - Revision: version 1.
   - SHA-256: f44dc6b9b5cf27087102f8fc791e2a8852c29593fde2e427054b8443371c2d46.
   - Exposure: entire file.
   - Role: proof-blind reconstruction instructions and scope. It contains no mathematical proof plan used by the worker.

## Other exposures and dependencies

- The parent assignment text, system/developer instructions, tool descriptions, environment metadata, working-directory path, UTC date/time reminders, and administrative tool results were visible.
- These supplied operating instructions and context, not additional mathematical premises.
- The worker used general elementary mathematical knowledge: finite conditional expectation, finite Doob martingale telescoping, Jensen's inequality for the exponential, elementary exponential/hyperbolic-cosine power series, natural logarithms, elementary differentiation/integration, finite-field dot products, and elementary graph counting. The bounded-difference moment estimate, minimum estimate, row-diameter estimate, complement-symmetry step, core bounds, numerical dimension threshold, and degeneracy optimization are derived explicitly in the reconstruction. There is no imported theorem dependency from another campaign artifact.
- All arithmetic in the mathematical argument was performed by reasoning while drafting. No calculator, computation script, theorem prover, enumeration, simulation, browser, web search, external source, or delegated worker was used.
- No campaign directory listing or search was performed. No proof, author manifest, other audit, checklist, leakage report, routes, registry, failed-work record, history, or team output was read.
- The worker's own reconstruction text and its administrative file hash are also visible to the worker. This is newly generated output, not an additional proof input.

## Administrative operations

The worker used shell tools only for the following authorized administrative operations:

1. Compute SHA-256 digests of the three allowlisted inputs.
2. Read those three inputs with cat.
3. Create the specified output directory if necessary, without listing or reading its contents.
4. Write each specified output using shell noclobber redirection, so an existing file is not overwritten.
5. Mark each output read-only with chmod 444.
6. Compute hashes of the generated output files and, if needed, recheck hashes of the three allowlisted inputs.

No command executed mathematical analysis. The creation and hashing operations do not expand the set of mathematical inputs.

## Output artifacts

1. AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_v1.md
   - SHA-256: 79c1b238c8754baf6799d39878fb6888a373451d0311106297d16a7febdca609.
   - Result: complete independent arguments for every contract conclusion, including all listed edge cases and the finite-object boundary.
   - Written with exclusive/no-clobber semantics and made read-only immediately after creation. No revision or replacement was performed.

2. AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
   - This manifest.
   - Written with exclusive/no-clobber semantics and made read-only immediately after creation. Its SHA-256 digest is reported to the parent after creation; it is not inserted here, avoiding a self-referential hash.

No result was promoted, no verdict on an unseen proof was rendered, and no files outside these two outputs were modified by this worker.

<!-- UB007 END SOURCE 46 -->


## Section 47: AUDITS/HEAVY_CORE_CONCENTRATION_v1/COMPARISON_v1.md

Source bytes: 24070

SHA-256: f04de72a1a5a37a469a613556f1d839f0d60fa3beb62349a434f91c0dc4b1033

<!-- UB007 BEGIN SOURCE 47 -->
# Exact-version comparison: heavy-core concentration

Version: 1. Date: 2026-10-08 UTC.

## 1. Verdict and exact scope

**PASS** for mathematical correctness of the supplied reconstruction and for agreement of that reconstruction with the exact supplied contract and author proof, under PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md.

This verdict is bound to these exact bytes:

- CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/CONTRACT_v1.md: SHA-256 90f805b615e2b26036fac28a562738fae4e4e536be6afe36d35d73d08f346b8fc7 is NOT the input hash; the correct hash is recorded immediately below to avoid any ambiguity.
- Contract, actual verified SHA-256: 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7.
- CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/PROOF_v1.md: SHA-256 50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823.
- AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_v1.md: SHA-256 79c1b238c8754baf6799d39878fb6888a373451d0311106297d16a7febdca609.
- AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md: SHA-256 b9882d7d91b1651ecdf6015628825375a5526171d7aba62f1fc24fc92f8032ca.
- PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md: SHA-256 bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441.

The complete input inventory is in COMPARISON_INPUT_MANIFEST_v1.md. The author input manifest is also version-bound there. No changed mathematical bytes inherit this verdict.

The reconstruction is independently checked here, rather than accepted on its own assertion of success. Both arguments establish every contracted output. Their central crossing-label lemmas are exact algebraic reorganizations, not a replacement proof of an unrelated intermediate fact. All additional concentration and graph-counting ingredients needed for the outputs are present and correct in both arguments. No missing substantive step was supplied by importing another candidate or a promoted premise.

This is a comparison verdict only. It does not confer promotion, hostile-audit success, leakage clearance, or completion of the infinite-game conjecture. No inaccessible gate or history was consulted.

## 2. Hypothesis, quantifier, and object correspondence

References P and R below mean the exact PROOF_v1.md and RECONSTRUCTION_v1.md identified above. C means the exact CONTRACT_v1.md.

1. **Dimension and labels.** C, P Section 1, and R Section 1 all quantify over every integer d >= 1, use N = 2^d and q = N-1, and have exactly one edge for each a in A = F_2^d minus {0}. The label map is injective as a map from edges to A even when endpoints repeat. Both arguments use that distinct-label fact in bounding W(S), and neither assumes independently sampled labels. All logarithms are natural. Neither extends a log N formula to d = 0.

2. **Graph domain.** The vertex set V is finite and otherwise arbitrary. Every ordered edge (u_a,v_a) has distinct endpoints; orientations are fixed and arbitrary. Parallel unordered endpoint pairs and isolated vertices are allowed. Every degree and edge count includes multiplicity. P Section 1 and R Section 1 exactly match C. Distinct endpoints are used to obtain the 1/4 conditional mean on an edge with two outside endpoints; this would not hold for loops, which are excluded.

3. **Probability law and order of operations.** Every vertex receives an independent fair F_2 bit. The loss L_e(x) in both arguments is precisely the specified count of edges satisfying e_{u_a} = a dot x and e_{v_a} = 1+a dot x. Every minimum is over all N ambient rows, including x = 0. The object E delta is the expectation of min_x L_e(x), not min_x E L_e(x). P Sections 2 and 4 and R Sections 2 and 3 explicitly control the gap rather than interchanging these operations.

4. **Fixed H.** The fixed-set claims hold for every deterministic H subset V selected independently of the random bits. H may be chosen from the graph, labels, and orientations. Neither argument optimizes H after seeing bits. In particular H_400 is an admissible deterministic set. No hypothesis restricts the size of H for the universal fixed-set bound.

5. **Partition and degree data.** B, C, and M count, respectively, edges with two, one, and zero endpoints in H, so B+C+M = q. S is exactly the set of C crossing labels. For v outside H, D_v is the original degree. P deletes internal edges before concentration, but deletion affects no D_v for v outside H. R retains all edges for concentration and uses those same D_v. Both use T = sum_{v outside H} D_v^2, W(S) = max_t |{a in S:a dot t=1}|, and D(S) = C-W(S). R's auxiliary w_S(t) is the count inside P's definition of W(S). D(S) and D_v have different types and are never interchanged.

6. **Crossing-edge orientation objects.** P's j(a) and R's p(a) are the unique endpoint in H. P's r_a and R's b_a are the same offset: zero when that endpoint is u_a and one when it is v_a. P's heavy configuration h and R's conditioned configuration h have the same uniform law. R sometimes writes e_{p(a)} within a formula conditioned on h; there it is the fixed coordinate h_{p(a)}.

7. **Simple graphs.** Simplicity is imposed only for the simple-graph conclusions and means at most one edge for each unordered pair, irrespective of orientation. There is no maximum-degree or degeneracy assumption in that conclusion. Both arguments enforce exactly that condition when bounding the number of internal edges by the number of unordered pairs.

8. **Degenerate graphs.** For each integer k >= 1, the separate degeneracy conclusion assumes every nonempty induced subgraph has a vertex of degree at most k, counting parallel edges. P Section 6 and R Section 7 use precisely this iterative-removal hypothesis. They do not substitute degeneracy of the underlying simple support. The constant C(k) is independent of d, V, labels, and orientations.

9. **Deficit parameter and logical direction.** The quantitative core implication is for every real r > 0 satisfying E delta <= q/20-r. Both proofs preserve its non-strict conclusion. The implication from E delta < q/20 has a strict conclusion. Neither treats either necessary core condition as sufficient.

## 3. Independent correctness check of the reconstruction

### 3.1 Conditional bounded differences, including constants

R Section 2 proves a finite-bit-cube lemma for n >= 2 functions indexed by J and uniform independent bits. A bound c_i on the absolute change under a flip bounds the difference between the two conditional future means by c_i: the two expectations average over identical remaining-bit configurations. Given the prefix, the martingale increment is a fair symmetric pair of values whose absolute value is at most c_i/2. Its conditional moment-generating function is therefore at most exp(lambda^2 c_i^2/8).

The displayed cosh bound is justified by the power-series coefficient comparison (2r)! >= 2^r r!. Applying the estimate to either sign and successively conditioning gives E exp(lambda(mu_j-f_j)) <= exp(lambda^2 R/8), with R = sum c_i^2. Exponentiating the maximum, bounding it by the sum of n exponentials, and applying finite Jensen gives the error (log n)/lambda + lambda R/8. Finite Jensen is an explicitly invoked elementary background inequality, not a hidden candidate dependency.

For R > 0, lambda = sqrt(8 log n/R) is positive and the error is sqrt(R log n/2). The pointwise inequality min_j f_j >= min_j mu_j-max_j(mu_j-f_j) has the correct direction. For R = 0, every function is constant on the connected finite bit cube, including the zero-coordinate cube. Thus the zero-error case is valid. No independence between the different functions or rows is needed.

In the graph application, conditioning on h leaves the outside bits independent and fair. A flip at v outside H changes at most D_v indicators, each by at most one, even with parallel edges. Applying the lemma with n = N and R = T gives R Section 3 equation (1). The internal-edge count I_h(x) is fixed under those outside flips and causes no change to the concentration constant.

### 3.2 Conditional means and the crossing-label estimate

For a crossing edge the fixed endpoint must satisfy h_{p(a)} = a dot x+b_a. If it does, the fair outside endpoint succeeds with probability 1/2. The character identity

(1/2)1{h_{p(a)} = a dot x+b_a}
= [1+(-1)^(h_{p(a)}+b_a)(-1)^(a dot x)]/4

therefore verifies R's exact conditional mean

mu_h(x) = I_h(x)+M/4+C/4+F_h(x)/4.

The term I_h(x) is nonnegative for each h and x, so dropping it gives a valid lower bound after taking the minimum. Linearity of expectation suffices: no unsupported independence among edge indicators is used.

For any rows x,y, exactly w_S(x+y) crossing characters can differ. Each corresponding signed summand changes by at most two in absolute value. Hence the range of F_h across rows is at most 2W(S). Complementing every heavy bit changes all crossing signs simultaneously and preserves the uniform distribution on h. Consequently E_h min F_h = -E_h max F_h, and the range bound gives E_h min F_h >= -W(S). This remains valid when S is empty, because F_h is then identically zero. It proves the first fixed-set bound with its exact coefficient 1/4.

For nonzero t, the involution a -> a+e_j with t_j = 1 pairs the full F_2^d into opposite dot-product values. Exactly N/2 vectors give dot product one, and zero is not among them. Thus W(S) <= min(C,N/2). It follows that D(S) >= (C-N/2)_+. Also M+(C-N/2)_+ >= M+C-N/2 = (q-1)/2-B. Dividing by four gives both remaining fixed-set inequalities with no missing case or constant.

### 3.3 Core thresholds and strictness

Rearranging the last fixed-set bound under E delta < q/20 gives

B+sqrt(8T log N) > 3q/10-1/2.

The identity 4sqrt(T log N/2) = sqrt(8T log N) accounts for the constant. Under E delta <= q/20-r the same algebra gives the corresponding >= bound with +4r.

For tau = q/(400 log N), q and log N are positive. The strict degree threshold and the degree sum 2q imply |H_400| < 800 log N, including the empty-core case. Outside the core, D_v <= tau, so

T <= tau sum_{v outside H_400} D_v <= 2q tau = q^2/(200 log N).

Thus sqrt(8T log N) <= q/5 and sqrt(T log N/2) <= q/20. Subtraction yields B_400 > q/10-1/2 or, with deficit r, B_400 >= q/10-1/2+4r. All multiplicities are counted. A threshold below one does not invalidate the argument: then all positive-degree vertices belong to H_400 and the outside degree sum is zero.

### 3.4 Simple-graph conclusion

Simplicity gives B_400 <= h(h-1)/2 <= h^2/2 < 320000(log N)^2 < 320000d^2, using log 2 < 1. The strict estimate also holds at h = 0. The elementary dimension estimate 2^d-6 >= 3200000d^2 holds at d = 32 by the displayed exact integer comparison and propagates because 2d^2 >= (d+1)^2 for d >= 3. Therefore B_400 < (2^d-6)/10 = q/10-1/2 for all d >= 32. This contradicts the necessary core bound if E delta < q/20, proving E delta >= q/20.

For 1 <= d <= 31, nonnegativity of every realized loss gives E delta >= 0, and q <= 2^31-1. This proves the all-dimension additive bound. These are analytical integer comparisons, not executed computations or a finite-enumeration substitute.

### 3.5 Degeneracy conclusion

Successively removing a vertex of current induced degree at most k charges each internal edge once, and at most k edges per removed vertex. Thus an induced subgraph on h vertices has at most kh edges with multiplicity. It follows that B_400 <= 800k log N. The universal bound and the concentration threshold give

E delta >= 3q/40-1/8-200k log N.

Equivalently,

q/20-E delta <= 200k log N-N/40+3/20.

For u = N/(8000k) > 0, the internally justified inequality log u <= u-1 gives

200k log N-N/40 <= 200k[log(8000k)-1].

This proves the exact C(k) for every d >= 1. There is no asymptotic remainder, missing small-dimension case, or simple-support substitution.

**Independent reconstruction correctness: PASS.**

## 4. Central-mechanism equivalence, with an explicit transformation

### 4.1 Common intermediate and its exact dictionary

The common intermediate is a lower bound [M+D(S)]/4 on the heavy-bit average of the minimum conditional mean after discarding nonnegative internal contributions. Both obtain it by complement symmetry of the same crossing targets and the same diameter of the restricted row code. Both then subtract the same outside-bit concentration penalty.

Let c_x(a) = a dot x and z_h(a) = 1+h_{p(a)}+b_a. Since r_a = b_a and j(a) = p(a), this z_h is exactly P's target word. Define, for a general word w in F_2^S,

F_w(x) = sum_{a in S} [-(-1)^(w(a))](-1)^(c_x(a)).

For w = z_h this is precisely R's F_h(x). Coordinate by coordinate,

dist(w,c_x) = [C+F_w(x)]/2.

Consequently

d(w,C_S) = [C+min_x F_w(x)]/2,
d(bar w,C_S) = [C-max_x F_w(x)]/2,

d(w,C_S)+d(bar w,C_S)
= C-[max_x F_w(x)-min_x F_w(x)]/2.

Since D(S) = C-W(S), P's central pointwise inequality

d(w,C_S)+d(bar w,C_S) >= D(S)

is exactly equivalent to R's pointwise range inequality

max_x F_w(x)-min_x F_w(x) <= 2W(S).

This equivalence holds for every word w, not merely after averaging and not merely for target words realized by one graph. It uses the same row set, labels, and orientation offsets. P proves the pointwise inequality through separation from the complemented code and the Hamming triangle inequality. R proves the equivalent range bound by summing changes over differing coordinates. The identity min_{x,y} dist(c_x,bar c_y) = C-W(S) in P is the complemented form of the identical restricted-row diameter W(S) used in R; every difference x+y ranges over the full row space.

Under h -> h+1_H, z_h is complemented and F_h is negated. Thus P's averaged conclusion E_h d(z_h,C_S) >= D(S)/2 translates exactly into R's E_h min_x F_h(x) >= -W(S). The conditional-mean expressions M/4+(1/2)dist(z_h,c_x) and M/4+C/4+F_h(x)/4 are identical. This is an exact reorganization of the same central lemma and mechanism, allowed by the amendment; it is not validation based only on matching final constants.

### 4.2 Deleting internal edges versus retaining them

P writes L'_e(x) = L_e(x)-I_h(x), mu'_h(x) = E[L'_e(x)|h], and uses delta_e >= min_x L'_e(x). R instead concentrates L_e(x) directly and only then uses I_h(x) >= 0. The exact relation is

mu_h^R(x) = I_h(x)+mu_h^P(x),
mu_h^R(x)-L_e(x) = mu_h^P(x)-L'_e(x).

The centered deviations are identical for every h, outside-bit pattern, and x. Their flip bounds and T are therefore identical. Also min_x mu_h^R(x) >= min_x mu_h^P(x). Either ordering yields the same contracted lower bound. Keeping I_h until after concentration introduces no compatibility assumption and does not replace the central proof.

### 4.3 Concentration presentations

P Section 4 proves the interval-length exponential bound for arbitrary finite-support centered variables, then applies it to the conditional reveal martingale. R Section 2 proves its fair-two-point specialization directly using cosh. The actual increments here are exactly the fair-two-point variables in R, so no stronger hypothesis is needed. Both produce the identical conditional bound exp(lambda^2 T/8), followed by a finite-row exponential maximum estimate, the same lambda optimization, and a separate zero-variance treatment. P's generality beyond fair two-point increments is additional internally proved breadth, not a contract obligation missing from R.

P proves finite logarithmic averaging directly; R invokes elementary finite Jensen. These are equivalent elementary averaging steps. Neither treats a concentration result from another candidate as an assumed lemma.

### 4.4 Threshold, simple-graph, and degeneracy presentations

P Section 5 establishes a family of thresholds H_K for all real K > 0. R Section 5 derives directly its K = 400 specialization, which is the entire threshold family required by C. The unrestricted fixed-H bound in R is still universal, so this specialization changes no contracted quantifier. P's additional K-family is verified by its own degree-sum argument and is not an omitted contract output.

For simple graphs, P Section 7 substitutes the internal-edge cap into the expectation lower bound. R Section 6 argues by contradiction against the necessary core consequence of that same bound. The dimension inequality is identical after rearrangement: 2^d >= 3200000d^2+6. The two routes are direct and contrapositive presentations of the same bound and core counting, with the same threshold and small-dimension fallback.

P Section 6 and R Section 7 use the identical multiplicity-counting removal argument and the identical logarithmic optimization, merely solving for opposite sides of the final inequality. Changing the order of the simple and degenerate applications introduces no dependency cycle.

**Central-mechanism agreement under the amendment: PASS.**

## 5. Dependency and shared-lemma bookkeeping

There is no admitted promoted mathematical premise in either checked argument. The contract specifies what must be proved; its conclusions are not premises. The frozen game statement supplies only context, and its background bounds are unused.

The following exact-version internal matches record the shared mathematical ingredients. Every P reference is to proof hash 50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823; every R reference is to reconstruction hash 79c1b238c8754baf6799d39878fb6888a373451d0311106297d16a7febdca609.

- Crossing conditional-mean identity: P Section 2, equation (6); R Section 3, the displayed mu_h identity. Proved internally in both; orientation dictionary is in Section 2 above.
- Complement/diameter lemma: P Section 3, equations (7)-(10); R Section 3, equations (2)-(4). Central equivalent presentations; exact algebraic equivalence is in Section 4 above.
- Conditional bounded-difference minimum lemma: P Section 4, equations (12)-(16); R Section 2 and Section 3 equation (1). Incidental shared concentration ingredient, internally proved in both with the exact needed constant; no external lemma is assumed.
- Half-space count and D(S) simplification: P Section 3, equations (9) and (11); R Section 4. Same internally proved pairing argument and algebra.
- Threshold/core estimate: P Section 5, equations (17)-(19) with K = 400; R Section 5, equations (6)-(8). Internally proved degree-sum bound and rearrangement.
- Degeneracy edge count and deficit optimization: P Section 6; R Section 7. Internally proved charging argument and log u <= u-1 optimization.
- Simple-core count and dimension threshold: P Section 7, equations (21)-(23); R Section 6, equations (9)-(10). Internally proved pair count, base comparison, and induction.

The author manifest discloses an exposed candidate source with SHA-256 e031770df06238d17f5209ef74cdb41dabbad77ef50a982cf94d1fd8e9190057 and describes it as guidance, not an admitted premise. That disclosure was seen only inside the allowlisted author manifest. The named source itself and all other files merely named there were not opened. The author's proof supplies its own derivations of all needed ingredients, so correctness here does not depend on accepting that source. This comparison does not independently verify the source's provenance or adjudicate its relationship to an unexamined candidate family.

The reconstruction manifest reports that its only campaign reads were STATEMENT.md, CONTRACT_v1.md, and BRIEF_v1.md, with the matching hashes. Its mathematical content is consistent with a complete standalone reconstruction. This comparator verifies its mathematical argument and the supplied exposure record; it does not claim a separate forensic or leakage audit.

No shared incidental lemma has been silently granted mathematical status merely because its provenance is recorded. No proof link in this comparison gives retroactive author exposure to the reconstruction worker.

## 6. Output-by-output comparison verdicts

1. Universal fixed-set chain for every admissible object and every fixed H: P equations (1), (10), (11), (16); R equations (4), (5). Same three expressions, coefficients, T penalty, and direction. **PASS.**
2. Necessary inequality for every fixed H when E delta < q/20: P Section 5; R equation (6). Same strict bound B+sqrt(8T log N) > 3q/10-1/2. **PASS.**
3. Unconditional size |H_400| < 800 log N and conditional B_400 > q/10-1/2: P Section 5 at K = 400; R Section 5. Same deterministic core and multiplicity. **PASS.**
4. For every r > 0, E delta <= q/20-r implies B_400 >= q/10-1/2+4r: P Section 5 final paragraph; R equations (7), (8) and following implication. Same non-strict conclusion. **PASS.**
5. Every simple object satisfies E delta >= q/20 for every d >= 32 without other graph assumptions: P Section 7; R Section 6. Same dimension threshold and permitted domain. **PASS.**
6. Every simple object in every d >= 1 satisfies E delta >= q/20-(2^31-1)/20: P Section 7; R Section 6. Same additive constant and full small-dimension coverage. **PASS.**
7. For every integer k >= 1, every multiplicity-counting k-degenerate object in every d >= 1 satisfies E delta >= q/20-C(k), C(k) = 200k[log(8000k)-1]+3/20: P Section 6; R Section 7. Same constant and quantifier order. **PASS.**
8. Finite-object boundary, with no universal unrestricted-multigraph q/20 theorem or infinite-game correspondence: C boundary; P Sections 1 and 8; R scope and Section 8. Same limitation. **PASS.**

## 7. Edge-case and boundary checks

- Empty H implies S is empty; all unconditioned edges have two outside endpoints. Both conditioning and complement arguments remain valid.
- Empty S gives W(S) = D(S) = 0, a unique empty restricted word, and F_h = 0. No injectivity of restriction is required.
- H = V or no positive-degree vertex outside H gives T = 0. P's retained loss is zero; R's loss is deterministic conditional on h. Neither divides by T in this branch.
- Repeated restricted row words remain among the full N row indices. Minima and maxima are unaffected by duplicates; the exponential sum uses N, which is a valid upper bound with duplicates. The zero row is never removed.
- Isolated vertices contribute zero to D_v and T; revealing or complementing their bits does not change any required identity.
- Parallel edges may correlate losses but are included separately in every flip bound, degree sum, and removal count. No edge-independence assumption occurs. Simplicity is invoked only in its designated application.
- Every d >= 1 gives q > 0 and log N > 0, so the threshold and optimized positive lambda are well-defined when T > 0. The d = 1 case is within every universal argument. The small-dimension simple bound is handled by nonnegativity.
- The d = 0 aside in P is expressly outside the theorem's logarithmic claims; R and C likewise make no such claim.
- No selection of bits, conditioning on a rare favorable event, loss of original probability mass, or adaptation of H to e is present.
- The infinite Levine target in STATEMENT.md requires additional obligations that are not supplied by either finite argument. This PASS does not assert those obligations.

## 8. Immutable equivalence-group record and final disposition

For this comparison only, record the central-mechanism equivalence class HEAVY_CORE_CONCENTRATION_v1-PROOF-RECONSTRUCTION. Its exact members are P Section 3 and R Section 3, identified by their full-file hashes above. Its common central lemma is the restricted-row complement/diameter bound and its complement-symmetric averaged conditional-mean consequence. The exact transformation is recorded in Section 4. The controlling amendment is hash bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441.

This immutable record groups two presentations within one candidate packet. It does not merge different candidate directories, assess unlisted candidate families, rewrite any original artifact, erase any historical verdict, or change the status of an external shared lemma. Every original input remains unchanged.

Final exact-version verdict: **PASS**. No mathematical mismatch, missing contracted output, changed probability law, unproved compatibility, or genuinely replaced central mechanism was found. No promotion was performed.

<!-- UB007 END SOURCE 47 -->


## Section 48: AUDITS/HEAVY_CORE_CONCENTRATION_v1/COMPARISON_INPUT_MANIFEST_v1.md

Source bytes: 10320

SHA-256: e5e105c09a6a2aa9e0b8f2aa7e3002ee492177b8a6541d8ae0a8ca59266fc4a9

<!-- UB007 BEGIN SOURCE 48 -->
# Exact-version comparison input manifest

Version: 1. Date: 2026-10-08 UTC.

## 1. Assignment, authorization, and isolation

The parent assigned a fresh comparator to check the supplied reconstruction independently and map all hypotheses, objects, quantifiers, dependencies, outputs, and central mechanisms to the supplied author proof and contract. Equivalent central reorganizations were explicitly permitted under the supplied user amendment. A genuinely replaced central proof, an omitted substantive step, or an unproved shared lemma could not be validated merely by obtaining the same final conclusion. The assignment permitted only the eight pre-existing inputs below and the two specified new outputs.

The parent supplied the expected proof, contract, reconstruction, and reconstruction-manifest hashes. All four matched the locally measured values. The assignment supplied no additional mathematical premise or verdict. This comparison is not a proof-blind reconstruction: the comparator was expressly authorized to read both completed arguments.

No premises directory, hostile-audit file, leakage report, route file, registry, other campaign file, conversation history, team output, or directory listing was read. Paths and source descriptions appearing as text inside the allowlisted author manifest were not followed. No web or external source was accessed. No mathematical execution, numerical experiment, symbolic engine, enumeration, or delegation occurred. Only administrative reading, file creation, read-only marking, and SHA-256 hashing used tools.

## 2. Complete exact input inventory

All paths are relative to /workspace/scratch/460af07d77b1/levine_campaign. Each input was read in full within the allowed tool results; the proof, author manifest, and reconstruction were reread individually to avoid relying on the truncated combined display.

1. STATEMENT.md
   - SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5.
   - Revision: frozen S0001.
   - Role: exact infinite-game target and finite-result scope boundary. The user-supplied background bounds were not mathematical premises. The displayed source URL and blob were not retrieved.

2. PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md
   - SHA-256: bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441.
   - Role: controlling user-directed rule on equivalent central reorganizations and shared-lemma bookkeeping. Its quoted user instruction and stated restrictions were read in full. It supplies no mathematical lemma and confers no promotion status.

3. CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/CONTRACT_v1.md
   - SHA-256: 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7.
   - Role: complete finite-object specification, definitions, hypotheses, quantifiers, outputs, constants, edge cases, and boundary. Its conclusions were checked, not treated as established premises.
   - Hash matched the parent-supplied expectation.

4. CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/BRIEF_v1.md
   - SHA-256: f44dc6b9b5cf27087102f8fc791e2a8852c29593fde2e427054b8443371c2d46.
   - Role: reconstruction scope and zero-hint brief; the comparator was separately authorized to read completed proof and reconstruction. No independent proof hints are contained in this brief.

5. CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/PROOF_v1.md
   - SHA-256: 50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823.
   - Role: exact author argument to be checked and compared. Full exposure to every definition, proof step, application, and scope statement.
   - Hash matched the parent-supplied expectation.

6. CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/AUTHOR_INPUT_MANIFEST_v1.md
   - SHA-256: 222afd687e2e79fb9bb6a928cc25601d81504ad9f961842570dbda50796632eb.
   - Role: author exposure/provenance declarations and exact output hashes. The source paths, hashes, mathematical summaries, and historical descriptions printed within it were visible. None of their named files was opened. Their mathematical assertions or status claims were not assumed.

7. AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_v1.md
   - SHA-256: 79c1b238c8754baf6799d39878fb6888a373451d0311106297d16a7febdca609.
   - Role: exact independent reconstruction whose correctness was assessed directly, including the bounded-difference lemma, conditional character-sum argument, core deductions, simple-graph bound, and degeneracy bound.
   - Hash matched the parent-supplied expectation.

8. AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
   - SHA-256: b9882d7d91b1651ecdf6015628825375a5526171d7aba62f1fc24fc92f8032ca.
   - Role: reconstruction exposure record. Its declared three-file campaign inputs have matching hashes in the present inventory. Its declarations were not substituted for a mathematical correctness check, nor interpreted as a separate completed leakage audit.
   - Hash matched the parent-supplied expectation.

These are the only pre-existing campaign inputs. The locally computed SHA-256 inventory was printed after the first combined content read, then rechecked at completion. This manifest does not claim that hashing preceded the initial reads.

## 3. Other exposures and mathematical dependencies

The comparator saw the parent's assignment, general system/developer/tool instructions, environment metadata, working-directory path, and date/time reminders. Administrative command output and the comparator's own newly generated text and hashes were also visible. None supplies a new mathematical premise.

Elementary mathematical background used in checking the arguments includes finite conditional expectations and martingales, finite Jensen/convexity, elementary exponential and cosh power series, natural logarithms and elementary calculus, finite-field dot products, Hamming distance, and elementary graph counts. All substantive candidate lemmas required for the contracted theorem are proved in the checked arguments. No imported campaign theorem or promoted premise is admitted.

Shared-lemma bookkeeping is explicit in COMPARISON_v1.md Section 5: each matched ingredient has author and reconstruction section/equation references, bound to the full proof and reconstruction hashes. Incidental concentration, pairing, threshold, degeneracy, and simple-core ingredients are internally justified. The core complement-code and character-diameter statements are algebraically equivalent; the exact dictionary is in Section 4. No missing mathematical step is excused through provenance.

The author manifest's disclosed source SHA-256 e031770df06238d17f5209ef74cdb41dabbad77ef50a982cf94d1fd8e9190057 is recorded only as supplied provenance, not as an input read or an admitted premise. No assessment of an unexamined candidate family follows from that disclosure.

## 4. Immutable equivalence-group record

Group identifier: HEAVY_CORE_CONCENTRATION_v1-PROOF-RECONSTRUCTION.

Exact members:

- Author complement-code presentation: CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/PROOF_v1.md Section 3; full-file SHA-256 50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823.
- Reconstruction character-diameter presentation: AUDITS/HEAVY_CORE_CONCENTRATION_v1/RECONSTRUCTION_v1.md Section 3; full-file SHA-256 79c1b238c8754baf6799d39878fb6888a373451d0311106297d16a7febdca609.

Controlling amendment: PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md, SHA-256 bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441.

Common intermediate: the complement-symmetric crossing-label bound giving the heavy-bit average minimum retained conditional mean at least [M+D(S)]/4. For w = z_h, dist(w,c_x) = [C+F_h(x)]/2. Under this identity, the complementary-distance sum bound is precisely the row-range bound. See COMPARISON_v1.md Section 4 for the full pointwise conversion and compatibility with the conditioning/concentration stages.

This is an explicit immutable grouping of two equivalent presentations within the same candidate packet, not a merge of distinct candidates. It retains the original proof, contract, brief, input manifests, and reconstruction unchanged. No other group, source, or historical verdict is assessed or altered.

## 5. Administrative operations and output freeze

Administrative tool use comprised:

1. Read exactly the eight allowlisted input paths, with direct named-file cat commands.
2. Compute SHA-256 hashes of those named input files.
3. Write the two specified output files using shell noclobber redirection; an existing file would cause a failure rather than replacement.
4. Mark each new output read-only with chmod 444.
5. Hash the new outputs and recheck all input hashes.

No directory listing, search, mathematical computation, command-generated proof step, web access, external-file retrieval, or worker delegation was used. No input or other campaign file was changed. The mathematical comparisons and arithmetic were performed by reasoning while drafting.

Output 1:

- Path: AUDITS/HEAVY_CORE_CONCENTRATION_v1/COMPARISON_v1.md.
- SHA-256: f04de72a1a5a37a469a613556f1d839f0d60fa3beb62349a434f91c0dc4b1033.
- Exact-version verdict: PASS for reconstruction correctness and proof/contract/mechanism agreement under the amendment.
- Coverage: every contracted hypothesis, object, quantifier, dependency, output, constant, strictness distinction, and listed edge case, with a central-mechanism transformation and internal shared-lemma cross-references.
- The first contract-hash bullet in that file explicitly rejects a nonoperative string and immediately supplies the correct actual verified hash. The sole operative contract binding is 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7, as in item 3 of this inventory. No different contract was read or compared.
- Written once with no-clobber semantics and made read-only; no subsequent editing or replacement.

Output 2:

- Path: AUDITS/HEAVY_CORE_CONCENTRATION_v1/COMPARISON_INPUT_MANIFEST_v1.md.
- This file. Its SHA-256 is reported after creation rather than embedded in its own bytes.
- Written once with no-clobber semantics and made read-only; no subsequent editing or replacement.

Both outputs are frozen. Any correction requires a new version. Neither output confers promotion, hostile-audit or leakage status, nor an infinite-game theorem. No promotion or registry update was performed.

<!-- UB007 END SOURCE 48 -->


## Section 49: EVIDENCE/DELIVERY/Levine_all_dimension_upper_bound_UB006_v1.md

Source bytes: 466011

SHA-256: 84dc93aa24d99c20801fe5ea9e2a2df9c3416c857389aced9879e60d8e83412a

<!-- UB007 BEGIN SOURCE 49 -->
# Levine infinite hat game: UB006 v1 proof packet

Administrative delivery assembly, 2026-10-08 UTC. UB006 (P0040) is recorded as promoted with full current-r7 cadence. This packet packages that existing result; it performs no mathematical verification, proof edit, mathematical execution, fresh source replay, or new promotion.

## Exact promoted all-dimension upper bound

For d >= 5, put q_d = 2^d - 1 and k_d = 2^(d-1) - 1. Define

alpha_k = min_(integers 2 <= j <= k) (ceil(sqrt(j)) - 1)/(j - 1).

For k >= 15 and n = floor(sqrt(k)), the promoted closed form is

alpha_k = min{1/(n + 1), n/(k - 1)}.

beta_d = [1/2 + alpha_(k_d)(3q_d/112 - 1/2)]/(4q_d k_d),
U_infinity = 57/160 - sum_(d=5)^infinity beta_d,
U_8 = 57/160 - 179/583296 - 67/749952 - 821/31747968 - 1381/174101760,
U_old = 57/160 - 179/583296 - 67/749952 - 821/31747968 - 9/1605632.

The exact contract records B_4 <= 57/160, B_d <= B_(d-1) - beta_d for every d >= 5, and B_D <= 57/160 - sum_(d=5)^D beta_d for every D >= 5, including B_8 <= U_8. Every beta_d is positive and the series converges. For the full measurable infinite game,

v(f,g) <= V_2 <= U_infinity < U_8 < U_old.

These are literal statements of the promoted result, not computations by the assembler. The proof records sum beta_d <= 3/1792 < 1/160; the resulting upper bound is still above 7/20. The exact target V_2 = 7/20 remains unresolved. This packet supplies no new lower-bound witness, equality classification, optimality assertion, or exact-target completion.

## Full domain

Let S = {-1,1}^N, N = {1,2,...}, carry its product sigma-algebra and fair product probability measure. For independent X,Y and deterministic measurable f,g:S -> N (N discrete), v(f,g) = P[X_(f(Y)) = Y_(g(X)) = 1]; V_2 is the supremum over all such pairs. All-coordinate dependence and unbounded ranges are allowed; no attained supremum or finite-prefix restriction is assumed, and null-set modifications preserve value.

The finite B_d quantities range over all complete partitions of J_d = (F_2^d \ {0}) times F_2. Each actual class has one independent uniform bit shared by every occurrence. A_d(pi) = E max_(x in F_2^d) sum_(a != 0) E_[a,a dot x]_pi and B_d = sup_pi A_d(pi)/(2q_d). All rows, including zero, occur. The unchanged contract gives the complete definitions and hypotheses.

## Promotion, cadence, and inherited limitations

The unchanged promotion record binds the exact contract, proof, brief, author manifest, six admitted premise statements, leakage PASS, conditional hostile PASS, proof-blind reconstruction, comparison PASS, and all adjacent gate manifests. This is the full recorded current-r7 cadence, with no outside-family or human audit. It is not independently audited. Historical candidate headers remain unchanged; exact-version promotion records govern current status.

Exactly E4, PMT001, QJD001, R3S001, SDA001, and HRP001 v2 are admitted with their original domains and inherited closures. UB005 supplies shared-proof provenance and the numerical comparison only; it is not an additional assumed mathematical premise. UB006's shared internal steps are proved within its own proof, as recorded in the promotion.

The unchanged UB005 packet is included as a dependency appendix. Its older strongest-upper-bound wording and historical main-bound claims are superseded by UB006, not retracted. Its statement that the stronger dimension-eight auxiliary certificate was not separately promoted describes UB005's historical status; UB006 now expressly promotes U_8 and the all-dimension series. Predecessor records are retained verbatim rather than rewritten to appear contemporaneous.

This is not a fully source-closed archive or a full independent source-closure check. E4 remains restricted to its admitted all-separated upper conclusion. Its computational source theorem, D-CATALOG, D-SEEDS, D-LOW, D-COMP, D-SHARP and D-LOW graph dependencies remain inherited. Historical computation and isolated reconstruction are not rerun. Some older selected-plane separate manifests remain unavailable, with embedded hashes and full reports retained in the historical source record. The excluded nonseparated mechanism and missing balanced-transfer brief/author manifest do not enlarge the admitted interface. Historical human attestations are provenance, not a current outside-family audit. The E4 underlying source proof/computational archive and the six inherited graph-source proofs are not supplied by this assembly. Other inherited closures, including HRP's R4C/CDP dependencies, and retraction/dependent-version review consequences remain effective. A substantive premise defect requires dependent-version review under the preserved records.

## Integrity and reading guide

Sections 1-18 reproduce all ten candidate files and all eight audit/cadence records. Sections 19-20 reproduce the prior UB005 packet and its manifest unchanged. Every top-level embedded body is byte-for-byte equal to the named allowed source and has a byte length and SHA-256. The manifest records exact half-open byte offsets. Wrapper headings and BEGIN/END comments are not source text; original relative references are not rewritten.

Administrative checks compare the predecessor packet's whole hash to its manifest and all 68 nested bodies to that manifest's lengths and hashes, without reopening original dependency files. Those nested checks establish archive integrity, not fresh source identity or mathematical correctness. All 18 in-scope hash bindings in the UB006 promotion are freshly checked (17 candidate/premise/gate files and S0001). The promotion's r7 AUDIT_CHECKLIST.md hash is retained as attested by that record; the checklist is outside this assembly's allowed read scope and is not freshly read or checked here. No other unverified hash occurs in that promotion. STATEMENT.md and PROVED.md are read only to establish status and are not appended.

Assembly source: EVIDENCE/DELIVERY/assemble_Levine_all_dimension_upper_bound_UB006_v1.py. Expected runtime 1-3 seconds, hard execution cap 30 seconds. This source reads only the explicitly allowed artifacts, performs copying/hashing/JSON bookkeeping, creates outputs exclusively, verifies full read-back and source preservation, and uses no network, upload, delegation, mathematics program, or proof editing. Hash checks do not independently validate provenance, missing sources, or mathematical correctness.

## Contents

1. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/CONTRACT_v1.md
2. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PROOF_v1.md
3. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/BRIEF_v1.md
4. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md
5. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/E4_STATEMENT_v1.md
6. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md
7. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md
8. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md
9. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md
10. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md
11. AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/PROMOTION_v1.md
12. AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/LEAKAGE_v1.md
13. AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/HOSTILE_v1.md
14. AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/HOSTILE_INPUT_MANIFEST_v1.md
15. AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/RECONSTRUCTION_v1.md
16. AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
17. AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/COMPARISON_v1.md
18. AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md
19. EVIDENCE/DELIVERY/Levine_half_quantized_upper_bound_UB005_v1.md
20. EVIDENCE/DELIVERY/Levine_half_quantized_upper_bound_UB005_MANIFEST_v1.json


## Section 1: CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/CONTRACT_v1.md

Source bytes: 3780

SHA-256: 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088

<!-- UB006 BEGIN SOURCE 1 -->
# All-dimension quantized universal bound: theorem contract v1

2026-10-08. New candidate theorem only; no promotion, outside audit, search-wave credit, or exact-target resolution.

## Domain and definitions

For each integer d>=1 let V_d=F_2^d with the usual dot product, q_d=2^d-1, and J_d=(V_d\{0}) times F_2. A complete partition pi partitions all tokens of J_d into nonempty actual classes, without restrictions on class sizes or token identifications. Give each distinct actual class C one independent uniform bit E_C in {0,1}, shared by all its occurrences. With [a,b]_pi denoting the actual class of the token (a,b), define

T_pi(x,E)=sum_(a in V_d\{0}) E_[a,a dot x]_pi,
A_d(pi)=E max_(x in V_d) T_pi(x,E),
B_d=sup_(complete partitions pi of J_d) A_d(pi)/(2q_d).

Every maximum includes every row, including zero. A partition is separated when [a,0]_pi and [a,1]_pi are different for every a; cross-label identifications remain unrestricted.

For each integer k>=2 define

alpha_k=min_(integers 2<=j<=k) (ceil(sqrt(j))-1)/(j-1).

For each integer d>=5 put k_d=2^(d-1)-1 and

beta_d=[1/2+alpha_(k_d)(3q_d/112-1/2)]/(4q_d k_d).

Let S={-1,1}^N, N={1,2,...}, carry its product sigma-algebra and fair product probability measure. Let X,Y be independent samples. For deterministic measurable f,g:S->N, with N discrete, define

v(f,g)=P[X_(f(Y))=Y_(g(X))=1],
V_2=sup_(all such measurable f,g) v(f,g).

Strategies may depend on all coordinates and have unbounded ranges. No supremum is assumed attained; null-set modifications do not change value.

## Exact admitted premises

Exactly the following six unchanged adjacent statements, including their authorized inherited dependency closures and original domains, are admitted:

- E4: PREMISES/E4_STATEMENT_v1.md; SHA-256 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc.
- PMT: PREMISES/PMT_STATEMENT_v1.md; SHA-256 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.
- QJD: PREMISES/QJD_STATEMENT_v1.md; SHA-256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.
- R3S: PREMISES/R3S_STATEMENT_v1.md; SHA-256 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.
- SDA: PREMISES/SDA_STATEMENT_v1.md; SHA-256 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83.
- HRP: PREMISES/HRP_STATEMENT_v2.md; SHA-256 cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8.

E4 is restricted to its admitted all-separated upper conclusion. All historical status wording, archival limitations, computational and reconstruction inheritance, dependency closures, and retraction/dependent-review consequences are retained. No fresh source replay, independently repeated premise verification, or outside-family audit is asserted. No internal lemma of the predecessor half-quantized packet is admitted as a premise.

## Theorem

For every integer k>=15, writing n=floor(sqrt(k)),

alpha_k=min{1/(n+1),n/(k-1)}.

The complete all-partition quantities satisfy

B_4<=57/160,
B_d<=B_(d-1)-beta_d for every integer d>=5,
B_D<=57/160-sum_(d=5)^D beta_d for every integer D>=5.

Every beta_d is strictly positive, and sum_(d=5)^infinity beta_d converges. Set

U_infinity=57/160-sum_(d=5)^infinity beta_d,
U_8=57/160-179/583296-67/749952-821/31747968-1381/174101760,
U_old=57/160-179/583296-67/749952-821/31747968-9/1605632.

Then B_8<=U_8, and for every deterministic measurable strategy pair in the full infinite game,

v(f,g)<=V_2<=U_infinity<U_8<U_old.

Here U_old is the exact upper-bound expression recorded in HALF_QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md (UB005), used only to specify the numerical comparison. The closed form is not asserted for k=2. No equality characterization, lower-bound witness, optimality, or proof or refutation of V_2=7/20 is asserted.

<!-- UB006 END SOURCE 1 -->


## Section 2: CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PROOF_v1.md

Source bytes: 14660

SHA-256: a4be90d3b0e159c180d1c71c86bba6cc2d82342e437ba485a913f2f3e63708f9

<!-- UB006 BEGIN SOURCE 2 -->
# All-dimension half-quantized universal bound: proof v1

2026-10-08. Candidate production only. This packet has no inherited promotion or audit and claims no search-wave credit or resolution of the exact target.

## 1. Scope, premises, and provenance

Use the definitions in the adjacent CONTRACT_v1.md: q_d=2^d-1, k_d=2^(d-1)-1, complete actual-class partitions of J_d, all evaluation rows including zero, and the full measurable infinite game. Exactly the six unchanged adjacent statements E4, PMT, QJD, R3S, SDA, HRP are imported, with their authorized inherited dependency closures. Their exact bindings are in the contract and manifest. Historical status wording in the copied statements is preserved; the production authorization admits these premises with their limitations.

The allowed predecessor CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md was read. Sections 2–5 below share mathematical ingredients with that proof's Sections 2–5, and explicitly prove them here rather than treating internal predecessor steps as independently promoted. The predecessor's contract supplies the exact comparison expression called U_old below; none of its theorem outputs is needed as a mathematical premise for the new bound. Its manifest was read for exposure and inherited limitations. No cited but unlisted source was opened.

## 2. Four-dimensional base, including endpoint and separation conventions

For a separated complete partition pi of J_4, let sigma be the partition obtained by swapping the token endpoints: the sigma-class of (a,b) is the pi-class of (a,1+b). This permutation of all tokens preserves separation and gives a bijection of actual classes. Give corresponding classes the same fair bit. For fixed a,x, the unique b for which the E4 indicator L_(a,b)(x)=a dot x+b mod 2 equals 1 is b=1+a dot x. Its sigma-class is precisely the pi-class of (a,a dot x). Consequently, pointwise for every class-bit assignment and every row,

sum_(a,b) L_(a,b)(x) E_[a,b]_sigma = T_pi(x,E).

All sixteen rows occur on both sides. The admitted E4 upper conclusion therefore gives A_4(pi)<=171/16. PMT separation says every complete partition is dominated in A_4 by a separated partition, so

B_4 <= (171/16)/(2*15) = 57/160.                                      (1)

Only E4's separated upper conclusion is used. No nonseparated E4 result, realization, extremizer, or equality assertion is imported. This endpoint bridge and normalization are proved here and correspond to predecessor proof Section 2.

## 3. Exact all-row restriction identity under the actual-class law

Fix d>=5 and a separated pi. Abbreviate q=q_d and k=k_d. Its actual classes form the vertices of a finite loopless multigraph: edge a joins [a,0]_pi to [a,1]_pi and is oriented in that order. These are q distinguishable edges bijectively labelled by the nonzero vectors. Arbitrary cross-label identifications, parallel edges, and disconnected components remain. The law is independent fair bits epsilon_C on actual classes, not independent edge activations.

Set

c_a=(epsilon_[a,0]-epsilon_[a,1])/2,
F(x)=sum_(a!=0)c_a(-1)^(a dot x),
C(epsilon)=(1/2)sum_(a!=0)(epsilon_[a,0]+epsilon_[a,1]).

For each of the two possible values of a dot x, the summand C_a+c_a(-1)^(a dot x) equals epsilon_[a,a dot x]. Thus T_pi=C+F pointwise. Linearity of expectation, unaffected by repeated occurrences of a class, gives E C=q/2. Complementing every original vertex bit preserves the product fair-bit law and sends F to -F. Hence E max F=-E min F and

A_d(pi)=q/2+(1/2)E range(F).                                         (2)

All ranges here and below include every x in F_2^d, including zero.

For each linear hyperplane H, restrict pi to its tokens (a,b) with a in H\{0}, by intersecting actual classes with this token set and deleting empty intersections. Each surviving restricted class corresponds to exactly one original class: no class is split into several independently sampled classes, and different original classes do not merge. Its class bits therefore have exactly the original induced independent fair law. Identify H linearly with F_2^(d-1) to obtain the complete partition pi_H.

Every linear functional on H extends to F_2^d, by extending a basis and assigning an arbitrary value to its added vector. The nondegenerate standard dot product identifies F_2^d with its dual. Accordingly the functions a -> a dot x restricted to H, as x ranges over all ambient rows, are exactly all linear functionals on H. Via the chosen basis of H, these are all rows of F_2^(d-1). Repetitions change neither extrema nor range. For

F_H(x)=sum_(a in H\{0})c_a(-1)^(a dot x),

its ambient range is thus exactly the range of the restricted partition's signed sum. The preceding complement argument applies without any change of law and gives

A_(d-1)(pi_H)=k/2+(1/2)E range(F_H).                                 (3)

There are q distinct hyperplanes: each is the kernel of a unique nonzero functional over F_2. Each has k nonzero vectors. Define R=sum_H range(F_H)-k range(F). Subtracting k times (2) from the sum of (3) cancels the constants qk/2 and kq/2, giving

E R=2(sum_H A_(d-1)(pi_H)-k A_d(pi)).                               (4)

The all-partition definition of B_(d-1) bounds every A_(d-1)(pi_H) by 2k B_(d-1). It follows that

A_d(pi)/(2q) <= B_(d-1)-E R/(4qk).                                 (5)

This proves internally the same restriction mechanism used in predecessor proof Section 3. In particular it does not import that mechanism as an independently promoted lemma. A lower bound on E R uniform in separated pi yields an all-partition bound by the admitted PMT separation conclusion and taking the supremum. Attainment is unnecessary.

## 4. The joint-law probability improvement in every d>=5

For any deterministic subset A of F_2^d\{0}, put tau(A)=min_(t!=0)|A intersect t-perp| and let O(A) mean that A contains an odd-cardinality zero-sum subset. We first prove

O(A) holds if and only if tau(A)>0.                                (6)

If tau(A)=0, some nonzero t pairs to 1 with every a in A. Pairing with a zero-sum subset makes its cardinality even, so O(A) is false. Conversely, assume O(A) is false. For v in span(A), define h(v) as the parity of the size of a subset of A summing to v. Representations exist by the definition of span, and two representations have a symmetric difference summing to zero. That difference has even size by the assumption, so the parity is well-defined. Taking symmetric differences of representations also proves linearity, and h(a)=1 for a in A. If A is nonempty, extend h to the ambient vector space; it remains nonzero, and therefore is pairing with a nonzero t. All elements of A pair to 1, so tau(A)=0. If A is empty, tau(A)=0 directly. This proves (6), including the empty case.

Take now A to be the active labels of the original actual-class graph of Section 3. For every 3-dimensional subspace U, retain exactly the seven edges with labels in U\{0}, retaining original vertices, including any now isolated vertices. This is a graph in R3S's domain, and its vertex-bit law is the original one. A linear identification of U with F_2^3 preserves zero sums and cardinality. R3S supplies the probability at least 3/16 required on every such subspace. SDA with r=3 and p=3/16 then yields

E tau(A) >= 3q/112.                                               (7)

Its arbitrary-law scope imposes no independence of activations or common choice of odd subset. For every d>=5 the entire graph also meets HRP's hypotheses, giving P(O(A))>=1/2. Combining this with the internally proved (6) gives

P(tau(A)>0)>=1/2.                                                 (8)

QJD applies to precisely this graph, orientation, coefficients, hyperplanes, and full ambient rows. Its pointwise conclusion is

R >= alpha_k tau+(1-alpha_k)1_(tau>0).

For each integer j>=2, 1<=ceil(sqrt(j))<=j, so the defining ratios and their finite minimum alpha_k belong to [0,1]. Thus both coefficients in the last display are nonnegative. Taking expectations in the unchanged original vertex-bit law and using (7)–(8) proves

E R >= 1/2+alpha_k(3q/112-1/2).                                   (9)

These arguments prove the shared steps of predecessor proof Section 4 internally. The numerical expectation bound in QJD, whose event coefficient is 3/8, is not substituted here. Only its pointwise chord is imported, with (8) separately justified by HRP and (6).

Combining (5) and (9), then applying PMT separation as described above, proves for every integer d>=5

B_d <= B_(d-1)-beta_d,
beta_d=[1/2+alpha_(k_d)(3q_d/112-1/2)]/(4q_d k_d).                (10)

Iterating (10) finitely from (1) establishes for each integer D>=5

B_D <= 57/160-sum_(d=5)^D beta_d.                                (11)

The proof covers every complete partition and every actual class count. It requires neither a compatible family of partitions across dimensions nor an extremizer.

## 5. Closed form for the full quantized constants

Let k>=15 be an integer and n=floor(sqrt(k)), so n>=3 and n^2<=k<(n+1)^2. The definition is alpha_k=min_(2<=j<=k)(ceil(sqrt(j))-1)/(j-1).

For every m>=2, the block with ceil(sqrt(j))=m consists of the integers (m-1)^2<j<=m^2. On this block the ratio is (m-1)/(j-1), which decreases in j. Every full block therefore has minimum (m-1)/(m^2-1)=1/(m+1). The full blocks m=2,...,n are all present, and their least minimum is 1/(n+1). If k>n^2, the remaining partial block has m=n+1 and minimum n/(k-1). If k=n^2, there is no partial block; nevertheless n/(k-1)=n/(n^2-1)>1/(n+1), so including this unused candidate in a minimum does not change its value. Consequently the closed form is

alpha_k=min{1/(n+1), n/(k-1)}, n=floor(sqrt(k)), k>=15.            (12)

Equivalently,

alpha_k=1/(n+1) if n^2<=k<=n^2+n+1,
alpha_k=n/(k-1) if n^2+n+1<k<(n+1)^2.

The comparison follows by multiplying positive denominators: 1/(n+1)<=n/(k-1) exactly when k-1<=n(n+1). Formula (12) is asserted only in its proved k>=15 domain. In particular it is not silently extended to k=2, where the full-block argument used here would not hold. This derives the square-block mechanism shared with predecessor proof Section 5 rather than assuming its numerical computations.

At k=15, n=3 and (12) gives min{1/4,3/14}=3/14. At k=31, n=5 it gives min{1/6,5/30}=1/6. At k=63, n=7 it gives min{1/8,7/62}=7/62, since 56<62. At k=127, n=11 it gives min{1/12,11/126}=1/12, since 126<132.

Substitution in (9) yields, successively in dimensions 5,6,7,

(3/14)(93/112)+(11/14)/2 = 895/1568,
(1/6)(189/112)+(5/6)/2 = 67/96,
(7/62)(381/112)+(55/62)/2 = 5747/6944.

The factors 4q_d k_d are 1860, 7812, 32004. Hence

beta_5=179/583296,
beta_6=67/749952,
beta_7=821/31747968.

Indeed 1568*1860=2916480=5*583296 and 895=5*179; 96*7812=749952; and 5747=7*821, 32004=7*4572, 6944*4572=31747968. All these reductions are displayed analytically, without mathematical execution.

For d=8, q=255, k=127, alpha_k=1/12, the numerator of beta_8 is

1/2+(1/12)(765/112-1/2)
=1/2+709/1344=1381/1344.

Here 4qk=129540 and 1344*129540=174101760, so

beta_8=1381/174101760.                                           (13)

Define the explicit rational number

U_8=57/160-179/583296-67/749952-821/31747968-1381/174101760.

Equation (11) gives B_8<=U_8.

## 6. Convergence and the exact infinite measurable bound

For d>=5 we have q_d>=31, so 3q_d/112>1/2. Since 0<=alpha_(k_d)<=1, the numerator in beta_d lies between 1/2 and 3q_d/112. In particular

0<1/(8q_d k_d)<=beta_d<=3/(448k_d).

For d>=2, k_d=2^(d-1)-1>=2^(d-2). Thus beta_d<= (3/448)2^(2-d). The geometric series of these upper bounds from d=5 onward has sum (3/448)(1/4)=3/1792. This proves convergence of the nonnegative series sum_(d=5)^infinity beta_d without any asymptotic or computational assumption.

The admitted PMT conclusion is V_2<=B_D for every D in precisely the full deterministic measurable infinite-game scope. Together with (11), this gives for every D>=5

v(f,g)<=V_2<=57/160-sum_(d=5)^D beta_d

for every measurable f,g with values in N, allowing unbounded ranges and dependence on all coordinates. Passing to the limit of the convergent real sequence on the right gives

v(f,g)<=V_2<=U_infinity,
U_infinity=57/160-sum_(d=5)^infinity beta_d.                      (14)

This limiting step applies only to numerical bounds, not to an asserted approximation of arbitrary strategies by finite-prefix strategies. It assumes no attained supremum. The null-set convention is exactly the inherited game convention.

Every beta_d is strictly positive, so

U_infinity=U_8-sum_(d=9)^infinity beta_d<U_8.                     (15)

For example beta_9>=1/(8q_9 k_9)>0 already certifies strictness; no evaluation of the tail is necessary.

## 7. Exact comparison with UB005 and limitations

The final bound in the allowed predecessor contract is the rational expression

U_old=57/160-179/583296-67/749952-821/31747968-9/1605632.

Its numerical comparison with U_8 requires no importation of any predecessor internal lemma. To compare the last losses, note

1605632=1792*896,
174101760=1792*97155,
1381*896=1237376>874395=9*97155.

Positive-denominator cross multiplication therefore proves

1381/174101760 > 9/1605632,
U_8<U_old.                                                       (16)

Thus (14)–(16) prove the strictly stronger chain V_2<=U_infinity<U_8<U_old by exact rational comparison, and U_8 is an explicit rational upper bound strictly stronger than UB005. No floating arithmetic, unbounded computation, enumeration, or mathematical code is used.

All six premise domains and inherited dependency closures remain in force. E4 is used only in its admitted all-separated upper form. Its historical computational correctness and isolated reconstruction evidence are inherited, not rerun. Some older selected-plane separate archival manifests remain unavailable with embedded hashes and full reports retained; historical human attestations are provenance rather than a new current outside-family audit. The excluded nonseparated mechanism and missing balanced-transfer brief/author manifest are not new proof ingredients. Its inherited closure includes D-CATALOG, D-SEEDS, D-LOW, D-COMP, D-SHARP and D-LOW's graph premises. Other copied statements retain their own closures, including HRP's R4C001 and CDP001. These embedded references were not followed. A substantive premise defect requires the inherited retraction/dependent-version review. This packet is a new conditional candidate, with no borrowed cadence or promotion, no lower-bound witness, no optimality or equality claim, and no proof or refutation of V_2=7/20.

<!-- UB006 END SOURCE 2 -->


## Section 3: CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/BRIEF_v1.md

Source bytes: 819

SHA-256: 50d887bf85ff6ffc05090a0c0931b7384b3ca8d7a36e84e5503cd3e0b745944a

<!-- UB006 BEGIN SOURCE 3 -->
# Independent reconstruction brief v1

Reconstruct the complete theorem in the adjacent CONTRACT_v1.md using only that contract and its six exact unchanged adjacent premise statements, with the admitted inherited dependency closures and limitations. Establish every stated conclusion for its full declared domain. Supply a self-contained proof and an exact input/exposure manifest.

No proof ordering, intermediate lemma, reduction, parameter recipe, or proof hint is supplied. Do not read the author proof, author manifest, production brief, predecessor proof, audits, reconstructions, live routes, ledgers, or other campaign material. No mathematical execution, web, or delegation. Administrative file I/O and hashing are allowed. The result is a reconstruction candidate, not a promotion or exact-target resolution.

<!-- UB006 END SOURCE 3 -->


## Section 4: CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md

Source bytes: 9650

SHA-256: 3e17c18f6db79aac17cc9d159edf4eafe1c3d2c23b5ceaa41913a29fd68e9aaf

<!-- UB006 BEGIN SOURCE 4 -->
# Author input, exposure, and output manifest v1

2026-10-08. Packet ALL_DIMENSION_QUANTIZED_BOUND_v1. New production only; candidate status, no promotion, outside audit, search-wave credit, or exact-target resolution.

## Exact read boundary

Campaign root: /workspace/scratch/460af07d77b1/levine_campaign. Every path below is relative to that root. The author read exactly these eleven campaign input files in full. No other campaign input was read. Hashes were obtained through administrative SHA-256 operations, not mathematical execution.

1. STATEMENT.md
   SHA-256 f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5.
2. ROUTES/MULTISCALE_RANGE_AMPLIFICATION/ALL_DIMENSION_PRODUCTION_BRIEF_v1.md
   SHA-256 ef117c6ee542b2acb239b166c430483cf1d24b3a0111f97bd66a95c771fc7d64.
3. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md
   SHA-256 263ef23e4d3e9fdea5760c4e7a2b72f5eea23921f76026260eca12fa40858b39.
4. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md
   SHA-256 bc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669.
5. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md
   SHA-256 0fcac75a9f03a9696dab2ca92f5290125edab0d3da8e406e5ec63d0425c9f329.
6. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md
   SHA-256 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc.
7. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md
   SHA-256 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.
8. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md
   SHA-256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.
9. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md
   SHA-256 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.
10. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md
    SHA-256 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83.
11. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md
    SHA-256 cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8.

Input 1 supplies the frozen target and infinite-game conventions. Input 2 supplies assignment and premise authorization. Inputs 3–5 are allowed predecessor proof/contract/provenance exposures, not additional admitted internal lemmas. Exactly the six statements in inputs 6–11 are imported as mathematical premises, with their authorized inherited dependency closures and unchanged domains. UB005's exact contract expression is used as the comparison target; this proof does not need to assume any UB005 mathematical conclusion.

## Complete received exposure

The author received the parent's task identifying this production brief, its exact allowlist, the exclusive new output directory, the self-contained theorem-only contract, zero-hint reconstruction brief, full manifest, unchanged adjacent copies, freeze requirement, and prohibitions on other live routes, audits, reconstructions, ledgers, broad directory/team/history inspection, web, delegation, and mathematical execution. Ordinary tool, policy, environment and time notifications were also visible. No prior campaign conversation or other worker's mathematical report was supplied.

The production brief explicitly exposed q_d, k_d, the definition of beta_d in terms of QJD's alpha, the desired finite bounds and infinite series, the requested square-block closed form for k>=15 with a warning against an unjustified extension to k=2, the suggestion to evaluate alpha_127 and B_8 and optionally add a positive tail, the strict rational comparison against UB005, the full-law/scope requirements, and the status limitations. These are author exposures, not assumed intermediate conclusions.

The allowed predecessor proof exposed its complete argument: endpoint-swapped E4 base and PMT separation; actual-class graph coefficients and complement symmetry; the hyperplane restriction identity and extension of functionals; equivalence of an odd zero-sum active subset with positive deletion statistic; R3S plus SDA yielding E tau>=3q/112; HRP improving the event probability to 1/2; QJD's joint-law chord; square-block computations for alpha_15, alpha_31, alpha_63 and corresponding finite rational losses; and PMT's separate tail argument, including its two-term rational comparison and final loss 9/1605632. Its contract exposed the exact all-partition finite bounds, full measurable final expression, scope, admitted premise bindings, and limitations. Its manifest exposed the complete listed predecessor input boundary, embedded hashes and historical production suggestions, operations, status, and archival limitations. Those referenced input files were not opened. Shared proof ingredients are explicitly source-linked and reproved in the new PROOF_v1.md, principally Sections 2–5. No internal predecessor result is treated as independently promoted.

The six admitted statements exposed all their displayed definitions, conclusions, constants, source hashes, historical status wording, and inherited dependency references. No embedded source proof, audit, reconstruction, historical production brief, lower premise, or ledger was followed or opened. No mathematical help was obtained by delegation. A short progress message reporting the internally derived alpha_127, beta_8 and comparison was sent to the parent; it supplied no extra author input.

## Inherited limitations

The six statements retain their admitted promoted status under the production authorization, notwithstanding older status text preserved verbatim. This new packet receives no inherited promotion or review. E4 is admitted only in its all-separated upper form; no nonseparated mechanism, equality classification, realization, game transfer, or lower witness is imported from E4. Its historical computational correctness and isolated reconstructions are inherited, not rerun. Some older selected-plane separate archival manifests remain unavailable; embedded hashes and full reports are retained by the source. Historical human attestations are provenance rather than a current outside-family audit. The older nonseparated mechanism-comparison limitation is excluded by E4's narrowed dependency closure; the missing balanced-transfer brief/author manifest does not supply or remove a proof ingredient in this interface.

E4's inherited closure is D-CATALOG, D-SEEDS, D-LOW, D-COMP, D-SHARP and D-LOW's six graph premises, as authorized in the unchanged statement; it excludes D-NONSEP, D-ATTAIN and D-MATRIX. PMT, QJD, R3S, SDA and HRP retain their complete admitted scopes and authorized closures. HRP's unchanged statement binds R4C001 and CDP001. Those closures are inherited, not newly inspected, reproduced, audited, or independently promoted here. Any substantive premise defect triggers the stated retraction/dependent-version review. No absent archival evidence has been reconstructed or claimed available.

## Exact adjacent unchanged premise copies

Inputs 6–11 were copied byte-for-byte into the new packet's PREMISES directory under their identical basenames:

- PREMISES/E4_STATEMENT_v1.md: 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc.
- PREMISES/PMT_STATEMENT_v1.md: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.
- PREMISES/QJD_STATEMENT_v1.md: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.
- PREMISES/R3S_STATEMENT_v1.md: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.
- PREMISES/SDA_STATEMENT_v1.md: 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83.
- PREMISES/HRP_STATEMENT_v2.md: cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8.

Administrative hashing of originals and copies confirmed these equalities. Embedded references and historical wording are unchanged.

## Operations and write boundary

Tools performed only administrative file reading, directory creation, exact byte copying, writing the four authorized documents, and SHA-256 hashing of explicitly named files. There was no mathematical execution or mathematical source code, shell arithmetic, calculator, CAS, numerical search, enumeration, broad directory listing, team/history inspection, web/network retrieval, or delegation. Mathematical derivations and rational arithmetic were performed analytically and displayed in the proof.

Writes were confined to the exclusive new directory CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1 and its PREMISES subdirectory. No previous packet, source statement, route, audit, reconstruction, ledger, gate, or promotion record was edited. The contract states definitions, admitted premises and theorem outputs without prescribing hidden internal lemmas or proof ordering. The reconstruction brief supplies no proof hint.

## Frozen output hashes

The non-manifest authored outputs have the following administratively checked SHA-256 hashes:

- PROOF_v1.md: a4be90d3b0e159c180d1c71c86bba6cc2d82342e437ba485a913f2f3e63708f9.
- CONTRACT_v1.md: 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088.
- BRIEF_v1.md: 50d887bf85ff6ffc05090a0c0931b7384b3ca8d7a36e84e5503cd3e0b745944a.

The six premise-copy output hashes are listed above. This manifest's own final hash is recorded externally in the delivery message, avoiding a self-referential digest. Together those records bind every exact input and every output file. All ten delivered files are frozen on delivery, before audit; any later correction requires a new version. This is an immutable conditional candidate theorem package, not an audit or promotion.

<!-- UB006 END SOURCE 4 -->


## Section 5: CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/E4_STATEMENT_v1.md

Source bytes: 3407

SHA-256: 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc

<!-- UB006 BEGIN SOURCE 5 -->
# E4-SOURCE v1 — exact admitted source interface

Status: promoted, inherited unchanged from FINAL-ASSEMBLY-001 v1, restricted here to its all-separated upper conclusion. This is an admission of an existing recorded promotion, not a new proof, fresh replay, fresh reconstruction or outside-family review.

Let J=(F_2^4 minus {0}) x F_2. For every partition pi of all thirty labelled tokens into nonempty classes, assume (a,0) and (a,1) lie in different classes for each nonzero a. Assign one independent uniform bit e_c to each actual class, shared by all occurrences of that class. Set L_(a,b)(x)=(a dot x+b mod2), interpreted as an integer bit. Then

A_4(pi) = E_e max_{x in F_2^4} sum_{(a,b) in J} L_(a,b)(x)e_{c_pi(a,b)} <= 171/16.

All sixteen rows, every class count from two through thirty, disconnected class graphs, repeated edges, all orientations and identifications are included. No equality classification, strategy realization, lower witness, game transfer or numerical improvement is part of this admitted interface.

Exact source proof: EVIDENCE/UPPER_BOUND_AUDIT/REPOSITORY/CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md, SHA256 beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f, Section7 first paragraph using Sections3–6.
Source contract SHA256 a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf.
Exact historical promotion: REPOSITORY/AUDITS/FINAL_ASSEMBLY_v1/PROMOTION_RECORD_v1.md beneath the same audit directory, SHA256 2dee15d5f93d9611e41e84f5d5bdc2fd424cf8d1a8ac0d9983b95dee9bb2d720.

Recorded effective full cadence: leakage7479a2e6cf4812aa6aa4fd91f9c777b15721504b133dc588524872779ac96fe5; hostile83db259a11e3f3a0fe91eec02b347596a04e3784faea92e3ccf67f289ff25c73; reconstruction14772e0f252f5db8a7e4622c3546376727f580d5d23bf3c02d01c5db3c0a4c7e; comparison9c515e371b3278076ed7d2b24ce0e981694f40647eab91774643e23d500d59f9. Exact full records and input manifests are under CADENCE_SOURCE/AUDITS/FINAL_ASSEMBLY_v1.

Admission review: SOURCE_ADMISSION_REVIEW_v1.md SHA256 4cca6e740bff238fb65ecb3d3d92b88b8cdcffe111fd69c33f36ff0d771499ab. It records the current r6 applicability review, full read/exposure manifest, all32 final bindings, all80 lower audit bindings and30 proof/contract hashes. Prior source retrieval and cadence evidence: SOURCE_AUDIT_v1.md and CADENCE_IMPORT_AUDIT_v1.md, with their exact manifests.

Dependencies inherited from the same source proof: D-CATALOG, D-SEEDS, D-LOW, D-COMP and D-SHARP, plus D-LOW's six graph premises. No D-NONSEP, D-ATTAIN or D-MATRIX is used for this interface. The exact effective source versions and historical promotions are recorded in the admission review and IMPORT_READINESS_v1.json.

Limitations retained: historical computational correctness and isolated reconstructions are inherited, not rerun here; some older selected-plane separate archival manifests are unavailable, with embedded hashes and full reports retained. The older nonseparated mechanism-comparison limitation is excluded by the narrowed dependency closure. Missing balanced-transfer brief/author manifest likewise does not affect this interface. Historical human attestations are provenance, not a new current outside-family audit. No source bytes are changed. Any substantive defect in this inherited premise requires retraction and dependent-version review; no new proof receives a status beyond its own completed cadence.

<!-- UB006 END SOURCE 5 -->


## Section 6: CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md

Source bytes: 4579

SHA-256: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2

<!-- UB006 BEGIN SOURCE 6 -->
# Parameterized multiscale transfer: theorem contract v1

2026-10-07. Candidate theorem only; no promotion, wave credit, or exact-target resolution is asserted.

## Definitions

For every integer d>=1 put V_d=F_2^d with its usual dot product, V_d*=V_d\{0}, q_d=2^d-1, and J_d=V_d* times F_2. A complete partition pi partitions all 2q_d tokens (a,b) into nonempty actual classes, without restrictions on class sizes or token identifications. In particular (a,0) and (a,1) may lie in the same class. Each distinct actual class C receives one independent uniform bit E_C in {0,1}; every occurrence of that class uses that same bit. For all x in V_d, including zero, define

T_pi(x,E)=sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi)=E[max_{x in V_d}T_pi(x,E)],
B_d=sup_{complete partitions pi of J_d} A_d(pi)/(2q_d).

The notation [a,b]_pi denotes the actual class of (a,b). A partition is separated when [a,0]_pi != [a,1]_pi for every label a. Identifications between different labels remain unrestricted.

Let S={-1,1}^N have its product sigma-algebra and fair product measure, with N={1,2,...}. Let X,Y be independent samples. Define

v(f,g)=P[X_{f(Y)}=Y_{g(X)}=1],
V_2=sup_{deterministic measurable f,g:S->N}v(f,g),

where N is discrete. Strategies may depend on all coordinates and have unbounded ranges. No supremum is assumed attained.

For an integer r>=2 and p in [0,1], L(r,p) means the following universal graph hypothesis. Take any finite undirected loopless multigraph with exactly 2^r-1 edge occurrences, bijectively labelled by F_2^r\{0}, allowing parallel edges, disconnected components, and isolated vertices. Assign independent uniform bits to its distinct actual vertices. A label is active precisely when its edge has unequal endpoint bits. The probability that there exists an odd-cardinality subset of active labels with vector sum zero in F_2^r is at least p. No edge-activation independence is assumed. L(r,p) is an explicit hypothesis, not a claimed numerical probability theorem.

## Conclusions

For every d>=1 and every complete partition pi of J_d, there exists a separated partition rho of the same token set with A_d(pi)<=A_d(rho). Therefore

B_d=sup_{separated rho} A_d(rho)/(2q_d).

For every d>=1 and every measurable strategy pair in the stated infinite game,

v(f,g)<=V_2<=B_d.

For every integer r>=2 and every real p in [0,1] satisfying L(r,p), and every integer d>=max(r,2),

B_d<=B_(d-1)-p/[4(2^r-1)(2^(d-1)-1)^(3/2)].

For every such r,p, every integer s>=r, and every real M satisfying the exact all-partition base bound B_s<=M, for all integers d>=s,

B_d<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2).

The sum is zero for d=s. Moreover the series below converges and the full measurable infinite game satisfies

V_2<=M-p/[4(2^r-1)] sum_{n=s}^{infinity}(2^n-1)^(-3/2).

The statements include p=0 and r=2. L(2,p) can hold only for p=0. No positive local-probability hypothesis or numerical base bound is asserted here. No equality classification, lower-bound witness, optimality, or proof or refutation of V_2=7/20 is asserted.

## Mathematical interfaces permitted as premises

Only the following two general inequalities are imported. Everything in the conclusions beyond them must be established within the proof.

Weighted range inequality: For every integer d>=2, let V=F_2^d, let A be any subset of V\{0}, including the empty subset, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero. Put F(x)=sum_{a in A}c_a(-1)^(a dot x). For every distinct linear hyperplane H of V put F_H(x)=sum_{a in A intersect H}c_a(-1)^(a dot x). For any real function G on V let range(G)=max_{x in V}G(x)-min_{x in V}G(x). Every range is taken over all of V, including for F_H, and empty sums are zero. Then

sum_H range(F_H)-(2^(d-1)-1)range(F)
>=2 sqrt(min_{t in V\{0}} sum_{a in A, a dot t=0}c_a^2).

This includes identically zero F and imposes no graph or probability hypothesis.

Arbitrary-law subspace inequality: For integers d>=r>=2, let V=F_2^d and V*=V\{0}. Let A be a random subset of V* on any probability space, with each event {a in A} measurable. For p in [0,1], suppose every r-dimensional linear subspace U of V satisfies

P(there exists B subset of A intersect U with |B| odd and sum_{b in B} b=0)>=p.

For t!=0 put t-perp={a in V:a dot t=0}, and define tau(A)=min_{t in V*}|A intersect t-perp|. Then

E tau(A)>=p(2^d-1)/(2^r-1).

There is no additional independence, uniformity, finite-probability-space, graph, coefficient-sign, or common-subset hypothesis. This interface asserts only its displayed auxiliary inequality.

<!-- UB006 END SOURCE 6 -->


## Section 7: CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md

Source bytes: 2341

SHA-256: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd

<!-- UB006 BEGIN SOURCE 7 -->
# Quantized joint range defect: theorem contract v1

Let d >= 4 be an integer, V = F_2^d with its standard dot product, V* = V minus {0}, q = 2^d - 1, and k = 2^(d-1) - 1. Let G be any finite loopless multigraph with vertex set B and exactly q distinguishable edge objects E. Parallel edges, isolated vertices, and disconnected components are allowed. Fix a bijection ell: E -> V* and an arbitrary fixed orientation (u_e,v_e) of each edge, with u_e != v_e.

Assign independent uniform bits epsilon_b in {0,1} to all vertices b in B. Interpret these bits as ordinary integers when defining, for a=ell(e),

    c_a(epsilon) = (epsilon_{u_e} - epsilon_{v_e})/2,
    chi_a(x) = (-1)^(a dot x),                         x in V,
    F_epsilon(x) = sum_{a in V*} c_a(epsilon) chi_a(x).

The vertex incidence row is

    f_b(x) = (1/2) [sum_{e: u_e=b} chi_{ell(e)}(x)
                         - sum_{e: v_e=b} chi_{ell(e)}(x)],

so that F_epsilon = sum_b epsilon_b f_b. An evaluation row means an index x in V. All sums count edge objects individually and empty sums are zero.

Let H range over all distinct codimension-one linear subspaces of V. Define

    F_{epsilon,H}(x) = sum_{a in H minus {0}} c_a(epsilon) chi_a(x),
    range(G) = max_{x in V} G(x) - min_{x in V} G(x),
    R(epsilon) = sum_H range(F_{epsilon,H}) - k range(F_epsilon),
    A(epsilon) = {ell(e): epsilon_{u_e} != epsilon_{v_e}},
    t-perp = {a in V: a dot t = 0},                    t in V*,
    tau(epsilon) = min_{t in V*} |A(epsilon) intersect t-perp|.

All ranges, including those of F_{epsilon,H}, are over the full set V. For every integer m >= 2 define

    alpha_m = min_{integers j with 2 <= j <= m}
                  (ceil(sqrt(j)) - 1)/(j - 1),

where sqrt is the nonnegative real square root and ceil is the least integer greater than or equal to its argument. Let 1_{tau>0} denote the indicator of the event tau>0.

Then for every bit assignment,

    R(epsilon) >= ceil(sqrt(tau(epsilon)))
        >= alpha_k tau(epsilon) + (1-alpha_k) 1_{tau(epsilon)>0}.

Moreover, for expectation with respect to the original independent fair vertex bits,

    E[R] >= alpha_k (3(2^d - 1)/112) + (1-alpha_k)(3/8).

The exact values alpha_7=1/3, alpha_15=3/14, and alpha_31=1/6 hold. In particular,

    d=4: E[R] >= 43/112,
    d=5: E[R] >= 741/1568,
    d=6: E[R] >= 19/32.

<!-- UB006 END SOURCE 7 -->


## Section 8: CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md

Source bytes: 999

SHA-256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d

<!-- UB006 BEGIN SOURCE 8 -->
# Frozen theorem contract v1

Let G be any finite loopless undirected graph with exactly seven distinguishable edge occurrences, allowing parallel edges, disconnected components, and isolated vertices. Bijectionally label its edges by L=F_2^3 \ {0}. Give every vertex an independent fair bit. Let A be the set of labels whose edge endpoints have different bits. Let O be the event that A contains an odd-cardinality subset with vector sum zero. For the usual dot product over F_2, define

tau(A)=min_(t in F_2^3 \ {0}) |{a in A : t dot a=0}|.

The claimed conclusions are

P(O) >= 3/16 and E[tau(A)] >= 3/16.

Both constants are sharp simultaneously: there exists a graph and a label bijection within this same model for which P(O)=E[tau(A)]=3/16.

These conclusions concern exactly the joint law induced by the independent vertex bits, with no independence assumption on different edges. No classification of all equality cases, minimum number of vertices, or infinite-game conclusion is asserted.

<!-- UB006 END SOURCE 8 -->


## Section 9: CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md

Source bytes: 1104

SHA-256: 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83

<!-- UB006 BEGIN SOURCE 9 -->
# Arbitrary-law subspace theorem

Let d and r be integers satisfying d >= r >= 2. Let V = F_2^d, let V* = V \ {0}, and let t · a = sum_i t_i a_i denote the standard pairing over F_2. For nonzero t in V, define t-perp = {a in V : t · a = 0}.

Let (Omega, F, P) be an arbitrary probability space, and let A assign a subset of V* to every omega in Omega. Assume that for each a in V* the event {omega : a in A(omega)} belongs to F. Let p in [0,1]. Suppose that for every r-dimensional linear subspace U of V,

    P(there exists B subset of A intersect U
      with |B| odd and sum_{b in B} b = 0 in V) >= p.

Define

    tau(A) = min_{t in V*} |A intersect t-perp|.

The conclusion is

    E[tau(A)] >= p (2^d - 1)/(2^r - 1).

The theorem concerns all such d, r, p, probability spaces, and random subsets A. No independence, uniform distribution, finite probability-space assumption, graph structure, coefficient-sign assumption, or common choice of the subset B across different subspaces is imposed. The conclusion is only this auxiliary inequality; it asserts no game value or consequence for a game.

<!-- UB006 END SOURCE 9 -->


## Section 10: CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md

Source bytes: 1812

SHA-256: cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8

<!-- UB006 BEGIN SOURCE 10 -->
# Modular sharp high-rank odd-relation theorem: contract v1

Status: new candidate only; no inherited verification or promotion.

## Exact admitted premises

R4C001: PREMISES/R4C001_STATEMENT_v1.md, copied unchanged from CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTED_STATEMENT_v1.md; SHA-256 6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334.

CDP001: PREMISES/CDP001_STATEMENT_v2.md, copied unchanged from CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/CONTRACT_v1.md; SHA-256 79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58.

These are the only assumed mathematical statements. Their premise authorization is the modular production brief; historical wording in the copied statements is preserved.

## Domain and definitions

For every integer d>=5, let B be a finite vertex set and E exactly 2^d-1 edge objects, each having two distinct endpoints in B. Distinct objects may share an unordered endpoint pair. Disconnected components, isolated vertices, and arbitrary orientations are permitted. Let ell:E -> F_2^d minus {0} be a bijection. Nondistinguished edges, if present, have no role.

Assign independent uniform F_2 bits epsilon_b to all original vertices. An edge xy is active when epsilon_x+epsilon_y=1. Let D(epsilon) be the set of labels of active edges, and O the event that some S subset of D(epsilon) has odd cardinality and sum_{a in S} a=0. The empty active label set does not satisfy O.

## Final outputs

For every graph and bijection specified above, Pr(O)>=1/2 under the original independent fair vertex-bit law.

For each integer d>=5, there exists an actual graph and bijection satisfying these hypotheses with Pr(O)=1/2. Consequently the constant is sharp in every such dimension.

No equality classification or game-value conclusion is part of this contract.

<!-- UB006 END SOURCE 10 -->


## Section 11: AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/PROMOTION_v1.md

Source bytes: 4719

SHA-256: 569dd7c3bec3642c9ff4db5409e734efddb5cd8a0d34a4c082de4bb5ccac8675

<!-- UB006 BEGIN SOURCE 11 -->
# UB006 v1 — exact-version promotion
2026-10-08 00:32 UTC. Status: promoted. Root completed the full required cadence and exact input/hash review. No different-model-family or human audit has run; this is not independently audited. Exact V2=7/20 remains unresolved.

## Claim
Exactly CONTRACT_v1.md below: all-dimension complete-partition recurrence B_d<=B_(d-1)-beta_d for every d>=5, exact alpha square-block formula for k>=15, convergent positive beta series, and full measurable-game bound V2<=U_infinity<U8<U_old. Here beta_d=[1/2+alpha_(2^(d-1)-1)(3(2^d-1)/112-1/2)]/[4(2^d-1)(2^(d-1)-1)], and
U8=57/160-179/583296-67/749952-821/31747968-1381/174101760.
All actual class-bit, all-row, separation and countable measurable scopes are retained. No finite-size inference substitutes for a theorem.

## Frozen candidate and brief
Under CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/:
- PROOF_v1.md a4be90d3b0e159c180d1c71c86bba6cc2d82342e437ba485a913f2f3e63708f9
- CONTRACT_v1.md 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088
- BRIEF_v1.md 50d887bf85ff6ffc05090a0c0931b7384b3ca8d7a36e84e5503cd3e0b745944a
- AUTHOR_INPUT_MANIFEST_v1.md 3e17c18f6db79aac17cc9d159edf4eafe1c3d2c23b5ceaa41913a29fd68e9aaf

## Four exact passed gates
All paths below in this audit directory:
- LEAKAGE_v1.md a79658c6453cfd0d223fb19c957a32c189ba18b6fceb0602de685710a2df9f86: PASS, zero hints; complete exposure manifest embedded.
- HOSTILE_v1.md c11b26a33e2e5f296bb0a50d241c474799947381bebfc1b90af54ae704be5cce: PASS conditional on the exact six premises; all AC001–028 assessed.
- HOSTILE_INPUT_MANIFEST_v1.md 916e963678e69ddee885d83dc7555ab90189d8dd3f5356a84697a0a8e73eec06
- RECONSTRUCTION_v1.md ef6daf6a9a748ded8ed8cc9669b219fa4abdb9eb40e05fc26f3ed6d7a3d6f2c3: complete proof-blind argument.
- RECONSTRUCTION_INPUT_MANIFEST_v1.md 71bc16981e074bc0cfdefe8f0b9404df82a1b97968e3a68e71bdb845fa82d3ce
- COMPARISON_v1.md 9311b514bb502e24789223e8fe4b39172d498c554d2182183478740161507931: PASS, full object/hypothesis/dependency/output map and central mechanism correspondence.
- COMPARISON_INPUT_MANIFEST_v1.md 585742ffe8ea837aeb9d8d97265e63a4c0b728a22e23719d7560f5a05823944e

Root read every body and manifest in full, recovered display truncations, and rehashed every file before promotion. Comparator explicitly adjudicated the reconstruction's sufficient one-way odd-relation implication, looser convergence majorant and reordered equivalent arithmetic as noncentral differences under the exact user amendment. The same quantized-defect/restriction/series mechanism is fully proved by both. No substantive failed exact version was retried, no mathematical bytes edited, no omitted required claim excused.

## Current checklist and dependencies
S0001 SHA f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5. Hostile used current r7 SHA5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4; root confirmed unchanged immediately before promotion. No supplemental item pending.
Sole mathematical premises, unchanged adjacent statements and inherited closures:
- E4 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc
- PMT001 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
- QJD001 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
- R3S001 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
- SDA001 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83
- HRP001v2 cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8
Their full statements were root-read and their exact copy hashes checked. UB005 is shared internal-proof provenance and numerical comparison only, not an additional assumed premise; shared steps are proved internally and source-linked. No unpromoted root incidence refinement or new search claim is used.

## Limitations and outside review priorities
Inherited E4 computational/source archival limitations remain; no replay, missing archive reconstruction or external audit is claimed. Source-admission status is unchanged. Any substantive premise failure requires recursive dependent-version retraction. No new mathematical execution occurred.
Risk-ordered outside referee checks: (1) inherited E4 computational theorem and exact source closure; (2) PMT separation and full measurable-game transfer; (3) QJD pointwise integer chord and HRP original-law probability with its R4C/CDP dependencies; (4) this packet's all-row restriction identity and original class-bit marginal; (5) exact beta normalization, convergence and rational comparison. No outside-family reviewer is available in this environment. This promoted stronger upper bound is partial campaign progress, never exact-goal completion.

<!-- UB006 END SOURCE 11 -->


## Section 12: AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/LEAKAGE_v1.md

Source bytes: 6957

SHA-256: a79658c6453cfd0d223fb19c957a32c189ba18b6fceb0602de685710a2df9f86

<!-- UB006 BEGIN SOURCE 12 -->
# ALL_DIMENSION_QUANTIZED_BOUND_v1 — leakage audit v1

Date: 2026-10-08 UTC.

## Version-bound verdict

**PASS — leakage only**, for exactly the candidate proof, theorem contract, reconstruction brief, frozen statement, and six premise-statement byte versions listed below.

This verdict does not establish mathematical correctness, successful reconstruction, premise validity, promotion, independent outside-family verification, or resolution of the frozen conjecture. A change to any listed input requires a new version-bound assessment.

## Criterion and evidence

The reconstruction-facing contract and brief may state definitions, admitted promoted results, and full theorem conclusions. Their strategy guidance may contain at most three one-sentence hints and must not disclose unpromoted intermediate claims, ordered proof steps, case splits, calculations, witness values, or paraphrases of the candidate argument. The contract must not disguise intermediate proof obligations as assumed material.

1. The brief contains zero mathematical strategy hints. Its first paragraph requests reconstruction of the complete contract using the six exact adjacent premises and requires a self-contained proof and input/exposure manifest. Its second paragraph explicitly says, “No proof ordering, intermediate lemma, reduction, parameter recipe, or proof hint is supplied,” and excludes the author proof and other campaign materials. These are scope and isolation instructions, not mathematical hints.
2. The contract's domain section supplies the complete partition model, its probability law, the quantities appearing in the conclusions, and the infinite-game domain. The definitions of alpha, k, beta, and the three U expressions specify the quantities to be proved about; they supply no procedure for obtaining a partition, auxiliary event, or witness.
3. The contract's theorem section openly demands the alpha closed form, base and recursive bounds, finite aggregate bounds, positivity, series convergence, and the stated infinite-game and numerical comparison chain. These are explicit theorem conclusions, not facts silently granted to the reconstructor. The displayed rational expressions specify final bound values and the comparison target. They contain no worked calculations or ordered derivation. Their overlap with the proof is overlap in the result being reconstructed, within the expressly permitted full-conclusion exception.
4. Comparison with the author proof found no additional intermediate assertion, proof case split, sequence of mathematical steps, or candidate-argument paraphrase transferred into the brief or the contract. The proof's connecting arguments remain obligations to be supplied independently; the contract does not grant those arguments as hidden premises.
5. The only admitted mathematical premise sources are the six explicitly named, hash-bound adjacent statements. All six actual hashes match the contract. The contract retains original domains, dependency closures, and inherited limitations; specifically, E4 is restricted to its all-separated upper conclusion. Historical candidate/status language inside copied premise statements was not treated as negating the task's explicit admission of all six as promoted premises.
6. The reference to the older UB005 contract identifies the provenance of the completely displayed comparison number U_old. It does not import a predecessor theorem or internal lemma as a seventh premise. The contract expressly excludes admission of predecessor internal lemmas. Neither that reference nor any embedded premise reference was followed.
7. The contract expressly disclaims an equality characterization, lower-bound witness, optimality, and proof or refutation of the frozen exact target. Its scope is therefore explicit; there is no instruction to treat these bound conclusions as completion of STATEMENT.md.

The packet stays within the zero-to-three-hint limit with zero strategy hints. No leakage defect was found under the specified comparison rule.

## Complete input and exposure manifest

Campaign root: /workspace/scratch/460af07d77b1/levine_campaign.

All paths below are relative to that root. Every listed file was read in full through administrative cat output, without truncation. SHA-256 values were obtained using sha256sum. These ten files are the complete filesystem input set:

- STATEMENT.md
  - SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
- CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PROOF_v1.md
  - SHA-256: a4be90d3b0e159c180d1c71c86bba6cc2d82342e437ba485a913f2f3e63708f9
- CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/CONTRACT_v1.md
  - SHA-256: 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088
- CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/BRIEF_v1.md
  - SHA-256: 50d887bf85ff6ffc05090a0c0931b7384b3ca8d7a36e84e5503cd3e0b745944a
- CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/E4_STATEMENT_v1.md
  - SHA-256: 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc
- CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md
  - SHA-256: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
- CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md
  - SHA-256: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
- CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md
  - SHA-256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
- CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md
  - SHA-256: 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83
- CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md
  - SHA-256: cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8

Read order: STATEMENT.md, CONTRACT_v1.md, BRIEF_v1.md, PROOF_v1.md; then E4, PMT, QJD, R3S, SDA, HRP. The only non-file task-specific exposure was the parent's isolated-checker assignment, including the allowed paths, admission rule, leakage criterion, and requested output path. General tool/environment instructions were present. No inherited parent conversation or additional campaign report was supplied to this fresh checker.

No author manifest, production brief, predecessor file, search material, history, ledger, other audit, or embedded-reference source was read. No broad directory listing, web access, delegation, team inspection, or mathematical execution was performed. No referenced source's hash or status was independently replayed; the six adjacent premise statements were admitted with their inherited limitations exactly as instructed.

## Output and freeze

Only AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/LEAKAGE_v1.md was written; creating its output directory was administrative. No candidate or premise file was modified. This audit is frozen on delivery. The output digest is reported separately to avoid a self-referential hash.

<!-- UB006 END SOURCE 12 -->


## Section 13: AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/HOSTILE_v1.md

Source bytes: 16030

SHA-256: c11b26a33e2e5f296bb0a50d241c474799947381bebfc1b90af54ae704be5cce

<!-- UB006 BEGIN SOURCE 13 -->
# ALL_DIMENSION_QUANTIZED_BOUND_v1 — hostile audit v1

Date: 2026-10-08 UTC.
Verdict: **PASS**, conditional on exactly the six admitted premise statements and their inherited limitations. This verdict binds only the proof and contract hashes below. It is not a promotion, fresh premise verification, outside-family audit, or resolution of the frozen conjecture.

## Exact scope and bindings

- Proof: CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PROOF_v1.md; SHA-256 a4be90d3b0e159c180d1c71c86bba6cc2d82342e437ba485a913f2f3e63708f9.
- Contract: CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/CONTRACT_v1.md; SHA-256 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088.
- Frozen statement S0001: SHA-256 f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5.
- Checklist r7: SHA-256 5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4.
- All six adjacent premise bytes matched their contract bindings; full paths and hashes are in HOSTILE_INPUT_MANIFEST_v1.md.

Only the ten authorized files were read. No references embedded in them were followed. No predecessor, author manifest, production brief, leakage report, prior audit, ledger, search record, or outside source was opened. Administrative file reads, hashes and new output writes were the only execution. All mathematical checking below was analytic, without mathematical execution or enumeration.

## Hostile mathematical review

### 1. Domain and four-dimensional base

The candidate's q_d, token set, actual-class bits, maxima over all rows and normalization agree with PMT. All complete partitions are finite partitions of a finite token set; each expected maximum is finite. There is no hidden class-count restriction. The admitted E4 expression selects endpoint b=1+a dot x rather than b=a dot x. The proof addresses this mismatch by applying E4 to the endpoint-swapped partition sigma. Swapping all tokens is a bijection of actual classes and preserves separation, so coupling corresponding class bits preserves their independent fair joint law. For each a exactly one L indicator is 1, and its sigma class is the required pi class. Thus the objective equality is pointwise, including the zero row, rather than an unsupported marginal-law assertion. The normalization (171/16)/30=57/160 is correct. PMT separation then supplies the bound for nonseparated partitions without invoking the excluded nonseparated E4 mechanism.

### 2. Restriction identity, coefficients and original probability law

For a separated partition the graph has exactly one distinguishable edge for each nonzero label and distinct endpoints per edge. Parallel edges and disconnected components are allowed by all graph premises. The chosen orientation agrees exactly with QJD's coefficient convention. When a dot x is 0, C_a+c_a equals epsilon_[a,0]; when it is 1, C_a-c_a equals epsilon_[a,1]. Thus T=C+F is exact.

Repeated class occurrences do not invalidate E C=q/2: every endpoint occurrence has marginal mean 1/2 and linearity needs no independence of occurrences. Global complementation is a bijection of the original product sample space, sends F to -F, and hence gives E max F=-E min F. This justifies A=q/2+(1/2)E range(F). It does not claim that an oriented minimum-violation statistic is invariant.

Restriction intersects each original class once with a token subset, deleting only empty intersections. It does not resample occurrences independently, split one class into multiple classes, identify different vertices or condition on colors. Surviving class bits are an independent subfamily of original bits. Restriction remains separated, though only completeness is needed to apply B_(d-1).

All functionals on H extend to the ambient space; the standard dot product identifies rows with ambient functionals. Accordingly ambient restriction rows cover every row of the smaller game, with repetition but no loss of extrema. This remains valid if the dot product restricted to H itself is degenerate: the proof uses all ambient functionals, not just rows lying in H. There are q hyperplanes and each contains k nonzero labels. Subtracting k A_d from the sum of their A_(d-1) cancels constants exactly, giving E R=2(sum_H A_(d-1)-k A_d). Inserting A_(d-1)<=2k B_(d-1) gives the claimed denominator 4qk with the correct inequality direction.

The resulting loss is uniform over all separated partitions, so PMT domination and taking the all-partition supremum are legitimate. No optimizer, compatible sequence of optimizing partitions, or exchange of supremum and expectation is used.

### 3. Odd relation equivalence and expectation improvement

The implication tau=0 => no odd zero-sum subset follows by pairing every active label with the same t giving value 1. Conversely, parity of representations in span(A) is well-defined because the symmetric difference of two representations has sum zero, and by the assumed absence of odd relations has even cardinality. Symmetric difference also proves additivity, while each a has value 1. A nonempty A therefore gives a nonzero linear functional, whose extension corresponds to a nonzero ambient t. Empty A is handled separately. No independence, graph hypothesis or spanning assumption is needed for this equivalence.

For every three-dimensional U, retaining precisely its seven labelled edges gives an R3S graph, including possible isolated vertices and parallel edges. Original vertex bits remain independent fair bits. A linear identification preserves sums and parity. R3S therefore provides the required local event probability 3/16 for every U. SDA applies to this same random A with r=3, p=3/16, yielding (3/16)q/7=3q/112. It requires neither independent activations nor a common odd subset across U.

For each d>=5, HRP applies to the full graph and gives P(O)>=1/2. The proved event equivalence changes this to P(tau>0)>=1/2 in the same law. QJD's pointwise chord uses exactly the coefficients, hyperplanes and all ambient rows already defined. Since alpha_k is a finite minimum of numbers in [0,1], taking expectations and combining the two lower bounds preserves the direction. Correlation between tau and its positivity event does not obstruct this linear expectation calculation. The QJD expectation coefficient 3/8 is not silently upgraded; the improved 1/2 comes separately from HRP.

The resulting E R bound and the restriction identity prove each decrement for every d>=5. Finite iteration from d=4 is valid for every integer D>=5.

### 4. Closed form, constants and boundary tests

For ceil(sqrt(j))=m, the block is (m-1)^2<j<=m^2, and its ratio decreases in j. The full m=2 block starts at j=2 as required; there is no omitted j=1 contribution. For k>=15, n=floor(sqrt(k))>=3; the full blocks m=2,...,n have least endpoint ratio 1/(n+1). If k>n^2 the partial block has least ratio n/(k-1). At the boundary k=n^2 that partial block is absent, but its unused candidate is larger than 1/(n+1), so the stated minimum remains correct. Cross multiplication gives the exact switch k=n^2+n+1, including equality. Perfect squares and the endpoint immediately before the next square are covered. No formula for k=2 is required or asserted.

Analytic substitution checks give alpha_15=3/14, alpha_31=1/6, alpha_63=7/62 and alpha_127=1/12. For dimensions 5, 6 and 7, the defect numerators are respectively 895/1568, 67/96 and 5747/6944. The factors 4qk are 1860, 7812 and 32004, yielding precisely 179/583296, 67/749952 and 821/31747968. In dimension 8 the numerator is 1381/1344 and 4qk=129540, giving 1381/174101760. The displayed integer products and cancellations check without executing arithmetic code. Consequently the four-term U_8 and B_8<=U_8 match the contract.

For the old rational comparison, 1605632=1792*896 and 174101760=1792*97155; the cross products are 1381*896=1237376 and 9*97155=874395. Therefore the new dimension-eight loss is strictly larger. No theorem from the predecessor is needed to compare the two contract-defined rational numbers. The archival assertion that this expression was recorded in UB005 was not independently checked because the predecessor was outside the authorized input set; that archival provenance is not needed for the mathematical inequality between the explicitly defined numbers.

### 5. Convergence, positivity and measurable-game transfer

For d>=5, 3q/112>1/2. With alpha in [0,1], the defect numerator is between 1/2 and 3q/112. Thus beta_d>=1/(8qk)>0 and beta_d<=3/(448k). Since k=2^(d-1)-1>=2^(d-2), the upper bounds are at most (3/448)2^(2-d). Their sum from d=5 is 3/1792. This is an actual convergent nonnegative majorant, not just a formal asymptotic assertion. All denominators are positive in the stated domain.

PMT expressly provides V_2<=B_D for every D for deterministic measurable maps S->N with unbounded range and dependence on every coordinate. Its domain matches S0001. Thus the sequence of finite-dimensional numerical upper bounds bounds the same V_2 for every D, and taking its convergent real limit is valid. There is no strategy approximation, attainment claim, exchange of limits with random maximizers, or infinite probabilistic rearrangement. Countable measurable coordinate selection and null modification conventions are inherited exactly from the admitted game interface. Every individual v(f,g)<=V_2 follows by the definition of supremum.

The tail beyond d=8 is strictly positive already because beta_9>0, so U_infinity<U_8. Together with the rational comparison this gives the complete claimed strict chain. There is no lower witness or equality claim.

### 6. Circularity and inherited conditions

No candidate step assumes its own decrement, closed form, infinite numerical bound, or the exact conjecture. PMT supplies separation and a general finite-to-measurable game transfer; E4 supplies a four-dimensional separated upper bound; QJD supplies a pointwise defect; R3S, SDA and HRP supply probability/expectation interfaces. These are substantive admitted inputs, but none of their displayed statements asserts the candidate's new quantitative chain or V_2=7/20. The predecessor is mentioned as an author exposure and for the definition of U_old, not used as an unlisted internal-lemma premise.

Internal dependency closures of admitted premises were not reopened. Absence of hidden circularity inside those inherited closures is not freshly certified. E4's inherited computational correctness, isolated reconstructions, unavailable older separate archival manifests, narrowed dependency exclusions and retraction/dependent-review obligations remain. HRP's embedded R4C001/CDP001 references were not opened. Historical status wording in copies does not authorize status changes here. Any substantive admitted-premise defect requires dependent-version review; this conditional PASS must not be represented as verification independent of those premises.

## Checklist r7: explicit applicability and evidence

- AC-001 — Relevant. Source conventions match S0001 and PMT. The external source/blob is recorded in S0001 but not independently retrieved in this restricted audit.
- AC-002 — Relevant; PASS. Exact frozen target remains V_2=7/20, with full infinite measurable scope.
- AC-003 — Procedural; not established here. Remaining baseline/protocol records were outside the allowlist; no completion inferred.
- AC-004 — Relevant scope gate. This packet is explicitly not a complete proof/refutation of S0001; exact-target completeness remains INCOMPLETE. Conditional theorem PASS does not alter that.
- AC-005 — Relevant; PASS scope discipline. An improved upper bound is not offered as equality, optimality or a replacement for a lower witness.
- AC-006 — Separate gate; not performed or inferred. No leakage record read.
- AC-007 — Relevant; completed by this exact-version conditional hostile audit only.
- AC-008 — Separate gate; not performed. Reading and checking the proof is not isolated independent reconstruction.
- AC-009 — Relevant in part. Proof/contract/conventions comparison passes; comparison with an independent reconstruction is unperformed.
- AC-010 — Outside audit authority. No promotion decision or promotion evidence is created.
- AC-011 — Relevant. Fresh isolated worker with only the permitted mathematical inputs; no different-model-family auditor or review is established or claimed.
- AC-012 — Relevant; PASS. Historical E4 is only a base interface. Earlier rank-four objectives and historical sources are not asserted to settle S0001.
- AC-013 — Relevant; PASS. Candidate status and inherited limitations are preserved. This audit neither upgrades premises nor promotes the candidate.
- AC-014 — Relevant to indexing; PASS. Token labels, actual classes and rows are explicitly aligned. Restriction extends all functionals; no three-coordinate output assumption is made.
- AC-015 — Direct first-level transpose objective is not used. All current sums are finite, and the only infinite operation is the convergent numerical bound limit. No entrywise pairing replaces a transpose objective.
- AC-016 — No new strategy map or renewal/freshness construction is used. Full measurable maps and null conventions come from PMT with exact domain matching; no stopping-time assumption.
- AC-017 — Not used: no antipodal collision/higher-odd energy stability inequality. Complementation here is a proved exact law symmetry of F and its range.
- AC-018 — Relevant; PASS. Dimension-uniform arguments are analytic and quantified for every d>=5. No finite tests or optimizer certificates replace them; inherited E4 computational limitations remain disclosed.
- AC-019 — Relevant; PASS. No auxiliary bound is called a game counterexample. Full-game upper consequence is obtained only through the admitted PMT interface.
- AC-020 — Relevant; PASS. Endpoint swapping couples actual class bits bijectively; global complement preserves the entire product law. Restriction retains original joint bits.
- AC-021 — No unrestricted-opponent score maximization is performed; that transfer is admitted through PMT. All finite row maxima include zero; no unsupported restriction of full-game output range is introduced.
- AC-022 — Relevant; PASS. No conditioning on agreement, color collapse or independent resampling of class occurrences. Restriction is a literal marginal of the original law.
- AC-023 — No inactive-capacity perturbation or output-support optimization occurs. Separation is explicitly PMT's admitted conclusion; new moments under an unproved perturbation are not asserted.
- AC-024 — No relaxed action field, incompatible multi-action vector or rounding is introduced. Deterministic measurable policy scope is preserved by the admitted transfer, rather than a newly assumed realization.
- AC-025 — Relevant; PASS. Both transformations used have direct objective/law proofs. There is no symmetry quotient computation or unproved conditioning invariance.
- AC-026 — No Gaussian invariance, centroid transfer or raw-score regularity inference. Dimensional hypotheses d>=5 and k>=15 are checked, and countable/nonattainment limits are numerical with PMT supplying the full domain.
- AC-027 — No coarse affine roots or zero-sum root assumption. The actual constant C has E C=q/2; the proof never assumes its random value is zero.
- AC-028 — Relevant; PASS. Global complement flips all c_a and F; range is unchanged and extrema exchange. The proof uses exactly this exchange plus fair-law preservation, never a statewise minimum-violation invariance. Active labels are preserved, and QJD applies pointwise to each coloring without collapsing the two colorings.

## Disposition

No substantive mathematical defect found in the stated conditional theorem at the pinned versions. PASS is limited to derivation from the six admitted statements. Exact-conjecture completeness, fresh verification of inherited premises, independent reconstruction, leakage review, outside-family audit and promotion are not supplied by this record.

<!-- UB006 END SOURCE 13 -->


## Section 14: AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/HOSTILE_INPUT_MANIFEST_v1.md

Source bytes: 3890

SHA-256: 916e963678e69ddee885d83dc7555ab90189d8dd3f5356a84697a0a8e73eec06

<!-- UB006 BEGIN SOURCE 14 -->
# Hostile audit input manifest v1

Date: 2026-10-08 UTC. Task: isolated hostile audit of ALL_DIMENSION_QUANTIZED_BOUND_v1.

Verdict binding: conditional PASS for the exact proof and contract below, subject to the six admitted premise statements and inherited limits. No promotion or outside-family review.

## Complete file-content exposure list

All paths below are relative to /workspace/scratch/460af07d77b1/levine_campaign. These ten files, and no other pre-existing file contents, were read. SHA-256 values were obtained by administrative hashing and matched all supplied bindings.

1. STATEMENT.md
   f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
2. AUDIT_CHECKLIST.md (r7)
   5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4
3. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/CONTRACT_v1.md
   408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088
4. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PROOF_v1.md
   a4be90d3b0e159c180d1c71c86bba6cc2d82342e437ba485a913f2f3e63708f9
5. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/E4_STATEMENT_v1.md
   7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc
6. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md
   0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
7. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md
   7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
8. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md
   5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
9. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md
   69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83
10. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md
    cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8

## Non-file context and exclusions

The worker received the task instruction specifying the allowed inputs, paths, hashes, audit obligations and administrative-only execution restriction; general tool/safety/environment instructions; and environment metadata. It did not receive parent conversation history or team reports. The candidate proof itself includes its author's predecessor-exposure disclosure and provenance descriptions; these were read as part of the allowed proof, not by opening those underlying artifacts.

No production brief, author manifest, leakage record, prior proof/audit/search/ledger, historical source, directory listing, team/history query, web source or delegated worker was used. In particular the predecessor proof and contract and all embedded premise dependency paths were not opened. The source URL/blob in S0001 was not retrieved. All six premise statements were admitted as instructed despite preserved historical candidate/status wording; their internal proofs and authorized inherited closures were not independently reverified.

Execution consisted solely of exact-path text reads and SHA-256 hashes, administrative creation of the two new audit files, and output verification/hashing. No mathematical program, symbolic calculation tool, numerical computation, enumeration, optimizer or test execution was used.

## Output policy and limitations

The outputs are HOSTILE_v1.md and this HOSTILE_INPUT_MANIFEST_v1.md in AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/. They were created with shell noclobber protection and are intended as immutable v1 records; corrections require new versions. Output hashes are reported to the parent after creation to avoid self-referential hashing.

All premise-specific archival, computational, reconstruction, dependency-closure and retraction/dependent-version-review limits remain effective. No claim of fresh source replay, independent reconstruction, different-model-family audit, promotion or exact-target resolution is made.

<!-- UB006 END SOURCE 14 -->


## Section 15: AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/RECONSTRUCTION_v1.md

Source bytes: 11298

SHA-256: ef6daf6a9a748ded8ed8cc9669b219fa4abdb9eb40e05fc26f3ed6d7a3d6f2c3

<!-- UB006 BEGIN SOURCE 15 -->
# Independent reconstruction: all-dimension quantized bound v1

Date: 2026-10-08 UTC. This is a proof-blind reconstruction candidate, not a promotion, outside-family review, premise revalidation, or resolution of the frozen conjecture. The only mathematical inputs are the contract and its six exact admitted adjacent statements. STATEMENT.md and BRIEF_v1.md were also read. Their exact bytes and exposures are recorded in the companion manifest. No embedded source reference was followed.

## 1. Scope and dependencies

Use all definitions in the contract, including complete partitions of every token, distinct actual classes receiving independent fair bits, every evaluation row including zero, and the full deterministic measurable infinite game. In this proof q=2^d-1 and k=2^(d-1)-1 when dimension d is fixed.

The following admitted conclusions are used:

- PMT: separated partitions dominate all complete partitions, and V_2 <= B_d for every d for the full infinite-game domain.
- E4: the all-separated dimension-four upper bound 171/16, with the source convention reconciled below.
- R3S: odd-relation probability at least 3/16 for every seven-edge graph of its stated type.
- SDA: the arbitrary-law subspace bound, applied with r=3 and p=3/16.
- HRP: odd-relation probability at least 1/2 in every dimension d>=5.
- QJD: its pointwise inequality R >= alpha_k tau + (1-alpha_k) 1_{tau>0}.

No other predecessor lemma is imported. In particular the expectation estimate stated in QJD is not used as a substitute for the improved estimate derived here. No sharpness claim from the premises is needed.

All historical status wording, dependency closures, computational and reconstruction inheritance, archival limitations, and retraction/dependent-review consequences of these admitted statements remain in force. Reading an admitted statement is not an independent replay of its underlying proof. E4 is used only with its narrowed all-separated upper interface.

## 2. The finite minimization defining alpha

Let k>=15 and n=floor(sqrt(k)), so n>=3 and n^2<=k<(n+1)^2. For each integer s>=2, the integers j with ceil(sqrt(j))=s form the block

(s-1)^2 < j <= s^2.

Within this block the ratio defining alpha is (s-1)/(j-1), which decreases as j increases. A complete block therefore has minimum

(s-1)/(s^2-1)=1/(s+1).

The complete blocks through s=n cover all j from 2 to n^2. Their least ratio is 1/(n+1). If k>n^2, the remaining partial block has s=n+1 and minimum n/(k-1), attained at j=k. Thus the asserted minimum of these two numbers is correct in that case. If k=n^2 there is no partial block, but n/(k-1)=n/(n^2-1)>1/(n+1); hence the same displayed formula is still correct. Consequently

alpha_k = min{1/(n+1), n/(k-1)}  for every k>=15.

For every k>=2, each defining ratio is positive and the j=2 ratio is 1. In particular 0<alpha_k<=1; this observation also justifies the signs of coefficients in the expectation bounds below. No closed form at k=2 is claimed.

## 3. Combining the probability and quantization interfaces

Fix d>=5 and a separated complete partition rho. Make a vertex for each actual class. For each nonzero a, make one edge from [a,0]_rho to [a,1]_rho, labelled a and oriented in that order. Separation makes the graph loopless. Parallel edges, arbitrary identifications between distinct labels, disconnected components, and isolated vertices cause no difficulty and are within every graph interface used here. Give these actual vertices precisely the original independent fair class bits.

Let A be the active label set and tau=min_{t!=0}|A intersect t-perp|, as in QJD. Every hyperplane has k nonzero labels, so 0<=tau<=k.

For each three-dimensional linear subspace U of F_2^d, retain only the seven edges with labels in U minus zero. A linear isomorphism F_2^3 -> U turns these labels into exactly the labels required by R3S and preserves vector sums and subset cardinalities. The same original vertex bits remain independent and fair; vertices unused by these seven edges may be retained as isolated vertices or discarded. R3S therefore gives the required odd-relation probability at least 3/16 in each such U. SDA, with r=3 and p=3/16, yields

E[tau] >= (3/16) q/7 = 3q/112.

Write O for the event that the full active set contains an odd-cardinality zero-sum subset. This event implies tau>0: if tau=0, some nonzero t has a dot t=1 for every active a. For an odd zero-sum subset S of those labels, taking the dot product with t would then give 0=sum_{a in S} a dot t=1 in F_2, a contradiction. HRP applies to this entire q-edge graph and gives

P(tau>0) >= P(O) >= 1/2.

Define the coefficients and functions exactly as in QJD:

c_a=(E_[a,0]-E_[a,1])/2,
F(x)=sum_{a!=0} c_a (-1)^(a dot x),
F_H(x)=sum_{a in H minus zero} c_a (-1)^(a dot x),
R=sum_H range(F_H)-k range(F).

The pointwise QJD conclusion, followed by the two estimates above and 0<alpha_k<=1, gives

E[R] >= alpha_k E[tau]+(1-alpha_k)P(tau>0)
       >= alpha_k(3q/112)+(1-alpha_k)/2
       = 1/2+alpha_k(3q/112-1/2).

This holds for every separated complete partition and for its original joint bit law. No independence of edge activations has been introduced.

## 4. Range identities and the decrement

For the same partition define

C(E)=sum_{a!=0}(E_[a,0]+E_[a,1])/2.

Directly, for every row x and every bit assignment,

T_rho(x,E)=C(E)+F(x).

Even when class identifications make different summands dependent, E[C]=q/2 by linearity of expectation. Complementing all vertex bits preserves their joint law and sends F to -F. Thus E[max_x F(x)]=-E[min_x F(x)], and therefore

A_d(rho)=q/2+(1/2)E[range(F)].                 (1)

No independence between C and F is required.

For every hyperplane H, restrict rho to the tokens with a in H minus zero, intersecting its classes with that token set and discarding empty intersections. Each original class has at most one surviving intersection, so distinct restricted actual classes inherit distinct independent original bits. The restriction is a separated complete partition in dimension d-1 after choosing a linear isomorphism from F_2^(d-1) to H. To verify the evaluation domain, restriction of ambient linear functionals to H is surjective onto H's dual. Thus as x runs through all of F_2^d the evaluation of its dot product on H runs through every functional on H. Repetitions of rows have no effect on the maximum or range. The restricted value, denoted A_H, is consequently one of the values controlled by B_(d-1), and

A_H<=2k B_(d-1),
A_H=k/2+(1/2)E[range(F_H)].                 (2)

There are exactly q distinct hyperplanes: each is t-perp for one nonzero t, and over F_2 distinct nonzero linear functionals have distinct kernels. Sum (2) over these hyperplanes and use (1). The constants cancel to give the exact identity

E[R]=2 sum_H A_H-2k A_d(rho).

Hence

A_d(rho)= (1/k)sum_H A_H - E[R]/(2k)
        <= 2q B_(d-1) - E[R]/(2k).

Dividing by 2q and inserting Section 3 yields

A_d(rho)/(2q) <= B_(d-1)
 - [1/2+alpha_k(3q/112-1/2)]/(4qk)
 = B_(d-1)-beta_d.

PMT says the supremum defining B_d equals the supremum over separated partitions. Since the inequality holds for each such partition, taking the supremum gives

B_d<=B_(d-1)-beta_d  for every d>=5.        (3)

Neither attainment of that supremum nor any restriction on actual class count is needed.

## 5. The dimension-four base and telescoping

The E4 interface uses L_(a,b)(x)=(a dot x+b mod 2), not the selection notation of the present contract. Given any separated rho on J_4, define a separated partition sigma by transporting tokens through (a,b) -> (a,1-b), so [a,b]_sigma corresponds to [a,1-b]_rho. Transfer the same independent class bits along this correspondence. For each a and x, precisely the token b=1+a dot x has L_(a,b)(x)=1. Its corresponding rho token is (a,a dot x). Therefore the E4 sum for sigma is exactly T_rho(x,E), for every x and E.

E4 consequently gives A_4(rho)<=171/16 for every separated rho in the present convention. PMT extends this to the supremum over all complete partitions. As q_4=15,

B_4 <= (171/16)/30 = 57/160.

Iterating (3) from this base proves, for every integer D>=5,

B_D<=57/160-sum_{d=5}^D beta_d.

## 6. Positivity, convergence, and the infinite measurable game

For d>=5 we have q>=31, k>=15, alpha_k>0, and 3q/112-1/2>0. The numerator and denominator of beta_d are thus strictly positive.

For convergence, use alpha_k<=1 and the positivity just established to get, for example,

0<beta_d <= [1/2+3q/112]/(4qk)
          =1/(8qk)+3/(448k)
          <=59/(448k).

Since k=2^(d-1)-1>=2^(d-2), the last bound is at most (59/448)2^(-(d-2)). This geometric majorant proves convergence of sum_{d=5}^infinity beta_d. Thus the contract's U_infinity is a well-defined real number.

PMT gives V_2<=B_D for every D for all deterministic measurable strategies on the countably infinite product space, without bounded-range or finite-prefix assumptions. Combining this admitted full-domain transfer with Section 5 and taking the limit of the decreasing convergent numerical upper bounds yields

V_2 <= U_infinity.

For each individual admissible pair, v(f,g)<=V_2 follows directly from the definition as a supremum. This argument neither assumes the supremum is attained nor changes the null-set conventions.

## 7. Exact finite constants and strict comparisons

The alpha formula in Section 2 gives the following values at the relevant k:

- k=15: n=3, so alpha_15=min{1/4,3/14}=3/14.
- k=31: n=5, so alpha_31=min{1/6,5/30}=1/6.
- k=63: n=7, so alpha_63=min{1/8,7/62}=7/62.
- k=127: n=11, so alpha_127=min{1/12,11/126}=1/12.

For d=5,6,7,8 respectively, the numerators 1/2+alpha_k(3q/112-1/2) simplify to

895/1568, 67/96, 821/992, 1381/1344.

Using the respective denominators 4qk with (q,k)=(31,15),(63,31),(127,63),(255,127), we obtain

beta_5=179/583296,
beta_6=67/749952,
beta_7=821/31747968,
beta_8=1381/174101760.

Section 5 with D=8 is therefore exactly B_8<=U_8. The series tail beginning with d=9 is strictly positive, so U_infinity<U_8.

The expressions U_8 and U_old have identical first three decrements. The final decrement in U_8 is strictly larger than that in U_old: their positive-denominator cross-products are

1381 * 1605632 = 2217377792,
9 * 174101760 = 1566915840,

with difference 650461952>0. Consequently U_8<U_old. Only the expression for U_old supplied by the present contract has been used; no predecessor file was read or assumed.

Putting the conclusions together, for every pair in the full declared infinite-game domain,

v(f,g)<=V_2<=U_infinity<U_8<U_old,

along with all the asserted bounds for B_d, the positivity and convergence claims, and the closed formula for alpha_k over every k>=15.

## 8. Reconstruction outcome and limitations

The entire contracted theorem has been reconstructed from the exact admitted statement interfaces and elementary arguments written above; there is no missing mathematical step relative to those admissions. This does not verify the admitted premises anew, grant any status to an unseen author proof, provide an equality characterization or lower-bound witness, establish optimality, or prove or refute the frozen target V_2=7/20. No mathematical execution, web access, delegation, source replay, or reading of forbidden campaign material was used.

<!-- UB006 END SOURCE 15 -->


## Section 16: AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md

Source bytes: 5007

SHA-256: 71bc16981e074bc0cfdefe8f0b9404df82a1b97968e3a68e71bdb845fa82d3ce

<!-- UB006 BEGIN SOURCE 16 -->
# Independent reconstruction input and exposure manifest v1

Date: 2026-10-08 UTC.
Campaign root: /workspace/scratch/460af07d77b1/levine_campaign.
All paths below are relative to that root.

## Exact input files actually read

Each listed file was read in full by an explicit-path `cat` and hashed by `sha256sum`. The contract and brief hashes agreed with the parent-provided expected hashes; all six premise hashes agreed with the contract. No directory contents were listed.

1. STATEMENT.md
   SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
2. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/CONTRACT_v1.md
   SHA-256: 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088
3. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/BRIEF_v1.md
   SHA-256: 50d887bf85ff6ffc05090a0c0931b7384b3ca8d7a36e84e5503cd3e0b745944a
4. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/E4_STATEMENT_v1.md
   SHA-256: 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc
5. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md
   SHA-256: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
6. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md
   SHA-256: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
7. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md
   SHA-256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
8. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md
   SHA-256: 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83
9. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md
   SHA-256: cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8

## Exposure boundary

The reconstruction worker began with the parent assignment and ordinary execution/tool/environment instructions, not the parent's prior mathematical conversation. The assignment specified the campaign directory, permitted inputs, contract and brief hashes, output paths, and proof-blind restrictions. It supplied no mathematical proof, intermediate lemma, parameter recipe, or proof hint beyond the theorem-family name and authorized statement interfaces.

All mathematical campaign-file exposures were exactly the nine files listed above. Their contents include historical dependency names, source paths/hashes, status wording, and the U_old expression in the target contract. Those embedded references were seen as part of the allowed statements but were not opened, followed, or independently checked. The listed six premise statements were treated as admitted with the inherited closures and limitations specified by the parent and contract. No transitive source text was read.

No author proof or author manifest, predecessor proof, production brief, search record, registry, failed attempt, checklist, preexisting audit/reconstruction, ledger, route, team history, or other campaign file was read. No broad filesystem listing, web lookup, delegation, mathematical code execution, computer algebra, numerical experiment, or external proof assistance occurred. Arithmetic and mathematical derivations were performed in reasoning and recorded literally in the proof.

Administrative operations were limited to explicit-path reads and SHA-256 hashing of allowed inputs, creating the designated output directory, testing that the two designated output filenames did not already exist, writing the two new output files, SHA-256 hashing outputs, and making those two files read-only. The filename-existence checks disclosed only that both outputs were absent. The proof output was hashed, not imported as an additional mathematical source. One progress message to the parent summarized the worker's own derived bound; no mathematical material was received in response before completion.

## Output binding and immutability

Output proof:
AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/RECONSTRUCTION_v1.md
SHA-256: ef6daf6a9a748ded8ed8cc9669b219fa4abdb9eb40e05fc26f3ed6d7a3d6f2c3

Output manifest:
AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md

The manifest's exact SHA-256 is computed after this file is finalized and is supplied with the proof hash in the completion receipt to the parent. It is intentionally not embedded in its own bytes, avoiding a self-referential hash claim. Both v1 outputs are new, finalized once, and made read-only; neither replaces any existing file. Any correction must be a newly versioned artifact.

## Result scope

The proof reconstructs every conclusion in CONTRACT_v1.md for its full declared domain relative to the six admitted statements. No missing step remains relative to those premises. This is a reconstruction candidate only, not promotion, independent premise verification, an outside-family audit, a judgment on unseen candidate proof bytes, or an exact-target resolution. All inherited status limits and dependent-review consequences remain unchanged.

<!-- UB006 END SOURCE 16 -->


## Section 17: AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/COMPARISON_v1.md

Source bytes: 18217

SHA-256: 9311b514bb502e24789223e8fe4b39172d498c554d2182183478740161507931

<!-- UB006 BEGIN SOURCE 17 -->
# All-dimension quantized bound: isolated comparison v1

Date: 2026-10-08 UTC.

## Verdict and exact binding

**PASS**, relative to exactly the six admitted promoted statement interfaces and their inherited limits, for the comparison of the following exact versions:

- Candidate CONTRACT_v1.md: SHA-256 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088.
- Candidate PROOF_v1.md: SHA-256 a4be90d3b0e159c180d1c71c86bba6cc2d82342e437ba485a913f2f3e63708f9.
- Candidate BRIEF_v1.md: SHA-256 50d887bf85ff6ffc05090a0c0931b7384b3ca8d7a36e84e5503cd3e0b745944a.
- Candidate AUTHOR_INPUT_MANIFEST_v1.md: SHA-256 3e17c18f6db79aac17cc9d159edf4eafe1c3d2c23b5ceaa41913a29fd68e9aaf.
- Reconstruction RECONSTRUCTION_v1.md: SHA-256 ef6daf6a9a748ded8ed8cc9669b219fa4abdb9eb40e05fc26f3ed6d7a3d6f2c3.
- Reconstruction RECONSTRUCTION_INPUT_MANIFEST_v1.md: SHA-256 71bc16981e074bc0cfdefe8f0b9404df82a1b97968e3a68e71bdb845fa82d3ce.

Candidate paths are under CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1; reconstruction paths are under AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1. The companion comparison input manifest binds every file actually read, including the frozen statement, amendment, and all six premise statements. Both supplied reconstruction hashes and every contract premise hash matched the actual bytes.

The reconstruction is mathematically correct relative to those admissions, reaches every contracted output with its full quantifiers, and reconstructs the same central mechanism as the candidate. There is no unresolved mathematical gap or incompatible object identification. This is a version-bound comparison verdict only. It is not promotion, a replacement for any other gate, an outside-family audit, fresh verification of the premises, or proof or refutation of V_2=7/20.

## 1. Frozen target, scope, and definitions

STATEMENT.md S0001 defines the full infinite two-player game and requires both the exact universal upper bound and a lower witness for conjecture completion. The current contract makes only a stronger upper-bound theorem. Both proofs explicitly retain this distinction; neither uses the background lower bound or background upper bound as an assumed theorem.

The following is the complete object/hypothesis map. References P and R denote the candidate proof and reconstruction sections respectively.

1. For every integer d>=1, V_d=F_2^d, q_d=2^d-1, the standard pairing, and all tokens J_d=(V_d minus zero) times F_2 are the contract objects adopted in P1 and R1. No dimension is silently excluded from these definitions. The decrement is asserted only for d>=5, and its base is d=4.
2. Complete partitions, arbitrary nonempty actual classes, unrestricted class counts and cross-label identifications, and one independent fair bit per distinct actual class are unchanged in P1/P3 and R1/R3/R4. A class repeated at multiple tokens keeps the same bit. Neither proof substitutes independent edge activations.
3. The quantities T, A_d and B_d have the exact contract normalizations and include every evaluation row, including zero. P3 and R4 identify the signed-sum ranges with these full-row maxima. Both use the all-partition definition of B_(d-1); PMT justifies restricting the dimension-d supremum to separated partitions. They do not impose separation as an extra hypothesis on the final theorem.
4. A separated partition means distinct endpoint classes for each label only. The associated graph in P3/R3 has exactly q distinguishable edges bijectively labelled by the nonzero vectors and vertices equal to actual classes. Endpoint order fixes its orientation. It is finite and loopless; parallel edges, disconnected components, arbitrary cross-label identifications and all applicable class counts remain allowed. Graph premises permit unused isolated vertices in restrictions.
5. q=q_d and k=k_d=2^(d-1)-1 are identical in both arguments. The definition of alpha_m for integers m>=2 agrees with QJD and the contract. The claimed formula has precisely the k>=15 domain in P5/R2; neither extends the formula to k=2. beta_d has exactly the contracted numerator and denominator, for every d>=5.
6. The auxiliary active-label set A, the event O of an odd-cardinality zero-sum subset, tau=min over nonzero t of |A intersect t-perp|, the oriented coefficients c_a, F, F_H and R are the same in P3/P4 and R3/R4 and in QJD. Every H is a distinct linear hyperplane. The full ambient range for F_H is explicitly respected, not replaced without justification by an arbitrarily selected set of rows.
7. The full game in P6/R6 is the contract's S={-1,1}^N with its product sigma-algebra and fair product measure, independent X,Y, deterministic measurable f,g:S->N with discrete N, and the same winning event. Unbounded ranges, all-coordinate dependence, null-set invariance and nonattainment are retained. The final limit is a limit of numerical bounds, not a claim of finite-prefix approximation.

No compatible choices of partitions between dimensions are required: every hyperplane restriction of an arbitrary fixed dimension-d partition is controlled by the universal B_(d-1). Thus changing dimension inside the proof does not conceal an additional compatibility hypothesis.

## 2. Exact dependency application map

The six adjacent statement hashes and inherited limits are recorded in the companion manifest. They are admitted, not rederived or strengthened here.

- **E4** is used only for its separated dimension-four upper conclusion A<=171/16 (P2, R5). Both proofs correct the different endpoint convention by transporting tokens through (a,b) -> (a,1-b); over F_2 this is the candidate's 1+b. The E4 summand selects b=1+a dot x, whose transported token is (a,a dot x). This is a pointwise all-row identity and a bijection of actual classes with their original bit law. No nonseparated E4 assertion, realization, equality classification, or lower witness is used.
- **PMT** supplies exactly separation dominance and V_2<=B_D for each dimension (P2/P3/P4/P6; R4/R5/R6). Its separate unquantized decrement or infinite-tail formula is not a substitute for this packet's decrement or series. Its internal weighted-range and arbitrary-law interfaces are not new unlisted inputs.
- **R3S** applies to each seven-edge restriction to U minus zero for each three-dimensional linear subspace U (P4, R3). A linear isomorphism with F_2^3 preserves label sums and cardinality. The restricted graph is loopless with exactly seven labelled edge occurrences; original vertex bits remain independent and fair. Only P(O)>=3/16 is needed, not sharpness or its separate E tau conclusion.
- **SDA** applies with d>=5, r=3 and p=3/16 to that same measurable active random set (P4, R3). Its hypothesis holds for every U by the preceding application. A finite vertex-bit sample space gives measurable events, and the arbitrary-law interface does not require independent activations or a common witnessing subset. It yields E tau>=3q/112.
- **HRP** applies to the entire original q-edge graph for every d>=5 (P4, R3). Its endpoint, bijective-label, dimension and original-bit-law hypotheses all hold. Only P(O)>=1/2 is used, not sharpness or an unattested infinite-game result.
- **QJD** applies because d>=5 implies its d>=4 hypothesis, and all graph, coefficient, orientation, hyperplane and range objects match exactly (P4, R3). The pointwise chord R>=alpha_k tau+(1-alpha_k)1_{tau>0} is used. Its weaker expectation conclusion with coefficient 3/8 is not mistaken for or used to justify the improved 1/2 coefficient.

Both arguments reprove all needed bridges between these interfaces. Neither imports an internal predecessor lemma as an admitted result. The author manifest exposes a predecessor proof, contract and production suggestions, but these are provenance exposures, not hidden logical premises of the new proof. The reconstruction manifest declares none of those reads and lists only its nine allowed inputs. The predecessor's U_old is already an explicit numerical expression in this contract, so no source theorem for it is needed.

E4's admitted closure includes D-CATALOG, D-SEEDS, D-LOW, D-COMP, D-SHARP and D-LOW's graph premises, and excludes D-NONSEP, D-ATTAIN and D-MATRIX. HRP's admitted closure includes its R4C001 and CDP001 interfaces. All other authorized closures, historical status wording, computational/reconstruction inheritance, archival absences and retraction/dependent-review consequences remain unchanged. None of their references was followed. In particular this verdict supplies no missing archival evidence and no new outside-family validation.

## 3. Mathematical checks of the reconstructed mechanism

### Quantization and the improved expected defect

R2 correctly splits j>=2 into square blocks (s-1)^2<j<=s^2. Within a block (s-1)/(j-1) decreases. The complete blocks through n=floor(sqrt(k)) have least minimum 1/(n+1); when k>n^2 the final partial block contributes n/(k-1). At k=n^2, n/(n^2-1)>1/(n+1), so adding that unused candidate to the minimum is harmless. All denominators are positive and n>=3. This proves exactly the contract formula and the same square-block mechanism as P5. R2 also correctly notes 0<alpha_k<=1 from the defining positive finite ratios and j=2.

R3 proves the needed deterministic implication O => tau>0: if tau=0, a nonzero functional takes the value 1 on all active labels, whereas pairing with an odd zero-sum subset would give 0=1. The empty active set creates no exception. Together with HRP this proves P(tau>0)>=1/2. Combining this with E tau>=3q/112 and QJD's pointwise chord is valid because both alpha_k and 1-alpha_k are nonnegative. The resulting exact lower bound is

E R >= 1/2+alpha_k(3q/112-1/2).

This is the candidate's improved expected-defect mechanism, under the same original joint law.

### Restriction identity and all-partition decrement

R4's pointwise identity T=C+F has the correct sign: for pairing 0 the summand is the first endpoint bit and for pairing 1 it is the second. E C=q/2 uses linearity, not independence between repeated summands. Complementing all independent fair vertex bits preserves the law and reverses F, giving A_d=q/2+(1/2)E range(F).

A restricted class is a single intersection of one original class with the restricted token set. Different surviving classes inherit different original bits. The identification with dimension d-1 therefore preserves the exact class law. All linear functionals on H extend to V; consequently ambient dot-product evaluations cover every functional on H. Choosing a basis of H gives precisely all dimension-(d-1) rows, possibly repeated, so maxima and ranges agree. There is no assumption that a chosen subspace basis preserves an ambient dot-product matrix.

There are q hyperplanes, each with k nonzero labels. Summing the restricted identities and subtracting k times the dimension-d identity cancels qk/2 exactly, giving

E R=2 sum_H A_H-2k A_d.

Since A_H<=2k B_(d-1), dividing the rearranged identity by 2q gives

A_d/(2q)<=B_(d-1)-E R/(4qk).

The previous expected-defect lower bound gives precisely beta_d. PMT separation and a supremum, without attainment, yield the decrement for every complete partition. This is the same identity and normalization as P3/P4.

### Base, convergence, full-game transfer, and exact constants

R5's endpoint bridge and division by 2q_4=30 give (171/16)/30=57/160. Finite telescoping for every integer D>=5 is valid.

For d>=5, q>=31 implies 3q/112-1/2>0, so beta_d>0. R6's convergence estimate is deliberately weaker than P6's but correct:

beta_d <= 1/(8qk)+3/(448k) <=59/(448k),

using q>=1 for the last inequality. With k>=2^(d-2), this is a summable geometric bound. No specific size of the majorant is a required theorem output. PMT's V_2<=B_D and the finite bounds imply V_2<=U_infinity by passage to a convergent numerical limit. The inequality v(f,g)<=V_2 is definitional for each admissible pair.

R7's alpha values are 3/14, 1/6, 7/62, 1/12 at k=15,31,63,127. The numerators are respectively 895/1568, 67/96, 821/992, 1381/1344. In particular the third equals P5's 5747/6944, with numerator and denominator both divided by 7. Dividing by 4qk gives exactly

beta_5=179/583296,
beta_6=67/749952,
beta_7=821/31747968,
beta_8=1381/174101760.

These equal the four contracted rational decrements. The positive convergent tail from d=9 gives U_infinity<U_8, already strictly from beta_9>0. For U_8<U_old, R7's cross-products 2217377792 and 1566915840 have positive difference 650461952; the positive denominators preserve order. This is equivalent to P7's cancellation by 1792 before cross multiplication. The exact rational comparison has the correct direction: the larger final decrement gives the smaller upper bound. All checks here are analytical; no mathematical execution was used.

## 4. Exhaustive required-output correspondence

- alpha_k=min{1/(n+1),n/(k-1)} for every integer k>=15: P5 equation (12), R2, checked above including square endpoints.
- B_4<=57/160 for complete partitions: P2 equation (1), R5.
- B_d<=B_(d-1)-beta_d for every integer d>=5: P4 equation (10), R4 equation (3).
- B_D<=57/160-sum from d=5 to D of beta_d for every integer D>=5: P4 equation (11), R5.
- Strict positivity of every beta_d for d>=5: P6, R6.
- Convergence of the whole infinite series: P6, R6.
- The exact definition and well-definedness of U_infinity: P6 equation (14), R6.
- B_8<=the exact contracted U_8: P5 equation (13) and its subsequent paragraph, R7.
- v(f,g)<=V_2<=U_infinity for every full-domain deterministic measurable pair: P6 equation (14), R6/R7.
- U_infinity<U_8: P6 equation (15), R7's positive tail.
- U_8<U_old with the exact contracted U_old: P7 equation (16), R7's positive cross-product difference.
- Full independent reconstruction proof and input/exposure manifest requested by the brief: the exact two reconstruction artifacts named above provide both; their input hashes agree with the compared allowed files.
- No equality characterization, lower witness, optimality or exact-target resolution: explicitly disclaimed in P7 and R8. No omitted required output is hidden by these disclaimers, because the contract itself excludes them.

## 5. Mechanism comparison under the user amendment

The zero-hint BRIEF_v1.md contains only the request to prove the complete contract from its six statements, supply a manifest, and respect isolation. It prescribes no proof order, intermediate lemma or parameter recipe. The contract necessarily exposes its theorem formulas and exact dependencies. The reconstruction's manifest reports precisely that permitted exposure, and no author/predecessor/production-brief read. Comparison of these artifacts supports a successful proof-blind reconstruction relative to the declared exposure boundary; it does not independently attest unavailable execution history or substitute for a separate leakage gate.

The central mechanism is identical: square-block minimization supplies the quantized constants; R3S plus SDA gives the mean deletion bound; HRP plus the odd-relation implication gives the improved event probability; the pointwise QJD chord gives the improved defect; complement symmetry and all-row hyperplane restriction convert it to uniform decrements; finite telescoping and a numerical infinite limit give the universal bound and strict comparisons. Reordering these ingredients does not alter the central mechanism.

The following differences are explicitly adjudicated rather than silently forgiven:

1. R2 proves the alpha formula before the range argument, while P5 proves it later. This is an equivalent reordering with the same quantified lemma and square-block mechanism.
2. P4 proves the stronger biconditional O iff tau>0; R3 proves only O => tau>0. This is a **noncentral, sufficient variation**, not an omitted disputed step. The only downstream use is P(tau>0)>=P(O)>=1/2, for which the displayed implication is exactly sufficient and fully proved. The reverse implication is neither a contract output nor a needed bridge. The resulting improved defect, including its 1/2 coefficient, is the same. No different central claim is substituted.
3. R6 uses a looser geometric majorant than P6. Both prove positivity and convergence of precisely the same series. No numerical majorant or optimal convergence rate was contracted, so this is a valid noncentral estimate choice.
4. R7 reduces the dimension-seven numerator earlier and uses uncancelled cross-products for the old-bound comparison. These are exactly equivalent rational reorganizations, with both identities checked above.
5. The candidate mentions its predecessor's shared ingredients and exact source sections and binds that predecessor proof/contract/manifest in its author manifest. Those shared bridges are actually proved here, and the reconstruction independently proves the ones needed. This satisfies the amendment's distinction between bookkeeping provenance and admitted premises; no unproved shared lemma is excused by a citation.

This comparison concerns the author and reconstruction of one candidate packet. It identifies no pair of separately submitted candidates requiring a new cross-candidate group/merge record. No claim about equivalence or novelty of an unread predecessor packet is made, and no such packet is merged or promoted here. Within this packet the equivalent presentations are accepted under PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md, without replacing any original artifact or verdict. A different central mechanism, incompatible hypotheses, or an unproved required bridge would still fail; none occurs in the compared bytes.

## 6. Final scope

PASS applies only to the exact files and admissions bound above and in COMPARISON_INPUT_MANIFEST_v1.md. Every required hypothesis, quantified object, dependency, output and central mechanism has been mapped and checked. There is no remaining comparison blocker relative to these inputs. Other audit gates are neither read nor adjudicated. The frozen conjecture remains outside this packet's claimed conclusion. Any substantive premise defect retains its inherited retraction/dependent-version consequences, and any change to compared mathematical bytes requires a new version and review.

<!-- UB006 END SOURCE 17 -->


## Section 18: AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md

Source bytes: 6425

SHA-256: 585742ffe8ea837aeb9d8d97265e63a4c0b728a22e23719d7560f5a05823944e

<!-- UB006 BEGIN SOURCE 18 -->
# Isolated comparison input and exposure manifest v1

Date: 2026-10-08 UTC.
Campaign root: /workspace/scratch/460af07d77b1/levine_campaign.
All listed paths are relative to that root.

## Exact campaign inputs actually read

The following fourteen files are the entire campaign input/exposure set. Each was read by explicit-path cat and hashed by administrative sha256sum. An initial combined read was output-truncated; subsequent explicit reads of the same permitted inputs provided the complete text. This introduced no additional source. The reconstruction hashes match the exact parent-supplied expected versions, and all six premise hashes match the contract.

1. STATEMENT.md
   SHA-256 f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
2. PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md
   SHA-256 bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441
3. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/CONTRACT_v1.md
   SHA-256 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088
4. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/BRIEF_v1.md
   SHA-256 50d887bf85ff6ffc05090a0c0931b7384b3ca8d7a36e84e5503cd3e0b745944a
5. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PROOF_v1.md
   SHA-256 a4be90d3b0e159c180d1c71c86bba6cc2d82342e437ba485a913f2f3e63708f9
6. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md
   SHA-256 3e17c18f6db79aac17cc9d159edf4eafe1c3d2c23b5ceaa41913a29fd68e9aaf
7. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/E4_STATEMENT_v1.md
   SHA-256 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc
8. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md
   SHA-256 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
9. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md
   SHA-256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
10. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md
    SHA-256 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
11. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md
    SHA-256 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83
12. CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md
    SHA-256 cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8
13. AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/RECONSTRUCTION_v1.md
    SHA-256 ef6daf6a9a748ded8ed8cc9669b219fa4abdb9eb40e05fc26f3ed6d7a3d6f2c3
14. AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
    SHA-256 71bc16981e074bc0cfdefe8f0b9404df82a1b97968e3a68e71bdb845fa82d3ce

## Non-file exposure and isolation

This comparator received the fresh parent assignment specifying the campaign root, exact allowed files, the two reconstruction hashes, admitted premise status with inherited limits, the requested comparison dimensions, the amendment requirement, the two exclusive output names, and prohibitions on other records, references, broad listings, team/history inspection, web, delegation and mathematical execution. It also received ordinary tool/environment/policy instructions and time notifications. It did not receive prior parent campaign history or another worker's mathematical analysis.

The fourteen files expose all their ordinary text and embedded references, including historical premise status wording, dependencies, source hashes, predecessor provenance, the author manifest's description of production suggestions and prior-proof exposure, and the reconstruction's claimed isolated input boundary. Those embedded references were seen only as text within permitted inputs. No referenced prior proof, production brief, hostile/leakage record, source audit, historical ledger, registry, failed attempt, transitive dependency, or other campaign file was opened. In particular a referenced prior proof's summarized contents in the authorized author manifest are an acknowledged exposure, not an undisclosed read of that prior proof.

The six exact statements are treated as admitted promoted premises under the parent assignment and contract despite retained historical wording. All inherited domains, closures, archival limitations, computational/reconstruction inheritance and retraction/dependent-review consequences remain. No premise proof or historical status record was independently replayed or inspected.

One progress message was sent to the parent after the analytical checks, reporting the preliminary matching mechanism, sufficient one-way implication, and matching hashes. No mathematical reply or further source was received before finalization. No subagent or outside assistant was consulted. This manifest records the comparator's own boundary; it does not attest unavailable execution history of the author or reconstructor.

## Operations

Administrative operations consisted only of explicit-path file reads, SHA-256 hashing of those files, checking that each of the two authorized output paths did not exist, writing those new files, hashing their final bytes, and making them read-only. There was no directory listing, filesystem search, mathematical program, calculator, CAS, enumeration, numerical experiment, web/network retrieval, team/history listing, delegation, or external mathematical assistance. All mathematical and rational-arithmetic checks were performed analytically and recorded literally in the comparison.

No input file, older verdict, promotion record, ledger, or other artifact was edited. The output existence checks disclosed only that the two new output names were absent. Hashing generated outputs is an administrative binding operation, not an extra mathematical input.

## Frozen outputs and result

1. AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/COMPARISON_v1.md
   SHA-256 9311b514bb502e24789223e8fe4b39172d498c554d2182183478740161507931
2. AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md
   This manifest's final SHA-256 is supplied in the completion receipt, not embedded in its own bytes.

Both are new v1 artifacts, finalized once and made read-only; any correction requires a new version. The verdict is PASS for the exact bound candidate and reconstruction under the exact admitted premise interfaces and the user-directed equivalence amendment. It is neither promotion nor a claim of outside-family review, premise revalidation, or exact-target completion.

<!-- UB006 END SOURCE 18 -->


## Section 19: EVIDENCE/DELIVERY/Levine_half_quantized_upper_bound_UB005_v1.md

Source bytes: 305916

SHA-256: 27cd54f8b9b98decdcd908034ec6c1970f08c7b8503bb6dc7d4a9de19821026f

<!-- UB006 BEGIN SOURCE 19 -->
# Levine infinite hat game: UB005 v1 proof packet

Administrative delivery assembly, 2026-10-07 UTC. The theorem is recorded as promoted UB005 (P0039) in the reproduced promotion record. This delivery does not conduct a new mathematical review, make a new claim, or confer a new promotion.

## Exact recorded universal upper bound

V_2 <= 57/160 - 179/583296 - 67/749952 - 821/31747968 - 9/1605632.

This bound remains above 7/20. It does not settle the exact target V_2 = 7/20, supply a lower-bound witness, or assert optimality.

## Full measurable scope

Let S = {-1,1}^N, N = {1,2,...}, with its product sigma-algebra and fair product probability measure, and let X and Y be independent samples. For every pair of deterministic measurable maps f,g:S -> N (N discrete), including maps that depend on all coordinates and have unbounded ranges, the recorded bound applies to

v(f,g) = P[X_(f(Y)) = Y_(g(X)) = 1],

and to its supremum V_2 over all such pairs. No supremum is assumed attained; null-set modifications do not change value. The exact contract below also records the all-partition B_4 through B_7 conclusions. All finite maxima include the zero row, and each actual class receives one independent fair bit shared by all its occurrences. These definitions and the complete hypotheses are reproduced unchanged below.

## Status, provenance, and incomplete source closure

The main proof, contract, promotion, brief, author input manifest, all six adjacent admitted premise statements, and every main gate report and input manifest are reproduced byte-for-byte. Also reproduced are the exact proofs and contracts/statements for PMT001, QJD001, R3S001, SDA001, WRA001, R4C001, HRP001 v2, CDP001 v2, and MAC001, with their existing promotion records and available adjacent premise interfaces. MAC001 uses its corrected CONTRACT_v2; its correction record is retained. Historical candidate headers and other status wording inside original files remain unchanged; consult the exact version-bound promotion records.

This is not a fully source-closed proof archive. The six inherited graph source proofs (INC_SINGLE_DOUBLE, INC_DENSE_SUPPORT, INC_SPARSE_SHORT_CYCLES, INC_RANK_NINE_TREE, INC_CLIQUE_BOUND, and INC_CLIQUE_PROBABILITY) are not reproduced. Their adjacent admitted contracts in R4C001 are reproduced, preserving the premise boundary. The E4 computational archive and source proof are not reproduced; only the exact admitted E4 statement is included.

E4's admitted scope is restricted to the all-separated upper conclusion. Its D-CATALOG, D-SEEDS, D-LOW, D-COMP, D-SHARP and D-LOW six-graph dependencies remain inherited. Historical computational correctness and isolated reconstructions are inherited rather than rerun. Some older selected-plane separate archival manifests are unavailable, with embedded hashes and full reports retained in the source record. The excluded older nonseparated mechanism-comparison limitation and missing balanced-transfer brief/author manifest do not enlarge this admitted interface. Historical human attestations are provenance only. No new outside-family or human audit, historical replay, or mathematical execution is claimed by this delivery or the main promotion. Inherited qualifications are not discharged by concatenating these records.

## Explicit difference in the final deductions

As recorded in the main comparison, the candidate closes with the admitted PMT infinite tail, while the reconstruction closes with one additional dimension-eight half-quantized step and the PMT game bridge. These are different sufficient closing certificates, not identical or asserted logically equivalent auxiliary statements. The comparison separately checked both final derivations and adjudicated this as a noncentral difference under the recorded standard: both use the same operative half-probability quantized defect, actual-class restriction identity, and required finite decrements. The stronger auxiliary dimension-eight result is not separately promoted and cannot be imported as a promoted premise on this delivery's authority. This paragraph reports the existing comparison decision; it is not a new equivalence review.

## Reading and integrity guide

Sections 1-18 contain the main theorem packet and its gates; later sections reproduce the requested dependency proof/contract chain and premise interfaces. The source path, byte count, and SHA-256 precede every unchanged embedded body. BEGIN/END comments and section headings are assembly wrappers, not source text. Relative source links retain their original meaning relative to their recorded source location; they are not rewritten. The separate JSON manifest records exact byte offsets and all read-back checks. Hash agreement verifies copying and the cited version bindings only; it does not verify mathematical correctness, historical provenance, or absent sources.

Administrative assembly source: /tmp/assemble_Levine_UB005_delivery_v1.py. Expected runtime: 1-3 seconds; execution timeout: 30 seconds. No source file was edited, no mathematics was executed, and no external upload or communication was performed by this assembly.

## Contents

1. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md
2. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md
3. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/BRIEF_v1.md
4. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md
5. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md
6. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md
7. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md
8. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md
9. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md
10. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md
11. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md
12. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/LEAKAGE_v1.md
13. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_v1.md
14. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_INPUT_MANIFEST_v1.md
15. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md
16. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
17. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_v1.md
18. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md
19. CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROOF_v1.md
20. CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/CONTRACT_v1.md
21. CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTED_STATEMENT_v1.md
22. CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/SDA001_STATEMENT_v1.md
23. CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/WRA001_STATEMENT_v1.md
24. AUDITS/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTION_v1.md
25. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROOF_v1.md
26. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/CONTRACT_v1.md
27. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/RANK_FOUR_SOURCE_COMBINATION_PROMOTED_STATEMENT_v1.md
28. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/RANK_THREE_SHARP_DELETION_PROMOTED_STATEMENT_v1.md
29. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/SUBSPACE_DELETION_AVERAGING_PROMOTED_STATEMENT_v1.md
30. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/WEIGHTED_RANGE_AMPLIFICATION_PROMOTED_STATEMENT_v1.md
31. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROMOTED_STATEMENT_v1.md
32. AUDITS/QUANTIZED_JOINT_DEFECT_v1/PROMOTION_v1.md
33. CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROOF_v1.md
34. CANDIDATES/RANK_THREE_SHARP_DELETION_v1/CONTRACT_v1.md
35. CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROMOTED_STATEMENT_v1.md
36. AUDITS/RANK_THREE_SHARP_DELETION_v1/PROMOTION_v1.md
37. CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROOF_v1.md
38. CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/CONTRACT_v1.md
39. CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROMOTED_STATEMENT_v1.md
40. AUDITS/SUBSPACE_DELETION_AVERAGING_v1/PROMOTION_v1.md
41. CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROOF_v1.md
42. CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/CONTRACT_v1.md
43. CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROMOTED_STATEMENT_v1.md
44. AUDITS/WEIGHTED_RANGE_AMPLIFICATION_v1/PROMOTION_v1.md
45. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROOF_v1.md
46. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/CONTRACT_v1.md
47. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md
48. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md
49. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md
50. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md
51. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_SINGLE_DOUBLE_v1/CLAIM_CONTRACT_v1.md
52. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md
53. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTED_STATEMENT_v1.md
54. AUDITS/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTION_v1.md
55. CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PROOF_v1.md
56. CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/CONTRACT_v1.md
57. CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PREMISES/CDP001_STATEMENT_v2.md
58. CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PREMISES/R4C001_STATEMENT_v1.md
59. AUDITS/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PROMOTION_v1.md
60. CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/PROOF_v1.md
61. CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/CONTRACT_v1.md
62. CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/PREMISES/MAC001_STATEMENT_v1.md
63. AUDITS/CONDITIONAL_DOUBLE_PAIR_v2/PROMOTION_v1.md
64. CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/PROOF_v1.md
65. CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/CONTRACT_v2.md
66. AUDITS/MARKED_AFFINE_CORE_STRUCTURE_v1/PROMOTION_v1.md
67. CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/PREMISE_PLACEMENT_ADDENDUM_v1.md
68. CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/PACKET_CORRECTION_v1.md


---

## 1. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md

Source bytes: 2770. SHA-256: bc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669.

<!-- BEGIN SOURCE 1 -->
# Half-probability quantized universal bound: theorem contract v1

2026-10-07. New candidate theorem; no promotion or exact-target resolution.

## Definitions and hypotheses

For each integer d>=1 let V_d=F_2^d, q_d=2^d-1, and J_d=(V_d minus {0}) times F_2. A complete partition pi partitions all tokens of J_d into nonempty actual classes, with no restrictions on class sizes or identifications. Every distinct actual class C receives one independent uniform bit E_C, shared by every occurrence. Write [a,b]_pi for the class of (a,b), and define, with maxima over every x in V_d including zero,

T_pi(x,E)=sum_(a in V_d minus {0}) E_[a,a dot x]_pi,
A_d(pi)=E max_(x in V_d) T_pi(x,E),
B_d=sup_(complete partitions pi of J_d) A_d(pi)/(2q_d).

Let S={-1,1}^N, N={1,2,...}, have its product sigma-algebra and fair product probability measure. Let X,Y be independent samples. For deterministic measurable maps f,g:S->N, where N is discrete, put

v(f,g)=P[X_(f(Y))=Y_(g(X))=1],
V_2=sup_(measurable f,g) v(f,g).

Strategies may depend on all coordinates and have unbounded ranges. No supremum is assumed attained, and null-set modifications do not change value.

## Admitted premise bindings

Exactly these six adjacent, unchanged statements are admitted, including their authorized inherited dependency closures. Historical status wording is retained verbatim in their copies.

* E4: PREMISES/E4_STATEMENT_v1.md; SHA-256 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc.
* PMT: PREMISES/PMT_STATEMENT_v1.md; SHA-256 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.
* QJD: PREMISES/QJD_STATEMENT_v1.md; SHA-256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.
* R3S: PREMISES/R3S_STATEMENT_v1.md; SHA-256 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.
* SDA: PREMISES/SDA_STATEMENT_v1.md; SHA-256 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83.
* HRP: PREMISES/HRP_STATEMENT_v2.md; SHA-256 cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8.

The E4 binding is only its admitted all-separated upper conclusion and retains all stated archival and audit limitations. No fresh source replay, computational verification, or outside-family audit is asserted. Other premises likewise retain their complete domains and inherited scope.

## Final conclusions

The all-partition quantities obey

B_4 <= 57/160,
B_5 <= 57/160-179/583296,
B_6 <= 57/160-179/583296-67/749952,
B_7 <= 57/160-179/583296-67/749952-821/31747968.

For every deterministic measurable strategy pair in the stated infinite game,

v(f,g) <= V_2 <= 57/160-179/583296-67/749952-821/31747968-9/1605632.

No equality characterization, lower-bound witness, optimality, or proof or refutation of V_2=7/20 is asserted.

<!-- END SOURCE 1 -->


---

## 2. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md

Source bytes: 11932. SHA-256: 263ef23e4d3e9fdea5760c4e7a2b72f5eea23921f76026260eca12fa40858b39.

<!-- BEGIN SOURCE 2 -->
# Half-probability quantized universal bound: proof v1

2026-10-07. New candidate proof only. No promotion, independent audit, search credit, or exact-target resolution is asserted.

## 1. Premises and conventions

The only six imported mathematical conclusions are the unchanged adjacent E4, PMT, QJD, R3S, SDA, and HRP statements identified in CONTRACT_v1.md and AUTHOR_INPUT_MANIFEST_v1.md. Their admission is the production brief's explicit authorization, including inherited dependency closure; historical candidate/status wording in unchanged copies is not a restriction of that authorization and does not promote this packet. No source proof, audit, older numerical proof, or other route was consulted.

Use q_d=2^d-1, J_d=(F_2^d\{0}) times F_2, and the all-partition quantities T_pi, A_d(pi), B_d of the contract. All row maxima include zero. All classes carry independent fair bits, shared by every occurrence. Supremums need not be attained. The game is the full deterministic measurable countably infinite game of the frozen statement.

## 2. The admitted four-dimensional base and endpoint bridge

For a separated partition pi of J_4, form sigma by declaring the sigma-class of (a,b) to be the pi-class of (a,1+b), with addition in F_2. This is a bijective relabelling of all thirty tokens, hence a separated partition with exactly the same actual class-bit law. For each a,x, precisely the token with b=1+a dot x has L_(a,b)(x)=1 in the admitted E4 convention. Its sigma-class is the pi-class of (a,a dot x). Thus, for every assignment of class bits and every x,

sum_(a,b) L_(a,b)(x) E_[a,b]_sigma = T_pi(x,E).

Taking the maximum over all sixteen rows and expectation gives A_4(pi)<=171/16 from E4. PMT's separation conclusion dominates every complete, possibly nonseparated partition by a separated partition. Therefore the all-partition supremum satisfies

B_4 <= (171/16)/(2(2^4-1)) = 171/480 = 57/160.

Neither an extremizing partition nor any game realization is used. The E4 admission is only its separated upper conclusion; no nonseparated E4 conclusion is imported.

## 3. Exact restriction identity for actual partitions

Fix d>=5 and a separated partition pi of J_d. Put q=2^d-1 and k=2^(d-1)-1. Make a finite loopless multigraph whose vertices are the actual classes and whose distinguishable edge labelled a joins [a,0]_pi to [a,1]_pi, oriented in that order. Separation makes its endpoints distinct. Parallel edges, disconnected components and all cross-label identifications are retained.

For independent fair bits epsilon_C on its vertices define

c_a=(epsilon_[a,0]-epsilon_[a,1])/2,
F(x)=sum_(a!=0)c_a(-1)^(a dot x),
C(epsilon)=(1/2)sum_(a!=0)(epsilon_[a,0]+epsilon_[a,1]).

Directly checking the two values of a dot x gives T_pi(x,epsilon)=C(epsilon)+F(x). Each occurrence has expectation 1/2 even when occurrences share a class, so E C=q/2. Complementing every original vertex bit preserves their joint law and replaces F by -F. Consequently E max F= -E min F=(1/2)E range(F), whence

A_d(pi)=q/2+(1/2)E range(F).                                      (1)

Let H be a linear hyperplane. Restrict pi to the tokens with a in H\{0}, intersecting each original class with this token set and discarding empty intersections. There is one restricted class for each surviving original class: no original class splits into independently sampled pieces and no new identification occurs. Thus the restricted class bits have precisely the law induced by the original independent vertex bits. Denote the restricted partition, after any linear identification H congruent to F_2^(d-1), by pi_H.

All linear functionals on H extend to F_2^d: choose a basis of H, extend it to a basis of F_2^d, and prescribe an arbitrary value on the added basis vector. The standard dot product identifies the full ambient space with its dual. Therefore as x ranges over F_2^d, the functions a -> a dot x on H range over every functional on H. After a basis identification of H, these are exactly all dot-product rows of F_2^(d-1); repetitions do not change a maximum or a minimum. Thus the ambient range of F_H=sum_(a in H\{0})c_a(-1)^(a dot x) is exactly the range belonging to pi_H. The same complement argument gives

A_(d-1)(pi_H)=k/2+(1/2)E range(F_H).                             (2)

There are q distinct hyperplanes: each is the kernel of one nonzero functional, uniquely so over F_2. Each contains k nonzero vectors. For R=sum_H range(F_H)-k range(F), equations (1) and (2) yield the exact identity

E R = 2(sum_H A_(d-1)(pi_H)-k A_d(pi)).                         (3)

Indeed the constant terms on the right are qk-kq=0. Since every pi_H is a complete partition in the all-partition definition of B_(d-1), each A_(d-1)(pi_H)<=2k B_(d-1). Hence (3) implies

A_d(pi)/(2q) <= B_(d-1) - E R/(4qk).                           (4)

This identity is proved here, not taken from any earlier numerical argument. A bound for E R uniform over separated pi gives an all-partition bound for B_d by PMT separation and then a supremum; no attaining partition is required.

## 4. The two joint-law inputs to quantization

For any subset A of F_2^d\{0}, define tau(A)=min_(t!=0)|A intersect t-perp|. Let O(A) be the existence of an odd-cardinality subset of A summing to zero. We prove

O(A) if and only if tau(A)>0.                                 (5)

If tau(A)=0, some nonzero t has t dot a=1 for every a in A. Applying t to a zero-sum subset shows that subset must have even size, so O(A) fails. Conversely, suppose O(A) fails. For v in span(A), assign h(v) the parity of the number of selected generators in an expression of v as a sum of elements of A. Any two expressions differ by a subset of A summing to zero; its size is even by the assumption. Thus h is well-defined and linear, and h(a)=1 for a in A. Extend h linearly to all of F_2^d. If A is nonempty the extension is nonzero and equals a dot t for some nonzero t, giving tau(A)=0. If A is empty, tau(A)=0 directly. This proves (5), including the empty set.

Now take A to be the active labels of the actual graph in Section 3. For every 3-dimensional subspace U, retaining exactly its seven nonzero-labelled edge objects gives a graph satisfying R3S. Keep the original vertices (isolated ones are allowed); their original independent fair bits supply exactly the required law. A linear isomorphism U congruent to F_2^3 preserves odd cardinality and zero sums. Thus R3S gives probability at least 3/16 of an odd zero-sum subset in A intersect U. SDA applies with r=3 and p=3/16, yielding

E tau(A) >= (3/16)q/7 = 3q/112.                               (6)

For every d>=5 the entire graph satisfies HRP, so P(O(A))>=1/2. By the internally proved (5),

P(tau(A)>0)>=1/2.                                            (7)

No independent-edge assumption has been introduced: both (6) and (7) use the same original vertex-bit law. No common odd subset across different U is needed.

QJD's pointwise quantized chord is applicable to this oriented actual graph (d>=5 implies its d>=4 requirement). For alpha=alpha_k it gives R>=alpha tau+(1-alpha)1_(tau>0). The defining ratios for alpha lie in [0,1], since 1<=ceil(sqrt(j))<=j for integers j>=2. Using (6) and (7) with nonnegative coefficients therefore proves, in the original joint law,

E R >= alpha_k(3q/112)+(1-alpha_k)/2.                         (8)

Only QJD's pointwise conclusion is used in (8); its older expectation bound is neither substituted for nor mixed with the new probability estimate.

## 5. Exact chord constants and finite losses

For integers m>=2, the integers j with ceil(sqrt(j))=m are (m-1)^2<j<=m^2. On such a block the ratio defining alpha is (m-1)/(j-1), decreasing as j increases. On a full block its minimum is (m-1)/(m^2-1)=1/(m+1).

For k=15 the full blocks m=2,3 have minima 1/3,1/4; the last block m=4 ends at 15 and has minimum 3/14. Since 3/14<1/4<1/3, alpha_15=3/14.

For k=31 the full blocks m=2,3,4,5 have minimum at least 1/6, attained at j=25. The last block m=6 ends at 31 and has minimum 5/30=1/6. Therefore alpha_31=1/6.

For k=63 the full blocks m=2,...,7 have minimum at least 1/8, attained at j=49. The last block m=8 ends at 63 and has minimum 7/62<1/8 because 56<62. Hence alpha_63=7/62. These calculations use the exact ceiling blocks, not an approximation to a square root.

Substitution into (8) gives:

* d=5, q=31, k=15: E R >= (3/14)(93/112)+(11/14)/2 = 279/1568+616/1568 = 895/1568.
* d=6, q=63, k=31: E R >= (1/6)(189/112)+(5/6)/2 = 27/96+40/96 = 67/96.
* d=7, q=127, k=63: E R >= (7/62)(381/112)+(55/62)/2 = 2667/6944+3080/6944 = 5747/6944.

The normalizing factors 4qk in (4) are respectively 1860, 7812, and 32004. Thus the corresponding losses are exactly

(895/1568)/1860 = 179/583296,
(67/96)/7812 = 67/749952,
(5747/6944)/32004 = 821/31747968.

For transparency, 1568*1860=2916480=5*583296 and 895=5*179; 96*7812=749952; 5747=7*821, 32004=7*4572, and 6944*4572=31747968. Therefore separation, (4), and the base of Section 2 successively prove the four all-partition outputs

B_4 <= 57/160,
B_5 <= 57/160-179/583296,
B_6 <= 57/160-179/583296-67/749952,
B_7 <= 57/160-179/583296-67/749952-821/31747968.   (9)

Every displayed number was derived in Sections 2–5; numerical suggestions in the production brief were not taken as premises.

## 6. Tail and the full measurable infinite game

R3S's probability conclusion, with exactly the graph domain in the definition of PMT's L(r,p), establishes L(3,3/16). Put

M=57/160-179/583296-67/749952-821/31747968.

By (9) this is an all-partition base bound B_7<=M. All PMT tail hypotheses hold: r=3>=2, p=3/16 in [0,1], and s=7>=r. PMT therefore gives, for precisely the full measurable infinite game in the frozen statement,

V_2 <= M-(3/448)sum_(n=7)^infinity(2^n-1)^(-3/2).             (10)

The coefficient is (3/16)/(4(2^3-1))=3/448. PMT includes convergence and requires neither finite-prefix strategies nor attainment; its conclusion is used as stated, not through an assumed finite-prefix approximation.

Here is a purely rational lower bound for the series. The n=7 denominator is 127 sqrt(127)<128*12=1536, using 127<128 and 127<12^2. The n=8 denominator is 255 sqrt(255)<256*16=4096. All terms are positive. Hence

sum_(n=7)^infinity(2^n-1)^(-3/2)
 > 1/1536+1/4096 = 11/12288 > 3/3584,

where the last comparison reduces, after factoring 512 from the denominators, to 11/24>3/7, or 77>72. In particular the weak lower bound 3/3584 is valid. Multiplication by 3/448 gives the further loss 9/(448*3584)=9/1605632, because 448*3584=1605632. Applying it in (10) proves

V_2 <= 57/160-179/583296-67/749952-821/31747968-9/1605632.

This is a universal upper bound for every deterministic measurable strategy pair on the infinite product space, with no bound on its range or dependence on coordinates. Null-set modifications cause no issue under the inherited PMT convention. No lower witness, equality characterization, or proof or refutation of V_2=7/20 is supplied.

## 7. Provenance limitations and status

E4 is used only through its admitted statement, with all its inherited limitations: historical computational correctness and isolated reconstructions were not rerun; some older selected-plane separate archival manifests remain unavailable with embedded hashes/full reports retained; historical human attestations are provenance, not a new current outside-family audit. The excluded nonseparated mechanism and missing balanced-transfer brief/author manifest are not imported as proof ingredients. The inherited dependency closure remains as authorized, including E4's D-CATALOG, D-SEEDS, D-LOW, D-COMP, D-SHARP and D-LOW's graph premises, and the closure of the other five statements. None was independently read or reproved here. A substantive defect in any inherited premise would require dependent-version review. This new packet has no inherited gate or promotion and must receive its own required review.

<!-- END SOURCE 2 -->


---

## 3. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/BRIEF_v1.md

Source bytes: 1151. SHA-256: 0797bf02fda1794f2195d0fab4b2cac25352712e554b4640f8fe2f9c4148f68b.

<!-- BEGIN SOURCE 3 -->
# Half-probability quantized universal bound: zero-hint theorem brief v1

2026-10-07. Candidate only.

Use exactly the definitions and hypotheses in CONTRACT_v1.md: B_d is the normalized supremum over every complete partition of all labelled tokens, with independent bits on actual classes and every evaluation row included. V_2 is the supremum over all deterministic measurable strategy pairs on the infinite fair product space, without finite-prefix, bounded-range, or attainment assumptions.

The only admitted premises are the six unchanged adjacent statements E4, PMT, QJD, R3S, SDA, and HRP, with the exact paths, hashes, inherited dependency closures, full domains, and E4 archival/audit limitations bound in CONTRACT_v1.md. No other theorem or numerical conclusion is admitted.

The required final outputs are

B_4 <= 57/160,
B_5 <= 57/160-179/583296,
B_6 <= 57/160-179/583296-67/749952,
B_7 <= 57/160-179/583296-67/749952-821/31747968,

and, for every strategy pair in the stated full scope,

v(f,g) <= V_2 <= 57/160-179/583296-67/749952-821/31747968-9/1605632.

No equality, optimality, lower witness, or exact-target resolution is claimed.

<!-- END SOURCE 3 -->


---

## 4. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md

Source bytes: 6164. SHA-256: 0fcac75a9f03a9696dab2ca92f5290125edab0d3da8e406e5ec63d0425c9f329.

<!-- BEGIN SOURCE 4 -->
# Author input and exposure manifest v1

2026-10-07. Packet: HALF_QUANTIZED_UNIVERSAL_BOUND_v1. New production only; no promotion or search credit.

## Exact input boundary

All paths below are relative to /workspace/scratch/460af07d77b1/levine_campaign/. The author read the following eight files in full, and no other campaign input file. SHA-256 values were obtained by administrative hashing, not mathematical execution.

1. STATEMENT.md
   SHA-256 f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5.
2. ROUTES/MULTISCALE_RANGE_AMPLIFICATION/HALF_QUANTIZED_NUMERIC_PRODUCTION_BRIEF_v1.md
   SHA-256 3124a54c5a7d262b497e8db3cebd566fbd242bdd6e98adb2f108cbe5b4d77d09.
3. EVIDENCE/UPPER_BOUND_AUDIT/ADMITTED_E4_STATEMENT_v1.md
   SHA-256 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc.
4. CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTED_STATEMENT_v1.md
   SHA-256 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.
5. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROMOTED_STATEMENT_v1.md
   SHA-256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.
6. CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROMOTED_STATEMENT_v1.md
   SHA-256 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.
7. CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/CONTRACT_v1.md
   SHA-256 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83.
8. CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/CONTRACT_v1.md
   SHA-256 cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8.

The frozen statement and production brief supply conventions, assignment scope, and admission authorization, not additional mathematical premises. Precisely the six conclusions in inputs 3–8 are admitted, with their authorized inherited dependency closures and unchanged domains.

## Adjacent unchanged premise copies

Within CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/ the following copies were created by direct byte copying. Administrative SHA-256 checks of both originals and copies confirmed the identical values shown above:

* Input 3 -> PREMISES/E4_STATEMENT_v1.md.
* Input 4 -> PREMISES/PMT_STATEMENT_v1.md.
* Input 5 -> PREMISES/QJD_STATEMENT_v1.md.
* Input 6 -> PREMISES/R3S_STATEMENT_v1.md.
* Input 7 -> PREMISES/SDA_STATEMENT_v1.md.
* Input 8 -> PREMISES/HRP_STATEMENT_v2.md.

These copies preserve historical status wording and embedded source/dependency references. References were not followed. No cited source proof or audit was read. E4's historical computational and archival limitations, lack of a new outside-family audit, and retraction/dependent-review implications remain in force. The six admitted statements were not independently reverified.

## Complete exposure disclosure

The author received the parent's task instruction identifying the allowed production brief, the exact-input restriction, the six admitted conclusions, the new exclusive output directory, theorem-only contract and brief, no promotion, and the prohibition of mathematical execution, web, delegation, directory/team/history inspection, and old proof/audit/other-route inputs. The author also received the ordinary tool/environment/policy context and time notifications. No previous campaign conversation or other worker's mathematics was supplied.

Input 2 explicitly exposed prospective formulas: E tau>=3q/112; the suggested half-probability use after event equivalence; expected defects 895/1568, 67/96, 5747/6944; alpha_63=7/62; losses 179/583296, 67/749952, 821/31747968; the proposed E4 endpoint/separation bridge; the requested restriction identity; the suggested PMT local parameters r=3, p=3/16 and starting rank 7; a proposed series comparison 3/3584; further loss 9/1605632; and the proposed final bound. Its historical route/promotion descriptions and caveats were also visible. These are author exposures, not admitted intermediate results. Every mathematical suggestion used was independently derived by the analytic arguments in PROOF_v1.md. No unseen prior numeric proof was consulted or reconstructed from tool output.

The six premise statements themselves expose their definitions, final conclusions, ancillary conclusions, exact constants, provenance identifiers and inherited scope. The author used their authorized conclusions only. Any embedded lower-level premise references were left unread; their closure is inherited under the production brief. The zero-hint BRIEF_v1.md and CONTRACT_v1.md contain definitions/hypotheses, premise bindings and final outputs, without the production brief's intermediate results or parameter recipe.

## Operations and output boundary

Tools performed only administrative file I/O and SHA-256 hashing: reading the eight named inputs; creating the exclusive packet directory and PREMISES subdirectory; copying the six named inputs; writing the four authorized output documents; and hashing named inputs/copies/output artifacts. No shell arithmetic, mathematical code, calculator, CAS, numerical search, enumeration, external network/web retrieval, directory listing, team/history inspection, or delegation was used. Mathematical derivations and rational arithmetic were performed analytically in the proof. A short progress report was sent to the parent; no mathematical work was obtained from another agent.

Writes were confined to CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/{PROOF_v1.md,CONTRACT_v1.md,BRIEF_v1.md,AUTHOR_INPUT_MANIFEST_v1.md,PREMISES/}. No existing premise source, older route, old numerical packet, gate, or promotion record was edited.

## Output hashes

The completed non-manifest documents have these administratively checked SHA-256 values:

* PROOF_v1.md: 263ef23e4d3e9fdea5760c4e7a2b72f5eea23921f76026260eca12fa40858b39.
* CONTRACT_v1.md: bc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669.
* BRIEF_v1.md: 0797bf02fda1794f2195d0fab4b2cac25352712e554b4640f8fe2f9c4148f68b.

The manifest is not self-hashed inside itself. The six premise-copy hashes are exactly the input hashes bound above. This packet supplies a complete conditional candidate proof, not a new promotion or a completed solution of the frozen exact target.

<!-- END SOURCE 4 -->


---

## 5. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md

Source bytes: 3407. SHA-256: 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc.

<!-- BEGIN SOURCE 5 -->
# E4-SOURCE v1 — exact admitted source interface

Status: promoted, inherited unchanged from FINAL-ASSEMBLY-001 v1, restricted here to its all-separated upper conclusion. This is an admission of an existing recorded promotion, not a new proof, fresh replay, fresh reconstruction or outside-family review.

Let J=(F_2^4 minus {0}) x F_2. For every partition pi of all thirty labelled tokens into nonempty classes, assume (a,0) and (a,1) lie in different classes for each nonzero a. Assign one independent uniform bit e_c to each actual class, shared by all occurrences of that class. Set L_(a,b)(x)=(a dot x+b mod2), interpreted as an integer bit. Then

A_4(pi) = E_e max_{x in F_2^4} sum_{(a,b) in J} L_(a,b)(x)e_{c_pi(a,b)} <= 171/16.

All sixteen rows, every class count from two through thirty, disconnected class graphs, repeated edges, all orientations and identifications are included. No equality classification, strategy realization, lower witness, game transfer or numerical improvement is part of this admitted interface.

Exact source proof: EVIDENCE/UPPER_BOUND_AUDIT/REPOSITORY/CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md, SHA256 beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f, Section7 first paragraph using Sections3–6.
Source contract SHA256 a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf.
Exact historical promotion: REPOSITORY/AUDITS/FINAL_ASSEMBLY_v1/PROMOTION_RECORD_v1.md beneath the same audit directory, SHA256 2dee15d5f93d9611e41e84f5d5bdc2fd424cf8d1a8ac0d9983b95dee9bb2d720.

Recorded effective full cadence: leakage7479a2e6cf4812aa6aa4fd91f9c777b15721504b133dc588524872779ac96fe5; hostile83db259a11e3f3a0fe91eec02b347596a04e3784faea92e3ccf67f289ff25c73; reconstruction14772e0f252f5db8a7e4622c3546376727f580d5d23bf3c02d01c5db3c0a4c7e; comparison9c515e371b3278076ed7d2b24ce0e981694f40647eab91774643e23d500d59f9. Exact full records and input manifests are under CADENCE_SOURCE/AUDITS/FINAL_ASSEMBLY_v1.

Admission review: SOURCE_ADMISSION_REVIEW_v1.md SHA256 4cca6e740bff238fb65ecb3d3d92b88b8cdcffe111fd69c33f36ff0d771499ab. It records the current r6 applicability review, full read/exposure manifest, all32 final bindings, all80 lower audit bindings and30 proof/contract hashes. Prior source retrieval and cadence evidence: SOURCE_AUDIT_v1.md and CADENCE_IMPORT_AUDIT_v1.md, with their exact manifests.

Dependencies inherited from the same source proof: D-CATALOG, D-SEEDS, D-LOW, D-COMP and D-SHARP, plus D-LOW's six graph premises. No D-NONSEP, D-ATTAIN or D-MATRIX is used for this interface. The exact effective source versions and historical promotions are recorded in the admission review and IMPORT_READINESS_v1.json.

Limitations retained: historical computational correctness and isolated reconstructions are inherited, not rerun here; some older selected-plane separate archival manifests are unavailable, with embedded hashes and full reports retained. The older nonseparated mechanism-comparison limitation is excluded by the narrowed dependency closure. Missing balanced-transfer brief/author manifest likewise does not affect this interface. Historical human attestations are provenance, not a new current outside-family audit. No source bytes are changed. Any substantive defect in this inherited premise requires retraction and dependent-version review; no new proof receives a status beyond its own completed cadence.

<!-- END SOURCE 5 -->


---

## 6. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md

Source bytes: 4579. SHA-256: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.

<!-- BEGIN SOURCE 6 -->
# Parameterized multiscale transfer: theorem contract v1

2026-10-07. Candidate theorem only; no promotion, wave credit, or exact-target resolution is asserted.

## Definitions

For every integer d>=1 put V_d=F_2^d with its usual dot product, V_d*=V_d\{0}, q_d=2^d-1, and J_d=V_d* times F_2. A complete partition pi partitions all 2q_d tokens (a,b) into nonempty actual classes, without restrictions on class sizes or token identifications. In particular (a,0) and (a,1) may lie in the same class. Each distinct actual class C receives one independent uniform bit E_C in {0,1}; every occurrence of that class uses that same bit. For all x in V_d, including zero, define

T_pi(x,E)=sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi)=E[max_{x in V_d}T_pi(x,E)],
B_d=sup_{complete partitions pi of J_d} A_d(pi)/(2q_d).

The notation [a,b]_pi denotes the actual class of (a,b). A partition is separated when [a,0]_pi != [a,1]_pi for every label a. Identifications between different labels remain unrestricted.

Let S={-1,1}^N have its product sigma-algebra and fair product measure, with N={1,2,...}. Let X,Y be independent samples. Define

v(f,g)=P[X_{f(Y)}=Y_{g(X)}=1],
V_2=sup_{deterministic measurable f,g:S->N}v(f,g),

where N is discrete. Strategies may depend on all coordinates and have unbounded ranges. No supremum is assumed attained.

For an integer r>=2 and p in [0,1], L(r,p) means the following universal graph hypothesis. Take any finite undirected loopless multigraph with exactly 2^r-1 edge occurrences, bijectively labelled by F_2^r\{0}, allowing parallel edges, disconnected components, and isolated vertices. Assign independent uniform bits to its distinct actual vertices. A label is active precisely when its edge has unequal endpoint bits. The probability that there exists an odd-cardinality subset of active labels with vector sum zero in F_2^r is at least p. No edge-activation independence is assumed. L(r,p) is an explicit hypothesis, not a claimed numerical probability theorem.

## Conclusions

For every d>=1 and every complete partition pi of J_d, there exists a separated partition rho of the same token set with A_d(pi)<=A_d(rho). Therefore

B_d=sup_{separated rho} A_d(rho)/(2q_d).

For every d>=1 and every measurable strategy pair in the stated infinite game,

v(f,g)<=V_2<=B_d.

For every integer r>=2 and every real p in [0,1] satisfying L(r,p), and every integer d>=max(r,2),

B_d<=B_(d-1)-p/[4(2^r-1)(2^(d-1)-1)^(3/2)].

For every such r,p, every integer s>=r, and every real M satisfying the exact all-partition base bound B_s<=M, for all integers d>=s,

B_d<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2).

The sum is zero for d=s. Moreover the series below converges and the full measurable infinite game satisfies

V_2<=M-p/[4(2^r-1)] sum_{n=s}^{infinity}(2^n-1)^(-3/2).

The statements include p=0 and r=2. L(2,p) can hold only for p=0. No positive local-probability hypothesis or numerical base bound is asserted here. No equality classification, lower-bound witness, optimality, or proof or refutation of V_2=7/20 is asserted.

## Mathematical interfaces permitted as premises

Only the following two general inequalities are imported. Everything in the conclusions beyond them must be established within the proof.

Weighted range inequality: For every integer d>=2, let V=F_2^d, let A be any subset of V\{0}, including the empty subset, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero. Put F(x)=sum_{a in A}c_a(-1)^(a dot x). For every distinct linear hyperplane H of V put F_H(x)=sum_{a in A intersect H}c_a(-1)^(a dot x). For any real function G on V let range(G)=max_{x in V}G(x)-min_{x in V}G(x). Every range is taken over all of V, including for F_H, and empty sums are zero. Then

sum_H range(F_H)-(2^(d-1)-1)range(F)
>=2 sqrt(min_{t in V\{0}} sum_{a in A, a dot t=0}c_a^2).

This includes identically zero F and imposes no graph or probability hypothesis.

Arbitrary-law subspace inequality: For integers d>=r>=2, let V=F_2^d and V*=V\{0}. Let A be a random subset of V* on any probability space, with each event {a in A} measurable. For p in [0,1], suppose every r-dimensional linear subspace U of V satisfies

P(there exists B subset of A intersect U with |B| odd and sum_{b in B} b=0)>=p.

For t!=0 put t-perp={a in V:a dot t=0}, and define tau(A)=min_{t in V*}|A intersect t-perp|. Then

E tau(A)>=p(2^d-1)/(2^r-1).

There is no additional independence, uniformity, finite-probability-space, graph, coefficient-sign, or common-subset hypothesis. This interface asserts only its displayed auxiliary inequality.

<!-- END SOURCE 6 -->


---

## 7. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md

Source bytes: 2341. SHA-256: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.

<!-- BEGIN SOURCE 7 -->
# Quantized joint range defect: theorem contract v1

Let d >= 4 be an integer, V = F_2^d with its standard dot product, V* = V minus {0}, q = 2^d - 1, and k = 2^(d-1) - 1. Let G be any finite loopless multigraph with vertex set B and exactly q distinguishable edge objects E. Parallel edges, isolated vertices, and disconnected components are allowed. Fix a bijection ell: E -> V* and an arbitrary fixed orientation (u_e,v_e) of each edge, with u_e != v_e.

Assign independent uniform bits epsilon_b in {0,1} to all vertices b in B. Interpret these bits as ordinary integers when defining, for a=ell(e),

    c_a(epsilon) = (epsilon_{u_e} - epsilon_{v_e})/2,
    chi_a(x) = (-1)^(a dot x),                         x in V,
    F_epsilon(x) = sum_{a in V*} c_a(epsilon) chi_a(x).

The vertex incidence row is

    f_b(x) = (1/2) [sum_{e: u_e=b} chi_{ell(e)}(x)
                         - sum_{e: v_e=b} chi_{ell(e)}(x)],

so that F_epsilon = sum_b epsilon_b f_b. An evaluation row means an index x in V. All sums count edge objects individually and empty sums are zero.

Let H range over all distinct codimension-one linear subspaces of V. Define

    F_{epsilon,H}(x) = sum_{a in H minus {0}} c_a(epsilon) chi_a(x),
    range(G) = max_{x in V} G(x) - min_{x in V} G(x),
    R(epsilon) = sum_H range(F_{epsilon,H}) - k range(F_epsilon),
    A(epsilon) = {ell(e): epsilon_{u_e} != epsilon_{v_e}},
    t-perp = {a in V: a dot t = 0},                    t in V*,
    tau(epsilon) = min_{t in V*} |A(epsilon) intersect t-perp|.

All ranges, including those of F_{epsilon,H}, are over the full set V. For every integer m >= 2 define

    alpha_m = min_{integers j with 2 <= j <= m}
                  (ceil(sqrt(j)) - 1)/(j - 1),

where sqrt is the nonnegative real square root and ceil is the least integer greater than or equal to its argument. Let 1_{tau>0} denote the indicator of the event tau>0.

Then for every bit assignment,

    R(epsilon) >= ceil(sqrt(tau(epsilon)))
        >= alpha_k tau(epsilon) + (1-alpha_k) 1_{tau(epsilon)>0}.

Moreover, for expectation with respect to the original independent fair vertex bits,

    E[R] >= alpha_k (3(2^d - 1)/112) + (1-alpha_k)(3/8).

The exact values alpha_7=1/3, alpha_15=3/14, and alpha_31=1/6 hold. In particular,

    d=4: E[R] >= 43/112,
    d=5: E[R] >= 741/1568,
    d=6: E[R] >= 19/32.

<!-- END SOURCE 7 -->


---

## 8. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md

Source bytes: 999. SHA-256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.

<!-- BEGIN SOURCE 8 -->
# Frozen theorem contract v1

Let G be any finite loopless undirected graph with exactly seven distinguishable edge occurrences, allowing parallel edges, disconnected components, and isolated vertices. Bijectionally label its edges by L=F_2^3 \ {0}. Give every vertex an independent fair bit. Let A be the set of labels whose edge endpoints have different bits. Let O be the event that A contains an odd-cardinality subset with vector sum zero. For the usual dot product over F_2, define

tau(A)=min_(t in F_2^3 \ {0}) |{a in A : t dot a=0}|.

The claimed conclusions are

P(O) >= 3/16 and E[tau(A)] >= 3/16.

Both constants are sharp simultaneously: there exists a graph and a label bijection within this same model for which P(O)=E[tau(A)]=3/16.

These conclusions concern exactly the joint law induced by the independent vertex bits, with no independence assumption on different edges. No classification of all equality cases, minimum number of vertices, or infinite-game conclusion is asserted.

<!-- END SOURCE 8 -->


---

## 9. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md

Source bytes: 1104. SHA-256: 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83.

<!-- BEGIN SOURCE 9 -->
# Arbitrary-law subspace theorem

Let d and r be integers satisfying d >= r >= 2. Let V = F_2^d, let V* = V \ {0}, and let t · a = sum_i t_i a_i denote the standard pairing over F_2. For nonzero t in V, define t-perp = {a in V : t · a = 0}.

Let (Omega, F, P) be an arbitrary probability space, and let A assign a subset of V* to every omega in Omega. Assume that for each a in V* the event {omega : a in A(omega)} belongs to F. Let p in [0,1]. Suppose that for every r-dimensional linear subspace U of V,

    P(there exists B subset of A intersect U
      with |B| odd and sum_{b in B} b = 0 in V) >= p.

Define

    tau(A) = min_{t in V*} |A intersect t-perp|.

The conclusion is

    E[tau(A)] >= p (2^d - 1)/(2^r - 1).

The theorem concerns all such d, r, p, probability spaces, and random subsets A. No independence, uniform distribution, finite probability-space assumption, graph structure, coefficient-sign assumption, or common choice of the subset B across different subspaces is imposed. The conclusion is only this auxiliary inequality; it asserts no game value or consequence for a game.

<!-- END SOURCE 9 -->


---

## 10. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md

Source bytes: 1812. SHA-256: cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8.

<!-- BEGIN SOURCE 10 -->
# Modular sharp high-rank odd-relation theorem: contract v1

Status: new candidate only; no inherited verification or promotion.

## Exact admitted premises

R4C001: PREMISES/R4C001_STATEMENT_v1.md, copied unchanged from CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTED_STATEMENT_v1.md; SHA-256 6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334.

CDP001: PREMISES/CDP001_STATEMENT_v2.md, copied unchanged from CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/CONTRACT_v1.md; SHA-256 79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58.

These are the only assumed mathematical statements. Their premise authorization is the modular production brief; historical wording in the copied statements is preserved.

## Domain and definitions

For every integer d>=5, let B be a finite vertex set and E exactly 2^d-1 edge objects, each having two distinct endpoints in B. Distinct objects may share an unordered endpoint pair. Disconnected components, isolated vertices, and arbitrary orientations are permitted. Let ell:E -> F_2^d minus {0} be a bijection. Nondistinguished edges, if present, have no role.

Assign independent uniform F_2 bits epsilon_b to all original vertices. An edge xy is active when epsilon_x+epsilon_y=1. Let D(epsilon) be the set of labels of active edges, and O the event that some S subset of D(epsilon) has odd cardinality and sum_{a in S} a=0. The empty active label set does not satisfy O.

## Final outputs

For every graph and bijection specified above, Pr(O)>=1/2 under the original independent fair vertex-bit law.

For each integer d>=5, there exists an actual graph and bijection satisfying these hypotheses with Pr(O)=1/2. Consequently the constant is sharp in every such dimension.

No equality classification or game-value conclusion is part of this contract.

<!-- END SOURCE 10 -->


---

## 11. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md

Source bytes: 3364. SHA-256: 71021b09def48f3f5411f41ab9d9aef75afbbd99e949763e691816076c979508.

<!-- BEGIN SOURCE 11 -->
# UB005 v1 promotion record
2026-10-07 23:39 UTC. Status: promoted. Root fully read proof, contract, brief, author manifest, six admitted statement interfaces, every gate and every input manifest. All current packet and gate bytes were rehashed and match. Checklist r6 SHA4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd unchanged since hostile review; no supplement needed.

## Exact SHA256 bindings
Proof263ef23e4d3e9fdea5760c4e7a2b72f5eea23921f76026260eca12fa40858b39
Contractbc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669
Brief0797bf02fda1794f2195d0fab4b2cac25352712e554b4640f8fe2f9c4148f68b
Author0fcac75a9f03a9696dab2ca92f5290125edab0d3da8e406e5ec63d0425c9f329
Leakage PASSe8b49b1f07e8e1c8e8574296571bac7a964f6319c9b08e7ae872885fccc08eb0
Hostile PASS0bb5818e1f4c0432bc759091e3daabd47fd4f44cf5ae5833dce066983670d25a
Hostile manifest20a767d376669d58dc7abba589b8a72b894bf47ad7a05a512d95d890d34045f2
Reconstruction1ed9c1e3c6efd4072a8dc492103502df064de813ba4c38659d2ca251302080f0
Reconstruction manifestd28fb8c1834d37b07137f55e603e8ee97f60ca11da614694328a05d0f07c472e
Comparison PASS1d18fba2c852eed6a0a0e2d325d581eaad1d8b58216a633adaf62b44671a2667
Comparison manifest21f48acad6f7671d1e6941481976af11aeae5221b925569f4b649af435474248

Six sole promoted premises and inherited closures:
E4 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc(P0014)
PMT 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2(P0031)
QJD 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd(P0033)
R3S 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d(P0027)
SDA 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83(P0024)
HRP cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8(P0038)

## Decision and explicit finishing-argument distinction
Exact contract is verifier-backed and recorded P0039 as promoted UB005. Every B4–B7 finite output and the full measurable infinite-game bound is covered:
V2<=57/160-179/583296-67/749952-821/31747968-9/1605632.
The comparator explicitly records that candidate's PMT infinite tail and reconstruction's extra d8 half-quantized step are different sufficient closing certificates, not logically identical intermediate claims. PASS rests on the same operative half-probability quantized defect, same actual-class restriction identity, exact finite decrements and same admitted PMT game bridge. Both final derivations were separately checked; no disputed or unproved candidate step was excused. Root agrees with this version-bound noncentral-difference adjudication under the user's amendment. The stronger auxiliary d8 conclusion is not separately promoted by this record and cannot be imported as a promoted premise without its own claim contract/cadence.
No outside-family/human audit, source replay or mathematical execution occurred in this cadence. E4 archival qualifications and all inherited dependencies remain. This bound stays above7/20; it is not S0001 completion. No old failed version is changed or validated.

For an outside referee, check in descending risk: inherited E4 computational/source closure and archival gaps; full PMT measurable bridge/actual-class domination; HRP's conditional graph premise chain; QJD/SDA joint law and chord bound; exact finite losses and tail application here. No outside check is claimed.

<!-- END SOURCE 11 -->


---

## 12. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/LEAKAGE_v1.md

Source bytes: 7200. SHA-256: e8b49b1f07e8e1c8e8574296571bac7a964f6319c9b08e7ae872885fccc08eb0.

<!-- BEGIN SOURCE 12 -->
# HALF_QUANTIZED_UNIVERSAL_BOUND_v1 — leakage audit v1

Date: 2026-10-07 UTC

## Version-bound verdict

**PASS — leakage only**, for the exact ten input byte versions identified below. CONTRACT_v1.md and BRIEF_v1.md were assessed jointly against PROOF_v1.md. No prohibited unpromoted intermediate claim, count, derivation, or witness detail was found in that joint reconstruction-facing surface. This verdict does not assert mathematical correctness, successful reconstruction, promotion, or resolution of the frozen target. Changes to any bound input require renewed assessment.

The authorized admission for this audit is exactly the six adjacent statement conclusions, with their inherited scope. Historical candidate wording inside a copied statement does not override that admission. Inherited scope is not permission to inspect linked source proofs, dependency files, or audit records; none were opened.

## Evidence and boundary assessment

1. **Definitions and hypotheses are permitted.** Contract lines 7–18 define the complete-partition model, shared actual-class bits, all-row maxima, normalized supremum, and full measurable infinite game. Brief line 5 summarizes this same domain. These passages specify the problem rather than supply a proof route. The cardinality expressions defining the ambient token sets and normalization are permitted definitions, not newly leaked enumeration results.

2. **Only the six authorized premises are bound.** Contract lines 22–31 name and hash E4, PMT, QJD, R3S, SDA, and HRP; brief line 7 incorporates precisely those bindings. Every displayed premise hash matches the bytes read. Contract line 31 explicitly restricts E4 to its all-separated upper conclusion and preserves its limitations. Neither surface introduces a seventh mathematical premise or requests a source replay. Provenance text embedded in the six admitted statement files was visible as part of those allowed files, but linked materials were not inspected or treated as additional independent admissions.

3. **The displayed numerical bounds are expressly required final outputs.** Contract lines 37–44 and brief lines 9–18 specify all four all-partition bounds and the final infinite-game upper bound. They match the output statements appearing in proof Section 5, display (9), and Section 6's final bound. Their status as explicit deliverables matters: although earlier-dimensional bounds can also be used along a derivation, they are not hidden intermediate hints here. The subtracted rational constants occur as part of these required output formulas. No separate expected-defect values, normalizing-factor calculations, extremizer counts, or arithmetic derivations are supplied by the joint surface. This assessment compares text and permitted roles; it does not validate the numbers.

4. **New proof-specific bridges are absent from the contract and brief.** The surfaces do not disclose proof Section 2's token-bit relabelling argument; Section 3's actual-class graph construction, complement identities, restriction-law argument, or exact defect-to-partition recurrence; Section 4's odd-relation/positive-tau equivalence or newly combined half-probability expectation bound; Section 5's ceiling-block calculation for the new chord constant, intermediate defect expectations, or normalizing-factor arithmetic; or Section 6's particular rational series comparison. These are features of the proof inspected for leakage comparison, not statements approved by this audit for mathematical use.

5. **Admitted premises can already contain conclusions and constants.** QJD includes its own pointwise quantized chord, expectation conclusion, and listed exact constants; HRP includes its half-probability and sharpness conclusions; the other admitted statements likewise retain their stated conclusions and domains. Their presence in the six explicitly authorized premise statements is not leakage of an unpromoted result from this candidate. Contract and brief add no witness construction or equality-case description. Their titles use the thematic words “half-probability” and “quantized”; those name already admitted premise content and reveal no additional construction or intermediate conclusion.

6. **Joint review adds no hidden recipe.** Reading brief and contract together supplies the domain, six admitted interfaces, required endpoint formulas, and scope disclaimers. Their repetition and cross-reference do not combine into an extra intermediate lemma, count, derivation, witness, or ordered instruction for proving the result. Contract line 46 and brief line 20 expressly disclaim equality, optimality, a lower witness, and exact-target resolution.

## Complete input hashes

SHA-256; all paths relative to `/workspace/scratch/460af07d77b1/levine_campaign`.

- `STATEMENT.md` — `f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5`
- `CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md` — `263ef23e4d3e9fdea5760c4e7a2b72f5eea23921f76026260eca12fa40858b39`
- `CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md` — `bc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669`
- `CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/BRIEF_v1.md` — `0797bf02fda1794f2195d0fab4b2cac25352712e554b4640f8fe2f9c4148f68b`
- `CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md` — `7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc`
- `CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md` — `cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8`
- `CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md` — `0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2`
- `CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md` — `7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd`
- `CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md` — `5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d`
- `CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md` — `69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83`

## Exposure manifest and operations

- Fresh isolated checker received the scoped parent assignment and general execution instructions; no prior campaign conversation, team history, or worker findings were inspected.
- Fully read exactly the ten files in the input-hash list. The proof was read solely to identify what must not leak into the joint contract/brief surface.
- Re-read only CONTRACT_v1.md and BRIEF_v1.md with administrative line numbering for evidence references.
- Hashed exactly those ten inputs with `sha256sum`.
- No directory listing, repository/history inspection, additional artifact read, linked-source access, web access, delegation, or mathematical execution occurred.
- The only created/written artifact is `AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/LEAKAGE_v1.md`; its parent directory was ensured administratively.
- No correctness or promotion verdict is issued. This report contains proof-aware comparison observations and is an audit artifact, not a zero-hint reconstruction brief.

<!-- END SOURCE 12 -->


---

## 13. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_v1.md

Source bytes: 20388. SHA-256: 0bb5818e1f4c0432bc759091e3daabd47fd4f44cf5ae5833dce066983670d25a.

<!-- BEGIN SOURCE 13 -->
# Hostile audit: HALF_QUANTIZED_UNIVERSAL_BOUND_v1

Date: 2026-10-07 UTC.

## Verdict and exact scope

**PASS**, conditional on the six exact admitted mathematical statements and their authorized inherited scope. This verdict is bound to PROOF_v1.md SHA-256 `263ef23e4d3e9fdea5760c4e7a2b72f5eea23921f76026260eca12fa40858b39`, CONTRACT_v1.md SHA-256 `bc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669`, S0001, and checklist r6 SHA-256 `4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd`. All six local premise hashes match the contract; full bindings and exposures are in HOSTILE_INPUT_MANIFEST_v1.md.

No fatal gap, false numerical assertion, domain mismatch, improper law replacement, circular deduction, or unsupported infinite-scope extension was found in this submitted deduction. The resulting bound is

V_2 <= 57/160 - 179/583296 - 67/749952 - 821/31747968 - 9/1605632.

This is a PASS for the stated intermediate universal upper-bound theorem, **not** completion of S0001, not promotion, not an independent reconstruction gate, and not fresh validation of the source theorems. Each of the four losses is positive and less than 1/1000, so their sum is less than 1/250 < 1/160 = 57/160 - 7/20. In particular the displayed upper bound remains strictly above 7/20. No lower witness is supplied. The contract correctly disclaims exact-target resolution.

## Method and admission boundary

I read only the ten authorized files. I inspected the submitted arguments adversarially, checked the displayed arithmetic by hand, and matched every use of an imported result to its actual statement. No mathematical executable, search, optimizer, enumeration, browser, source replay, directory listing, team inspection, delegation, or other audit was used. Administrative file reads, SHA-256 hashing, and the two authorized report writes were the only filesystem work.

The parent explicitly admits E4, HRP, PMT, QJD, R3S, and SDA with inherited scope. Thus the historical candidate wording inside some unchanged premise copies does not invalidate their admission here, but neither does their admission promote this new packet. I do not independently attest the author’s claimed exposure history, the contents of its unread production brief or author manifest, or any historical source proof or gate. The references and hashes quoted inside admitted files are visible provenance, not additional independently read premises.

## Adversarial checks of the new argument

### 1. E4 bridge, orientations, and all-partition base

Potential failure: the E4 convention selects the opposite endpoint to T_pi; class relabelling could silently alter correlations.

Resolution: the map (a,b) -> (a,1+b) is a bijection of the complete token set. Its inverse is itself. Transporting entire classes through it gives a genuine complete partition sigma. It neither splits a class nor merges distinct classes. Consequently the natural correspondence of sigma classes with pi classes carries one independent fair bit per actual class, with every repeated occurrence preserved. Separation is retained. In E4, L_(a,b)(x)=1 exactly when b=1+a dot x; after this transport its class bit is E_[a,a dot x]_pi. The identity holds simultaneously for every assignment and every row, stronger than an equality of marginal row laws. All sixteen rows, including zero, remain in the maximum.

E4 alone only bounds separated partitions. The extension to all partitions uses precisely PMT’s separately admitted domination statement, not an excluded historical nonseparated E4 mechanism. Normalization is 2q_4=30, hence (171/16)/30=171/480=57/160. No game realization, equality case, or attaining partition is invoked.

### 2. Actual graph and range normalization

Potential failure: quotienting token occurrences could lose multiplicity or introduce independent edge bits.

Resolution: the vertices are the actual partition classes and each nonzero label has its own distinguishable edge object. Endpoint order is fixed as [a,0], [a,1]. Separatedness alone excludes loops; parallel edges and arbitrary cross-label incidences are explicitly retained. Bits are assigned to vertices, not edges. Both the HRP and QJD graph domains allow this graph without connectedness, simplicity, or orientation restrictions.

For z=a dot x, the summand in C+F is

(e_0+e_1)/2 + (e_0-e_1)(-1)^z/2.

It is e_0 for z=0 and e_1 for z=1. Therefore T=C+F pointwise. Every occurrence has expectation 1/2 regardless of class sharing, so E C=q/2. Complementing every original bit is a measure-preserving map of the full product law and sends F to -F simultaneously at every row. Thus E max F = -E min F and E range(F)=2 E max F. Correlation between C and F is harmless: max_x(C+F(x))=C+max_x F(x) holds before expectation. Equation (1), A_d=q/2+(E range F)/2, follows with the stated factors.

All variables here are finite and bounded. There is no exchange of infinite sums, conditional coloring law, stopping-time claim, or unproved independence.

### 3. Hyperplane restriction and exact identity

Potential failure: restriction could split a source color into fresh random colors; an arbitrary identification of a hyperplane could fail to preserve its dot-product rows, particularly if the restricted ambient dot product is degenerate.

Resolution: intersecting each actual class with the restricted token set gives exactly one nonempty restricted class for each surviving original class. Restricted classes are not further subdivided. The surviving original bits retain their independent fair law; discarded vertices contribute nothing. The induced partition remains complete and separated on the restricted token set.

The proof does not assume that a basis identification is an isometry of the restricted ambient bilinear form. Instead it uses the restriction map from the full ambient dual to H*. Every functional on H extends to the ambient space, and ambient dot product identifies the ambient space with its full dual. Hence all intrinsic row functionals on H occur as ambient x varies. Repetitions do not affect max or min. This handles hyperplanes with degenerate restricted bilinear form as well as all other hyperplanes.

There are q=2^d-1 hyperplanes because nonzero linear functionals over F_2 have distinct kernels; each has k=2^(d-1)-1 nonzero labels. From E range(F_H)=2A_(d-1)(pi_H)-k and E range(F)=2A_d(pi)-q, direct subtraction gives

E R = 2 sum_H A_(d-1)(pi_H) - qk - 2k A_d(pi) + kq
    = 2(sum_H A_(d-1)(pi_H)-k A_d(pi)).

Using each A_(d-1)(pi_H)<=2k B_(d-1), dividing first by 2k and then by 2q, gives exactly

A_d(pi)/(2q) <= B_(d-1) - E R/(4qk).

Thus the direction and the factor 4qk are correct. A uniform lower bound for E R applies to every separated pi; PMT domination then applies to every complete pi and taking a supremum needs no attainment or compactness argument.

### 4. Odd-relation equivalence, including empty and deficient-span sets

Potential failure: absence of odd relations might yield only an affine constraint, not a nonzero linear functional on the ambient space; representations with repeated generators might spoil parity.

Resolution: if tau=0, a nonzero functional takes value one on every element of A. It takes an odd zero-sum subset both to one (by parity) and zero, a contradiction. Conversely, if there is no odd zero-sum subset, the parity of any representation of v in span(A) is well-defined: two representations differ by a zero-sum subset after cancellation in F_2, and cancellation removes an even number of occurrences. That subset has even cardinality by hypothesis. The parity assignment is additive, and is one on each generator. For nonempty A it is a nonzero functional on span(A); extending a basis extends it to a nonzero functional on the whole space. Nondegeneracy of the ambient standard pairing gives a nonzero representing t. Then every a in A has t dot a=1 and tau=0. Proper span causes no obstruction. For A empty, O is false and tau=0 directly. Since tau is nonnegative integral, the two implications prove O iff tau>0 exactly.

### 5. R3S, SDA, HRP, and a single original joint law

For each three-dimensional U, there are exactly seven retained distinguishable edge objects. Endpoints remain distinct, with parallelism and all incidences unchanged. Keeping isolated original vertices is expressly allowed. An isomorphism U -> F_2^3 is a bijection of nonzero labels and preserves odd cardinality and vector sum zero. R3S therefore gives the required local event probability at least 3/16 for every U. The law of these retained bits is the marginal of the original product law, not a conditional law.

SDA requires measurable active-label events and a bound for each U, not independence of these events or a common witnessing subset. All active-label events here depend on finitely many original bits and are measurable. With r=3 and p=3/16, it yields E tau >= (3/16)q/7=3q/112. The global actual graph has exactly q labelled edge objects and d>=5, so HRP gives P(O)>=1/2 in this same original law. The proved event equivalence converts this to P(tau>0)>=1/2.

No edge activations have been treated as independent. No conditioning on agreement of class bits has occurred. No equality example from HRP or R3S, and no sharpness or equality classification, is needed.

### 6. Quantized chord and coefficient signs

The orientation and definition c_a=(epsilon_u-epsilon_v)/2 exactly match QJD. Its residual uses precisely the ambient ranges and k used in Section 3. Since d>=5, its d>=4 hypothesis holds. The active labels and tau are also identical.

For integers j>=2, 1<=ceil(sqrt(j))<=j, so each defining ratio lies in [0,1], and so does alpha_k. In particular both coefficients of E tau and P(tau>0) are nonnegative. Taking expectation in QJD’s pointwise chord therefore gives

E R >= alpha_k E tau + (1-alpha_k)P(tau>0)
    >= alpha_k(3q/112)+(1-alpha_k)/2.

There is no need for independence between tau and its positivity event, nor between either statistic and R. The proof does not improperly add QJD’s older expectation bound to the new one; that old bound is unused. As a supplementary domain check, 0<=tau<=k because each hyperplane has k labels. The zero and one cases of tau are included in the admitted pointwise chord, not inferred from a minimum over j>=2.

### 7. Every chord constant and finite loss

For a ceiling block (m-1)^2<j<=m^2 with m>=2 the numerator is m-1, so the ratio decreases with j and its full-block minimum is 1/(m+1). Boundary squares are included in the correct earlier block.

- k=15: full blocks m=2,3 give 1/3,1/4; the partial block m=4 gives 3/14. Since 12<14, 3/14<1/4, hence alpha_15=3/14.
- k=31: full blocks through m=5 have minimum 1/6 at j=25; the partial m=6 block gives 5/30=1/6. Hence alpha_31=1/6.
- k=63: full blocks through m=7 have minimum 1/8 at j=49; partial m=8 gives 7/62<1/8 since 56<62. Hence alpha_63=7/62.

The ensuing arithmetic checks by hand:

- d=5: q=31, k=15; (3/14)(93/112)=279/1568; (11/14)/2=616/1568; total 895/1568. Here 4qk=1860. Product 1568*1860=2,916,480; canceling 895=5*179 and 2,916,480=5*583,296 gives 179/583,296.
- d=6: q=63, k=31; (1/6)(189/112)=27/96 and (5/6)/2=40/96; total 67/96. Here 4qk=7812 and 96*7812=749,952, giving 67/749,952.
- d=7: q=127, k=63; (7/62)(381/112)=2667/6944; (55/62)/2=3080/6944; total 5747/6944. Here 4qk=32,004. Since 5747=7*821 and 32,004=7*4572, the quotient reduces to 821/(6944*4572). The latter product is 31,248,000+499,968=31,747,968, as claimed.

All losses are positive and uniform in the partition. Consecutive applications at d=5,6,7, starting from the separately proved B_4 base, prove exactly the four contract inequalities. No numerical approximation, computational search, or heuristic optimizer enters these checks.

### 8. Infinite tail, indexing, and rational truncation

R3S supplies precisely PMT’s L(3,3/16) hypothesis: seven labelled loopless edge occurrences, arbitrary actual vertex incidence, original independent fair bits, and the same odd-relation event. The local expected-tau conclusion and sharpness claim are not needed. PMT’s tail accepts the all-partition base B_7<=M, r=3, p=3/16, s=7, with s>=r. Its coefficient is (3/16)/(4*7)=3/448. The series starts at n=7, corresponding to the next d=8 step, so the finite losses through B_7 are not double-counted.

The strict comparisons 127 sqrt(127)<128*12=1536 and 255 sqrt(255)<256*16=4096 are valid for positive quantities. Taking reciprocals reverses the inequalities in the required direction. Consequently the series exceeds 1/1536+1/4096=11/12288. Also 12288=512*24 and 3584=512*7, so 11/12288>3/3584 is exactly 77>72. Finally 448*3584=1,605,632, giving (3/448)(3/3584)=9/1,605,632. Subtracting a lower bound for the positive tail produces a valid (slightly weaker) upper bound for V_2. The resulting weak inequality is justified even though intermediate comparisons are strict.

The infinite-game conclusion is PMT’s explicitly admitted theorem for deterministic measurable maps on the full infinite fair product space, not an extrapolation from finite partitions or a claim that strategies have finite dependence. Convergence is part of PMT. There is no assumption of an attained supremum or an interchange of an unproved strategy approximation with a limit. The game and index set match S0001, including null modifications. For each strategy pair v(f,g)<=V_2 follows from the definition of supremum. These steps prove the full stated scope of the intermediate contract.

## Circularity and dependency direction

The new deduction has the following directed structure:

- E4 plus PMT separation gives B_4.
- Actual-class algebra gives the restriction identity without using a numerical B_d bound.
- R3S plus SDA bounds E tau; HRP plus the newly proved event equivalence bounds its positive-event probability.
- QJD’s pointwise conclusion combines those two estimates; exact arithmetic gives the three finite losses.
- PMT’s tail and the already established B_7 base give the infinite-game bound.

The same premise may be used at more than one point without circularity. In particular PMT separation and PMT tail are admitted conclusions with distinct roles; neither is proved by appealing to this new bound. SDA’s overlap with a PMT interface and R3S’s compatibility with that interface cause no circular inference. No improvement claimed here is assumed in any new step. Source-level dependency correctness remains inherited under the admission boundary; it was not inspected or asserted afresh.

## Checklist r6: every stable item

| Item | Disposition and evidence |
| --- | --- |
| AC-001 | Conventions match frozen S0001 and PMT. Source URL/blob are inherited; no independent remote source audit performed. |
| AC-002 | Exact target S0001 remains V_2=7/20; no revision or substituted target. |
| AC-003 | This review is pinned to supplied r6 and exact input versions. Remaining global protocol freeze cannot be certified from the allowed packet and is not silently marked complete. |
| AC-004 | Exact-target completeness is **not achieved**: only a universal upper-bound theorem above 7/20 is proved; no lower witness. This is correctly disclosed, not a defect in the narrower contract. |
| AC-005 | No finite verification, special class, or reduction is represented as target completion. All-partition scope follows from admitted separation; full game scope follows from admitted PMT. |
| AC-006 | This auditor’s read boundary is recorded exhaustively. A separate author leakage check is not performed or certified. |
| AC-007 | This report completes the hostile mathematical review of the exact version, with PASS conditional on the admitted premises. |
| AC-008 | No separate independent reconstruction gate is claimed by this adversarial review. |
| AC-009 | Submitted proof conclusions match its contract and are compared here with S0001. Comparison to an independently reconstructed artifact is pending outside this assignment. |
| AC-010 | No promotion decision made or implied. |
| AC-011 | Fresh isolated auditor role, restricted to authorized inputs. No different-model-family or outside-family review is claimed; same-system review must not be represented as such. No author, team, or history inspection. |
| AC-012 | E4 is used only at its admitted separated finite interface. Older rank-4/source results are not treated as resolution of the universal target; game transfer is separately supplied by PMT. |
| AC-013 | Candidate status and inherited premise admissions remain distinct. PASS records this one audit only; no inherited gate or promotion is assigned to this packet. |
| AC-014 | No observed-triple or finite-output strategy construction occurs. Token ranges, both endpoints, ambient row sets, and intrinsic restricted rows are matched explicitly in Sections 1–3 above. |
| AC-015 | No first-level matrix pairing or rearrangement of infinite sums occurs in this new proof. Infinite transfer is exactly the admitted PMT interface, with its scope inherited. |
| AC-016 | No new strategy or stopping-time/freshness argument is introduced. Full measurable strategies and null conventions are carried by PMT. All finite bit assignments and empty-active cases are defined. |
| AC-017 | No collision-energy or higher-odd stability inequality is inferred or truncated. QJD’s complete pointwise result is applied without removing terms; underlying source proofs remain admitted. |
| AC-018 | No finite tests establish a dimension-uniform claim; the argument uses universal admitted statements and symbolic inequalities. Arithmetic is hand-checked and not tied to optimizer correctness. |
| AC-019 | No auxiliary counterexample or game-value refutation is claimed. The only game consequence is the explicitly transferred upper bound. |
| AC-020 | Endpoint transport preserves the complete class-bit law pointwise; simultaneous bit complement preserves the full original product law. Restriction and subspace isomorphism preserve actual incidences and the asserted event. Marginal matching is never substituted for joint constraints. |
| AC-021 | All row maxima include x=0 as required. This finite row convention is not confused with an unrestricted opponent’s unused-coordinate option. No opponent score optimization is newly performed; that part of game transfer is admitted in PMT. |
| AC-022 | No conditioning colors to agree, collapse-and-resample step, or unconditional replacement of a conditional law occurs. Restricted classes inherit single actual source bits. |
| AC-023 | No capacity-active/inactive output perturbation or zero-output identification is made. Actual classes, all occurrences, and new restricted moments are handled directly. |
| AC-024 | No signed-field relaxation, multi-action context, or unproved vertex rounding is used. Actual partitions remain actual partitions. Arbitrary-law SDA is used only for its admitted scalar inequality on the actual active set. |
| AC-025 | The only symmetries are proved to preserve the exact required quantity/law: endpoint transport is a pointwise bridge; complement negates F on all rows; linear identifications preserve row-functional sets and zero-sum events. No residual-envelope quotient or conditioned symmetry is assumed. |
| AC-026 | No scalar-to-centroid transfer is attempted. Normalizing factors 2q and 4qk are checked explicitly, all dimensional hypotheses are met, and countable/nonattainment scope is invoked only through PMT’s exact conclusion. |
| AC-027 | No three-root centering or zero-sum-root assumption appears. The random row-constant C is retained until its actual expectation q/2 is computed; constant cancellation in the restriction identity is explicit. The symmetry F -> -F is a symmetry in the bit law, not a false assertion that unrelated coarse shifts sum to zero. |

## Residual limitations

There are no requested mathematical repairs within this version-bound audit. A substantive defect in an admitted premise would require dependent-version review. The inherited E4 computational and archival limitations, including missing older separate manifests and the distinction between historical attestations and fresh outside-family review, remain intact. This report does not cure those limitations, certify unviewed author provenance, complete other review gates, or resolve the original conjecture.

<!-- END SOURCE 13 -->


---

## 14. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_INPUT_MANIFEST_v1.md

Source bytes: 6178. SHA-256: 20a767d376669d58dc7abba589b8a72b894bf47ad7a05a512d95d890d34045f2.

<!-- BEGIN SOURCE 14 -->
# Hostile audit input and exposure manifest v1

Date: 2026-10-07 UTC.
Repository root: `/workspace/scratch/460af07d77b1/levine_campaign`.
Audited result: HALF_QUANTIZED_UNIVERSAL_BOUND_v1.
Verdict: PASS for the exact intermediate contract, conditional on the six admitted statements and inherited scope; no promotion or exact-target completion.

## Authority and isolation

The parent assigned a fresh hostile audit and expressly admitted the six exact adjacent premise conclusions with inherited scope. Only STATEMENT.md, AUDIT_CHECKLIST.md r6, the candidate proof and contract, and those six premise files were permitted reads. Output writes were restricted to this manifest and HOSTILE_v1.md in this audit directory. Administrative I/O and hashing were permitted; mathematical execution, other source or audit reads, brief or author-manifest reads, directory/team/history inspection, web use, delegation, and promotion were prohibited.

I followed that boundary. No additional repository files were read or hashed. No external URLs, source paths, or provenance references embedded in the allowed files were opened. No native agents or other workers were consulted. No independent source-theorem replay or reconstruction was attempted. Review was manual symbolic and arithmetic analysis of the exact allowed text.

## Exact authorized inputs and actual SHA-256 bindings

All paths below are relative to the repository root. These are actual hashes obtained with sha256sum, not copied solely from the contract.

| File | SHA-256 |
| --- | --- |
| STATEMENT.md | f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5 |
| AUDIT_CHECKLIST.md | 4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd |
| CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md | 263ef23e4d3e9fdea5760c4e7a2b72f5eea23921f76026260eca12fa40858b39 |
| CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md | bc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669 |
| CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md | 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc |
| CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md | cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8 |
| CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md | 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2 |
| CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md | 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd |
| CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md | 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d |
| CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md | 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83 |

The proof and checklist bindings match the parent’s pinned values. All six premise bindings match CONTRACT_v1.md. The statement is S0001, and the checklist includes every revision through r6 and stable AC-001–027.

## Exposure chronology

1. Received the task’s permitted paths, proof/checklist hashes, admission of the six mathematical conclusions and inherited scope, audit restrictions, and required output locations. General runtime/tool instructions and environment metadata were also present. No prior campaign conversation, author work, or other audit result was supplied to this worker.
2. One administrative cat command read the ten permitted files in the order: statement, checklist, proof, contract, E4, HRP, PMT, QJD, R3S, SDA. The combined displayed output was truncated inside the candidate proof. It exposed the allowed statement, checklist, contract, and premise texts, together with the visible portions of the proof.
3. A second administrative command reread PROOF_v1.md completely, recovering the truncated proof text, and ran sha256sum on exactly the ten allowed inputs. No truncation affected that complete proof read or hash output.
4. Performed hostile review by direct reasoning, with no numerical scripts or mathematical execution. Sent the parent a short provisional finding that no defect had been found and that the final audit and manifest were being written. No mathematical findings were received from another worker.
5. Created the authorized audit directory if necessary and wrote HOSTILE_v1.md. Hashed that report. Wrote this manifest. Administrative output hashing does not add mathematical evidence.

Only the two designated output files were written. No allowed input was modified.

## Exposure of embedded provenance

The allowed proof and contract mention an author manifest and production brief; neither was read. E4 includes source-proof, source-contract, historical-promotion, cadence and admission-review paths/hashes, inherited dependency names, and limitations concerning earlier separate manifests and attestations. HRP includes two inherited premise paths/hashes. PMT includes two mathematical interfaces within its own admitted statement. These portions were read as part of the permitted ten files; none of the referenced additional files or dependency proofs was opened or independently certified. The scope of premise admission comes from the parent’s task, not from an unverified source-status label.

## Output bindings

`AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_v1.md`

SHA-256: `0bb5818e1f4c0432bc759091e3daabd47fd4f44cf5ae5833dce066983670d25a`.

This manifest is `AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_INPUT_MANIFEST_v1.md`. Its final SHA-256 is returned to the parent after writing; it is not embedded recursively within itself.

## Status limitations

The audit is fresh and isolated under the stated read restrictions, but no different-model-family or outside-family review is claimed. PASS is version-bound to the exact checked proof, contract, baseline/checklist, and admitted premise hashes above. It is not promotion, a source-theorem re-audit, an author leakage certification, an independent reconstruction gate, a final reconstruction comparison, or resolution of V_2=7/20. The inherited scope and archival limitations remain unchanged.

<!-- END SOURCE 14 -->


---

## 15. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md

Source bytes: 13008. SHA-256: 1ed9c1e3c6efd4072a8dc492103502df064de813ba4c38659d2ca251302080f0.

<!-- BEGIN SOURCE 15 -->
# Proof-blind independent reconstruction v1

Date: 2026-10-07 UTC.

## Scope and result

This is an independent derivation from the frozen statement, exact candidate contract and zero-hint brief, and exactly the six authorized adjacent premise statements. No candidate proof, source proof, other audit, registry, directory listing, author material, web source, or mathematical execution was used. The input manifest records the complete file exposure and hashes. All arithmetic and mathematical reasoning below were performed directly, not by running a mathematical program.

Conditional on the six admitted conclusions with their inherited scope, every finite and infinite output of CONTRACT_v1.md follows. There is no remaining mathematical gap in this reconstruction. This is not a verdict on an unseen proof, a fresh verification of any premise, a promotion, or a resolution of the frozen conjecture.

The historical status wording within copied premises does not enlarge or reduce the explicit admission supplied for this task. In particular, E4 is used only for its all-separated upper conclusion. Its archival, inherited-computation, and outside-family-audit limitations remain unchanged. None of its linked provenance files has been opened.

## 1. Definitions and quantified goal

For every integer d >= 1, write V_d = F_2^d, V_d* = V_d minus {0}, q_d = 2^d - 1, and J_d = V_d* times F_2. A complete partition pi partitions every token of J_d into nonempty actual classes. Distinct actual classes carry independent uniform bits E_C, and all occurrences of a class use the same bit. Define

T_pi(x,E) = sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi) = E max_{x in V_d} T_pi(x,E),
B_d = sup_pi A_d(pi)/(2q_d).

Every maximum includes zero and every other evaluation row. There are no restrictions on token identifications. A separated partition has different classes at (a,0) and (a,1) for every a.

For independent fair product sign sequences X,Y on S = {-1,1}^N with its product sigma-algebra, and arbitrary deterministic measurable f,g:S -> N with discrete target, write v(f,g) = P[X_{f(Y)} = Y_{g(X)} = 1] and V_2 = sup_{f,g} v(f,g). Dependence on all coordinates and unbounded output ranges are allowed; no attainment is assumed.

We prove the four requested bounds on B_4 through B_7 and the requested bound on V_2. In fact, an auxiliary rational dimension-eight estimate will be a little stronger than the final decrement requested. No extra theorem is admitted for that estimate.

## 2. The dimension-four base and convention alignment

PMT gives, for every complete partition pi, a separated partition rho of the same J_d with A_d(pi) <= A_d(rho). It also gives equality of the all-partition supremum and the separated supremum. We use these conclusions exactly as admitted.

Fix an arbitrary separated partition rho of J_4. The E4 interface writes its summands as L_(a,b)(x) e_[a,b], where L_(a,b)(x) is the integer bit a dot x + b modulo 2. To align that interface with T_rho, define a partition sigma by assigning (a,b) to the rho-class of (a,1-b). This relabeling of tokens is a bijection on partitions and preserves separation, actual-class identifications, and independent class-bit laws.

For each a and x, L_(a,b)(x) equals 1 at exactly b = 1 + a dot x. At that token, the sigma-class is the rho-class of (a,a dot x). Consequently E4's sum for sigma equals T_rho(x,E) for every x and bit assignment under the corresponding class-bit identification. E4 therefore gives A_4(rho) <= 171/16. Since 2q_4 = 30, PMT yields

B_4 <= (171/16)/30 = 57/160.

This step uses no nonseparated assertion from E4.

## 3. A range-defect transfer identity

Fix an integer d >= 4 and an arbitrary separated partition pi of J_d. Put q = 2^d - 1 and k = 2^(d-1) - 1. Construct a finite graph whose vertices are the actual classes of pi. The edge labelled a has endpoints [a,0]_pi and [a,1]_pi, oriented in that order. Separation makes it loopless. Parallel edges, disconnected components, and any identifications across labels cause no difficulty and are explicitly in the domain of QJD, R3S, and HRP.

For a bit assignment E, define

c_a = (E_[a,0] - E_[a,1])/2,
F_E(x) = sum_{a in V_d*} c_a (-1)^(a dot x),
C(E) = (1/2) sum_{a in V_d*}(E_[a,0] + E_[a,1]).

The elementary identity T_pi(x,E) = C(E) + F_E(x) holds pointwise. Each class bit is fair even when reused, so E C = q/2. Complementing every class bit preserves the joint law and changes F_E to -F_E. Thus E max F_E = - E min F_E, and

A_d(pi) = q/2 + (1/2) E range(F_E).                                      (1)

No independence of the c_a is asserted or used.

Let H vary over all codimension-one linear subspaces of V_d. For each H, restrict pi to the tokens (H minus {0}) times F_2, deleting empty classes. This is a complete separated partition on these tokens with the same independent bits on its remaining distinct actual classes. Choose a linear isomorphism i:F_2^(d-1) -> H. As x varies over V_d, the functionals a -> a dot x restricted to H exhaust its whole dual: extension of a basis of H to a basis of V_d shows surjectivity of restriction. Consequently the evaluation rows on V_d give exactly all the usual evaluation rows on F_2^(d-1) under i, possibly with repetition. Maxima and ranges are unchanged by those repetitions.

Write A_H for the resulting dimension-(d-1) partition expectation and F_{E,H} for the Fourier sum restricted to H minus {0}. Applying the same argument as in (1), now with k labels, gives

A_H = k/2 + (1/2) E range(F_{E,H}) <= 2k B_(d-1),

and hence

E range(F_{E,H}) <= 4k B_(d-1) - k.                                    (2)

There are q hyperplanes: each is the kernel of a unique nonzero linear functional because the scalar field is F_2. Define exactly QJD's defect

R(E) = sum_H range(F_{E,H}) - k range(F_E).

Summing (2), substituting this definition, and dividing by k > 0 gives

E range(F_E) <= q(4 B_(d-1) - 1) - E R/k.

Combining with (1) yields

A_d(pi)/(2q) <= B_(d-1) - E R/(4qk).                                   (3)

In particular, any lower bound E R >= D_d that is uniform over every separated partition implies, by the PMT separated-supremum conclusion,

B_d <= B_(d-1) - D_d/(4qk).                                           (4)

All steps concern actual classes, with their original joint fair-bit law. There is no replacement by independent edge bits, and no supremum needs to be attained.

## 4. Joint probability and mean estimates

For the same graph put A(E) = {a : the endpoints of edge a have different bits} and

tau(E) = min_{t in V_d*} |A(E) intersect t-perp|.

First fix any three-dimensional linear subspace U of V_d. Keep exactly those seven edge objects whose labels lie in U minus {0}; keep the original vertices, allowing isolated ones. Under a linear isomorphism F_2^3 -> U this is precisely an R3S graph. The original vertex bits restricted to this graph still have their independent fair law; no conditioning is performed. Odd cardinality and vector sum zero are preserved by the label isomorphism. R3S therefore gives probability at least 3/16 for an odd zero-sum subset of A(E) intersect U.

This holds for every such U, so SDA with r = 3 and p = 3/16 applies to the random subset A(E), for every d >= 3. All required membership events are measurable (indeed the probability space here is finite). It gives

E tau >= (3/16)(2^d-1)/7 = 3q/112.                                    (5)

Next let d >= 5. HRP applies directly to the graph with all q labelled edges and gives probability at least 1/2 of an odd zero-sum subset S of A(E). On this event, every nonzero t has some a in S with a dot t = 0: otherwise

0 = t dot (sum_{a in S} a) = sum_{a in S} 1 = 1 in F_2,

a contradiction. Thus tau > 0 on that event, and

P(tau > 0) >= 1/2.                                                     (6)

Only this implication is needed; no equality characterization is assumed.

QJD's pointwise conclusion applies for all these graphs and orientations:

R >= alpha_k tau + (1-alpha_k) 1_{tau>0}.

For k >= 2 its defining ratios are nonnegative and at most 1, so 0 <= alpha_k <= 1. Using (5) and (6), for every d >= 5 we obtain the uniform bound

E R >= alpha_k (3q/112) + (1-alpha_k)/2
     = 1/2 + alpha_k (3q/112 - 1/2).                                 (7)

This combines bounds on the same original law and requires no independence or common witness between the two estimates. QJD's own weaker expected-defect conclusion is not being silently strengthened as an admission; (7) is derived here using R3S, SDA, and HRP.

## 5. Dimensions five, six, and seven

For d = 5, q = 31 and k = 15. QJD supplies alpha_15 = 3/14, so (7) gives

D_5 = (3/14)(93/112) + (11/14)/2
    = 279/1568 + 616/1568 = 895/1568.

Since 4qk = 1860,

D_5/(4qk) = 895/(1568*1860) = 179/583296.

Combining (4) with the dimension-four base proves

B_5 <= 57/160 - 179/583296.

For d = 6, q = 63, k = 31, and QJD supplies alpha_31 = 1/6. Equation (7) gives

D_6 = (1/6)(189/112) + (5/6)/2
    = 189/672 + 280/672 = 469/672 = 67/96.

As 4qk = 7812, the decrement is

D_6/(4qk) = 67/(96*7812) = 67/749952.

Thus

B_6 <= 57/160 - 179/583296 - 67/749952.

For d = 7 we compute the required alpha_63 directly from its definition, rather than admit a new value. On each block (h-1)^2 < j <= h^2, ceil(sqrt(j)) = h, and the ratio (h-1)/(j-1) decreases as j increases. For complete blocks ending in a square h^2 this minimum is 1/(h+1). The complete blocks within 2 <= j <= 63 have 2 <= h <= 7, and their smallest minimum is 1/8 at j = 49. The final incomplete block 50 <= j <= 63 has h = 8 and minimum 7/62. Since 7/62 < 1/8 (56 < 62),

alpha_63 = 7/62.

Now q = 127, k = 63, and (7) gives

D_7 = (7/62)(381/112) + (55/62)/2
    = 2667/6944 + 3080/6944 = 5747/6944 = 821/992.

Since 4qk = 32004 and 992*32004 = 31747968, (4) gives

B_7 <= 57/160 - 179/583296 - 67/749952 - 821/31747968.

These are the exact finite outputs requested.

## 6. An auxiliary dimension-eight estimate and the full infinite game

A simple rational lower bound on alpha_127 suffices; its exact value is unnecessary. For every integer 2 <= j <= 127,

(ceil(sqrt(j))-1)/(j-1)
 >= (sqrt(j)-1)/(j-1)
 = 1/(sqrt(j)+1)
 > 1/16,

because j <= 127 < 225 implies sqrt(j)+1 < 16. Consequently alpha_127 >= 1/16. For d = 8 we have q = 255, k = 127, and 3q/112 - 1/2 = 709/112 > 0. Equation (7) therefore gives

E R >= 1/2 + (1/16)(709/112) = 1605/1792.

Equation (4) now proves

B_8 <= B_7 - 1605/(1792*4*255*127)
    = B_7 - 107/(1024*7*17*127).

This decrement is strictly larger than the one requested for the infinite conclusion. Indeed 1605632 = 32768*49, and positive-denominator cross multiplication reduces

107/(1024*7*17*127) > 9/1605632

to

107*32*7 > 9*17*127,

which is 23968 > 19431. Thus

B_8 <= B_7 - 9/1605632.                                                (8)

Finally PMT explicitly states, for every d >= 1 and every deterministic measurable f,g in the entire infinite-product setting, v(f,g) <= V_2 <= B_d. Apply that admitted conclusion at d = 8, then (8) and the bound for B_7. For every such f,g,

v(f,g) <= V_2
 <= 57/160 - 179/583296 - 67/749952 - 821/31747968 - 9/1605632.

This is the exact requested infinite output. The full measurable scope comes from PMT's admitted transfer, not from an unproved finite-prefix approximation or bounded-range restriction. Null-set modifications have no effect as in the stipulated setting. No interchange of an infinite series, no limiting attainment, and no strategy maximizer is used.

## 7. Dependency accounting and limitations

- E4: only its all-separated expectation bound 171/16, with a proved token-convention alignment. All its inherited scope and archival/audit limitations remain in force.
- PMT: only complete-to-separated domination/supremum equality and the universal full-measurable-game inequality V_2 <= B_d. Its decrement and infinite-series conclusions are not needed.
- QJD: its pointwise affine lower bound for R and its exact alpha_15 and alpha_31 values. The alpha_63 value and the alpha_127 lower estimate are derived here.
- R3S: only the universal probability lower bound 3/16, on each restricted three-dimensional labelled graph.
- SDA: only the stated arbitrary-law expectation inequality with r = 3 and p = 3/16.
- HRP: only its universal probability lower bound 1/2 for d >= 5; sharpness witnesses are unused.

The graph construction, row/symmetry identities, hyperplane counting and restriction, transfer inequality (3), event implication, rational arithmetic, and dimension-eight comparison are proved in this document. No other mathematical result is imported. Inherited premise dependency closures are admitted, not re-opened or re-audited.

The conclusions assert no equality classification, lower-bound strategy witness, optimality, or proof or refutation of V_2 = 7/20. The frozen statement's user-supplied background bounds played no role as premises. No conclusion is made about correspondence with, or correctness of, the unseen candidate proof.

<!-- END SOURCE 15 -->


---

## 16. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md

Source bytes: 4687. SHA-256: d28fb8c1834d37b07137f55e603e8ee97f60ca11da614694328a05d0f07c472e.

<!-- BEGIN SOURCE 16 -->
# Independent reconstruction input and exposure manifest v1

Date: 2026-10-07 UTC.
Root: /workspace/scratch/460af07d77b1/levine_campaign.

## Assignment and exposure boundary

The parent supplied a fresh proof-blind reconstruction assignment, the exact allowed paths, the expected contract and brief hashes, admission of exactly six statements with their inherited scope, and the required output paths. The task message supplied no proof argument. This worker had no inherited campaign proof conversation. General system/developer/tool/environment instructions were visible but supplied no campaign mathematics.

The complete contents of exactly the following nine repository input files were read in a single explicit cat command, in the order listed. The same nine files were hashed with sha256sum. All returned bytes were within the allowed input list. No directory listing, search, glob, git history, registry, author, audit, source-proof, candidate-proof, or external retrieval command was issued. No links or paths appearing within these files were followed.

## Exact input hashes

1. STATEMENT.md
   SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5

2. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md
   SHA-256: bc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669

3. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/BRIEF_v1.md
   SHA-256: 0797bf02fda1794f2195d0fab4b2cac25352712e554b4640f8fe2f9c4148f68b

4. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md
   SHA-256: 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc

5. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md
   SHA-256: cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8

6. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md
   SHA-256: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2

7. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md
   SHA-256: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd

8. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md
   SHA-256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d

9. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md
   SHA-256: 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83

The contract and brief hashes match the assignment exactly. Every adjacent premise hash matches its binding in the contract.

## What the exposure includes and excludes

The entire allowed statements were exposed, including definitions, conclusions, historical status wording, inherited-dependency descriptions, internal paths, URLs, source hashes, and archival/audit limitations embedded in them. Those embedded references were seen only as text within the authorized statements. Their target contents were not retrieved. The baseline's background 7/20 and 57/160 statements were seen but not used as admitted theorems.

Exactly E4, PMT, QJD, R3S, SDA, and HRP were admitted as premises, with their authorized inherited dependency closures and limitations. No new validation of their historical computational evidence or source proofs was attempted or claimed. The reconstruction neither inspects nor judges any unseen candidate proof or promotion record.

No mathematical execution occurred. Shell use was confined to administrative reading, SHA-256 hashing, creation of the expressly authorized output directory, and writing the two expressly authorized output files. All arithmetic, inequalities, and mathematical derivations in the reconstruction were obtained by direct reasoning. No subagent was spawned, no web tool used, and no external-agent communication occurred. A short progress report was sent to the parent; it disclosed no additional inputs and brought no new mathematical material into the reconstruction.

## Outputs

- AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md
  SHA-256: 1ed9c1e3c6efd4072a8dc492103502df064de813ba4c38659d2ca251302080f0
  Full independent argument proving every contracted finite and infinite output, conditional on the six admitted premises. It includes a stronger auxiliary dimension-eight decrement, used only to imply the requested final rational decrement. It records each premise's precise role and preserves all limitations.

- AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
  This input/exposure manifest. Its final byte hash is reported separately to avoid a self-referential hash requirement.

No other file was created, edited, or read. No verdict on the unseen proof and no promotion is assigned.

<!-- END SOURCE 16 -->


---

## 17. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_v1.md

Source bytes: 16459. SHA-256: 1d18fba2c852eed6a0a0e2d325d581eaad1d8b58216a633adaf62b44671a2667.

<!-- BEGIN SOURCE 17 -->
# Half-quantized universal bound: comparison v1

Date: 2026-10-07 UTC.

## Exact verdict

**PASS**, conditional on the six expressly admitted premise statements and their authorized inherited dependency closures, under PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md.

This verdict compares exactly:

- Candidate PROOF_v1.md, SHA-256 `263ef23e4d3e9fdea5760c4e7a2b72f5eea23921f76026260eca12fa40858b39`.
- CONTRACT_v1.md, SHA-256 `bc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669`.
- BRIEF_v1.md, SHA-256 `0797bf02fda1794f2195d0fab4b2cac25352712e554b4640f8fe2f9c4148f68b`.
- RECONSTRUCTION_v1.md, SHA-256 `1ed9c1e3c6efd4072a8dc492103502df064de813ba4c38659d2ca251302080f0`.
- Amendment, SHA-256 `bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441`.

All fourteen input hashes and the complete exposure boundary are in COMPARISON_INPUT_MANIFEST_v1.md. No other versions are covered. The reconstruction independently establishes every contracted output. Both arguments use the same central actual-partition restriction and half-probability quantized-defect mechanism. Their final deductions differ genuinely and are adjudicated explicitly in Section 5; they are not silently identified.

This is a comparison gate only, not promotion, an audit of inherited premises, a verdict on unseen gates, or completion of the frozen conjecture. It does not group this packet with any other candidate; no other candidate argument was available or inspected.

## 1. Statement, hypotheses, quantifiers, and objects

The following mapping is exhaustive for the theorem's operative assumptions and objects.

1. **Finite spaces and dimensions.** Contract and reconstruction Section 1 use V_d=F_2^d, q_d=2^d-1 and J_d=(V_d minus {0}) times F_2 for every integer d>=1, exactly as the candidate. The finite conclusions concern d=4,5,6,7. The candidate's derived half-probability transfer is used at d>=5; reconstruction derives the restriction formula at d>=4 and applies its half-probability bound only at d>=5, including d=8. This harmless extension of an elementary identity does not apply HRP below its threshold.
2. **Partitions.** Both quantify over every complete partition of all 2q_d tokens into nonempty actual classes, including nonseparated partitions, arbitrary sizes and cross-label identifications. Neither silently replaces the all-partition supremum by a special family: both invoke the identical admitted PMT domination to reduce to separated partitions and then take the supremum. No maximizer is required.
3. **Probability law.** Each distinct actual class gets one independent fair {0,1} bit, reused at every occurrence. Both proofs preserve this law, including after restriction to surviving classes. Neither asserts edge-activation independence or splits a surviving class into independently sampled parts.
4. **Rows and normalization.** T_pi(x,E)=sum_a E_[a,a dot x], A_d=E max_x T_pi, and B_d=sup_pi A_d/(2q_d) agree exactly. Every x, including zero, is included. The denominator is 2q_d, not q_d. Restricted ambient rows exhaust all functionals of the hyperplane; repeated rows do not alter extrema.
5. **Actual graph.** Candidate Section 3 and reconstruction Section 3 take vertices to be actual classes and edge object a to join [a,0] to [a,1], in that orientation. Separation gives distinct endpoints. There are exactly q_d distinguishable edges bijectively labelled by the nonzero vectors. Parallel edges, disconnected components and identifications remain allowed. Retaining all original vertices, including newly isolated ones, in local restrictions is permitted by the premises.
6. **Fourier objects.** Both define c_a=(E_[a,0]-E_[a,1])/2, F=sum_a c_a(-1)^(a dot x), and C=(1/2)sum_a(E_[a,0]+E_[a,1]). Their pointwise identity T=C+F, complement symmetry and E C=q/2 yield exactly A_d=q/2+(1/2)E range(F). R=sum_H range(F_H)-k range(F), k=2^(d-1)-1, is exactly QJD's R, with every range over the full ambient row set.
7. **Restrictions.** H ranges over every distinct linear hyperplane, of which there are q_d; each has k nonzero labels. pi_H is obtained by intersection and deletion of empty classes, not random resampling. Its rows are identified through a linear basis isomorphism and extension of functionals. The candidate's pi_H and reconstruction's A_H are the same restricted partition quantity.
8. **Active labels and deletion statistic.** Both use A={a: endpoint bits differ} and tau=min_(t!=0)|A intersect t-perp|. In candidate Section 4 the symbol O(A) denotes existence of an odd-cardinality zero-sum subset, including the convention that the empty active set fails it. Reconstruction Section 4 uses precisely this event. Both use the original joint law and all nonzero t. No common witness for distinct three-dimensional subspaces is required.
9. **Quantization.** Both use alpha_k=min_(2<=j<=k)(ceil(sqrt(j))-1)/(j-1), QJD's pointwise chord, and 0<=alpha_k<=1. The expectation combination has identical nonnegative coefficients. No rounding surrogate replaces the ceiling in the three required finite improvements.
10. **Infinite game.** The contract, candidate Section 6 and reconstruction Sections 1 and 6 match frozen S0001: independent infinite fair sign sequences on the product sigma-algebra, deterministic measurable f,g into discrete N, event X_f(Y)=Y_g(X)=1, and supremum over all such pairs. Dependence on all coordinates, unbounded ranges, nonattainment, and null-set invariance are preserved. Each uses the expressly admitted PMT full-game bridge; neither infers an unproved finite-prefix approximation.

The user-supplied background bounds in STATEMENT.md do not replace any proof obligation. The candidate and reconstruction assert a partial universal upper bound, not the frozen equality V_2=7/20. Neither supplies a lower witness or exact-target solution; neither claims one.

## 2. Exact admitted dependencies and their roles

Both have the same authorized six-statement admission boundary. Differences in which ancillary conclusions are used do not create a new premise.

- **E4, adjacent statement v1.** Only its universal all-separated thirty-token upper conclusion 171/16 is used. Both explicitly flip the token bit to align E4's L_(a,b)=a dot x+b with selection of [a,a dot x]. Candidate uses 1+b and reconstruction 1-b; these are identical in F_2. This relabeling preserves every actual class and the class-bit law. PMT, not an excluded nonseparated E4 assertion, extends the result to all partitions. The inherited D-CATALOG, D-SEEDS, D-LOW, D-COMP, D-SHARP and D-LOW graph closure remains admitted and unopened. No D-NONSEP, D-ATTAIN or D-MATRIX is introduced.
- **PMT, adjacent statement v1.** Both use complete-to-separated domination and the same all-partition quantities. Candidate Section 6 uses the infinite-tail conclusion with r=3, p=3/16, s=7 and its proved B_7 base. Reconstruction Section 6 instead uses the universal game bridge V_2<=B_8. Both are conclusions of this exact admitted statement. The weighted-range and arbitrary-law interfaces described inside PMT remain inherited, not independently imported stronger theorems. The final-use difference is addressed below.
- **QJD, adjacent statement v1.** Both use the pointwise quantized chord on exactly the required oriented loopless labelled multigraph, with d>=5 ensuring d>=4. Neither uses its older expectation bound with probability 3/8 as though it contained 1/2. Candidate derives alpha_15 and alpha_31 directly; reconstruction uses those two values explicitly present in this same admitted statement. Both derive alpha_63 by ceiling blocks. Reconstruction additionally proves a lower bound on alpha_127; this is not admitted without proof. QJD's other ancillary outputs are unnecessary.
- **R3S, adjacent statement v1.** Both use only P(O)>=3/16 for every seven-edge loopless graph with the specified rank-three bijection and vertex-bit law. Its E tau conclusion and sharpness witness are not needed. Candidate also uses precisely this probability conclusion to establish PMT's L(3,3/16).
- **SDA, adjacent statement v1.** Both apply the arbitrary-law statement with r=3, p=3/16 to the active random subset, after checking every three-dimensional U by R3S. Thus E tau>=3q/112. Membership measurability follows from the finite vertex-bit space. No additional independence, uniformity of the random subset, coefficient assumption or shared odd subset is imposed.
- **HRP, adjacent statement v2.** Both apply only its P(O)>=1/2 conclusion for all d>=5, with q distinct labelled edge objects, unequal endpoints and the original independent fair vertex bits. The exact-sharpness existence conclusion is unused. The statement's R4C001/CDP001 admission closure is inherited without opening those sources; neither proof assumes an equality classification or a game conclusion from HRP.

The copied historical status words do not independently confer current verification. The task expressly admits these six statements and inherited closures. The E4 archival and historical-computation limitations, absence of a new outside-family review, and dependency-review implications remain in force. The same caveat applies to all other inherited premises. No source proof was read or reverified in this comparison.

## 3. Reconstruction correctness and matched central mechanism

### Base and restriction identity

The token flip in Section 2 of each argument is pointwise correct: the selected E4 token has b=1+a dot x, whose flipped class is [a,a dot x]. Thus separated A_4<=171/16 and all-partition B_4<=171/(16*30)=57/160.

For restrictions, full-bit complementation sends F to -F while preserving the law. Finite maxima justify all expectations without a limiting argument. Restricting to a hyperplane leaves one bit per surviving original class, and extension of functionals proves the row identification. The candidate records

E R=2(sum_H A_(d-1)(pi_H)-k A_d(pi)).

The reconstruction obtains the same consequence by bounding each E range(F_H) first. Substituting A_H=k/2+(1/2)E range(F_H) and A_d=q/2+(1/2)E range(F) gives exactly the candidate identity: the qk constant terms cancel. Thus both establish, for each separated pi,

A_d(pi)/(2q)<=B_(d-1)-E R/(4qk).

These are genuinely equivalent algebraic reorganizations of the same intermediate fact, not different transfer mechanisms.

### Joint-law improvement

Candidate Section 4 proves the full equivalence O(A) iff tau(A)>0. Its converse is valid: parity of expressions in the generators is well-defined when all zero-sum subsets have even cardinality; the resulting linear functional extends, is nonzero for nonempty A, and gives a disjoint hyperplane. The empty case is handled separately.

Reconstruction needs and proves only O(A) implies tau(A)>0: an odd zero-sum subset cannot have dot product 1 with every member against any fixed t. This is exactly the forward half used by the candidate to infer P(tau>0)>=1/2 from HRP. The unused converse is ancillary, not a bypass of the operative step.

Both restrict the graph to each rank-three subspace under the same vertex law, apply R3S and SDA, and combine E tau>=3q/112 with P(tau>0)>=1/2 in QJD's pointwise chord. Both therefore derive, uniformly over actual separated partitions and every d>=5,

E R>=alpha_k(3q/112)+(1-alpha_k)/2.

This is the central mechanism: the half-probability improvement enters the quantized chord, and the exact restriction identity converts the resulting defect into a universal all-partition decrement. The reconstruction reproduces this mechanism, rather than replacing it with an unrelated numerical bound or treating proposed intermediate constants as admissions.

## 4. Required outputs and arithmetic

The proof and reconstruction have exactly matching required outputs:

- B_4<=57/160, by the admitted separated base and the proved convention alignment.
- B_5<=57/160-179/583296.
- B_6<=57/160-179/583296-67/749952.
- B_7<=57/160-179/583296-67/749952-821/31747968.
- Every permitted f,g satisfies v(f,g)<=V_2<=57/160-179/583296-67/749952-821/31747968-9/1605632.

Direct analytic checks of the finite arithmetic give:

- k=15: alpha=3/14, E R>=895/1568, 4qk=1860, decrement 179/583296.
- k=31: alpha=1/6, E R>=67/96, 4qk=7812, decrement 67/749952.
- k=63: complete ceiling blocks have minimum 1/8, while the last block has minimum 7/62<1/8. Thus alpha=7/62, E R>=5747/6944=821/992, 4qk=32004, decrement 821/31747968.

The candidate's block computations for alpha_15 and alpha_31 also agree with the values imported by the reconstruction. All divisions are by positive numbers. Each expectation lower bound is uniform in pi, so PMT separation followed by the supremum proves the all-partition bounds without attainment. These calculations were checked by reasoning, not mathematical execution.

## 5. Explicit adjudication of the different final deduction

The final deductions are **not identical auxiliary statements and are not asserted to be logically equivalent**.

### Candidate's closing argument

Let M be its displayed B_7 upper bound. R3S establishes exactly PMT's universal hypothesis L(3,3/16), including parallel edges and the original vertex-bit law. With r=3, p=3/16 and s=7, every PMT tail hypothesis holds, so

V_2<=M-(3/448)sum_(n=7)^infinity(2^n-1)^(-3/2).

Its series estimate is correct: the first two denominators are respectively less than 1536 and 4096, giving a sum greater than 11/12288. The comparison 11/12288>3/3584 reduces to 77>72. Hence the additional decrement is at least (3/448)(3/3584)=9/1605632. This author step is fully checked here despite not being reproduced by the reconstruction. Series convergence and full-game transfer are explicitly admitted in PMT, not newly assumed.

### Reconstruction's closing argument

Reconstruction Section 6 applies the already established uniform half-quantized defect mechanism once more at d=8. Its new bound is proved: for 2<=j<=127,

(ceil(sqrt(j))-1)/(j-1)>=1/(sqrt(j)+1)>1/16,

since j<=127<225. Thus alpha_127>=1/16. The multiplier 3q/112-1/2=709/112 is positive, so the substitution has the correct direction and gives E R>=1605/1792. The same transfer identity gives

B_8<=B_7-1605/(1792*4*255*127)
     =B_7-107/(1024*7*17*127).

The comparison of this decrement with 9/1605632 reduces to 107*32*7>9*17*127, namely 23968>19431. Finally PMT's expressly universal V_2<=B_8 implies the required final output. This is a valid additional finite instance, with no tail theorem, hidden asymptotic claim or finite-prefix assumption.

### Mechanism verdict for this difference

**The difference does not cause FAIL under the specified central-mechanism standard.** It is a different sufficient closing certificate for the last rational decrement, not a different central argument for the contracted bound. Both reproduce the same new uniform defect inequality, the same actual-class restriction transfer, and the exact three required finite decrements. The reconstruction's additional step is a further instance of that very mechanism. Its full-game endpoint and the author's tail endpoint are both express conclusions of the same admitted PMT, with their hypotheses checked separately.

This decision does not use the amendment to declare any two proofs of the same final number equivalent. The decisive evidence is the identical operative intermediate inequality, probability law, transfer identity and finite outputs. The final auxiliary claims themselves remain different. No disputed or unproved author step has been excused because of the alternate route: the author's tail parameters, local graph hypothesis, series comparison and normalization are all independently checked above. Likewise, the reconstruction's extra dimension-eight estimate has its own complete derivation. The stronger auxiliary finite certificate is not added to the contracted theorem or assigned a separate promotion.

## 6. Limits of this verdict

No mathematical mismatch, missing operative hypothesis, unsupported admission or central-mechanism substitution was found in these exact bytes. This is a conditional PASS of correspondence and correctness for the specified theorem, with the explicit final-deduction distinction preserved. It neither validates the provenance claims in unopened historical records nor supplies other gates. The exact target V_2=7/20 remains unresolved by this packet: its missing lower witness and sharp upper-bound resolution are acknowledged limitations, not silently satisfied obligations.

<!-- END SOURCE 17 -->


---

## 18. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md

Source bytes: 6094. SHA-256: 21f48acad6f7671d1e6941481976af11aeae5221b925569f4b649af435474248.

<!-- BEGIN SOURCE 18 -->
# Comparison input and exposure manifest v1

Date: 2026-10-07 UTC.
Root: /workspace/scratch/460af07d77b1/levine_campaign.
Packet: HALF_QUANTIZED_UNIVERSAL_BOUND_v1.

## Assignment and isolation

The parent supplied a fresh isolated comparison assignment naming exactly the fourteen files below, the two exclusive output paths, the equivalence amendment standard, the requirement to check reconstruction correctness and all theorem objects and hypotheses, and an express instruction to adjudicate any different final deduction. The assignment supplied no hidden argument or prior verdict. General tool, policy, environment and time notifications were visible. No campaign conversation history was inherited.

The only repository input reads were two explicit cat commands containing the fourteen allowed paths below. Shell brace expansion enumerated only expressly named files; no directory discovery, wildcard search, directory listing, history, registry or team inspection occurred. A separate sha256sum command hashed those same fourteen paths. These operations were administrative, not mathematical execution.

## Complete input hashes

1. STATEMENT.md
   SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
2. PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md
   SHA-256: bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441
3. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md
   SHA-256: 263ef23e4d3e9fdea5760c4e7a2b72f5eea23921f76026260eca12fa40858b39
4. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md
   SHA-256: bc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669
5. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/BRIEF_v1.md
   SHA-256: 0797bf02fda1794f2195d0fab4b2cac25352712e554b4640f8fe2f9c4148f68b
6. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md
   SHA-256: 0fcac75a9f03a9696dab2ca92f5290125edab0d3da8e406e5ec63d0425c9f329
7. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md
   SHA-256: 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc
8. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md
   SHA-256: cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8
9. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md
   SHA-256: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
10. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md
    SHA-256: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
11. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md
    SHA-256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
12. CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md
    SHA-256: 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83
13. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md
    SHA-256: 1ed9c1e3c6efd4072a8dc492103502df064de813ba4c38659d2ca251302080f0
14. AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
    SHA-256: d28fb8c1834d37b07137f55e603e8ee97f60ca11da614694328a05d0f07c472e

The six actual adjacent hashes match the contract's bindings. Candidate proof, contract and brief hashes match the author manifest's recorded output hashes. Reconstruction bytes match its manifest's recorded output hash. These are administrative matches, not independent validation of historical provenance.

## Full exposure disclosure

The candidate proof, theorem contract, zero-hint brief and author manifest were visible in full, including the author's report of production-brief numerical hints, historical status descriptions and provenance limitations. The production brief itself was not read. The reconstruction and its manifest were visible in full, including its stronger auxiliary dimension-eight certificate and statement that it did not use the PMT tail. This comparator is intentionally proof-informed; it does not claim proof-blind reconstruction.

The six premise files were visible in full: definitions, universal and ancillary conclusions, embedded dependency paths, source references, historical hashes, status words and limitations. Their embedded links and paths were not followed. No source proof, older numerical argument, hostile audit, leakage audit, promotion record, registry, team history or outside-family material was read. The baseline URL was seen as text only; no web access occurred. The user amendment was read in full and governs this verdict.

Exactly E4, HRP, PMT, QJD, R3S and SDA are treated as mathematical admissions, with their authorized inherited closures. The user-supplied background numerical bounds are not treated as premises. All comparator checks and arithmetic were performed by direct mathematical reasoning; there was no calculator, CAS, mathematical program, shell arithmetic, enumeration or numerical search.

A short progress message was sent to the parent reporting reconstruction correctness and the distinct final deduction, with the planned noncentral-difference adjudication. No mathematical input was requested or received from another worker. No delegation occurred.

## Operations and output boundary

Writes were confined to these two authorized paths:

- AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_v1.md
- AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md

No other artifact, source or gate was created or edited. No promotion or candidate-group manifest was created. The two compared arguments belong to this one named packet; the report makes no grouping claim about unseen candidates.

COMPARISON_v1.md SHA-256:
1d18fba2c852eed6a0a0e2d325d581eaad1d8b58216a633adaf62b44671a2667

The report records an exact version-bound conditional PASS, maps the full theorem interface and dependency uses, checks reconstruction correctness and all required outputs, and separately checks and adjudicates the nonidentical final deductions. Its scope is only this comparison gate. This manifest's final hash is reported externally to avoid self-reference.

<!-- END SOURCE 18 -->


---

## 19. CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROOF_v1.md

Source bytes: 15530. SHA-256: 8786164e33d6eb0cceb4ec8ffbec10b5db58f74e0146d7b12f308a3b4e7f0f6d.

<!-- BEGIN SOURCE 19 -->
# Parameterized multiscale transfer: complete proof v1

2026-10-07. Frozen candidate only. No promotion, audit credit, wave credit, numerical local-probability claim, or resolution of the exact game value is asserted.

## 1. Objects and theorem

For an integer d>=1, let V_d=F_2^d with its standard nondegenerate dot product, V_d*=V_d\{0}, q_d=2^d-1, and J_d=V_d* times F_2. A complete partition pi partitions every one of the 2q_d labelled tokens (a,b) into nonempty actual classes. Identifications, including between the two tokens of one label, are unrestricted. On each distinct actual class C put one independent uniform bit E_C in {0,1}. Repeated occurrences of C use the same bit. Write [a,b]_pi for the class of (a,b), and define

T_pi(x,E)=sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi)=E[max_{x in V_d} T_pi(x,E)],
B_d=sup_{complete partitions pi of J_d} A_d(pi)/(2q_d).

Every maximum includes every row x, including zero. A partition is separated if [a,0]_pi differs from [a,1]_pi for every a. This does not prohibit any identifications between different labels. All quantities are bounded: 0<=T_pi<=q_d, so 0<=B_d<=1/2. Although the set of partitions is finite, no attainment argument will be used.

Let S={-1,1}^N with its product sigma-algebra and fair product probability measure, where N={1,2,...}. Let X,Y be independent samples from this law. For deterministic measurable f,g:S->N, with N discrete, define

v(f,g)=P[X_{f(Y)}=Y_{g(X)}=1],
V_2=sup_{all such f,g} v(f,g).

No finite-prefix dependence, bounded output range, or attainment is assumed.

For an integer r>=2 and p in [0,1], define hypothesis L(r,p) as follows. For every finite undirected loopless multigraph whose 2^r-1 edge occurrences are bijectively labelled by F_2^r\{0}, put independent uniform bits on its actual vertices. Declare a label active exactly when the bits at its two endpoints differ. Then, with probability at least p, there exists an odd-cardinality subset of active labels whose vector sum is zero. Parallel edges, disconnected graphs, and isolated vertices are allowed. Edges are occurrences even when they have the same two endpoints. The hypothesis concerns actual vertex bits and does not assert independence of edge activations.

We prove these conclusions:

1. Every complete partition is dominated in A_d by a separated partition, for every d>=1. In particular the supremum defining B_d is unchanged on restricting to separated partitions.
2. V_2<=B_d for every d>=1.
3. Under L(r,p), for every integer d>=max(r,2),

B_d<=B_(d-1)-p/[4(2^r-1)(2^(d-1)-1)^(3/2)].

4. If additionally s>=r is an integer and B_s<=M for a real number M, then for every integer d>=s,

B_d<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2),
V_2<=M-p/[4(2^r-1)] sum_{n=s}^{infinity}(2^n-1)^(-3/2).

The finite sum is zero when d=s. The base inequality is a hypothesis, not a newly asserted numerical estimate. The infinite sum converges. These statements do not assert any specific positive p satisfies L(r,p).

The only imported mathematical interfaces are the weighted range inequality and the arbitrary-law subspace inequality, stated explicitly where used below and supplied separately as unchanged statements. Every other bridge is proved here.

## 2. Domination by separated partitions

Suppose the tokens (a,0),(a,1) have the same class C in a complete partition. Remove just these two tokens from C, discard C if it becomes empty, and give each token its own fresh singleton class. Every other identification is preserved. Sample all old class bits, keeping E_C as an auxiliary even if its class disappears. Let S_0(x) be the contribution of all labels other than a using those old bits. The old maximum is E_C+max_x S_0(x), even if E_C is also used by other labels in S_0.

Let U_0,U_1 be independent fair bits independent of all old bits, for the fresh singleton classes. For every fixed old-bit assignment and every row x,

E_U[max_z(S_0(z)+U_(a dot z))]>=S_0(x)+1/2.

Taking the maximum of the right side over x, and then expectation over the old bits, shows that the new expected maximum is at least E[max_x S_0(x)]+1/2. This is exactly the old expected maximum because E E_C=1/2. No independence between E_C and S_0 is required. The operation repairs this same-label identification and creates no others. Repeating for at most q_d labels proves the claimed domination. Since separated partitions are also complete partitions, both suprema agree.

## 3. Restriction and incidence facts

Fix d>=2. Write V=V_d, q=2^d-1 and k=2^(d-1)-1, so k>0. There are exactly q distinct linear hyperplanes H of V. Indeed every such H is the kernel of a nonzero functional by extending a basis of H; the nondegenerate dot product identifies functionals with vectors t. Over F_2 two nonzero functionals with the same kernel coincide: each is zero on that kernel and one on its complement. Thus H=t-perp is indexed once by t!=0. Each hyperplane has k nonzero vectors. A fixed a!=0 belongs to k hyperplanes because the equation a dot t=0 has 2^(d-1) solutions t, one of which is zero.

Restrict a partition pi to the tokens (H\{0}) times F_2 by intersecting its classes with this set and discarding empty intersections. Each old class has a single intersection, so no actual bit is split; distinct surviving classes inherit independent fair bits. If pi was separated, so is this restriction.

Choose a basis h_1,...,h_(d-1) for H and write a=sum_i alpha_i h_i. Then a dot x=sum_i alpha_i(h_i dot x). The map x -> (h_1 dot x,...,h_(d-1) dot x) from V to F_2^(d-1) is surjective. To prove this, prescribe arbitrary values on the h_i, extend them to a linear functional on a basis of V, and represent that functional by dot product with a vector x. Hence ambient rows repeat but omit none of the rows for a dimension-(d-1) partition after this relabelling. Denoting the expected maximum restricted score by A_H, we have

A_H<=2k B_(d-1).

This bound requires no common maximizing partition and no attainment of B_(d-1).

## 4. From the local graph hypothesis to a deletion expectation

Assume L(r,p), with d>=r>=2, and fix a separated partition pi. Regard its actual classes as vertices and its label a as an edge occurrence from [a,0]_pi to [a,1]_pi. This is a loopless graph, possibly with parallel edges. Let

A={a in V*: E_[a,0]_pi != E_[a,1]_pi},
tau(A)=min_{t in V*}|A intersect t-perp|.

This is a random subset on a finite bit probability space; all its membership events are measurable. For any r-dimensional subspace U of V, retain only the edge occurrences labelled by U\{0}, and any actual vertices they use. Bits at those retained actual vertices are still independent fair bits. A linear isomorphism F_2^r -> U bijectively transfers the labels, preserving cardinalities and zero sums. Applying L(r,p) gives

P(there exists B subset of A intersect U with |B| odd and sum_{b in B} b=0)>=p.

This holds separately for every U; no common choice of B or independence between subspaces is required.

The imported arbitrary-law subspace inequality states: for integers d>=r>=2, any measurable random subset A of F_2^d\{0} on any probability space, and p in [0,1], these probability inequalities for every r-dimensional U imply

E[min_{t!=0}|A intersect t-perp|]>=p(2^d-1)/(2^r-1).

All of its hypotheses have just been checked. Thus, with m=2^r-1,

E tau(A)>=p q/m.

Since a hyperplane has k nonzero labels, 0<=tau(A)<=k for every outcome. This elementary upper bound will also be used.

## 5. Weighted ranges, expected maxima, and the coefficient

For this separated partition set

C(E)=sum_{a in V*}(E_[a,0]+E_[a,1])/2,
c_a=(E_[a,0]-E_[a,1])/2,
F(x)=sum_{a in V*} c_a(-1)^(a dot x).

Checking the two values of a dot x proves the pointwise identity T_pi(x,E)=C(E)+F(x). The support of c is exactly A, and c_a^2=1/4 for a in A. For each hyperplane H let F_H retain precisely the terms with frequencies in H. For a real function G on V, let range(G)=max_{x in V}G(x)-min_{x in V}G(x), with both extrema over all ambient rows. Define

R=sum_H range(F_H)-k range(F).

The imported weighted range inequality states: for any d>=2, any A subset of V\{0}, and arbitrary real coefficients c_a, including zero coefficients, the above full-ambient-row functions satisfy

sum_H range(F_H)-(2^(d-1)-1)range(F)
>=2 sqrt(min_{t!=0} sum_{a in A intersect t-perp}c_a^2).

It includes A empty and identically zero functions. Applying it to each bit outcome yields R>=sqrt(tau(A)). Since 0<=tau<=k and k>0, sqrt(tau)>=tau/sqrt(k): for tau>0 this is equivalent to sqrt(tau)<=sqrt(k), and for tau=0 it is equality. Consequently

E R>=p q/[m sqrt(k)].

The simultaneous complementation of all actual class bits preserves their joint law, negates every c_a, and hence negates F and every F_H. Therefore E[min F]=-E[max F] and E[range(F)]=2E[max F]. All expectations exist because there are finitely many bounded summands. Each class bit has mean 1/2 regardless of its reuse, so E C=q/2. This proves

A_d(pi)=q/2+(E range(F))/2.

The same reasoning on a hyperplane restriction gives

A_H=k/2+(E range(F_H))/2.

Subtracting k times the first identity from the sum of the q restriction identities cancels the constants and gives exactly

sum_H A_H-k A_d(pi)=(E R)/2.

Using Section 3 and the defect estimate,

k A_d(pi)<=q(2k B_(d-1))-p q/[2m sqrt(k)].

Division by 2qk, which is positive, yields

A_d(pi)/(2q)<=B_(d-1)-p/[4m k^(3/2)].

This holds uniformly over all separated pi. Taking their supremum and using Section 2 proves the claimed recurrence. In particular the four in the denominator results from halving the range defect and then normalizing by 2q; there is no additional lost factor. The assumptions needed here are exactly d>=r and d>=2, equivalently d>=max(r,2).

## 6. Exact transfer to the full measurable infinite game

Fix any d>=1 and any deterministic measurable f,g:S->N. Write V=V_d and q=2^d-1. On an auxiliary product space choose independent uniform V-valued vectors Z_1,Z_2,..., independently of an infinite fair-sign sequence Y. For each of the finitely many tokens (a,b) in J_d define an entire infinite sequence and an index by

X_i^(a,b)=(-1)^(a dot Z_i+b), i in N,
J_(a,b)=g(X^(a,b)).

For a!=0 the functional a dot Z_i is fair: toggling a coordinate where a has entry one interchanges its two values. Independence of Z_i across i makes the signs independent across coordinates for each fixed token. Thus X^(a,b) has the fair product law; equality of its finite cylinder probabilities identifies this law on the product sigma-algebra. Each such sequence is independent of Y. No independence among token sequences is asserted or needed.

For fixed Z, equality among the natural numbers J_(a,b) defines a complete partition pi(Z) of J_d. Its actual classes correspond to distinct used indices, which need not be bounded uniformly in Z. Conditional on this fixed Z, the bits (1+Y_j)/2 at those distinct indices are independent fair bits. This is exactly the actual-class bit law in the definition of A_d, preserving all coincidences and same-label identifications.

For each Z,Y put i=f(Y) and x=Z_i. Since X_i^(a,b)=1 exactly when b=a dot x, the following pointwise identity and inequality hold:

sum_{a!=0,b in F_2} 1{X_(f(Y))^(a,b)=1}1{Y_(J_(a,b))=1}
=sum_{a!=0}(1+Y_(J_(a,a dot x)))/2
<=max_{z in V} sum_{a!=0}(1+Y_(J_(a,a dot z)))/2.

The selected row may depend on Y, but is included in the pointwise full-row maximum. For fixed Z the expectation of the right side over Y is A_d(pi(Z))<=2q B_d. Integrating over Z preserves this bound. Each of the 2q left-hand summands has expectation v(f,g), by its token sequence's fair product law and independence of Y. It follows that 2q v(f,g)<=2q B_d and hence v(f,g)<=B_d.

Here all compositions and integrations are legitimate for arbitrary measurable strategies. Coordinatewise measurability gives measurable maps Z->X^(a,b) into S. Composing with g gives measurable N-valued J_(a,b). Equality tests on the finite collection of such indices make pi(Z) a measurable finite-state map. Evaluation at a random natural-number index is measurable: events about the selected sign are countable unions over the selected index of coordinate events intersected with index events. A maximum over V is a finite maximum of measurable functions. The integrands are bounded, permitting iterated integration on this product probability space. No conditional law on a null singleton is needed: the preceding fixed-Z expectation is the integral of a measurable section in Y.

Because f,g were arbitrary, taking the supremum over all such pairs proves V_2<=B_d. This proof applies for every d>=1 independently of L(r,p). It neither approximates strategies nor exchanges a supremum with a limit, and it never assumes that V_2 or B_d is attained.

## 7. Telescoping and the convergent infinite bound

Suppose L(r,p) and B_s<=M, where s>=r>=2 are integers and M is real. For d=s the asserted finite inequality is just the base assumption. For d>s apply the recurrence at j=s+1,...,d and add the inequalities. Intermediate B_j cancel, giving

B_d<=B_s-p/[4(2^r-1)] sum_{j=s+1}^d (2^(j-1)-1)^(-3/2)
<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2).

All recurrence dimensions satisfy its hypotheses. The recurrence at d=r is valid in its own right and bounds B_r using B_(r-1); the base-at-s corollary does not need to use that endpoint.

For every n>=1, 2^n-1>=2^(n-1) and sqrt(2^n-1)>=1, so

0<(2^n-1)^(-3/2)<=2^(1-n).

The geometric series on the right converges, establishing convergence of the claimed tail. Put c=p/[4(2^r-1)]>=0 and S_s=sum_{n=s}^infinity(2^n-1)^(-3/2). For every finite d>=s, Section 6 and the finite bound give V_2<=M-c sum_{n=s}^{d-1}(2^n-1)^(-3/2). These right-hand sides converge to M-c S_s. If V_2 exceeded that limit, convergence would place a sufficiently late finite right-hand side strictly below V_2, a contradiction. This proves the infinite-game bound, without any optimizer or limit strategy.

## 8. Boundary checks and logical scope

At p=0, the local hypothesis is automatic and the same argument gives B_d<=B_(d-1) for every d>=r>=2. In particular choosing r=2 gives unconditional monotonicity for all d>=2. The tail multiplier is zero, so the infinite conclusion is simply V_2<=M; no division by p was used.

At r=2, the three nonzero vectors of F_2^2 have only one odd-cardinality zero-sum subset: all three. A singleton cannot sum to zero, and there are only three labels. Consider a triangle on three distinct actual vertices with its edges bijectively labelled by those vectors. It is impossible for a binary vertex assignment to cut all three edges: after crossing three edges the bit would be its opposite. Thus the event has probability zero. Consequently L(2,p) implies p=0. The theorem includes r=2 correctly, and its positive-p implications at r=2 are vacuous rather than asserted probability improvements.

At d=2 the quantity k is one, so all divisions and square roots above are defined and restriction leads to the defined B_1. The transfer and separation assertions also hold at d=1, where no recurrence is claimed. At d=s the finite sum is empty. Values p=1 and any other p in [0,1] are covered only when the stated universal graph hypothesis holds; the proof makes no unsupported existence assertion for them. A real M enters solely through the exact all-partition inequality B_s<=M. The theorem provides a reusable conditional upper-bound transfer, not a new numerical probability estimate, an equality classification, a lower-bound witness, or a determination of V_2.

<!-- END SOURCE 19 -->


---

## 20. CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/CONTRACT_v1.md

Source bytes: 4579. SHA-256: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.

<!-- BEGIN SOURCE 20 -->
# Parameterized multiscale transfer: theorem contract v1

2026-10-07. Candidate theorem only; no promotion, wave credit, or exact-target resolution is asserted.

## Definitions

For every integer d>=1 put V_d=F_2^d with its usual dot product, V_d*=V_d\{0}, q_d=2^d-1, and J_d=V_d* times F_2. A complete partition pi partitions all 2q_d tokens (a,b) into nonempty actual classes, without restrictions on class sizes or token identifications. In particular (a,0) and (a,1) may lie in the same class. Each distinct actual class C receives one independent uniform bit E_C in {0,1}; every occurrence of that class uses that same bit. For all x in V_d, including zero, define

T_pi(x,E)=sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi)=E[max_{x in V_d}T_pi(x,E)],
B_d=sup_{complete partitions pi of J_d} A_d(pi)/(2q_d).

The notation [a,b]_pi denotes the actual class of (a,b). A partition is separated when [a,0]_pi != [a,1]_pi for every label a. Identifications between different labels remain unrestricted.

Let S={-1,1}^N have its product sigma-algebra and fair product measure, with N={1,2,...}. Let X,Y be independent samples. Define

v(f,g)=P[X_{f(Y)}=Y_{g(X)}=1],
V_2=sup_{deterministic measurable f,g:S->N}v(f,g),

where N is discrete. Strategies may depend on all coordinates and have unbounded ranges. No supremum is assumed attained.

For an integer r>=2 and p in [0,1], L(r,p) means the following universal graph hypothesis. Take any finite undirected loopless multigraph with exactly 2^r-1 edge occurrences, bijectively labelled by F_2^r\{0}, allowing parallel edges, disconnected components, and isolated vertices. Assign independent uniform bits to its distinct actual vertices. A label is active precisely when its edge has unequal endpoint bits. The probability that there exists an odd-cardinality subset of active labels with vector sum zero in F_2^r is at least p. No edge-activation independence is assumed. L(r,p) is an explicit hypothesis, not a claimed numerical probability theorem.

## Conclusions

For every d>=1 and every complete partition pi of J_d, there exists a separated partition rho of the same token set with A_d(pi)<=A_d(rho). Therefore

B_d=sup_{separated rho} A_d(rho)/(2q_d).

For every d>=1 and every measurable strategy pair in the stated infinite game,

v(f,g)<=V_2<=B_d.

For every integer r>=2 and every real p in [0,1] satisfying L(r,p), and every integer d>=max(r,2),

B_d<=B_(d-1)-p/[4(2^r-1)(2^(d-1)-1)^(3/2)].

For every such r,p, every integer s>=r, and every real M satisfying the exact all-partition base bound B_s<=M, for all integers d>=s,

B_d<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2).

The sum is zero for d=s. Moreover the series below converges and the full measurable infinite game satisfies

V_2<=M-p/[4(2^r-1)] sum_{n=s}^{infinity}(2^n-1)^(-3/2).

The statements include p=0 and r=2. L(2,p) can hold only for p=0. No positive local-probability hypothesis or numerical base bound is asserted here. No equality classification, lower-bound witness, optimality, or proof or refutation of V_2=7/20 is asserted.

## Mathematical interfaces permitted as premises

Only the following two general inequalities are imported. Everything in the conclusions beyond them must be established within the proof.

Weighted range inequality: For every integer d>=2, let V=F_2^d, let A be any subset of V\{0}, including the empty subset, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero. Put F(x)=sum_{a in A}c_a(-1)^(a dot x). For every distinct linear hyperplane H of V put F_H(x)=sum_{a in A intersect H}c_a(-1)^(a dot x). For any real function G on V let range(G)=max_{x in V}G(x)-min_{x in V}G(x). Every range is taken over all of V, including for F_H, and empty sums are zero. Then

sum_H range(F_H)-(2^(d-1)-1)range(F)
>=2 sqrt(min_{t in V\{0}} sum_{a in A, a dot t=0}c_a^2).

This includes identically zero F and imposes no graph or probability hypothesis.

Arbitrary-law subspace inequality: For integers d>=r>=2, let V=F_2^d and V*=V\{0}. Let A be a random subset of V* on any probability space, with each event {a in A} measurable. For p in [0,1], suppose every r-dimensional linear subspace U of V satisfies

P(there exists B subset of A intersect U with |B| odd and sum_{b in B} b=0)>=p.

For t!=0 put t-perp={a in V:a dot t=0}, and define tau(A)=min_{t in V*}|A intersect t-perp|. Then

E tau(A)>=p(2^d-1)/(2^r-1).

There is no additional independence, uniformity, finite-probability-space, graph, coefficient-sign, or common-subset hypothesis. This interface asserts only its displayed auxiliary inequality.

<!-- END SOURCE 20 -->


---

## 21. CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTED_STATEMENT_v1.md

Source bytes: 4579. SHA-256: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.

<!-- BEGIN SOURCE 21 -->
# Parameterized multiscale transfer: theorem contract v1

2026-10-07. Candidate theorem only; no promotion, wave credit, or exact-target resolution is asserted.

## Definitions

For every integer d>=1 put V_d=F_2^d with its usual dot product, V_d*=V_d\{0}, q_d=2^d-1, and J_d=V_d* times F_2. A complete partition pi partitions all 2q_d tokens (a,b) into nonempty actual classes, without restrictions on class sizes or token identifications. In particular (a,0) and (a,1) may lie in the same class. Each distinct actual class C receives one independent uniform bit E_C in {0,1}; every occurrence of that class uses that same bit. For all x in V_d, including zero, define

T_pi(x,E)=sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi)=E[max_{x in V_d}T_pi(x,E)],
B_d=sup_{complete partitions pi of J_d} A_d(pi)/(2q_d).

The notation [a,b]_pi denotes the actual class of (a,b). A partition is separated when [a,0]_pi != [a,1]_pi for every label a. Identifications between different labels remain unrestricted.

Let S={-1,1}^N have its product sigma-algebra and fair product measure, with N={1,2,...}. Let X,Y be independent samples. Define

v(f,g)=P[X_{f(Y)}=Y_{g(X)}=1],
V_2=sup_{deterministic measurable f,g:S->N}v(f,g),

where N is discrete. Strategies may depend on all coordinates and have unbounded ranges. No supremum is assumed attained.

For an integer r>=2 and p in [0,1], L(r,p) means the following universal graph hypothesis. Take any finite undirected loopless multigraph with exactly 2^r-1 edge occurrences, bijectively labelled by F_2^r\{0}, allowing parallel edges, disconnected components, and isolated vertices. Assign independent uniform bits to its distinct actual vertices. A label is active precisely when its edge has unequal endpoint bits. The probability that there exists an odd-cardinality subset of active labels with vector sum zero in F_2^r is at least p. No edge-activation independence is assumed. L(r,p) is an explicit hypothesis, not a claimed numerical probability theorem.

## Conclusions

For every d>=1 and every complete partition pi of J_d, there exists a separated partition rho of the same token set with A_d(pi)<=A_d(rho). Therefore

B_d=sup_{separated rho} A_d(rho)/(2q_d).

For every d>=1 and every measurable strategy pair in the stated infinite game,

v(f,g)<=V_2<=B_d.

For every integer r>=2 and every real p in [0,1] satisfying L(r,p), and every integer d>=max(r,2),

B_d<=B_(d-1)-p/[4(2^r-1)(2^(d-1)-1)^(3/2)].

For every such r,p, every integer s>=r, and every real M satisfying the exact all-partition base bound B_s<=M, for all integers d>=s,

B_d<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2).

The sum is zero for d=s. Moreover the series below converges and the full measurable infinite game satisfies

V_2<=M-p/[4(2^r-1)] sum_{n=s}^{infinity}(2^n-1)^(-3/2).

The statements include p=0 and r=2. L(2,p) can hold only for p=0. No positive local-probability hypothesis or numerical base bound is asserted here. No equality classification, lower-bound witness, optimality, or proof or refutation of V_2=7/20 is asserted.

## Mathematical interfaces permitted as premises

Only the following two general inequalities are imported. Everything in the conclusions beyond them must be established within the proof.

Weighted range inequality: For every integer d>=2, let V=F_2^d, let A be any subset of V\{0}, including the empty subset, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero. Put F(x)=sum_{a in A}c_a(-1)^(a dot x). For every distinct linear hyperplane H of V put F_H(x)=sum_{a in A intersect H}c_a(-1)^(a dot x). For any real function G on V let range(G)=max_{x in V}G(x)-min_{x in V}G(x). Every range is taken over all of V, including for F_H, and empty sums are zero. Then

sum_H range(F_H)-(2^(d-1)-1)range(F)
>=2 sqrt(min_{t in V\{0}} sum_{a in A, a dot t=0}c_a^2).

This includes identically zero F and imposes no graph or probability hypothesis.

Arbitrary-law subspace inequality: For integers d>=r>=2, let V=F_2^d and V*=V\{0}. Let A be a random subset of V* on any probability space, with each event {a in A} measurable. For p in [0,1], suppose every r-dimensional linear subspace U of V satisfies

P(there exists B subset of A intersect U with |B| odd and sum_{b in B} b=0)>=p.

For t!=0 put t-perp={a in V:a dot t=0}, and define tau(A)=min_{t in V*}|A intersect t-perp|. Then

E tau(A)>=p(2^d-1)/(2^r-1).

There is no additional independence, uniformity, finite-probability-space, graph, coefficient-sign, or common-subset hypothesis. This interface asserts only its displayed auxiliary inequality.

<!-- END SOURCE 21 -->


---

## 22. CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/SDA001_STATEMENT_v1.md

Source bytes: 1104. SHA-256: 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83.

<!-- BEGIN SOURCE 22 -->
# Arbitrary-law subspace theorem

Let d and r be integers satisfying d >= r >= 2. Let V = F_2^d, let V* = V \ {0}, and let t · a = sum_i t_i a_i denote the standard pairing over F_2. For nonzero t in V, define t-perp = {a in V : t · a = 0}.

Let (Omega, F, P) be an arbitrary probability space, and let A assign a subset of V* to every omega in Omega. Assume that for each a in V* the event {omega : a in A(omega)} belongs to F. Let p in [0,1]. Suppose that for every r-dimensional linear subspace U of V,

    P(there exists B subset of A intersect U
      with |B| odd and sum_{b in B} b = 0 in V) >= p.

Define

    tau(A) = min_{t in V*} |A intersect t-perp|.

The conclusion is

    E[tau(A)] >= p (2^d - 1)/(2^r - 1).

The theorem concerns all such d, r, p, probability spaces, and random subsets A. No independence, uniform distribution, finite probability-space assumption, graph structure, coefficient-sign assumption, or common choice of the subset B across different subspaces is imposed. The conclusion is only this auxiliary inequality; it asserts no game value or consequence for a game.

<!-- END SOURCE 22 -->


---

## 23. CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/WRA001_STATEMENT_v1.md

Source bytes: 794. SHA-256: f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc.

<!-- BEGIN SOURCE 23 -->
# Weighted range amplification theorem

For every integer d >= 2, let V = F_2^d with its usual dot product. Let A be any subset of V \ {0}, including A empty, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero coefficients. Define

F(x) = sum_{a in A} c_a (-1)^{a dot x},  x in V.

Let H range over all distinct linear hyperplanes of V and define

F_H(x) = sum_{a in A intersect H} c_a (-1)^{a dot x},  x in V.

For every real function G on V define range(G) = max_{x in V} G(x) - min_{x in V} G(x). All ranges, including range(F_H), are over V, and empty sums are zero. Then

sum_H range(F_H) - (2^{d-1} - 1) range(F)
    >= 2 sqrt(min_{t in V \ {0}} sum_{a in A, a dot t = 0} c_a^2).

The statement includes identically zero F. There are no graph or probability hypotheses.

<!-- END SOURCE 23 -->


---

## 24. AUDITS/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTION_v1.md

Source bytes: 2010. SHA-256: 8ff2b424cefbbf1ac5566341aab0ca2e0fe5d6386ae5dea88471901fc50513bc.

<!-- BEGIN SOURCE 24 -->
# PMT001 v1 promotion

2026-10-07 22:28 UTC. Status: promoted. Exactproof8786164e33d6eb0cceb4ec8ffbec10b5db58f74e0146d7b12f308a3b4e7f0f6d; contract0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2; brief5c5f91e43699ed3ad5f4020f3d22db83a8e3ea60835ac69c5b570300f2bb01fb; author387d2f0786bee4aa84bda44787dc7e6c4bd010c4aa09a162273cb62e0afa0cbb. Solepromotedmathematicalpremises WRA001/SDA001, copiedinterfacehashes f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc and69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83.

Fullcadence: leakagePASS3f229a3a1e798b420b7c4a7d8eacc86f320e18c55c02a9fe587c54870a832fd5; hostilePASS2c79bf6e70145a007ce2963d4c6cc6b0389bd3e7df7932044fbdfe459e33f9e0 andmanifestc3e71303c1f09e3583a5caa1dc673810b1ea9f19cfc9f3a9e1e5ebf44087fbc7; completeblindreconstruction76b8c2265aff7e4fe90520602f2530d7ffdde17ac755d18af4d66874c3f0f1f6 andmanifest093659bcf32831fa3a3589ae73cca10e9a98b97782c33a739f6c1c1b81396a61; comparisonPASSa4b52a839248ea9aea046753d8827a664385fc1a26fb90c3ad52199fded10d01 andmanifestc99e336d38a205b6815e3e8841f77e17955a9da8893cd00230207bb62f3d671d.

Root fullyreadcandidate, contract, brief, author, everygateandmanifest; rehashedexactbytes. Currentchecklist r6 hash4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd matcheshostile, nonewitems. Comparison explicitlychecksidenticalfullmeasurablecoupling, separation, conditionalgraphhypothesis, restrictedrowcoverage, normalization, allendpointsandnonattainment.

Theexactversionbecameverifier-backed andisrecordedP0031. AllpartitiondominationbyseparatedpartitionsandV2<=B_d everyd>=1 areunconditional. Parameterizedrecurrenceandtail conclusionsretainliteralL(r,p)andbaseB_s<=M hypotheses. No positivep, numericalM, improvednumericboundorS0001resolutionisassertedbythisentry. No mathematicalexecution oroutsidefamily/humanaudit; highestlabelpromoted. This removes repeatedscope/transferobligationsforfuture modular numericalproofs, not their missingnumericpremises.

<!-- END SOURCE 24 -->


---

## 25. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROOF_v1.md

Source bytes: 14716. SHA-256: 5e4c9632b409b136bdd2c646cd00d47545e005ac52e10a8dda05a4703a1c31fe.

<!-- BEGIN SOURCE 25 -->
# Quantized joint range defect: complete candidate proof v1

Status: candidate only, 2026-10-07. This document claims neither verification nor promotion. The theorem is auxiliary and makes no assertion about a game value or an all-low branch.

## 1. Authorized premises and conventions

The only imported mathematical results are the exact four statement copies in DEPENDENCIES:

- WEIGHTED_RANGE_AMPLIFICATION_PROMOTED_STATEMENT_v1.md (WRA).
- SUBSPACE_DELETION_AVERAGING_PROMOTED_STATEMENT_v1.md (SDA).
- RANK_THREE_SHARP_DELETION_PROMOTED_STATEMENT_v1.md (R3).
- RANK_FOUR_SOURCE_COMBINATION_PROMOTED_STATEMENT_v1.md (R4).

These are used as explicitly authorized premises, including R4 despite the historical candidate-status language preserved in its exact copy. No further dependencies named inside those statements are imported or inspected. The root candidate note is source guidance, not a premise. STATEMENT.md supplies campaign scope, not a mathematical estimate used below.

Fix an integer d >= 4, write V = F_2^d and V* = V minus {0}, and set q = 2^d - 1 and k = 2^(d-1) - 1. All vector sums and dot products are over F_2. A graph here has a finite vertex set B and q distinguishable edge objects E, each joining two distinct vertices. Parallel edges, isolated vertices, and disconnected components are allowed. Fix a bijection ell: E -> V*. Give each edge a fixed orientation (u_e,v_e); orientations are arbitrary and are chosen independently of the random bits in the sense that they are deterministic model data.

The probability space is {0,1}^B with its uniform product law. Its coordinate bits epsilon_b, b in B, are independent and fair. Bits are interpreted as ordinary integers when taking differences of bits, and as elements of F_2 when discussing their parity. For a = ell(e), define

    c_a(epsilon) = (epsilon_{u_e} - epsilon_{v_e})/2,
    chi_a(x) = (-1)^(a dot x),                 x in V,
    F_epsilon(x) = sum_{a in V*} c_a(epsilon) chi_a(x).

Thus c_a belongs to {0,1/2,-1/2}. Define the oriented incidence row of a vertex b to be the real-valued function

    f_b(x) = (1/2) [sum_{e: u_e=b} chi_{ell(e)}(x)
                         - sum_{e: v_e=b} chi_{ell(e)}(x)].

Edge occurrences, including parallel ones, are counted separately. Then F_epsilon = sum_b epsilon_b f_b. This definition specifies the vertex rows if the function is regarded as a row sum. An evaluation row is simply an index x in V; every range below is over all such x, with no restriction on epsilon.

Let H range over all distinct linear hyperplanes of V, that is, codimension-one linear subspaces. For t in V*, write t-perp = {a in V: a dot t = 0}. Each hyperplane is t-perp for a unique nonzero t. To see this, a hyperplane admits a basis extended by one vector to a basis of V; the linear functional zero on its basis and one on the added vector has that hyperplane as kernel. A functional is represented by dot product with the vector of its values on the standard coordinate basis. Over F_2 two nonzero functionals with the same kernel coincide, since both have value one outside that kernel. There are consequently q distinct hyperplanes, each with 2^(d-1) vectors and exactly k nonzero vectors.

Set

    F_{epsilon,H}(x) = sum_{a in H minus {0}} c_a(epsilon) chi_a(x),
    range(G) = max_{x in V} G(x) - min_{x in V} G(x),
    R(epsilon) = sum_H range(F_{epsilon,H}) - k range(F_epsilon),
    A(epsilon) = {ell(e): epsilon_{u_e} != epsilon_{v_e}},
    tau(epsilon) = min_{t in V*} |A(epsilon) intersect t-perp|.

Empty sums are zero. All sets and sample spaces are finite, so every statistic is measurable and every expectation exists. In particular tau is an integer in [0,k]. Define I(epsilon) to be 1 when tau(epsilon)>0 and 0 otherwise.

For every integer m >= 2 define

    alpha_m = min_{integers j with 2 <= j <= m}
                  (ceil(sqrt(j)) - 1)/(j - 1).

Here sqrt is the nonnegative real square root, and ceil is the least integer greater than or equal to its argument. The definition is a minimum of a finite nonempty set with positive denominators. The theorem uses m=k, which is at least 7.

## 2. Quantization and the pointwise inequality

For each fixed bit assignment and x,y in V, each character difference chi_a(x)-chi_a(y) belongs to {0,2,-2}. Since c_a is 0 or plus or minus 1/2, each product c_a(chi_a(x)-chi_a(y)) is an integer. Summation proves that F_epsilon(x)-F_epsilon(y) is an integer. The identical argument after restricting the summation proves this for every F_{epsilon,H}. Maxima and minima are attained on finite V, so all the ranges appearing in R are nonnegative integers. Because k is an integer, R itself is an integer. This does not assume that the individual values of F are integers; they need not be.

Apply WRA in dimension d with its coefficient-index set V* and the displayed coefficients. Zero coefficients are permitted by that premise. For every nonzero t,

    sum_{a in V*, a dot t=0} c_a^2
        = |A(epsilon) intersect t-perp|/4.

The coefficient-square minimum is therefore tau/4. The hyperplanes and ranges in WRA are precisely the ones defined above. Its conclusion gives

    R >= 2 sqrt(tau/4) = sqrt(tau).

The integrality just proved yields R >= ceil(sqrt(tau)). In particular R >= 0, including assignments with empty A or identically zero F.

For every m >= 2 and admissible j, the numerator in the definition of alpha_m is positive. Also sqrt(j) <= j for integer j >= 1, so ceil(sqrt(j)) <= j. Each quotient is thus in (0,1], and hence 0 < alpha_m <= 1. This includes m=2, when alpha_2=1.

If tau=0, R >= 0 = alpha_k tau + (1-alpha_k)I. If tau=1, R >= 1 = alpha_k tau + (1-alpha_k)I. If 2 <= tau <= k, the defining minimum gives

    alpha_k <= (ceil(sqrt(tau))-1)/(tau-1),

and multiplication by the strictly positive denominator gives

    ceil(sqrt(tau)) >= 1 + alpha_k(tau-1)
                          = alpha_k tau + (1-alpha_k)I.

Consequently, for every bit assignment,

    R >= ceil(sqrt(tau))
      >= alpha_k tau + (1-alpha_k) 1_{tau>0}.             (1)

Every possible boundary value of tau has been covered.

## 3. Odd relations and the parity-functional equivalence

We prove the required equivalence for any subset D of V*, without a probabilistic hypothesis:

    min_{t in V*} |D intersect t-perp| = 0
      if and only if D contains no odd-cardinality subset with vector sum zero. (2)

If the minimum is zero, choose nonzero t realizing it. Each a in D then has a dot t = 1. If S is an odd-cardinality subset of D, then (sum_{a in S} a) dot t = 1, so its sum cannot be zero.

Conversely suppose that D has no odd-cardinality zero-sum subset. If D is empty, choose any nonzero t (possible since d>=4), and the minimum is zero. This empty-set case is essential because a zero functional by itself would not be an allowed minimizing t.

For nonempty D let W be its linear span. For w in W choose a representation w=sum_{a in D} lambda_a a with lambda_a in F_2 and define L(w)=sum_{a in D} lambda_a in F_2. If two representations give w, their coefficientwise difference gives a zero-sum subset of D. By the assumption this subset has even size, so the two parities agree. Thus L is well-defined. Adding representations shows L(w+w')=L(w)+L(w'), and L(0)=0, so L is linear. Moreover L(a)=1 for every a in D, making L nonzero.

Choose a basis of W and extend it to a basis of V by successively adjoining vectors outside the current span until the span is V. Extend L to a functional on V by prescribing zero on the additional basis vectors. A vector t whose i-th coordinate is the value of the extended functional on the i-th standard coordinate vector satisfies L_extended(v)=v dot t for all v. Since this functional takes value one on every element of nonempty D, t is nonzero. Hence every a in D has a dot t=1 and D intersect t-perp is empty. This proves (2).

In particular tau>0 holds exactly when A contains an odd zero-sum subset. It is also equivalent to A being contained in none of the affine level sets {a in V: a dot t=1}, t nonzero. Both equivalences include empty A with the correct false value for tau>0.

## 4. Restriction preserves the exact graph and probability model

Let r be 3 or 4, and let U be any r-dimensional linear subspace of V. Keep all original vertices B, all original independent fair bits, and exactly the edge objects whose labels lie in U minus {0}. There are precisely 2^r-1 such edges. The resulting graph remains finite and loopless; its possible parallel edges, isolated vertices, and disconnected components are permitted by R3 and R4. Its orientations may be retained unchanged.

Choose any linear isomorphism T: F_2^r -> U and label the retained edge of ambient label a by T^(-1)a. This is a bijection onto F_2^r minus {0}. On the same original sample space, its active-label set is exactly

    A_U' = T^(-1)(A intersect U).

In particular, no new edge bits, independence between edges, conditioning, or change of vertex-bit law has been introduced. Since T is injective and linear, a subset of A_U' has odd size and sum zero if and only if the corresponding subset of A intersect U does. These are equal events on the original product space, not merely distributions with an asserted resemblance.

For completeness the pairing and range conventions also match intrinsic coordinates, even though we will use only the odd-relation conclusions of R3 and R4. Write T as a d-by-r matrix in standard bases. For y in F_2^r and x in V,

    (Ty) dot x = y dot (T^transpose x).

The map x -> T^transpose x onto F_2^r is surjective: any functional on U extends to V by the basis-extension construction already given, and all such extensions are represented by ambient dot products. Thus the intrinsic restricted function with frequencies y takes exactly the same set of values as the ambient restricted function with frequencies Ty, so their ranges agree. A nonzero intrinsic functional on U likewise has an ambient extension, and its kernel in U is the corresponding intrinsic hyperplane. No replacement of the intrinsic nonzero-functional minimum by the ambient nonzero-functional minimum is made: an ambient functional may vanish on U, which is why those minima must not simply be identified.

## 5. Averaged estimates and assembly

For every 3-dimensional U, apply the odd-relation probability conclusion of R3 to the restricted graph just constructed. The exact event equality gives

    P(A intersect U contains an odd zero-sum subset) >= 3/16.

SDA applies to the original random subset A of V*: its membership events are measurable, d>=3, r=3, and p=3/16 belongs to [0,1]. Its hypothesis has just been verified for every 3-dimensional U under the unchanged law. Hence

    E[tau] >= (3/16) (2^d-1)/(2^3-1) = 3q/112.        (3)

Separately choose any 4-dimensional U, which exists since d>=4. Apply R4 to its restricted graph. Its odd-relation conclusion, under exactly the original vertex-bit law, gives probability at least 3/8 that A intersect U contains an odd zero-sum subset. Such a subset is also a subset of A and its zero sum remains zero in V. By (2) its occurrence forces tau>0. Therefore

    P(tau>0) >= 3/8.                                 (4)

This step uses neither independence among different subspaces nor an averaging or union argument. One fixed U suffices, including U=V when d=4.

Taking expectations of (1), then applying (3) and (4), is legitimate because alpha_k and 1-alpha_k are nonnegative constants. We conclude

    E[R] >= alpha_k (3(2^d-1)/112) + (1-alpha_k)(3/8). (5)

No high-rank one-half probability bound is used.

## 6. Exact small alpha values and constants

We check the finite minima analytically, not by execution. For integers s>=2, the condition (s-1)^2 < j <= s^2 is equivalent to ceil(sqrt(j))=s. On this interval the quotient defining alpha is (s-1)/(j-1). The numerator is positive and fixed, and the denominator strictly increases with j, so the quotient strictly decreases along the interval. Therefore within each nonempty interval truncated by 2<=j<=m it suffices to check its largest integer: a square endpoint or the final m. This argument includes a final m that itself is a square and makes no omission at the lower boundary j=2.

For m=7 the only such endpoints are 4 and 7, giving respectively

    (2-1)/(4-1)=1/3,     (3-1)/(7-1)=2/6=1/3.

Thus alpha_7=1/3.

For m=15 the endpoints are 4, 9, and 15, giving

    1/3,     2/8=1/4,     3/14.

The last is smallest: 3/14<1/4 because 12<14, and 3/14<1/3 because 9<14. Thus alpha_15=3/14.

For m=31 the endpoints are 4, 9, 16, 25, and 31, giving

    1/3,     1/4,     3/15=1/5,     4/24=1/6,     5/30=1/6.

Hence alpha_31=1/6. In particular the endpoint 25 is retained; treating only the last endpoint would not justify the general minimum argument.

Substitution into (5) now gives the following exact checks.

- d=4: q=15 and k=7. The bound is (1/3)(45/112)+(2/3)(3/8) = 15/112+1/4 = 43/112.
- d=5: q=31 and k=15. The bound is (3/14)(93/112)+(11/14)(3/8) = 279/1568+33/112 = (279+462)/1568 = 741/1568.
- d=6: q=63 and k=31. The bound is (1/6)(189/112)+(5/6)(3/8) = 189/672+5/16 = 9/32+10/32 = 19/32.

All parameters of the requested universal formula and all three explicit constants have now been proved from the four authorized premises.

## 7. Boundary and scope audit

The proof allows arbitrary deterministic edge orientations and all graph degeneracies permitted in the contract. It does not assume independent edge activations, connectedness, a bounded number of vertices, or nonzero coefficients. The all-equal-bit assignment gives A empty, tau=0, F=0, and R=0, consistently with every pointwise statement. Hyperplane ranges are always over the full V. The use of three-dimensional restrictions is valid already at d=4, and a four-dimensional restriction exists at that boundary. The finite alpha minimum has no zero denominator; its only required domain is integers m>=2.

No mathematical defect in the requested auxiliary formula was found. A notational ambiguity in the source guidance is resolved explicitly by using integer-valued bits 0 and 1; replacing them by signs without adjusting the coefficient normalization would describe a different statistic. The absent campaign-root source-note path was a no-content path-resolution incident, corrected by the parent's explicit exact-path instruction. Neither issue supplies an additional premise.

Prospective applications to rank-four partitions, all-low scores, sharp high-rank half bounds, measurable strategy transfer, or the game target are outside this theorem. None is claimed or proved here, and none is imported into the argument. The candidate remains subject to independent review and promotion.

<!-- END SOURCE 25 -->


---

## 26. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/CONTRACT_v1.md

Source bytes: 2341. SHA-256: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.

<!-- BEGIN SOURCE 26 -->
# Quantized joint range defect: theorem contract v1

Let d >= 4 be an integer, V = F_2^d with its standard dot product, V* = V minus {0}, q = 2^d - 1, and k = 2^(d-1) - 1. Let G be any finite loopless multigraph with vertex set B and exactly q distinguishable edge objects E. Parallel edges, isolated vertices, and disconnected components are allowed. Fix a bijection ell: E -> V* and an arbitrary fixed orientation (u_e,v_e) of each edge, with u_e != v_e.

Assign independent uniform bits epsilon_b in {0,1} to all vertices b in B. Interpret these bits as ordinary integers when defining, for a=ell(e),

    c_a(epsilon) = (epsilon_{u_e} - epsilon_{v_e})/2,
    chi_a(x) = (-1)^(a dot x),                         x in V,
    F_epsilon(x) = sum_{a in V*} c_a(epsilon) chi_a(x).

The vertex incidence row is

    f_b(x) = (1/2) [sum_{e: u_e=b} chi_{ell(e)}(x)
                         - sum_{e: v_e=b} chi_{ell(e)}(x)],

so that F_epsilon = sum_b epsilon_b f_b. An evaluation row means an index x in V. All sums count edge objects individually and empty sums are zero.

Let H range over all distinct codimension-one linear subspaces of V. Define

    F_{epsilon,H}(x) = sum_{a in H minus {0}} c_a(epsilon) chi_a(x),
    range(G) = max_{x in V} G(x) - min_{x in V} G(x),
    R(epsilon) = sum_H range(F_{epsilon,H}) - k range(F_epsilon),
    A(epsilon) = {ell(e): epsilon_{u_e} != epsilon_{v_e}},
    t-perp = {a in V: a dot t = 0},                    t in V*,
    tau(epsilon) = min_{t in V*} |A(epsilon) intersect t-perp|.

All ranges, including those of F_{epsilon,H}, are over the full set V. For every integer m >= 2 define

    alpha_m = min_{integers j with 2 <= j <= m}
                  (ceil(sqrt(j)) - 1)/(j - 1),

where sqrt is the nonnegative real square root and ceil is the least integer greater than or equal to its argument. Let 1_{tau>0} denote the indicator of the event tau>0.

Then for every bit assignment,

    R(epsilon) >= ceil(sqrt(tau(epsilon)))
        >= alpha_k tau(epsilon) + (1-alpha_k) 1_{tau(epsilon)>0}.

Moreover, for expectation with respect to the original independent fair vertex bits,

    E[R] >= alpha_k (3(2^d - 1)/112) + (1-alpha_k)(3/8).

The exact values alpha_7=1/3, alpha_15=3/14, and alpha_31=1/6 hold. In particular,

    d=4: E[R] >= 43/112,
    d=5: E[R] >= 741/1568,
    d=6: E[R] >= 19/32.

<!-- END SOURCE 26 -->


---

## 27. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/RANK_FOUR_SOURCE_COMBINATION_PROMOTED_STATEMENT_v1.md

Source bytes: 2091. SHA-256: 6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334.

<!-- BEGIN SOURCE 27 -->
# Rank-four source combination: theorem contract v1

Status: candidate only. This contract makes no verification or promotion claim.

Let V = F_2^4, with addition and the standard dot product over F_2. Let G = (B,E) be any finite loopless multigraph with exactly fifteen edge objects. The vertex set B may contain isolated vertices, G need not be connected, and distinct edge objects may have the same unordered endpoint pair. Let ell: E -> V \ {0} be any bijection. Each edge may also be given either orientation, without restriction.

Assign independent uniform bits epsilon_b in F_2 to all original vertices b in B. For each edge object e with distinct endpoints u_e,v_e, call e active when epsilon_{u_e} + epsilon_{v_e} = 1. Define

D(epsilon) = {ell(e): e in E is active}.

An odd zero-sum subset means a subset S of D(epsilon) with odd cardinality and sum_{a in S} a = 0 in V. Then

Pr_epsilon[there exists an odd zero-sum subset of D(epsilon)] >= 3/8.

In addition, for every bit assignment epsilon, the existence of such a subset is equivalent to D(epsilon) being contained in none of the sets

Q_z = {a in V: a dot z = 1}, for z in V \ {0}.

Consequently,

Pr_epsilon[for every nonzero z in V, D(epsilon) is not a subset of Q_z] >= 3/8.

Both probabilities are under the independent fair bits on all original vertices, with no conditioning or replacement probability model. Empty D(epsilon) does not satisfy either event. All assertions hold for every graph and bijection specified above, including every choice of orientations and every number of unused vertices.

Authorized mathematical premises are exactly the six unchanged contracts copied into DEPENDENCIES: INC_SINGLE_DOUBLE_v1, INC_DENSE_SUPPORT_v1, INC_SPARSE_SHORT_CYCLES_v1, INC_RANK_NINE_TREE_v1, INC_CLIQUE_BOUND_v1, and INC_CLIQUE_PROBABILITY_v1. Their use is authorized by EVIDENCE/GRAPH_SOURCE_ADMISSION/ADMISSION_v1.md and the parent's P0026 premise authorization. Their historical candidate headers are preserved and do not replace that explicit admission. No other inherited mathematical statement is a premise.

<!-- END SOURCE 27 -->


---

## 28. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/RANK_THREE_SHARP_DELETION_PROMOTED_STATEMENT_v1.md

Source bytes: 999. SHA-256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.

<!-- BEGIN SOURCE 28 -->
# Frozen theorem contract v1

Let G be any finite loopless undirected graph with exactly seven distinguishable edge occurrences, allowing parallel edges, disconnected components, and isolated vertices. Bijectionally label its edges by L=F_2^3 \ {0}. Give every vertex an independent fair bit. Let A be the set of labels whose edge endpoints have different bits. Let O be the event that A contains an odd-cardinality subset with vector sum zero. For the usual dot product over F_2, define

tau(A)=min_(t in F_2^3 \ {0}) |{a in A : t dot a=0}|.

The claimed conclusions are

P(O) >= 3/16 and E[tau(A)] >= 3/16.

Both constants are sharp simultaneously: there exists a graph and a label bijection within this same model for which P(O)=E[tau(A)]=3/16.

These conclusions concern exactly the joint law induced by the independent vertex bits, with no independence assumption on different edges. No classification of all equality cases, minimum number of vertices, or infinite-game conclusion is asserted.

<!-- END SOURCE 28 -->


---

## 29. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/SUBSPACE_DELETION_AVERAGING_PROMOTED_STATEMENT_v1.md

Source bytes: 1104. SHA-256: 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83.

<!-- BEGIN SOURCE 29 -->
# Arbitrary-law subspace theorem

Let d and r be integers satisfying d >= r >= 2. Let V = F_2^d, let V* = V \ {0}, and let t · a = sum_i t_i a_i denote the standard pairing over F_2. For nonzero t in V, define t-perp = {a in V : t · a = 0}.

Let (Omega, F, P) be an arbitrary probability space, and let A assign a subset of V* to every omega in Omega. Assume that for each a in V* the event {omega : a in A(omega)} belongs to F. Let p in [0,1]. Suppose that for every r-dimensional linear subspace U of V,

    P(there exists B subset of A intersect U
      with |B| odd and sum_{b in B} b = 0 in V) >= p.

Define

    tau(A) = min_{t in V*} |A intersect t-perp|.

The conclusion is

    E[tau(A)] >= p (2^d - 1)/(2^r - 1).

The theorem concerns all such d, r, p, probability spaces, and random subsets A. No independence, uniform distribution, finite probability-space assumption, graph structure, coefficient-sign assumption, or common choice of the subset B across different subspaces is imposed. The conclusion is only this auxiliary inequality; it asserts no game value or consequence for a game.

<!-- END SOURCE 29 -->


---

## 30. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/WEIGHTED_RANGE_AMPLIFICATION_PROMOTED_STATEMENT_v1.md

Source bytes: 794. SHA-256: f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc.

<!-- BEGIN SOURCE 30 -->
# Weighted range amplification theorem

For every integer d >= 2, let V = F_2^d with its usual dot product. Let A be any subset of V \ {0}, including A empty, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero coefficients. Define

F(x) = sum_{a in A} c_a (-1)^{a dot x},  x in V.

Let H range over all distinct linear hyperplanes of V and define

F_H(x) = sum_{a in A intersect H} c_a (-1)^{a dot x},  x in V.

For every real function G on V define range(G) = max_{x in V} G(x) - min_{x in V} G(x). All ranges, including range(F_H), are over V, and empty sums are zero. Then

sum_H range(F_H) - (2^{d-1} - 1) range(F)
    >= 2 sqrt(min_{t in V \ {0}} sum_{a in A, a dot t = 0} c_a^2).

The statement includes identically zero F. There are no graph or probability hypotheses.

<!-- END SOURCE 30 -->


---

## 31. CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROMOTED_STATEMENT_v1.md

Source bytes: 2341. SHA-256: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.

<!-- BEGIN SOURCE 31 -->
# Quantized joint range defect: theorem contract v1

Let d >= 4 be an integer, V = F_2^d with its standard dot product, V* = V minus {0}, q = 2^d - 1, and k = 2^(d-1) - 1. Let G be any finite loopless multigraph with vertex set B and exactly q distinguishable edge objects E. Parallel edges, isolated vertices, and disconnected components are allowed. Fix a bijection ell: E -> V* and an arbitrary fixed orientation (u_e,v_e) of each edge, with u_e != v_e.

Assign independent uniform bits epsilon_b in {0,1} to all vertices b in B. Interpret these bits as ordinary integers when defining, for a=ell(e),

    c_a(epsilon) = (epsilon_{u_e} - epsilon_{v_e})/2,
    chi_a(x) = (-1)^(a dot x),                         x in V,
    F_epsilon(x) = sum_{a in V*} c_a(epsilon) chi_a(x).

The vertex incidence row is

    f_b(x) = (1/2) [sum_{e: u_e=b} chi_{ell(e)}(x)
                         - sum_{e: v_e=b} chi_{ell(e)}(x)],

so that F_epsilon = sum_b epsilon_b f_b. An evaluation row means an index x in V. All sums count edge objects individually and empty sums are zero.

Let H range over all distinct codimension-one linear subspaces of V. Define

    F_{epsilon,H}(x) = sum_{a in H minus {0}} c_a(epsilon) chi_a(x),
    range(G) = max_{x in V} G(x) - min_{x in V} G(x),
    R(epsilon) = sum_H range(F_{epsilon,H}) - k range(F_epsilon),
    A(epsilon) = {ell(e): epsilon_{u_e} != epsilon_{v_e}},
    t-perp = {a in V: a dot t = 0},                    t in V*,
    tau(epsilon) = min_{t in V*} |A(epsilon) intersect t-perp|.

All ranges, including those of F_{epsilon,H}, are over the full set V. For every integer m >= 2 define

    alpha_m = min_{integers j with 2 <= j <= m}
                  (ceil(sqrt(j)) - 1)/(j - 1),

where sqrt is the nonnegative real square root and ceil is the least integer greater than or equal to its argument. Let 1_{tau>0} denote the indicator of the event tau>0.

Then for every bit assignment,

    R(epsilon) >= ceil(sqrt(tau(epsilon)))
        >= alpha_k tau(epsilon) + (1-alpha_k) 1_{tau(epsilon)>0}.

Moreover, for expectation with respect to the original independent fair vertex bits,

    E[R] >= alpha_k (3(2^d - 1)/112) + (1-alpha_k)(3/8).

The exact values alpha_7=1/3, alpha_15=3/14, and alpha_31=1/6 hold. In particular,

    d=4: E[R] >= 43/112,
    d=5: E[R] >= 741/1568,
    d=6: E[R] >= 19/32.

<!-- END SOURCE 31 -->


---

## 32. AUDITS/QUANTIZED_JOINT_DEFECT_v1/PROMOTION_v1.md

Source bytes: 1904. SHA-256: 308c68b5616bc7ff208d1912424f9f2887f87f6e9a4e0983a146bd34d2e8b2ab.

<!-- BEGIN SOURCE 32 -->
# QJD001 v1 promotion

2026-10-07 22:45 UTC. Status: promoted. Exactproof5e4c9632b409b136bdd2c646cd00d47545e005ac52e10a8dda05a4703a1c31fe, contract7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd, brief9e9824397dfc4b5d87481dbe712c3c279b15be9b53969d215aff0f7c0d591e36, author36c8c4cfa4d3e34c75c785e058cedaf5dd16ba48c436b9964b699d2674f23a7b. Solepromotedpremises WRA001/SDA001/R3S001/R4C001 through exactcopiedinterfaces boundinallgate manifests.

Fullunchanged-versioncadence: leakagePASSd4c6a1b14a45451cfa1f36243d8ec2fbb338a0fba89678fb45e05c88560f1a51; hostilePASScde5016d8f0d6115e966c0c5b416da812c35ec9b72c848377dff0c3ee2917702 andmanifeste44597e02afba9102f09397da62d89ce8c139e63186b109ce7b0b0f7f7ee8b3e; completeblindreconstruction7c840a9717c6354c4a4585f7f77cc3c0ea25ec8b55e1eee24101b695617d8708 andmanifestb5a1896def66fd0843a127ee4c0a7d754529e8292250960e475f0009e1beb988; comparisonPASS84b9b27010447f412794034f81037d31d0a41c9a21c76e175ddbde21a5b98866 andmanifest292ab629979031460ccae0f1452f81c1149acb75e7ddc681c0cdcdb1b767357b.

Rootfullyreadallcandidatefiles, fourpremiseinterfaces, everygateandmanifest, andrehashedexactversions. Currentchecklist r6 unchangedat4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd matcheshostile; nosupplementneeded. Comparisonchecksidenticalintegerquantization, exactaffineenvelope, shared-lawrestrictionandjointaveraging. Reconstructionprovesonlytheparityimplicationitneeds; author'sstrongerequivalenceisunnecessarysupplementalcontent, notamissingreconstructedpremise.

Versionbecameverifier-backed andisrecordedP0033. Entirepointwisechainandgeneralexpectationformulainthecontractarepromoted, with E R>=43/112atd4,741/1568atd5,19/32atd6. No game/all-lowconsequence, sharpnessorhalfprobabilitypremisepromotedbythisentry. No mathematicalexecutionoroutsidefamily/humanaudit; inheritedR4sourcearchivallimitsretained. Higheststatuspromoted.

<!-- END SOURCE 32 -->


---

## 33. CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROOF_v1.md

Source bytes: 11979. SHA-256: d02772fa6234435cebe44037a0e3486bc65d41da452779c0f9e14c4d14bf3e5f.

<!-- BEGIN SOURCE 33 -->
# Sharp rank-three odd-relation probability and deletion expectation

Version: v1. Date: 2026-10-07 UTC. Frozen candidate theorem production.

## Theorem and exact model

Let U be a finite vertex set and let G have seven distinguishable undirected edge occurrences, each joining two distinct vertices of U. Parallel edges, disconnected components, and isolated vertices are allowed. Let L = F_2^3 \ {0}, and assign its seven vectors bijectively to the edge occurrences. Write u(a), v(a) for the endpoints of the edge labelled a. Give every vertex u an independent fair bit b_u in F_2. Define

A = {a in L : b_u(a) + b_v(a) = 1},

O = {there is an odd-cardinality subset S of A with sum_(a in S) a = 0},

and

tau(A) = min_(t in F_2^3 \ {0}) |A intersect {a in L : t dot a = 0}|.

Here sums and dot products of vectors or bits are over F_2; cardinalities, probabilities, and expectations are ordinary real quantities. Then

P(O) >= 3/16,       E[tau(A)] >= 3/16.

There is one graph and one bijective labelling in this model for which both equalities hold simultaneously. Indeed, for the example below the exact joint law is

P((1_O, tau) = (0,0)) = 13/16,
P((1_O, tau) = (1,1)) = 3/16,

with no other possible values.

Everything needed to prove these assertions is established below. Prior candidate material is provenance, not a mathematical premise.

## 1. The actual-vertex-bit probability of simultaneous activation

Fix any nonempty set E' of edge occurrences. Its auxiliary graph consists of these edges and their incident vertices. Let n be its number of vertices and c its number of connected components. To activate all these edges is precisely to assign opposite bits to the two endpoints of each edge.

If such an assignment exists, it has exactly two possibilities on each connected component. To see this, choose a vertex in the component. Once its bit is fixed, every adjacent bit is forced, and then every bit along any path is forced. Connectivity leaves at most one assignment for each of the two choices of the initial bit. An existing assignment and its bitwise complement give both choices. Thus the number of satisfying assignments on the n vertices is exactly 2^c. Since these vertex bits are jointly uniform, the probability is 2^(c-n). Bits at all other vertices can be summed out and do not change this probability. If no assignment exists, the probability is zero.

A graph allowing such an assignment is exactly a bipartite graph: the two bit classes give a bipartition, and any bipartition supplies an assignment. This argument also applies to parallel edge occurrences. For a forest with m edges, n-c=m. One direct proof is to remove a leaf edge from each nontrivial tree successively, reducing the vertex and edge counts by one until just one vertex per component remains. Consequently, all m edges of a forest are active with probability 2^(-m).

We will also use this elementary counting fact: a simple bipartite graph with at least one edge and n-c <= 3 has at most four edges. Indeed, each nontrivial connected component has r_i=n_i-1 >= 1, with sum r_i=n-c. A component with r_i=1 has two vertices and at most one edge; one with r_i=2 has three vertices and at most two bipartite edges; one with r_i=3 has four vertices, and its bipartition has part sizes p and 4-p, permitting at most p(4-p) <= 4 edges. If total r_i is three, its possibilities are 3, 2+1, and 1+1+1; their respective edge maxima are four, three, and three. If total r_i is one or two, the same counts give at most two edges. This proves the fact without any unproved rank formula or independence assumption on edge activations.

## 2. Uniform lower bound for P(O)

For distinct vectors a,b in L, the three labels a,b,a+b are distinct nonzero vectors and sum to zero. We call such a set a frequency triangle; it need not be a triangle in the actual graph. Simultaneous activation of its three labels implies O.

First suppose two edge occurrences with distinct labels a,b are parallel. Put c=a+b. To activate a and b requires only that their common endpoints differ. Activating c adds at most one further endpoint-difference condition. The auxiliary graph has at most two distinct unordered endpoint pairs. Such a loopless graph is bipartite: the pairs are identical, are disjoint, or share one vertex, in each case admitting opposite endpoint bits. Its nonisolated vertex count minus component count is at most two, as is seen directly in those three cases. Section 1 gives probability at least 1/4 for all three labels to be active. Therefore P(O) >= 1/4 >= 3/16.

It remains to treat a simple actual graph. Let n be its number of nonisolated vertices. Four vertices support at most six unordered pairs, so seven simple edges require n >= 5. The sum of degrees is fourteen because every edge has two endpoints. Some nonisolated vertex w therefore has degree at most two: otherwise the degree sum would be at least 3n >= 15. Its degree is positive by the choice of the vertex set.

Choose an incident edge with label a. The other six labels are partitioned into three pairs {b,a+b}. In fact the map b -> a+b has no fixed points, preserves L \ {a}, and is its own inverse. Consequently, exactly three frequency triangles contain a, and they intersect pairwise only in a. If w has a second incident edge, its label belongs to exactly one of these triangles. Choose two triangles T_1,T_2 whose labels other than a do not occur at w; there are at least two choices available.

For either chosen triangle, the actual three-edge subgraph is simple and has w as a leaf. A cycle in a simple three-edge graph would have to use exactly three edges, forming a triangle with every incident vertex of degree two. That is impossible because w is a leaf. Each of the chosen subgraphs is thus a three-edge forest. By Section 1 its all-active event E_i has probability 1/8.

The union T_1 union T_2 contains five distinct labels and therefore five distinct simple actual edges. The intersection E_1 intersect E_2 requires all these five edges to be active. If their graph is not bipartite, the intersection has probability zero. If it is bipartite, the counting fact of Section 1 implies n-c >= 4 for this auxiliary graph, so its all-active probability is at most 1/16. In all cases,

P(O) >= P(E_1 union E_2)
     = P(E_1) + P(E_2) - P(E_1 intersect E_2)
     >= 1/8 + 1/8 - 1/16 = 3/16.

This proves the probability bound for every allowed graph, with all dependencies induced by shared vertex bits retained.

## 3. Deletion characterization and the expectation bound

For any subset B of L, the following are equivalent:

(i) B has no odd-cardinality zero-sum subset.
(ii) There exists a nonzero t in F_2^3 with t dot a = 1 for every a in B.

For (ii) implies (i), apply the functional a -> t dot a to the sum of a putative odd zero-sum subset: its image would be both zero and one.

For the converse, first suppose B is nonempty and satisfies (i). On the linear span of B define a functional by assigning to a sum of elements of B the parity of the number of summands. This is well defined: after repetitions cancel in F_2, any two representations of the same vector differ by a subset of B summing to zero; by (i) that subset has even cardinality. Concatenating representations proves additivity, and the functional takes value one on each element of B. To extend it to F_2^3, choose a basis of the span and add vectors outside successive spans until a basis of F_2^3 is obtained. Prescribe arbitrary values, for example zero, on the added basis vectors and extend by linearity. The resulting functional is nonzero because it takes value one on B. Every functional on F_2^3 is t dot a for the vector t whose three coordinates are its values on the standard basis. If B is empty, any nonzero t proves (ii). This proves the equivalence.

It follows in particular that tau(A)=0 exactly when O does not occur. More fully, tau(A) is the minimum number of labels that must be deleted from A to remove every odd zero-sum subset. For each nonzero t, deleting A intersect t-perp leaves a subset on which t has constant value one, so succeeds. Conversely, if deleting D succeeds, the equivalence supplies a nonzero t equal to one on A \ D. Every a in A with t dot a=0 must then belong to D, so |D| >= |A intersect t-perp| >= tau(A).

Since tau is a nonnegative integer, pointwise tau(A) >= 1_O. Taking expectations and using Section 2 gives E[tau(A)] >= 3/16. This argument uses one minimization over the entire active set and does not exchange minimization and expectation.

## 4. A legal simultaneously attaining graph

Let e_1=(1,0,0), e_2=(0,1,0), e_3=(0,0,1), and h=e_1+e_2+e_3. Take five actual vertices named v_0,v_1,v_2,v_3,w. On v_0,v_1,v_2,v_3 put every edge of a complete graph. Label its six edges as follows:

v_0 v_1 : e_1
v_0 v_2 : e_2
v_0 v_3 : e_3
v_1 v_2 : e_1+e_2
v_1 v_3 : e_1+e_3
v_2 v_3 : e_2+e_3.

Add the edge v_0 w with label h. These are seven distinct loopless undirected edges, and their labels are exactly L, once each. This is a permitted graph and labelling.

To derive its law from actual independent vertex bits, put

x_i = b_v_i + b_v_0  (i=1,2,3),
z = b_w + b_v_0,
x = (x_1,x_2,x_3).

The map from the five vertex bits to (b_v_0,x_1,x_2,x_3,z) is a bijection: its inverse is b_v_i=b_v_0+x_i and b_w=b_v_0+z. Hence all 32 outputs of this map are equally likely. Summing over b_v_0 proves that all sixteen pairs (x,z) in F_2^3 times F_2 have probability exactly 1/16. In particular x is uniform, z is fair, and they are independent; this independence is derived from the vertex-bit law, not assumed for edge indicators.

For each of the six complete-graph edges labelled a, its activation bit equals x dot a, directly from the displayed labels and the definitions of x_i. The edge labelled h has activation bit z. Therefore the exact active-set law is

A(x,z) = {a in L \ {h} : x dot a = 1} union ({h} if z=1, otherwise the empty set),

with every parameter pair (x,z) having probability 1/16. The following complete analysis determines O and tau.

If x=0, A is empty or {h}. Neither contains an odd zero-sum subset, and tau=0 by Section 3 (or by using e_1 as the functional for {h}).

If x has one or three coordinates equal to one, then x is nonzero and x dot h=1. Every active label, including h if it is active, has x dot a=1. Thus tau=0 and O is false, for either value of z.

If x has exactly two coordinates equal to one and z=0, every active label again has x dot a=1, giving tau=0 and O false.

Finally suppose x has exactly two coordinates equal to one and z=1. Let those coordinates be i,j, and let k be the remaining coordinate. The distinct labels e_i and e_j+e_k are among the six complete-graph labels. They are both active because x dot e_i=1 and x dot (e_j+e_k)=1. Their sum is h, which is active since z=1. Thus {e_i,e_j+e_k,h} is an active odd zero-sum subset, proving O and tau>=1. On the other hand the same nonzero functional x takes value one on every active label other than h and zero on h. Hence |A intersect x-perp|=1, which proves tau<=1. Therefore tau=1 exactly in this case.

There are exactly three x with two coordinates equal to one, obtained by choosing the sole zero coordinate. Exactly three of the sixteen equiprobable pairs (x,z) consequently yield (1_O,tau)=(1,1); all other thirteen yield (0,0). This proves the stated exact joint law and simultaneously attains both bounds.

## Scope and provenance

This is a standalone finite-graph theorem with internal analytic proofs. It is not a classification of equality cases or a minimum-vertex theorem. It makes no claim about the value of the infinite Levine game, no transfer to that game, no search credit, no audit certification, and no promotion. The named own-route input files exposed the proposed bound and witness in advance; this production does not claim blind discovery. Exact initial input hashes and source bookkeeping are recorded in AUTHOR_INPUT_MANIFEST_v1.md.

<!-- END SOURCE 33 -->


---

## 34. CANDIDATES/RANK_THREE_SHARP_DELETION_v1/CONTRACT_v1.md

Source bytes: 999. SHA-256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.

<!-- BEGIN SOURCE 34 -->
# Frozen theorem contract v1

Let G be any finite loopless undirected graph with exactly seven distinguishable edge occurrences, allowing parallel edges, disconnected components, and isolated vertices. Bijectionally label its edges by L=F_2^3 \ {0}. Give every vertex an independent fair bit. Let A be the set of labels whose edge endpoints have different bits. Let O be the event that A contains an odd-cardinality subset with vector sum zero. For the usual dot product over F_2, define

tau(A)=min_(t in F_2^3 \ {0}) |{a in A : t dot a=0}|.

The claimed conclusions are

P(O) >= 3/16 and E[tau(A)] >= 3/16.

Both constants are sharp simultaneously: there exists a graph and a label bijection within this same model for which P(O)=E[tau(A)]=3/16.

These conclusions concern exactly the joint law induced by the independent vertex bits, with no independence assumption on different edges. No classification of all equality cases, minimum number of vertices, or infinite-game conclusion is asserted.

<!-- END SOURCE 34 -->


---

## 35. CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROMOTED_STATEMENT_v1.md

Source bytes: 999. SHA-256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.

<!-- BEGIN SOURCE 35 -->
# Frozen theorem contract v1

Let G be any finite loopless undirected graph with exactly seven distinguishable edge occurrences, allowing parallel edges, disconnected components, and isolated vertices. Bijectionally label its edges by L=F_2^3 \ {0}. Give every vertex an independent fair bit. Let A be the set of labels whose edge endpoints have different bits. Let O be the event that A contains an odd-cardinality subset with vector sum zero. For the usual dot product over F_2, define

tau(A)=min_(t in F_2^3 \ {0}) |{a in A : t dot a=0}|.

The claimed conclusions are

P(O) >= 3/16 and E[tau(A)] >= 3/16.

Both constants are sharp simultaneously: there exists a graph and a label bijection within this same model for which P(O)=E[tau(A)]=3/16.

These conclusions concern exactly the joint law induced by the independent vertex bits, with no independence assumption on different edges. No classification of all equality cases, minimum number of vertices, or infinite-game conclusion is asserted.

<!-- END SOURCE 35 -->


---

## 36. AUDITS/RANK_THREE_SHARP_DELETION_v1/PROMOTION_v1.md

Source bytes: 1899. SHA-256: 8685fbc32f9464dd0c44a42f2c63927023e169e7581790b39cfd6b136b01cf53.

<!-- BEGIN SOURCE 36 -->
# R3S001 v1 promotion

2026-10-07 22:00 UTC. Status: promoted. Exact contract5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d, proofd02772fa6234435cebe44037a0e3486bc65d41da452779c0f9e14c4d14bf3e5f, brief9d722da9cb49ac1a42b00490b0382443ab7b58787f64de99f8d952833f7a81fb. No imported mathematical premises.

Full unchanged-version gates: leakagePASSb875e417da565d60451c5a9044715980d5651dcf7b7326037791bcaabf18b241; hostilePASS4f5d646abd5586b197d0205c62b86bdfc147d5c676cb9e4664f5fb147593d01e andmanifest636a0baca97d08391aacd014a34f9fa5f11dfe5dc00f8a406fe82564a57242e0; completeblindreconstructionb07fbb14e340943f987b4792463cd18d6d82db043b0637af412da10dcbc7bd41 andmanifest17d8722b5b3a61bdf3c9b9c1b792f82978c91ead5b9b695877a8f5b1a4586a7e; comparisonPASS7d4ceccd93c41a631b2506d7e6d4ae68605ef865226ec13396e98f7f44ef6c7a andmanifest922f372836d26db51ca4f1177f3229f033342d6cfff7f82087ac28f7e4a397b8. Author provenancef81f5d64b46d153dd65364b85cf4bd91e197e7a3d0212482e4c217c7ba135368.

Root fully read candidate, contract, brief, author manifest and all four gates/manifests, rehashed exact bytes. Current checklist r6 hash4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd equals hostile input, no supplemental items. Comparison explicitly proves central forest-event certificate equivalence under user amendment; different local proofs remain recorded. Attached-leaf and disjoint-edge witnesses induce exactly the same entire labelled active-set law, not merely matching final expectations.

The exact version is verifier-backed and recorded in PROVED.md as P0027. Every permitted graph has P(odd active relation)>=3/16 and expected minimum deletion>=3/16; one actual graph attains both. No classification/minimality/infinite-game conclusion is promoted. No mathematical execution, outside-family model or human audit has run. Highest status promoted, not independently audited.

<!-- END SOURCE 36 -->


---

## 37. CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROOF_v1.md

Source bytes: 5806. SHA-256: 377adfd6c3d042bf1d4c54995b7667547c8839a064c64ea815b34b9be89ad2b5.

<!-- BEGIN SOURCE 37 -->
# Arbitrary-law subspace deletion averaging

Version: v1. Frozen auxiliary production. No campaign credit, promotion, independent verification, or game-theoretic consequence is asserted.

## Theorem

Let d and r be integers with d >= r >= 2. Write V = F_2^d, V* = V \ {0}, and use the standard bilinear pairing t · a = sum_i t_i a_i in F_2. For t in V*, set t-perp = {a in V : t · a = 0}.

Let (Omega, F, P) be any probability space. Let A(omega) be a subset of V* such that every membership indicator 1_{a in A} is measurable. For a linear subspace U of dimension r, let E_U be the event that there is a subset B of A intersect U with odd cardinality and sum_{b in B} b = 0 in V. Let p be a real number in [0,1], and suppose P(E_U) >= p for every such U. Define

    tau(A) = min_{t in V*} |A intersect t-perp|.

Then

    E[tau(A)] >= p (2^d - 1)/(2^r - 1).

No restriction on the law of A beyond the stated measurability is imposed.

## 1. Finite geometry and the incidence constant

Let G be the collection of all r-dimensional linear subspaces of V and let N = |G|. It is finite because V is finite. It is nonempty because the span of the first r coordinate vectors has dimension r. A vector space with a basis of s elements over F_2 has exactly 2^s elements: each vector has a unique expression as a sum of a subset of its basis. Thus |V*| = 2^d - 1 and |U \ {0}| = 2^r - 1 for every U in G.

For a in V*, let k_a be the number of U in G containing a. We establish that this number is independent of a. Given a,b in V*, extend the one-element independent lists (a) and (b) to bases (a,v_2,...,v_d) and (b,w_2,...,w_d) of V. For completeness, the extension can be performed by repeatedly adjoining a vector outside the current span whenever that span is not V. Such an adjunction preserves independence: any dependence with coefficient 1 on the newly adjoined vector would put it in the previous span. The resulting independent list cannot have more than d elements, since its distinct binary sums would otherwise give more than 2^d elements of V. The process therefore terminates in a spanning independent list, which has exactly d elements by the unique binary-sum count.

Define L by sending a to b and v_i to w_i and extending by linearity. Unique basis coordinates show that L is well-defined, linear, and invertible; its inverse sends the second basis to the first. For each U in G, the image L(U) is a linear subspace whose basis is the image of any basis of U, hence has dimension r. The map U -> L(U) is a bijection on G, with inverse induced by L^{-1}, and it takes subspaces containing a exactly to subspaces containing b. Consequently k_a = k_b. Denote this common nonnegative integer by k.

Count the finite set of pairs (a,U) with a in V*, U in G, and a in U. Counting first by a and then by U gives

    (2^d - 1) k = N (2^r - 1).

Since N > 0 and 2^r - 1 > 0, we have k > 0. This establishes the entire incidence relation needed below without any formula for N or any outside geometric premise.

## 2. A pointwise deletion implication

Fix an arbitrary deterministic subset S of V*. The finite nonempty set V* contains a minimizer t of |S intersect t-perp|. Put D = S intersect t-perp, so |D| = tau(S).

Every a in S \ D satisfies t · a = 1, because the only elements of F_2 are 0 and 1. If B is an odd-cardinality subset of S \ D, distributivity of the coordinate pairing gives

    t · (sum_{b in B} b) = sum_{b in B} (t · b) = |B| mod 2 = 1.

Therefore such a B cannot sum to 0. In particular, whenever S intersect U contains an odd-cardinality zero-sum subset B, that subset must meet D. Hence D intersect U is nonempty. This implication holds simultaneously for every U in G for this fixed S and this one minimizing D; it makes no assumption about witnesses being the same in different subspaces.

Let q_U(S) equal 1 when S intersect U contains an odd-cardinality zero-sum subset and equal 0 otherwise. The implication yields, for each U,

    q_U(S) <= |D intersect U|.

Summing over U and counting membership of each point of D gives

    sum_{U in G} q_U(S)
      <= sum_{U in G} |D intersect U|
       = sum_{a in D} |{U in G : a in U}|
       = k |D|
       = k tau(S).

This is a deterministic inequality for every S subset of V*. The minimizing t and D need not be chosen as random variables: the conclusion contains neither, and holds for each S separately.

## 3. Arbitrary probability spaces

For each t in V*, the function |A intersect t-perp| is a finite sum of the measurable membership indicators. Its minimum over the finite nonempty set V* is measurable, so tau(A) is measurable and bounded between 0 and 2^d - 1.

For each U in G, there are only finitely many subsets B of U \ {0}. Restrict to those B having odd cardinality and zero sum. For each such B the event B subset of A is a finite intersection of measurable membership events. The event E_U is the union of these finitely many events, and is therefore measurable; if there are no such B the union is the empty event. Thus q_U(A) = 1_{E_U} is measurable.

Apply the pointwise inequality from Section 2 to S = A(omega). Taking expectations and using linearity for a finite sum of bounded random variables gives

    k E[tau(A)] >= sum_{U in G} E[q_U(A)]
                       = sum_{U in G} P(E_U)
                      >= N p.

Divide by k > 0 and substitute N/k = (2^d - 1)/(2^r - 1) from Section 1 to obtain the claimed inequality.

All arguments apply without independence, without a uniform distribution on subsets, without a finite underlying probability space, and without graph structure or coefficient-sign assumptions. The cases p = 0, p = 1, and r = d are included without modification. This proves exactly the stated auxiliary theorem and makes no assertion about the Levine game value.

<!-- END SOURCE 37 -->


---

## 38. CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/CONTRACT_v1.md

Source bytes: 1104. SHA-256: 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83.

<!-- BEGIN SOURCE 38 -->
# Arbitrary-law subspace theorem

Let d and r be integers satisfying d >= r >= 2. Let V = F_2^d, let V* = V \ {0}, and let t · a = sum_i t_i a_i denote the standard pairing over F_2. For nonzero t in V, define t-perp = {a in V : t · a = 0}.

Let (Omega, F, P) be an arbitrary probability space, and let A assign a subset of V* to every omega in Omega. Assume that for each a in V* the event {omega : a in A(omega)} belongs to F. Let p in [0,1]. Suppose that for every r-dimensional linear subspace U of V,

    P(there exists B subset of A intersect U
      with |B| odd and sum_{b in B} b = 0 in V) >= p.

Define

    tau(A) = min_{t in V*} |A intersect t-perp|.

The conclusion is

    E[tau(A)] >= p (2^d - 1)/(2^r - 1).

The theorem concerns all such d, r, p, probability spaces, and random subsets A. No independence, uniform distribution, finite probability-space assumption, graph structure, coefficient-sign assumption, or common choice of the subset B across different subspaces is imposed. The conclusion is only this auxiliary inequality; it asserts no game value or consequence for a game.

<!-- END SOURCE 38 -->


---

## 39. CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROMOTED_STATEMENT_v1.md

Source bytes: 1104. SHA-256: 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83.

<!-- BEGIN SOURCE 39 -->
# Arbitrary-law subspace theorem

Let d and r be integers satisfying d >= r >= 2. Let V = F_2^d, let V* = V \ {0}, and let t · a = sum_i t_i a_i denote the standard pairing over F_2. For nonzero t in V, define t-perp = {a in V : t · a = 0}.

Let (Omega, F, P) be an arbitrary probability space, and let A assign a subset of V* to every omega in Omega. Assume that for each a in V* the event {omega : a in A(omega)} belongs to F. Let p in [0,1]. Suppose that for every r-dimensional linear subspace U of V,

    P(there exists B subset of A intersect U
      with |B| odd and sum_{b in B} b = 0 in V) >= p.

Define

    tau(A) = min_{t in V*} |A intersect t-perp|.

The conclusion is

    E[tau(A)] >= p (2^d - 1)/(2^r - 1).

The theorem concerns all such d, r, p, probability spaces, and random subsets A. No independence, uniform distribution, finite probability-space assumption, graph structure, coefficient-sign assumption, or common choice of the subset B across different subspaces is imposed. The conclusion is only this auxiliary inequality; it asserts no game value or consequence for a game.

<!-- END SOURCE 39 -->


---

## 40. AUDITS/SUBSPACE_DELETION_AVERAGING_v1/PROMOTION_v1.md

Source bytes: 2910. SHA-256: a7e80ab929b50cba8b90ebfbfc41551ab2ab886600d28c08a63f05c0f6f7f62f.

<!-- BEGIN SOURCE 40 -->
# SDA001 v1 promotion
2026-10-07 21:10UTC. Status: promoted after verifier-backed determination. Root fully read candidate, contract, brief, author manifest and all four gates/manifests, then rehashed exactbytes below. No imported mathematical premises.
Exactclaim is CONTRACT_v1: arbitrary randomA subsetnonzeroF2^d, d>=r>=2, eachrsubspace oddrelationprob>=p impliesE tau>=p(2^d-1)/(2^r-1), arbitrarylaw and measurablememberships. Candidate and reconstruction use identical commonminimizingdeletion, incidence and finiteexpectation mechanism. Fullcadence passes; hostile states exact theoremproved/no repair. Currentr6 matches, no supplementneeded.
Author optional-path existencecheck mistakenlyusedcandidate directory; absentfile suppliednocontent. Clarification andmanifest preserved, mathematicalproofselfcontained. No different-family/human audit or mathematicalexecution. Removes arbitrary-law incidence dependency for newmultiscale proof; no S0001 conclusion. RecordedP0024; exactrecordsimmutable.

Exact SHA256 bindings:
f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5  levine_campaign/STATEMENT.md
4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd  levine_campaign/AUDIT_CHECKLIST.md
bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441  levine_campaign/PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md
377adfd6c3d042bf1d4c54995b7667547c8839a064c64ea815b34b9be89ad2b5  levine_campaign/CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROOF_v1.md
69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83  levine_campaign/CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/CONTRACT_v1.md
0b93ae51f715d07b6bbef21f08b1f42202aced38f22f2a5f567b8afcbb2f3eb2  levine_campaign/CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/BRIEF_v1.md
9d6c5e8579e51a97213e6b60f667bf285ce5157c510cf8f33b8a0bafb6e2a90a  levine_campaign/CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/AUTHOR_INPUT_MANIFEST_v1.md
3f83ae2da90044930716e5f98e947360f9c20a67e2f500017bcc63fea5272011  levine_campaign/AUDITS/SUBSPACE_DELETION_AVERAGING_v1/LEAKAGE_v1.md
0ef66e740a6abf0fec9f948b1bc17f4054c826d9266136ecc17e23450e107201  levine_campaign/AUDITS/SUBSPACE_DELETION_AVERAGING_v1/HOSTILE_v1.md
3be6efca01841fa038a6c376cb080f676414b3c2c12e5440bba2d798514364ea  levine_campaign/AUDITS/SUBSPACE_DELETION_AVERAGING_v1/HOSTILE_INPUT_MANIFEST_v1.md
ac0614425ac5a2a450b6bffa679e4bef318750c305b97bb94622e705c945399b  levine_campaign/AUDITS/SUBSPACE_DELETION_AVERAGING_v1/RECONSTRUCTION_v1.md
1560ea3b04f91ed014055e5a8dc1f61ea307fdd336880b043a18920e8b25dc41  levine_campaign/AUDITS/SUBSPACE_DELETION_AVERAGING_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
5dd423d54f5ad03a4f8489066182fde9ffde467bbdb7272b4f775345f4403e19  levine_campaign/AUDITS/SUBSPACE_DELETION_AVERAGING_v1/COMPARISON_v1.md
0abdefeab45e1e862f1bc918acbe39f163c025ed6c9f6d5237f56d1387750e38  levine_campaign/AUDITS/SUBSPACE_DELETION_AVERAGING_v1/COMPARISON_INPUT_MANIFEST_v1.md

<!-- END SOURCE 40 -->


---

## 41. CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROOF_v1.md

Source bytes: 5263. SHA-256: 6c313c27dd13b6706f8abba6d7ae0ae6d8d2064f39c4774de1600afa7e45ebee.

<!-- BEGIN SOURCE 41 -->
# Weighted range amplification — proof v1

Date: 2026-10-07 UTC. Frozen standalone auxiliary production. No independent verification, search credit, promotion, or game consequence is claimed.

## Theorem

Let d be any integer with d >= 2, let V = F_2^d with its usual dot product, and let A be any subset of V \ {0}, including the empty set. For every a in A choose an arbitrary real coefficient c_a, allowing zero coefficients. Define

F(x) = sum_{a in A} c_a (-1)^{a dot x},  x in V.

Let H range over all distinct linear hyperplanes of V, and define

F_H(x) = sum_{a in A intersect H} c_a (-1)^{a dot x},  x in V.

For any real function G on V, write range(G) = max_{x in V} G(x) - min_{x in V} G(x). Empty sums are zero. Then

sum_H range(F_H) - (2^{d-1} - 1) range(F)
    >= 2 sqrt(min_{t in V \ {0}} sum_{a in A, a dot t = 0} c_a^2).

All ranges are taken over V, including those of the restricted frequency sums. There are no graph or probability hypotheses.

## Proof

Write chi_a(x) = (-1)^{a dot x}, and for a function G on V define its arithmetic mean by

avg(G) = 2^{-d} sum_{x in V} G(x).

We first establish the elementary facts used in the argument.

### Character averages and orthogonality

For b != 0, choose a coordinate j with b_j = 1 and let e_j be the corresponding coordinate vector. The translation x -> x + e_j is a permutation of V, and chi_b(x + e_j) = -chi_b(x). Consequently the sum of chi_b over V is its own negative and is zero. For b = 0 the character is identically one, so its average is one. Since chi_a(x) chi_b(x) = chi_{a+b}(x), it follows that

avg(chi_a chi_b) = 1 if a = b, and 0 otherwise.

In particular, for every subset B of V \ {0} and every choice of real coefficients b_a, the function G = sum_{a in B} b_a chi_a satisfies

avg(G) = 0,
avg(G^2) = sum_{a in B} b_a^2.

These identities also hold for B empty and for zero coefficients, by the empty-sum convention and ordinary finite expansion of G^2.

### Counting the frequency hyperplanes

For every s != 0, the map a -> a dot s is a nonzero linear functional. Its zero set H_s has 2^{d-1} elements: choosing a coordinate j with s_j = 1, every assignment of the other d-1 coordinates determines exactly one value of a_j with a dot s = 0. Thus H_s is a linear hyperplane.

Conversely, every linear hyperplane H is the kernel of a unique nonzero linear functional on V. To see this, choose a basis of H and a vector outside H to complete a basis of V. The functional taking value zero on the former basis and one on the latter vector has kernel H. Any nonzero functional with kernel H must have precisely these values, since the only nonzero scalar in F_2 is one. Every linear functional L has the form L(a) = a dot s, with s_j = L(e_j). Therefore the hyperplanes are indexed without repetition by s in V \ {0}.

For any fixed a != 0, the same coordinate count shows that exactly 2^{d-1} vectors s satisfy a dot s = 0. Removing s = 0 leaves exactly

k = 2^{d-1} - 1

hyperplanes containing a. Interchanging finite sums now gives, for every x in V,

sum_H F_H(x) = k F(x).

### Elementary variance bound

Let G be any real function on a nonempty finite set, averaged uniformly. Put l = min G, h = max G, and mu = avg(G). Pointwise,

(G - l)(h - G) >= 0.

Expansion and averaging yield

avg(G^2) <= (l + h) mu - l h.

Hence the variance, defined as avg((G - mu)^2) = avg(G^2) - mu^2, obeys

avg((G - mu)^2) <= (mu - l)(h - mu)
    = (h - l)^2/4 - (mu - (l + h)/2)^2
    <= (h - l)^2/4.

This includes constant G and makes no probabilistic assumption. Applying it to a frequency sum with zero mean, together with the character identities above, gives

range(sum_{a in B} b_a chi_a) >= 2 sqrt(sum_{a in B} b_a^2)

for every B subset V \ {0}, including B empty.

### Completing the range inequality

If F is identically zero, the character identities give

0 = avg(F^2) = sum_{a in A} c_a^2.

Since the coefficients are real, each c_a is zero. Every F_H is then zero, and both sides of the asserted inequality are zero. This covers A empty as well.

Suppose now that F is not identically zero. Its mean is zero, so it cannot be a nonzero constant. Since V is finite, choose u,v in V with

F(u) = M = max F,  F(v) = m = min F.

Then M > m, so u != v and t = u + v is nonzero. For each hyperplane H put

Delta_H = range(F_H) - (F_H(u) - F_H(v)).

The defining maximum and minimum of F_H imply Delta_H >= 0. Using the finite-sum identity already proved,

sum_H Delta_H
    = sum_H range(F_H) - sum_H F_H(u) + sum_H F_H(v)
    = sum_H range(F_H) - k(M - m)
    = sum_H range(F_H) - k range(F).

Consider the particular hyperplane H_t = {a in V : a dot t = 0}. If a is in H_t, then a dot(u + v) = 0, whence chi_a(u) = chi_a(v). Thus F_{H_t}(u) = F_{H_t}(v) and

Delta_{H_t} = range(F_{H_t}).

Because every Delta_H is nonnegative, the preceding identity and the proved elementary variance bound give

sum_H range(F_H) - k range(F)
    = sum_H Delta_H
    >= Delta_{H_t}
    = range(F_{H_t})
    >= 2 sqrt(sum_{a in A, a dot t = 0} c_a^2)
    >= 2 sqrt(min_{s in V \ {0}} sum_{a in A, a dot s = 0} c_a^2).

The minimum exists because V \ {0} is finite and nonempty, and its entries are nonnegative. Substituting k = 2^{d-1} - 1 proves the theorem in every stated case. QED.

<!-- END SOURCE 41 -->


---

## 42. CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/CONTRACT_v1.md

Source bytes: 794. SHA-256: f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc.

<!-- BEGIN SOURCE 42 -->
# Weighted range amplification theorem

For every integer d >= 2, let V = F_2^d with its usual dot product. Let A be any subset of V \ {0}, including A empty, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero coefficients. Define

F(x) = sum_{a in A} c_a (-1)^{a dot x},  x in V.

Let H range over all distinct linear hyperplanes of V and define

F_H(x) = sum_{a in A intersect H} c_a (-1)^{a dot x},  x in V.

For every real function G on V define range(G) = max_{x in V} G(x) - min_{x in V} G(x). All ranges, including range(F_H), are over V, and empty sums are zero. Then

sum_H range(F_H) - (2^{d-1} - 1) range(F)
    >= 2 sqrt(min_{t in V \ {0}} sum_{a in A, a dot t = 0} c_a^2).

The statement includes identically zero F. There are no graph or probability hypotheses.

<!-- END SOURCE 42 -->


---

## 43. CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROMOTED_STATEMENT_v1.md

Source bytes: 794. SHA-256: f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc.

<!-- BEGIN SOURCE 43 -->
# Weighted range amplification theorem

For every integer d >= 2, let V = F_2^d with its usual dot product. Let A be any subset of V \ {0}, including A empty, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero coefficients. Define

F(x) = sum_{a in A} c_a (-1)^{a dot x},  x in V.

Let H range over all distinct linear hyperplanes of V and define

F_H(x) = sum_{a in A intersect H} c_a (-1)^{a dot x},  x in V.

For every real function G on V define range(G) = max_{x in V} G(x) - min_{x in V} G(x). All ranges, including range(F_H), are over V, and empty sums are zero. Then

sum_H range(F_H) - (2^{d-1} - 1) range(F)
    >= 2 sqrt(min_{t in V \ {0}} sum_{a in A, a dot t = 0} c_a^2).

The statement includes identically zero F. There are no graph or probability hypotheses.

<!-- END SOURCE 43 -->


---

## 44. AUDITS/WEIGHTED_RANGE_AMPLIFICATION_v1/PROMOTION_v1.md

Source bytes: 2918. SHA-256: 8447fb59be84ed52c37df9ef39a9087a1eadd5b84ea9612ef464d6327bbfc1df.

<!-- BEGIN SOURCE 44 -->
# WRA001 v1 promotion
2026-10-07 21:10UTC. Status: promoted after verifier-backed determination. Root fully read candidate, contract, brief, author manifest and all four gates/manifests, then rehashed exactbytes below. No imported mathematical premises.
Exactclaim is CONTRACT_v1: arbitrary d>=2, real coefficients includingzeros/empty support, fullrowranges, R_d>=2sqrt(min_(t!=0) sum_(a·t=0)c_a²). The proof's common-extremizer nonnegative deficits and reconstruction's paired-translation deficits were explicitly proved equivalent by fresh comparator under user amendment. Every scalar variance and incidence step internal. All gates passed; hostile states exact theorem proved/no repair. Currentr6 matches hostile, no supplementalitems.
No different-family/human audit available, none claimed. No mathematical execution. Removes the generic range-amplification dependency of a new multiscale numeric proof; no S0001 resolution. Recorded P0023. Exact proofbytes and all earlier records immutable.

Exact SHA256 bindings:
f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5  levine_campaign/STATEMENT.md
4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd  levine_campaign/AUDIT_CHECKLIST.md
bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441  levine_campaign/PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md
6c313c27dd13b6706f8abba6d7ae0ae6d8d2064f39c4774de1600afa7e45ebee  levine_campaign/CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROOF_v1.md
f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc  levine_campaign/CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/CONTRACT_v1.md
f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc  levine_campaign/CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/BRIEF_v1.md
650512b041326e49e00f52529bc487830d262f9938b2e94f1df4402873a650f1  levine_campaign/CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/AUTHOR_INPUT_MANIFEST_v1.md
d130da38ead1db0cb0dbfb1836a00e021219ffa7445a6f7a10e23514ed3d4d2f  levine_campaign/AUDITS/WEIGHTED_RANGE_AMPLIFICATION_v1/LEAKAGE_v1.md
a3378fdd0955a7c091d482bf813ee1902199ca1504c586736f85b9d1827f9d2d  levine_campaign/AUDITS/WEIGHTED_RANGE_AMPLIFICATION_v1/HOSTILE_v1.md
83afaa96d5dcb7a52915f5c2c5cd7d132c72b2c99c0fcc78f4395efebc649085  levine_campaign/AUDITS/WEIGHTED_RANGE_AMPLIFICATION_v1/HOSTILE_INPUT_MANIFEST_v1.md
9a8a1f9c340ffe1fbefc6c0f36164c91e02db18bcb6c2895319e928fc9477117  levine_campaign/AUDITS/WEIGHTED_RANGE_AMPLIFICATION_v1/RECONSTRUCTION_v1.md
aa346e0de7f2d598e3b5c24ac317d4aea98df003a1745b90982a8c1efb5aee53  levine_campaign/AUDITS/WEIGHTED_RANGE_AMPLIFICATION_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md
bf053899a1581afccbcca7cdbf42f1205964e2e7f8689b5a1ad0fd048899a14f  levine_campaign/AUDITS/WEIGHTED_RANGE_AMPLIFICATION_v1/COMPARISON_v1.md
b7861bdb41340599526408fb562cb2622050b2fd37fefc34e2905e9cbf0afc95  levine_campaign/AUDITS/WEIGHTED_RANGE_AMPLIFICATION_v1/COMPARISON_INPUT_MANIFEST_v1.md

<!-- END SOURCE 44 -->


---

## 45. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROOF_v1.md

Source bytes: 10509. SHA-256: e8c928a1c9ad1a5f0de04d45f41af1f1c766ddf1fa7be59d4f136a1eda8aa635.

<!-- BEGIN SOURCE 45 -->
# Rank-four source combination: complete modular proof v1

Status: candidate only; no verification, promotion, or numerical game consequence is claimed.

## Premise boundary

The only imported mathematical results are the exact six contracts reproduced unchanged in DEPENDENCIES. Their full source paths and SHA256 hashes appear in AUTHOR_INPUT_MANIFEST_v1.md. EVIDENCE/GRAPH_SOURCE_ADMISSION/ADMISSION_v1.md and the parent's P0026 authorization admit these exact statements as promoted premises despite their unchanged historical candidate headers. We use only their explicit conclusions on their explicit domains. In particular, no connected combination theorem, disconnected extension, or odd-zero-sum equivalence is imported.

Write V = F_2^4 and Q_z = {a in V: a dot z = 1} for nonzero z. All graph edges below remain separate objects, even when endpoints coincide across distinct edges.

## 1. The pointwise odd-zero-sum equivalence

We prove the following directly for every subset A of V \ {0}:

A contains an odd-cardinality subset summing to zero if and only if A is contained in no Q_z with z nonzero.

If A is contained in Q_z and S is any subset of A summing to zero, linearity of the dot product gives

0 = (sum_{a in S} a) dot z = sum_{a in S} (a dot z) = |S| modulo 2.

Thus S cannot be odd.

Conversely, suppose A contains no odd zero-sum subset. If A is empty it is contained in every Q_z, so the desired converse holds. Assume A is nonempty. For any x in the linear span H of A, choose coefficients c_a in F_2 with x = sum_{a in A} c_a a, and define f(x) = sum_{a in A} c_a. This is well-defined: if c and d represent the same x, then the subset with coefficients c_a+d_a = 1 has vector sum zero. Its cardinality is even by hypothesis, so sum_a c_a = sum_a d_a. Addition of coefficient vectors shows that f is linear. For every a in A its one-term representation gives f(a) = 1.

Extend f to a linear functional F on V as follows. Choose a basis of H by successively retaining vectors that are outside the span of those already retained. Adjoin vectors outside the current span until the resulting list spans V. Give each newly adjoined basis vector value zero and keep f's values on the basis of H; linear extension defines F on V and agrees with f on H. With s_1,...,s_4 the standard coordinate vectors, set z = (F(s_1),...,F(s_4)). For every x, expanding x in these coordinate vectors gives F(x) = x dot z. Since A is nonempty and F(a) = 1 on A, F is not the zero functional and z is nonzero. Therefore A is contained in Q_z. This proves both directions, including the empty-set case.

The construction just given proves the needed linear-functional assertion directly; no additional source theorem is being assumed.

## 2. Removing unused vertices without changing the probability

Start with a graph G as in the contract. Let W be its set of vertices incident to at least one edge, and let G_0 be the graph on W with exactly the same edge objects and labels. All edge endpoints are in W. The restrictions of independent fair bits on B to W are still independent and fair: for every specified assignment on W there are exactly 2^{|B|-|W|} extensions to B. Every edge activity indicator depends only on that restriction. Consequently the full joint distribution of the fifteen labelled edge indicators, and hence of the active-label set, is identical for G and G_0. Since there are fifteen edges, W is nonempty. Every component of G_0 has an edge and at least two vertices.

## 3. A connected replacement preserving the full joint cut law

Let the vertex sets of the connected components of G_0 be W_1,...,W_k. Choose a root r_i in each W_i. Construct H by identifying precisely these k roots to one vertex r and making no other identifications. Formally, H has vertex set

{r} disjoint union the sets W_i \ {r_i},

and an edge object of G_0 is given the endpoints obtained by replacing r_i by r within its own component. Keep its label and, if supplied, its corresponding endpoint orientation. Thus H has fifteen edge objects and the identical bijection onto V \ {0}.

There are no loops: an original edge has distinct endpoints in one component, and the vertex map restricted to that component is injective. Each image component is connected and contains r, so H is connected. Every remaining nonroot vertex is incident to an edge, and r is incident to an edge because each original root was nonisolated. Thus H has no isolated vertices. Its vertex count is

C = 1 + sum_i (|W_i|-1) = |W|-k+1.

This construction also preserves the number m of distinct unordered endpoint pairs. Within a component the vertex map is injective, so two endpoint pairs have the same image exactly when they were the same pair. Between different components a coincident image pair would have to have both its vertices in the intersection of the two image vertex sets, which is {r}. That would be a loop and has already been excluded. Thus no new endpoint-pair coincidence is introduced. Parallel edges remain exactly the originally parallel edge objects.

We now prove equality of the full joint edge-cut distributions, rather than merely equality of individual edge marginals. In G_0 let epsilon be the original independent fair vertex bits. Define, for every nonroot v in W_i,

x_v = epsilon_v + epsilon_{r_i},

and set x_{r_i}=0 for purposes of formulas. The mapping from all epsilon bits to the tuple consisting of the k bits epsilon_{r_i} and all |W|-k nonroot bits x_v is a bijection of binary assignment sets: its inverse is epsilon_v = x_v + epsilon_{r_i}. Therefore all coordinates of this tuple are independent and fair. In particular, the entire vector (x_v) over all nonroot vertices is uniform on F_2^{|W|-k}, jointly across different components.

Adjoin one independent fair bit t. Define bits eta on H by eta_r = t and eta_v = t+x_v at every nonroot vertex. The map (t,(x_v)) -> (eta_r,(eta_v)) is again a bijection, with inverse t = eta_r and x_v = eta_v+eta_r. Since its input is uniform on F_2^C, the eta bits are independent and fair on all vertices of H.

For any edge uv in component W_i, interpret a root endpoint's x value as zero. In the original graph,

epsilon_u+epsilon_v = x_u+x_v,

because the two copies of epsilon_{r_i} cancel. In H its corresponding endpoints have bits t+x_u and t+x_v, whose sum is also x_u+x_v. Thus in this coupling every one of the fifteen labelled edge activity indicators agrees simultaneously. The active-label sets are equal for every outcome of this coupling. Consequently G_0 and H have exactly the same active-label-set law under their respective independent original-vertex-bit models. The shared t creates no forbidden dependence in H: the bijection above proves its vertex bits are independent. We have not conditioned either graph's vertex bits or assumed that the unmodified root-identification map preserves their law.

## 4. Exhaustive connected case coverage

It remains to prove the noncontainment probability bound for H. Let m be its number of distinct unordered endpoint pairs, C its vertex count, and

p = Pr[for every nonzero z in V, D_H is not a subset of Q_z],

where H has the independent fair eta bits established above. Since H has fifteen edge objects, 1 <= m <= 15. The following cases are exhaustive.

### Case 4.1: m <= 13

H is finite, connected, loopless, has fifteen edges with bijective nonzero rank-four labels, and uses independent fair original-vertex bits. The first alternative in INC_DENSE_SUPPORT_v1 applies and gives p >= 3/8. There is no vertex-count restriction needed for this application.

### Case 4.2: m = 14

All hypotheses of INC_SINGLE_DOUBLE_v1 hold: H is finite, connected, loopless, has precisely fifteen edge objects and precisely fourteen distinct unordered endpoint pairs, with the required bijection and independent fair bits. Hence p >= 3/8 for every C.

### Case 4.3: m = 15

There are fifteen distinct endpoint pairs and fifteen edge objects. Therefore no pair is repeated; because loops are excluded, H is simple as an undirected graph. Directions, if supplied, are irrelevant to this undirected graph and to every edge-cut indicator.

If C <= 6, the second alternative in INC_DENSE_SUPPORT_v1 applies and gives p >= 3/8.

If C is 7, 8, or 9, let K count the four-element vertex subsets inducing all six pairs. This is the same quantity in INC_CLIQUE_BOUND_v1 and INC_CLIQUE_PROBABILITY_v1. H is connected, simple, has fifteen edges, and is in their stated vertex-count range. The first contract gives respectively K <= 9, K <= 6, or K <= 5. Applying the second contract with the very same H and labeling yields:

- C = 7: p >= (41-K)/64 >= (41-9)/64 = 32/64 >= 24/64 = 3/8.
- C = 8: p >= (59-K)/128 >= (59-6)/128 = 53/128 >= 48/128 = 3/8.
- C = 9: p >= (120-2K)/256 >= (120-10)/256 = 110/256 >= 96/256 = 3/8.

If C = 10, H satisfies INC_RANK_NINE_TREE_v1: it is connected and loopless with ten vertices, fifteen edges, and at least fourteen represented endpoint pairs (indeed fifteen), with the required labeling and independent bits. Hence p >= 201/512 >= 192/512 = 3/8.

If C >= 11, H has no isolated vertices, fifteen edges, and at least fourteen endpoint pairs. Its number of components is one, so C-1 >= 10. These are exactly the relevant graph hypotheses of INC_SPARSE_SHORT_CYCLES_v1; the labeling and bit-law hypotheses also hold. Therefore p >= 13/32 >= 12/32 = 3/8.

Every possible integer C falls in exactly one of the displayed vertex-count ranges in Case 4.3. Thus every possible H satisfies p >= 3/8.

## 5. Conclusion in the original scope

Sections 2 and 3 show that the original graph G and the connected replacement H have identical laws for their full active-label sets. Section 4 therefore gives

Pr_G[for every nonzero z, D(epsilon) is not a subset of Q_z] >= 3/8

under the original independent fair bits on all vertices of B, including unused ones. Apply the pointwise equivalence of Section 1 to A = D(epsilon) for each assignment. Its event is exactly the existence of an odd zero-sum subset, so that event has the same probability and the same lower bound.

Orientations do not enter any definition except as optional decorations: epsilon_u+epsilon_v is symmetric in its endpoints. All constructions retain edge objects and their distinct labels, and all allowed disconnected graphs, parallel edges, and unused vertices have been addressed. This proves the entire contract from exactly the six authorized premises. No conclusion outside that contract is asserted.

<!-- END SOURCE 45 -->


---

## 46. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/CONTRACT_v1.md

Source bytes: 2091. SHA-256: 6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334.

<!-- BEGIN SOURCE 46 -->
# Rank-four source combination: theorem contract v1

Status: candidate only. This contract makes no verification or promotion claim.

Let V = F_2^4, with addition and the standard dot product over F_2. Let G = (B,E) be any finite loopless multigraph with exactly fifteen edge objects. The vertex set B may contain isolated vertices, G need not be connected, and distinct edge objects may have the same unordered endpoint pair. Let ell: E -> V \ {0} be any bijection. Each edge may also be given either orientation, without restriction.

Assign independent uniform bits epsilon_b in F_2 to all original vertices b in B. For each edge object e with distinct endpoints u_e,v_e, call e active when epsilon_{u_e} + epsilon_{v_e} = 1. Define

D(epsilon) = {ell(e): e in E is active}.

An odd zero-sum subset means a subset S of D(epsilon) with odd cardinality and sum_{a in S} a = 0 in V. Then

Pr_epsilon[there exists an odd zero-sum subset of D(epsilon)] >= 3/8.

In addition, for every bit assignment epsilon, the existence of such a subset is equivalent to D(epsilon) being contained in none of the sets

Q_z = {a in V: a dot z = 1}, for z in V \ {0}.

Consequently,

Pr_epsilon[for every nonzero z in V, D(epsilon) is not a subset of Q_z] >= 3/8.

Both probabilities are under the independent fair bits on all original vertices, with no conditioning or replacement probability model. Empty D(epsilon) does not satisfy either event. All assertions hold for every graph and bijection specified above, including every choice of orientations and every number of unused vertices.

Authorized mathematical premises are exactly the six unchanged contracts copied into DEPENDENCIES: INC_SINGLE_DOUBLE_v1, INC_DENSE_SUPPORT_v1, INC_SPARSE_SHORT_CYCLES_v1, INC_RANK_NINE_TREE_v1, INC_CLIQUE_BOUND_v1, and INC_CLIQUE_PROBABILITY_v1. Their use is authorized by EVIDENCE/GRAPH_SOURCE_ADMISSION/ADMISSION_v1.md and the parent's P0026 premise authorization. Their historical candidate headers are preserved and do not replace that explicit admission. No other inherited mathematical statement is a premise.

<!-- END SOURCE 46 -->


---

## 47. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md

Source bytes: 857. SHA-256: 44b4606f6b77bf33ffcdcff8d94e8d7938d95651386173a2b262ab18c350484a.

<!-- BEGIN SOURCE 47 -->
# Claim contract — `INC-CLIQUE-BOUND-001`, version 1

Status: **candidate**. Candidate identity: `INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md`.

For every finite connected simple undirected graph \(G=(B,E)\) with exactly \(15\) edges and with \(C=|B|\in\{7,8,9\}\), let \(k_4(G)\) be the number of four-element vertex subsets all of whose two-element subsets are edges. Required conclusions are
\[
\begin{aligned}
C=7&\implies k_4(G)\le9,\\
C=8&\implies k_4(G)\le6,\\
C=9&\implies k_4(G)\le5.
\end{aligned}
\]

Simple means edges are unordered pairs of distinct vertices, without repetitions. Copies are counted by their vertex subsets, not by vertex orderings. Every graph satisfying these hypotheses is quantified, without any additional structure or restrictions. Required output: a complete proof of all three inequalities. Promoted dependencies: none.

<!-- END SOURCE 47 -->


---

## 48. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md

Source bytes: 1333. SHA-256: d8e13c0d5316e4ac96a85ee460c2631b77d647aff134787ae35ce29a503cc49f.

<!-- BEGIN SOURCE 48 -->
# Claim contract — `INC-CLIQUE-PROBABILITY-001`, version 1

Status: **candidate**. This contract has no promoted dependencies.

For every finite connected simple graph \(G=(B,E)\) with \(|E|=15\) and \(C=|B|\in\{7,8,9\}\), and every bijection \(\ell:E\to\mathbb F_2^4\setminus\{0\}\), let \(K\) be the number of four-element subsets of \(B\) whose six pairs belong to \(E\). Let \((\varepsilon_v)_{v\in B}\) be independent uniform bits in \(\mathbb F_2\). With the standard binary dot product, define
\[
D_\varepsilon=\{\ell(uv):uv\in E,\ \varepsilon_u\ne\varepsilon_v\},
\qquad
Q_z=\{a\in\mathbb F_2^4:a\cdot z=1\}\quad(z\ne0),
\]
and
\[
p(G,\ell)=\Pr\bigl(\nexists z\in\mathbb F_2^4\setminus\{0\}:D_\varepsilon\subseteq Q_z\bigr).
\]
This probability uses all original vertex-bit assignments. The empty support is contained in every \(Q_z\).

The required final outputs, with no additional hypothesis on \(K\), are
\[
\begin{aligned}
C=7&\quad\Longrightarrow\quad p(G,\ell)\ge\frac{41-K}{64},\\
C=8&\quad\Longrightarrow\quad p(G,\ell)\ge\frac{59-K}{128},\\
C=9&\quad\Longrightarrow\quad p(G,\ell)\ge\frac{120-2K}{256}.
\end{aligned}
\]
The inequalities retain their stated meaning if a right-hand side is nonpositive. No conclusion about the maximum possible \(K\), altered graphs, or the full fixed target is a required output.

<!-- END SOURCE 48 -->


---

## 49. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md

Source bytes: 1420. SHA-256: 3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90.

<!-- BEGIN SOURCE 49 -->
# Claim contract — version 1

Claim identifier: `INC-DENSE-SUPPORT-001`, version `1`.

Status: **candidate**.

Let \(V=\mathbb F_2^4\). For every finite connected loopless multigraph \(G\) with vertex set \(U\), exactly fifteen edges, and every bijection from its edges to \(V\setminus\{0\}\), assign independent uniform bits \(e_i\in\mathbb F_2\) to the original vertices \(i\in U\). Distinct parallel edges have distinct labels. Let \(C=|U|\), and let \(m\) be the number of distinct unordered endpoint pairs represented by the edges. If the edge labelled \(a\) has endpoints \(i_a\ne j_a\), define

\[
D_e=\{a\in V\setminus\{0\}:e_{i_a}+e_{j_a}=1\},
\qquad
Q_z=\{a\in V\setminus\{0\}:a\cdot z=1\}
\quad(z\in V\setminus\{0\}),
\]

where sums and dot products are in \(\mathbb F_2\). If \(m\leq13\) or \(C\leq6\), then

\[
\Pr_e\bigl(\forall z\in V\setminus\{0\},\ D_e\nsubseteq Q_z\bigr)
\geq\frac38.
\]

The empty support is good, since it is contained in every \(Q_z\). The quantification includes all edge multiplicities, vertex counts, and bijective frequency labellings satisfying the stated graph hypotheses. The probability uses the original independent vertex bits. There are no token-score, local-score, sharpness, orientation, degree, or further graph assumptions.

Required output: a complete analytic proof of this exact probability inequality throughout the stated domain.

Promoted dependencies: none.

<!-- END SOURCE 49 -->


---

## 50. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md

Source bytes: 1285. SHA-256: 9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe.

<!-- BEGIN SOURCE 50 -->
# Exact claim contract — `INC_RANK_NINE_TREE_v1`

Status: **candidate**.

Promoted dependencies: none.

Let \(W=\mathbb F_2^4\). Let \(G=(X,E)\) be any connected loopless multigraph with exactly ten vertices and fifteen edges, and let \(\lambda:E\to W\setminus\{0\}\) be a bijection. Assume that at least fourteen distinct unordered vertex pairs occur as endpoints of edges of \(G\). Distinct parallel edges, if present, are separate elements of \(E\) and have distinct labels.

Choose \(\varepsilon\) uniformly from \(\mathbb F_2^X\), with one independent fair bit at every vertex, and define
\[
D_\varepsilon=\{\lambda(uv):uv\in E,\ \varepsilon_u+\varepsilon_v=1\}.
\]
For every \(z\in W\setminus\{0\}\), define
\[
Q_z=\{a\in W:a\cdot z=1\},
\]
where the dot product and the addition in the definition of \(D_\varepsilon\) are over \(\mathbb F_2\). Then
\[
\Pr_\varepsilon\!\left[D_\varepsilon\text{ is contained in no }Q_z\right]\ge\frac{201}{512}.
\]
The empty set is contained in every \(Q_z\), so it does not satisfy the event in this inequality. The quantification includes all choices of the graph and of its label bijection, without any condition on endpoint orientations or local hat scores. The required output is a proof of this entire universally quantified inequality.

<!-- END SOURCE 50 -->


---

## 51. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_SINGLE_DOUBLE_v1/CLAIM_CONTRACT_v1.md

Source bytes: 1255. SHA-256: db8b812b82ed0ef3aaa729de83ab932e9cdfae1abb70af40335f32c6d771b178.

<!-- BEGIN SOURCE 51 -->
# Claim contract — INC-SINGLE-DOUBLE-001 version 1

Status: **candidate**. Promoted dependencies: none.

Let \(V=\mathbb F_2^4\). Let \(G=(B,E)\) be any finite connected loopless multigraph with exactly fifteen edges and exactly fourteen distinct unordered endpoint pairs. Let \(\ell:E\to V\setminus\{0\}\) be any bijection. Parallel edges are distinct elements of \(E\), with distinct labels.

Assign independent uniform bits \(e_i\in\mathbb F_2\) to all original vertices \(i\in B\). Using binary addition and the standard binary dot product, define

\[
D(e)=\{\ell(ij):ij\in E,\ e_i+e_j=1\},
\qquad
Q_z=\{x\in V:x\cdot z=1\}\quad(z\in V\setminus\{0\}).
\]

For every such graph and every such bijection,

\[
\Pr_e\bigl(D(e)\text{ is contained in no }Q_z\bigr)\geq\frac38.
\]

The probability uses all original independent vertex-bit assignments. The empty support is contained in every \(Q_z\), so it is not counted in the event. There is no additional restriction on the vertex count, vertex degrees, frequency placement, or endpoint orientations, and there is no token-score or local-score hypothesis. The required output is a complete analytic proof of the entire universally quantified statement. There are no external mathematical dependencies.

<!-- END SOURCE 51 -->


---

## 52. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md

Source bytes: 1393. SHA-256: 9a9f85084125db86167d205fbb7dd27941bd531fa7e8c3b618cb8353e5d9bc43.

<!-- BEGIN SOURCE 52 -->
# Claim contract — `INC-SPARSE-SHORT-CYCLES-001` v1

Status: **candidate**.

Let \(G=(W,E)\) be any finite loopless multigraph with no isolated vertices and exactly fifteen edges. Assume that at least fourteen distinct unordered endpoint pairs are represented by its edges. Let \(\kappa\) denote the number of connected components of \(G\), and assume \(|W|-\kappa\geq10\). Let \(\lambda:E\to\mathbb F_2^4\setminus\{0\}\) be any bijection, where addition and the dot product in \(\mathbb F_2^4\) are taken modulo two.

Choose the bits \((e_w)_{w\in W}\) independently and uniformly from \(\mathbb F_2\). Define
\[
D(e)=\{\lambda(uv):uv\in E,\ e_u\ne e_v\},
\qquad
Q_z=\{a\in\mathbb F_2^4:a\cdot z=1\}
\quad\bigl(z\in\mathbb F_2^4\setminus\{0\}\bigr).
\]
For every graph and labeling satisfying these hypotheses,
\[
\Pr\!\left(\text{for every }z\in\mathbb F_2^4\setminus\{0\},\ D(e)\not\subseteq Q_z\right)
\geq\frac{13}{32}.
\]

The quantifiers include disconnected graphs, arbitrary vertex degrees, the possible single doubled endpoint pair, every bijective labeling, and every vertex-bit assignment under the stated probability law. The empty set \(D(e)\), if it occurs, is a subset of every \(Q_z\). No score, orientation, sharpness, or equality hypothesis is imposed.

Promoted dependencies: none. Required output: a complete proof of this universally quantified probability inequality.

<!-- END SOURCE 52 -->


---

## 53. CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTED_STATEMENT_v1.md

Source bytes: 2091. SHA-256: 6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334.

<!-- BEGIN SOURCE 53 -->
# Rank-four source combination: theorem contract v1

Status: candidate only. This contract makes no verification or promotion claim.

Let V = F_2^4, with addition and the standard dot product over F_2. Let G = (B,E) be any finite loopless multigraph with exactly fifteen edge objects. The vertex set B may contain isolated vertices, G need not be connected, and distinct edge objects may have the same unordered endpoint pair. Let ell: E -> V \ {0} be any bijection. Each edge may also be given either orientation, without restriction.

Assign independent uniform bits epsilon_b in F_2 to all original vertices b in B. For each edge object e with distinct endpoints u_e,v_e, call e active when epsilon_{u_e} + epsilon_{v_e} = 1. Define

D(epsilon) = {ell(e): e in E is active}.

An odd zero-sum subset means a subset S of D(epsilon) with odd cardinality and sum_{a in S} a = 0 in V. Then

Pr_epsilon[there exists an odd zero-sum subset of D(epsilon)] >= 3/8.

In addition, for every bit assignment epsilon, the existence of such a subset is equivalent to D(epsilon) being contained in none of the sets

Q_z = {a in V: a dot z = 1}, for z in V \ {0}.

Consequently,

Pr_epsilon[for every nonzero z in V, D(epsilon) is not a subset of Q_z] >= 3/8.

Both probabilities are under the independent fair bits on all original vertices, with no conditioning or replacement probability model. Empty D(epsilon) does not satisfy either event. All assertions hold for every graph and bijection specified above, including every choice of orientations and every number of unused vertices.

Authorized mathematical premises are exactly the six unchanged contracts copied into DEPENDENCIES: INC_SINGLE_DOUBLE_v1, INC_DENSE_SUPPORT_v1, INC_SPARSE_SHORT_CYCLES_v1, INC_RANK_NINE_TREE_v1, INC_CLIQUE_BOUND_v1, and INC_CLIQUE_PROBABILITY_v1. Their use is authorized by EVIDENCE/GRAPH_SOURCE_ADMISSION/ADMISSION_v1.md and the parent's P0026 premise authorization. Their historical candidate headers are preserved and do not replace that explicit admission. No other inherited mathematical statement is a premise.

<!-- END SOURCE 53 -->


---

## 54. AUDITS/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTION_v1.md

Source bytes: 2104. SHA-256: fe0a0c321c2043a741b370eb61b0463c5520007e775074f994085418cc649ffa.

<!-- BEGIN SOURCE 54 -->
# R4C001 v1 promotion

2026-10-07 22:10 UTC. Status: promoted. Proofe8c928a1c9ad1a5f0de04d45f41af1f1c766ddf1fa7be59d4f136a1eda8aa635; contract6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334; acceptedbrieff20d1646f92bdc563945a41d8577064da96e9b392b4def49c0bc30a3eea4fb61; author43f25d493b89c452e1b5af2602f00b9409402d1fcff6ff986f9cae40688a2621.

Soleimportedpremises: sixunchangedgraphcontracts in thiscandidate'sDEPENDENCIES directory, admittedP0026 under EVIDENCE/GRAPH_SOURCE_ADMISSION/ADMISSION_v1.md. Their exacthashes are bound ineachgate; historicalarchivallimitations remaintransitive, nofreshhistoricalreconstruction/replay/outsideauditclaimed.

Completecadence: leakagePASSfdb1779a4fbd6f242b1163ea0d1b21c3fd9dd6aa5876d0be2305e3df6c4cba7b; hostilePASS9bc1e971d5a33fcc10d8344fc96e17306d2fdfeb0781550f0ccb587f693670e0, manifest3c65511970b9a550264bc232e1dc501c40e9c4339591cffeda09fa6804a5c56b; completeblindreconstruction64a829a0e5be1169c3f2911a73ce9027b3d9d390880e981f064832e004bdc7ff, manifestd1800e04a3f524b5c724a0597b06457585e910a05851426144169e777124bf27; comparisonPASS9139ae697c39b15fc4c872943dfdb167a0ac3c4876eb0502f2980bd38da1dacf, manifeste1246dc4266257facb40ba6a6b30f0a6c5bb03072c3315d2a5fb344e1a254962.

Root fullyreadproof/contract/brief/author, allgatesandmanifests(includingreconstructionmanifest'sfullinputcopies), andverifiedexacthashes. Currentr6checklisthash4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd matcheshostile; nosupplementneeded. Failedrelativepathreads exposednocontent andremainrecorded. Comparisonexactlyequatesfullroot-relativecutlaw andexplicitcoupling, withno conditioning/marginalshortcut.

Theexactversionbecameverifier-backed andisrecordedPROVEDP0030. Everyfinite15edge looplessbijectivelynonzeroF2^4labelledgraph, includingdisconnected/parallel/unusedvertices, hasoddactivezero-relationprobability>=3/8 underactualindependentvertexbits. Pointwiseequivalencewithnoncontainmentinallfunctional-one setsalsoincluded. Nohatgamebound/equality/minimalitypromoted. No newcomputationoroutsidefamily/humanaudit. Strongestlabelpromoted.

<!-- END SOURCE 54 -->


---

## 55. CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PROOF_v1.md

Source bytes: 13468. SHA-256: 61396440aa10ca3c2a3448c67d992f6ed2e79dead86e6beefdc1ee6ba4e63268.

<!-- BEGIN SOURCE 55 -->
# Modular sharp high-rank odd-relation theorem: proof v1

2026-10-07 UTC. New candidate production, version 2. Not promoted, independently reconstructed, or an independent search wave. No gate status is inherited from version 1, whose failed conditional-union argument is not used here.

## 1. Theorem and exact imported premises

For every integer d >= 5, let B be a finite vertex set, E a set of exactly 2^d-1 loopless edge objects on B, and ell:E -> F_2^d minus {0} a bijection. Parallel edges, disconnectedness, isolated vertices, and arbitrary orientations are allowed. With independent fair bits epsilon_w on all original vertices, call xy active when epsilon_x+epsilon_y=1. Let O be the event that the active labels contain an odd-cardinality subset summing to zero. Then Pr(O) >= 1/2. The constant is attained by an actual graph in each dimension d >= 5.

Only two externally proved statements are assumed:

- R4C001, the exact adjacent file PREMISES/R4C001_STATEMENT_v1.md, SHA-256 6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334. We use its lower bound 3/8 for every loopless full-nonzero-labelled rank-four graph under independent fair original vertex bits.
- CDP001, the exact adjacent file PREMISES/CDP001_STATEMENT_v2.md, SHA-256 79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58. In the full rank-five graph of multiplicity at most two with a doubled pair labelled a,b, its event Q is that this pair is active and the (a+b)-labelled edge inactive. It supplies Pr(Q)=1/4 and Pr(O | Q) >= 3/8.

These are admitted as promoted premises by MODULAR_HALF_PRODUCTION_BRIEF_v2.md. Their unchanged historical wording remains intact, including headers and embedded dependency references. Those references do not introduce additional direct premises here: in particular MAC001 and the six historical rank-four contracts are not read or invoked separately. All other ingredients used in this proof are established below. Exposure to the old proof is provenance, not a premise or verification credit.

We first establish the theorem in dimension five. Let V=F_2^5 for Sections 2–6.

## 2. Elementary facts proved from definitions

### 2.1 The functional criterion

For any A subset of V minus {0}, the following are equivalent: A has no odd zero-sum subset; there exists a nonzero linear functional z on V with z(a)=1 for every a in A.

If such z exists, applying it to an odd zero sum gives 0=1, a contradiction. Conversely, suppose no odd zero-sum subset exists. A representation of a vector of span(A) by a sum of members of A is assigned the parity of its number of summands. If two representations give the same vector, cancel the labels occurring an even number of times in their combined list. The remaining distinct labels form a zero-sum subset, whose cardinality must be even. Thus the two parities agree. This defines a well-defined linear functional on span(A), by concatenation of representations. It equals one on A. When A is nonempty it is nonzero and extends to V by extending a basis and assigning arbitrary values on added basis vectors. If A is empty choose any nonzero functional on V. This proves the criterion in every case.

For nonzero z let H_z=ker(z), and let F_z be the event that all edges labelled by H_z minus {0} are inactive. Every H_z has dimension four and exactly fifteen nonzero labels. Applying the criterion to the active labels gives the exact event identity

O^c = union over nonzero z of F_z.                              (2.1)

The same proof of the criterion works in every positive ambient dimension.

### 2.2 Incidence rank, counting, and conditioning

For an edge set K on B, its incidence row for edge xy is the vector with ones at x,y and zeros elsewhere, over F_2. Write r(K) for the rank of these rows. In each connected component the equations epsilon_x+epsilon_y=0 on all its edges force a common bit, and any common bit satisfies them. Thus if nontrivial component sizes are n_i, the homogeneous system has one free bit per such component and per isolate, and rank-nullity gives

r(K)=sum_i(n_i-1).                                             (2.2)

A consistent system prescribing edge activity values is a translate of this homogeneous solution space. Under the original independent fair vertex bits, its probability is therefore 2^{-r(K)}; an inconsistent system has probability zero. This is a vertex-bit calculation, not an independent-edge model.

Conditional on K being inactive, its component bits are independent fair bits: each choice of those common bits is one distinct original assignment and has the same probability. Consequently, if u,v are in the same K component, K-inactivity precludes uv activity. If they are in different components, imposing uv activity is consistent and adds one to the rank. Hence

Pr(K inactive and uv active)=2^{-r(K)-1}                       (2.3)

in the latter case. Here singletons count as components.

If K has at most M edges per unordered endpoint pair, its edge count is at most

M sum_i binom(n_i,2) <= M binom(r(K)+1,2).                     (2.4)

The first bound counts pairs within each component. Put r_i=n_i-1; the difference between binom(sum_i r_i+1,2) and sum_i binom(r_i+1,2) is sum_{i<j}r_i r_j. This proves the second bound and shows that equality with positive total rank requires exactly one nontrivial component.

## 3. The simple-graph case

Assume all distinguished endpoint pairs are different. A kernel graph has fifteen edges, so (2.4) forces its rank to be at least five. Rank exactly five forces equality in (2.4): there is one nontrivial component on six vertices containing every possible pair, namely K_6.

At most one kernel graph has rank five. Indeed, distinct nonzero functionals on V are independent, so their kernels intersect in a three-dimensional subspace. Their full nonzero label sets have exactly seven common labels. If both kernel graphs were complete graphs on six-vertex supports S,T, simplicity would imply that their common edge objects were precisely the pairs from S intersect T. The number of common edges would be binom(|S intersect T|,2). For |S intersect T| from zero through six the possible values are 0,1,3,6,10,15, never seven. This is impossible.

There are 31 nonzero functionals. From (2.1), (2.2), and the union bound, if a rank-five kernel exists,

Pr(O^c) <= 2^{-5}+30*2^{-6}=1/2.

If none exists the bound is 31*2^{-6}<1/2. The theorem follows in the simple case.

## 4. Bundles and a checked contraction

A bundle is the full set of distinguished edge objects with one fixed unordered endpoint pair; identify it also with its label set. If any bundle contains an odd zero-sum subset, the event that its endpoints have different bits implies O. Its endpoints are distinct, so that event has probability 1/2 and proves the theorem.

Henceforth assume every bundle has no odd zero-sum subset. Fix a bundle P on u,v of size at least two. By the functional criterion there is a nonzero h with h(p)=1 for all p in P. Set H=ker(h). No label of P is in H.

Let I be the event epsilon_u=epsilon_v, of probability 1/2. Conditional on I, identify u,v as one vertex and retain exactly the edges labelled by H minus {0}. This is loopless: the only edges that could become loops under this identification are precisely the edges on the pair u,v, and none of their labels is retained. Other edges, including newly parallel edges, are allowed. There are exactly fifteen retained edges with the full nonzero label set of H.

For completeness, if |B|=n, each assignment to the common bit and the other n-2 original vertex bits corresponds to one original assignment of probability 2^{-n}. Dividing by Pr(I)=1/2 gives probability 2^{-(n-1)} for each assignment on the contracted vertex set. Thus its bits have exactly the independent fair law, simultaneously for all retained edge activities. A linear isomorphism H -> F_2^4 preserves zero sums and cardinalities. Every hypothesis of R4C001 is now satisfied, and its odd-relation event is contained in O. Therefore

Pr(O | I) >= 3/8,  and Pr(O intersect I) >= 3/16.             (4.1)

Only this explicitly checked conditional contraction invokes R4C001.

## 5. A bundle with at least three labels

Suppose P has at least three labels, still assuming no bundle contains an odd zero sum. Fix a in P and define U=span{p+a:p in P}. There are two distinct nonzero differences, linearly independent over F_2, so dim(U)>=2. The functional h from Section 4 vanishes on U and equals one on P. Hence P is disjoint from U.

Let A be uv activity, of probability 1/2, and K_U the full subgraph of edges labelled by U minus {0}. If O fails on A, the functional criterion supplies z equal to one on all active labels, hence on P. It vanishes on all p+a, thus on U. Any active label in U would have z-value one and zero simultaneously. Therefore failure on A implies K_U inactive.

Put rho=r(K_U). It is at least two. Rank zero is impossible because U has nonzero labels and their edges are loopless. If rho=1, (2.2) places all its edges on one endpoint pair. Choose independent x,y in U. The three labels x,y,x+y would then lie in that single bundle and form an odd zero sum, contradicting the standing assumption.

If K_U connects u,v, its inactivity is incompatible with A. Otherwise (2.3) and Pr(A)=1/2 give

Pr(K_U inactive | A)=2^{-rho}<=1/4.

Thus in either case Pr(O | A)>=3/4. Together with (4.1),

Pr(O)>= (1/2)(3/8)+(1/2)(3/4)=9/16>=1/2.                    (5.1)

This completes all cases with a bundle of size at least three.

## 6. The doubled-pair case: direct use of CDP001

The only remaining case is maximum multiplicity at most two, with at least one doubled pair u,v. Denote its labels by a,b and put c=a+b. Distinct nonzero vectors over F_2 are independent, so c is nonzero and different from a,b. Its unique labelled edge cannot be on u,v, since that pair already has exactly two edges.

Partition the original vertex-bit space into

I = {uv inactive},
J = {uv active and the c-labelled edge active},
Q = {uv active and the c-labelled edge inactive}.

The incidence rows for uv and the c edge are distinct nonzero vectors, since their unordered pairs differ. Two distinct nonzero vectors over F_2 are independent. By the consistent affine-system count of Section 2.2, their two activity values are jointly uniform: the rank-two linear map onto F_2^2 has equally sized fibers. Therefore Pr(I)=1/2 and Pr(J)=Pr(Q)=1/4. On J, the active labels a,b,c form an odd zero sum, so Pr(O intersect J)=1/4.

The graph has exactly 31 loopless edge objects, a bijection with F_2^5 minus {0}, multiplicity at most two, and the doubled pair required by CDP001. The bits are still the original independent fair vertex bits; Q and O are exactly the events in that premise. Thus CDP001 supplies Pr(O | Q)>=3/8, without any conditional union or forest argument being assumed or reconstructed here. For I, Section 4 applies to the two-label bundle, giving (4.1). Summing disjoint branches yields

Pr(O)>=3/16+1/4+(1/4)(3/8)=17/32>=1/2.                     (6.1)

This use of the admitted conditional theorem replaces the failed proof-bearing branch of version 1. It imports neither that branch's derivation nor any old success status.

The simple case, odd-relation bundle case, larger-bundle case, and this doubled-pair case exhaust all loopless full-labelled rank-five graphs. The dimension-five theorem is proved.

## 7. Full-label restriction and sharpness in every dimension

For d>=5 choose any five-dimensional linear subspace L of F_2^d. Retain exactly the edge objects whose labels belong to L minus {0}. There are exactly 31, with a bijection onto that full nonzero label set. Keep every original vertex and its bit. The resulting graph is loopless; arbitrary parallels, orientations, isolates, and disconnected components remain permitted. Restricting edges imposes no condition on the bits and changes none of their joint distribution. Identify L linearly with F_2^5 and apply the dimension-five result. An odd zero relation among retained active labels is also an odd zero relation among the original active labels, since the inclusion L -> F_2^d preserves addition. Thus Pr(O)>=1/2 for every d>=5, under the actual original probability law.

For sharpness fix d>=5, take two vertices u,v, and place one edge with those endpoints for each of the 2^d-1 nonzero labels. The graph is loopless and has the required bijection. When epsilon_u=epsilon_v the active label set is empty and O fails. When epsilon_u differs from epsilon_v, all labels are active. For any independent x,y in F_2^d, the three distinct nonzero labels x,y,x+y sum to zero. Thus O holds exactly when the two bits differ, which has probability 1/2. This is an actual sharp witness for each required dimension. Orientations and extra isolated vertices do not affect it.

## 8. Scope and status

The result is solely this sharp graph probability theorem relative to the two admitted premises. No equality classification or numerical Levine-game conclusion is asserted. All other branch arguments, rank facts, probability laws, contraction checks, subspace restrictions, and witnesses were proved internally. No mathematical execution was used. The old packet and its failed gates are preserved untouched; this packet requires its own future reviews and is not promoted. Full source exposure and administrative hashes are recorded separately in AUTHOR_INPUT_MANIFEST_v1.md.

<!-- END SOURCE 55 -->


---

## 56. CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/CONTRACT_v1.md

Source bytes: 1812. SHA-256: cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8.

<!-- BEGIN SOURCE 56 -->
# Modular sharp high-rank odd-relation theorem: contract v1

Status: new candidate only; no inherited verification or promotion.

## Exact admitted premises

R4C001: PREMISES/R4C001_STATEMENT_v1.md, copied unchanged from CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTED_STATEMENT_v1.md; SHA-256 6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334.

CDP001: PREMISES/CDP001_STATEMENT_v2.md, copied unchanged from CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/CONTRACT_v1.md; SHA-256 79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58.

These are the only assumed mathematical statements. Their premise authorization is the modular production brief; historical wording in the copied statements is preserved.

## Domain and definitions

For every integer d>=5, let B be a finite vertex set and E exactly 2^d-1 edge objects, each having two distinct endpoints in B. Distinct objects may share an unordered endpoint pair. Disconnected components, isolated vertices, and arbitrary orientations are permitted. Let ell:E -> F_2^d minus {0} be a bijection. Nondistinguished edges, if present, have no role.

Assign independent uniform F_2 bits epsilon_b to all original vertices. An edge xy is active when epsilon_x+epsilon_y=1. Let D(epsilon) be the set of labels of active edges, and O the event that some S subset of D(epsilon) has odd cardinality and sum_{a in S} a=0. The empty active label set does not satisfy O.

## Final outputs

For every graph and bijection specified above, Pr(O)>=1/2 under the original independent fair vertex-bit law.

For each integer d>=5, there exists an actual graph and bijection satisfying these hypotheses with Pr(O)=1/2. Consequently the constant is sharp in every such dimension.

No equality classification or game-value conclusion is part of this contract.

<!-- END SOURCE 56 -->


---

## 57. CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PREMISES/CDP001_STATEMENT_v2.md

Source bytes: 1458. SHA-256: 79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58.

<!-- BEGIN SOURCE 57 -->
# Modular conditional doubled-pair theorem: contract v1

## Sole mathematical premise

Assume MAC001, the marked affine-core structure statement in PREMISES/MAC001_STATEMENT_v1.md, copied unchanged from CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/CONTRACT_v2.md. Its SHA-256 is 44147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33. No other mathematical premise is admitted.

## Domain, definitions, and required conclusions

Let G be a finite loopless multigraph with vertex set B and exactly 31 edge objects E. Assume that at most two edge objects have any given unordered endpoint pair. Let ell:E -> F_2^5 minus {0} be a bijection. Fix distinct vertices u,v joined by exactly two edge objects, whose labels are a and b, and put c=a+b.

Assign independent uniform bits epsilon_w in F_2 to every original vertex w in B. An edge with endpoints x,y is active if epsilon_x+epsilon_y=1 and inactive otherwise. Write D(epsilon) for the set of labels of active edges. Let

Q = {epsilon_u+epsilon_v=1 and the unique c-labelled edge is inactive},

O = {there exists S contained in D(epsilon) such that |S| is odd and sum_{s in S}s=0 in F_2^5}.

The required conclusions are

Pr(Q)=1/4,

Pr(O | Q)>=3/8.

These assertions hold with arbitrary disconnected components, unused vertices, and orientations of the edge objects. All probabilities are taken under the independent fair bits on the original vertices. The empty active label set does not satisfy O.

<!-- END SOURCE 57 -->


---

## 58. CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PREMISES/R4C001_STATEMENT_v1.md

Source bytes: 2091. SHA-256: 6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334.

<!-- BEGIN SOURCE 58 -->
# Rank-four source combination: theorem contract v1

Status: candidate only. This contract makes no verification or promotion claim.

Let V = F_2^4, with addition and the standard dot product over F_2. Let G = (B,E) be any finite loopless multigraph with exactly fifteen edge objects. The vertex set B may contain isolated vertices, G need not be connected, and distinct edge objects may have the same unordered endpoint pair. Let ell: E -> V \ {0} be any bijection. Each edge may also be given either orientation, without restriction.

Assign independent uniform bits epsilon_b in F_2 to all original vertices b in B. For each edge object e with distinct endpoints u_e,v_e, call e active when epsilon_{u_e} + epsilon_{v_e} = 1. Define

D(epsilon) = {ell(e): e in E is active}.

An odd zero-sum subset means a subset S of D(epsilon) with odd cardinality and sum_{a in S} a = 0 in V. Then

Pr_epsilon[there exists an odd zero-sum subset of D(epsilon)] >= 3/8.

In addition, for every bit assignment epsilon, the existence of such a subset is equivalent to D(epsilon) being contained in none of the sets

Q_z = {a in V: a dot z = 1}, for z in V \ {0}.

Consequently,

Pr_epsilon[for every nonzero z in V, D(epsilon) is not a subset of Q_z] >= 3/8.

Both probabilities are under the independent fair bits on all original vertices, with no conditioning or replacement probability model. Empty D(epsilon) does not satisfy either event. All assertions hold for every graph and bijection specified above, including every choice of orientations and every number of unused vertices.

Authorized mathematical premises are exactly the six unchanged contracts copied into DEPENDENCIES: INC_SINGLE_DOUBLE_v1, INC_DENSE_SUPPORT_v1, INC_SPARSE_SHORT_CYCLES_v1, INC_RANK_NINE_TREE_v1, INC_CLIQUE_BOUND_v1, and INC_CLIQUE_PROBABILITY_v1. Their use is authorized by EVIDENCE/GRAPH_SOURCE_ADMISSION/ADMISSION_v1.md and the parent's P0026 premise authorization. Their historical candidate headers are preserved and do not replace that explicit admission. No other inherited mathematical statement is a premise.

<!-- END SOURCE 58 -->


---

## 59. AUDITS/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PROMOTION_v1.md

Source bytes: 2213. SHA-256: 65c41930f91c59d797a31933bcb72dd9486d864523be2cdffddbe0975ca19ec9.

<!-- BEGIN SOURCE 59 -->
# HRP001 v2 promotion
2026-10-07 23:23 UTC. Status: promoted. Root fully read proof, contract, brief, author manifest, exact premise statements, all four gates and all input manifests. Rehashed current bytes and current r6 checklist; all match. Checklist4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd unchanged since hostile review, no supplement required.

Exact SHA256 bindings:
Proof61396440aa10ca3c2a3448c67d992f6ed2e79dead86e6beefdc1ee6ba4e63268
Contractcd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8
Briefacdc805d99f7de65ba2612c4f307fd0c61609e961d5f594cddf4490ec79c2b4c
Authorf2f92570b70e3fa969a194b3aed10f1220338de8fd0eca8a0f8e83492c1521d3
R4C001premise6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334(P0030)
CDP001premise79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58(P0036)
Leakage PASS20a7fc8f6ea2eaefb06c359f769ea8eff80406bc07619142e1f328be9362c4fe
Hostile PASS19d576b6aeff732a2cc5d3e077f49e834471dc7d5411f23c649c01ec17ccc957
Hostile manifest47a575728fdd85ed4173dee071df88c015f158ca1eda63eb1534d8614e77226d
Reconstructionb1a85e710f5dac3fc3ecd7650801baf3bb5c50b307094f121af3266ff3dee3fe
Reconstruction manifest38746124c3bb5a748e9f39e4f1b7a2b38dca542cf3e0c273a6dc01c22692e868
Comparison PASSb7565548e53143cc308b922b5efeb94a7ab0c0f376fda94f664930bbec3e1007
Comparison manifeste3b0f2361d24efe6786f1b149d9651760620be0941d6772a47befd04bc6a7f43

Exact version is verifier-backed and recorded P0038 as promoted. The comparator explicitly reconciles pair-difference versus linear-span inactivity graphs: both prove the same rank-two conditional obstruction and handle the same odd-bundle exception, without asserting those edge sets equal. All graph cases, actual conditioning and fullsubspace transfer, everyd>=5 and actualsharpness checked. No priorv1 gate inherited, its incomplete blind reconstruction remains. R4C001's six inherited sources andCDP001'sMAC001 scope remain attached; no underlying source replay or outside-family/human audit. No mathematical execution in this cadence. This is a sharp graph-probability theorem only, not a numerical game theorem or S0001completion. Future applications require own version-bound cadence.

<!-- END SOURCE 59 -->


---

## 60. CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/PROOF_v1.md

Source bytes: 10804. SHA-256: 7cc5cf368713c0dced35803c83f86af8c36bdd67a71844b5abf029d48b363fcf.

<!-- BEGIN SOURCE 60 -->
# Modular conditional doubled-pair theorem v2

Date: 2026-10-07 UTC. Status: candidate conditional proof; no promotion asserted.

## Scope, dependency, and provenance

This proves exactly the domain and both conclusions of CONTRACT_v1.md in this directory, conditional on MAC001. The sole assumed mathematical premise is the promoted marked affine-core structure contract, CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/CONTRACT_v2.md, SHA-256 44147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33. Its exact bytes are copied to PREMISES/MAC001_STATEMENT_v1.md. No claim about the infinite Levine-hat target follows here.

The older CONDITIONAL_DOUBLE_PAIR_v1 reconstruction was read as candidate proof-bearing provenance. Its mathematical assertions are not assumed. This production is not proof-blind, is not independent search credit, and does not inherit any earlier proof's gates. Every probabilistic, incidence, and rank assertion used below is proved here. MAC001 alone supplies the structural conclusion at its explicitly identified invocation.

## 1. Conditioning on original vertex bits

All linear algebra is over F_2. Let a and b be the labels of the two edge objects with endpoint pair {u,v}; write c=a+b. Bijectivity makes a and b distinct and nonzero, hence linearly independent: the only nonzero scalar in F_2 is 1. Thus c is nonzero and is different from both a and b. The unique c-labelled edge has endpoints x,y with x different from y. Its unordered endpoint pair differs from {u,v}, since a third edge on that pair would violate the multiplicity bound.

Set L=epsilon_u+epsilon_v and M=epsilon_x+epsilon_y. As linear forms on the original finite bit space F_2^B, L and M are nonzero and distinct: their supports are precisely their unordered endpoint pairs. Hence they are linearly independent. The map epsilon -> (L,M) has rank two and is onto F_2^2. Each fiber is a translate of its kernel and has 2^{|B|-2} elements. Uniform independent bits therefore give each output probability 1/4. Since Q={L=1,M=0},

Pr(Q)=1/4.

All subsequent conditioning uses this event in the original bit space.

## 2. A functional description of the failure event

For any subset D of F_2^5 minus {0}, there is no odd-cardinality zero-sum subset of D if and only if a linear functional h on F_2^5 equals 1 on every element of D.

For the forward implication, consider the linear map from the coefficient space F_2^D to F_2^5 taking (t_s) to sum t_s s. Every vector in its kernel has even coefficient sum, by the assumed absence of an odd zero-sum subset. Consequently the coefficient-sum functional factors through the image span(D): define h(sum t_s s)=sum t_s. Two representations differ by a kernel vector, so this is well-defined and linear. Extend a basis of span(D) to one of F_2^5 and set h arbitrarily on the added basis vectors. The result has h(s)=1 for all s in D. Conversely, such an h applied to a zero sum shows that its number of distinct summands is even. For D empty the coefficient space is zero-dimensional and the same proof applies.

On Q, both a and b belong to the active label set D. Thus all possible witnessing functionals lie in

H={h:F_2^5 -> F_2 linear : h(a)=h(b)=1}.

Extend a,b to a basis of F_2^5. Values on its last three vectors are freely chosen, so H has eight elements. Each is nonzero, and each satisfies h(c)=0.

For h in H let G_h be the full spanning graph of the edge objects whose labels s satisfy h(s)=0, and let A_h mean that every edge of G_h is inactive. A nonzero h has kernel dimension four, so G_h has exactly fifteen edge objects, one for each nonzero kernel vector. The statement that h equals 1 on all active labels is precisely A_h. The equivalence just proved gives

O^c intersect Q = Q intersect (union over h in H of A_h).

Every A_h implies M=0, since the c-labelled edge belongs to G_h.

## 3. Direct graph-rank and probability calculations

For any spanning subgraph J on B define r(J)=sum_C (|C|-1), summing over all connected components, including isolated vertices. Every edge of J is inactive exactly when the bits are constant on each component: equality propagates along paths, and constant component bits satisfy every edge. If J has m components, this permits exactly 2^m assignments of the |B| bits, so its probability is 2^{m-|B|}=2^{-r(J)}. Under this constraint, every assignment of the m component bits is equally likely, so those component bits are independent uniform bits.

If u,v lie in the same J-component then the constraint forces L=0. Otherwise their component bits are independent, and L is uniform. In particular, with r_h=r(G_h), because A_h implies M=0,

Pr(A_h | Q)=0 if u,v are connected in G_h,

Pr(A_h | Q)=2^{1-r_h} if u,v are not connected in G_h.

Indeed the second numerator Pr(A_h intersect Q) is 2^{-r_h}/2 and the denominator is 1/4.

A connected component on t+1 vertices can have at most 2 times binomial(t+1,2)=t(t+1) edge objects. Write t_1,...,t_j for the positive component ranks of G_h. Then

15 <= sum_i t_i(t_i+1) <= (sum_i t_i)((sum_i t_i)+1)=r_h(r_h+1),

because expanding the right-hand side adds the nonnegative cross terms 2 sum_{i<j}t_i t_j. For r_h<=3 the last bound is at most 12, so r_h>=4.

If r_h=4 and j>=2, the possible partitions of 4 into positive component ranks are (3,1), (2,2), (2,1,1), and (1,1,1,1). Their respective edge capacities are 14,12,10,8, all less than 15. Thus r_h=4 forces exactly one component containing edges, on five vertices, with every other vertex isolated.

Call h exceptional if r_h=4 and u,v are not connected in G_h. Its unique five-vertex component has vertex set W_h, and W_h does not contain both u and v. For an exceptional h,

Pr(A_h | Q)=1/8.

For every other h the conditional probability is at most 1/16: it is zero if u,v are connected, and otherwise nonexceptionality and r_h>=4 force r_h>=5. Let F be the family of exceptional functionals and k=|F|.

## 4. The explicit MAC001 invocation and the remaining incidence proof

The original graph is finite and loopless, has thirty-one labelled edge objects with maximum endpoint multiplicity two, retains every original vertex, and has the required bijection of labels. The vector a is nonzero and u,v are distinct. The family F consists of distinct linear functionals with h(a)=1. By Section 3, for each h in F its full spanning kernel graph has exactly one component containing edges, that component has five vertices, and all other vertices are isolated. Also W_h does not contain both marks. These verify every hypothesis of MAC001 without adding any assumption to our theorem.

Invoke MAC001. It gives k<=6 and, if k>=3, a six-element subset Z of B containing every W_h and not containing both u and v. This containment and marked-vertex exclusion are the only structural conclusions assumed from the premise. The size bound k<=6 is available but is not needed for the final numerical bound.

We prove separately the incidence facts needed for probabilities. For distinct exceptional h,j, these two nonzero functionals are linearly independent: over F_2 any nontrivial dependence between two distinct nonzero functionals is impossible. The joint kernel has dimension three and contains exactly seven nonzero vectors. Label bijectivity therefore gives exactly seven common edge objects in G_h and G_j, and their union has fifteen plus fifteen minus seven, or twenty-three, edge objects.

Every common edge has both endpoints in W_h intersect W_j. A set of at most three vertices supports at most 2 times binomial(3,2)=6 edge objects, so |W_h intersect W_j|>=4. Equality of the five-element sets is impossible: their union graph would then have twenty-three edge objects on five vertices, whose capacity is 2 times binomial(5,2)=20. Consequently

|W_h intersect W_j|=4, and |W_h union W_j|=6.

When k>=3, each union W_h union W_j is a six-element subset of the six-element Z supplied by MAC001, so it equals Z. Each of the two kernel graphs is connected on its own five-vertex set; their four common vertices ensure that their union is connected on Z. Requiring every edge of this union to be inactive is therefore exactly the event

T={all six original vertex bits on Z agree}.

It follows that A_h intersect A_j=T for every distinct exceptional pair. Moreover T is contained in every exceptional A_h, because all of its edge endpoints lie in Z. These are equalities and inclusions on the entire original probability space, not merely after conditioning.

## 5. Conditional union calculation and conclusion

If k<=2, apply the union bound on the conditional probability space Q and the estimates from Section 3:

Pr(O^c | Q) <= k/8+(8-k)/16=(8+k)/16 <=10/16.

If k>=3, use Z and T from Section 4. Out of the 2^6 assignments on Z exactly two have all bits equal, so Pr(T)=1/32. The c-labelled edge belongs to every exceptional kernel graph and hence has endpoints in Z. Thus T implies M=0. Since u,v are not both in Z, at least one of their bits remains outside Z. Conditional on T the outside bits are still independent fair bits, independent of the common bit on Z. If exactly one of u,v is outside, its fair bit makes L uniform; if both are outside, the sum of their independent fair bits makes L uniform. Therefore

Pr(T intersect Q)=Pr(T)/2=1/64,

Pr(T | Q)=(1/64)/(1/4)=1/16.

The k events A_h minus T for exceptional h are pairwise disjoint, since every pairwise intersection of the A_h is T. They and T partition the exceptional union. Additivity, with all probabilities conditional on Q, therefore gives

Pr(union over h in F of A_h | Q)
= Pr(T | Q)+sum_{h in F}(Pr(A_h | Q)-Pr(T | Q))
=1/16+k(1/8-1/16)=(k+1)/16.

Adding the union bound for the other 8-k events yields

Pr(O^c | Q) <= (k+1)/16+(8-k)/16=9/16<=10/16.

In either case Pr(O | Q)>=1-10/16=3/8. Together with Section 1 this is exactly the required pair of conclusions.

## 6. Domain and dependency check

Nothing was assumed about connectivity of the original graph. Isolated vertices are included throughout; extra components are included in r(J). Parallel edge objects were kept distinct for label counts, capacities and intersections. Orientations play no role in endpoint sums or connectivity. The empty active set is handled in Section 2 and does not satisfy O; on Q it cannot occur because a and b are active. The model always uses independent fair bits on original vertices, never newly postulated independent bits on a quotient graph. Component-bit distributions were derived by counting original assignments.

The sole unproved mathematical statement invoked is MAC001 at Section 4. The prior reconstruction is disclosed exposure, not a logical dependency. There is no remaining gap relative to MAC001, no strengthened universal conclusion claimed, and no assertion of a proof or refutation of V_2=7/20.

<!-- END SOURCE 60 -->


---

## 61. CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/CONTRACT_v1.md

Source bytes: 1458. SHA-256: 79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58.

<!-- BEGIN SOURCE 61 -->
# Modular conditional doubled-pair theorem: contract v1

## Sole mathematical premise

Assume MAC001, the marked affine-core structure statement in PREMISES/MAC001_STATEMENT_v1.md, copied unchanged from CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/CONTRACT_v2.md. Its SHA-256 is 44147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33. No other mathematical premise is admitted.

## Domain, definitions, and required conclusions

Let G be a finite loopless multigraph with vertex set B and exactly 31 edge objects E. Assume that at most two edge objects have any given unordered endpoint pair. Let ell:E -> F_2^5 minus {0} be a bijection. Fix distinct vertices u,v joined by exactly two edge objects, whose labels are a and b, and put c=a+b.

Assign independent uniform bits epsilon_w in F_2 to every original vertex w in B. An edge with endpoints x,y is active if epsilon_x+epsilon_y=1 and inactive otherwise. Write D(epsilon) for the set of labels of active edges. Let

Q = {epsilon_u+epsilon_v=1 and the unique c-labelled edge is inactive},

O = {there exists S contained in D(epsilon) such that |S| is odd and sum_{s in S}s=0 in F_2^5}.

The required conclusions are

Pr(Q)=1/4,

Pr(O | Q)>=3/8.

These assertions hold with arbitrary disconnected components, unused vertices, and orientations of the edge objects. All probabilities are taken under the independent fair bits on the original vertices. The empty active label set does not satisfy O.

<!-- END SOURCE 61 -->


---

## 62. CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/PREMISES/MAC001_STATEMENT_v1.md

Source bytes: 1246. SHA-256: 44147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33.

<!-- BEGIN SOURCE 62 -->
# Marked affine-core structure: theorem contract v2

Let G be a finite loopless multigraph with original vertex set V and exactly 31 distinct edge objects. At most two edge objects have any given unordered pair of distinct endpoints. All isolated or unused vertices remain in V. Edges may have arbitrary orientations, which are ignored for connectivity and endpoint multiplicity. Let lambda be a bijection from the edge objects of G to F_2^5 minus {0}.

Fix any nonzero vector a in F_2^5 and any two distinct marked vertices u,v in V. There is no adjacency assumption on u,v and no requirement that G have a doubled pair.

Let F be any family of distinct linear functionals h:F_2^5 -> F_2 with h(a)=1. For every h in F, form the full spanning kernel graph G_h on V by including exactly those edge objects e satisfying h(lambda(e))=0. Assume G_h has exactly one component containing an edge, that this component has exactly five vertices, and that all other vertices are isolated. Denote the vertex set of that component by W_h, and assume that W_h does not contain both u and v.

Then |F|<=6. Moreover, if |F|>=3, there exists Z contained in V with exactly six elements such that W_h is contained in Z for every h in F and u,v are not both in Z.

<!-- END SOURCE 62 -->


---

## 63. AUDITS/CONDITIONAL_DOUBLE_PAIR_v2/PROMOTION_v1.md

Source bytes: 2427. SHA-256: 7f489a902ad769b5ca94b88080208d3f222f3a62e3620352d39e6ec93d6139e9.

<!-- BEGIN SOURCE 63 -->
# CDP001 v2 promotion
2026-10-07 23:08 UTC. Status: promoted. Exact contract Pr(Q)=1/4 and Pr(O|Q)>=3/8 on all stipulated31-edge maximum-multiplicity-two rank-five graphs, original independent vertex bits. Sole promoted premise MAC001.
Root fully read every proof/contract/brief, author and placement records, gate and input manifest. Rehashed current proof/contract/brief/premise, all gates, and checklist; bindings match. Current r6 checklist4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd unchanged since hostile review, no supplement required.

Exact SHA256 bindings:
Proof7cc5cf368713c0dced35803c83f86af8c36bdd67a71844b5abf029d48b363fcf
Contract79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58
Brief85b805d1b58a5abc5bbc11838e5b7a9ab0bfa587ed434fef918a60d831b4b4b2
Author748c89198f1e1deb7ba81411ea82a855f2a8d559cc31b7534c8af98abdf25adb
Premise MAC00144147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33, P0034
Placement addendum07d089034bc3c79ea77a1cc0f8d1c125a5ff119c26656e5b5b1648bc7d68166e
Leakage PASSf015fbe83dbe9d4a29447e03e3ca8bffcb9e82304c4178fca9ba56a8b61f0261
Hostile PASS79c636dae1567e73cc33a1240d8bc185e282be08cc37c9941aa4cbd6e632ff77
Hostile manifest44526632e08805fcc5769d658b395812e052837bdadf9981c1444f824dea85b3
Reconstructionaa2d724e8962106de50cdb1189ac5d17e2274cce230de7d6157e7e49d2f2f2eb
Reconstruction manifeste1ea59cd48572933ce28915c2aa9cc9487fcb3479835cbb8c71ac28c5bbdf959
Comparison PASS7cc41fac6c30f900c29d3e696cf4e2032836486c1c16d802d247f1bf2dbe7fd3
Comparison manifest63a3560d0c52d663a6111eead74e71a33a5b24b1210574c1c0acc6a4fa7bb319

The amended comparison explicitly maps the event definitions before/after intersection with marked inequality; they give identical conditional union probabilities and the same MAC001-based mechanism. Exact version is verifier-backed and recorded P0036 promoted. Original conditionalv1 forest-mechanism comparison failure remains untouched and unvalidated. Source reconstruction exposure disclosed; no blind-discovery claim for author. Premise-placement failure was administrative, repaired with identical bytes and preserved notice, not a mathematical edit or retry of failed correctness.
No outside-family/human audit or mathematical execution occurred. No high-rank half-probability, numerical game consequence or S0001 completion follows automatically; each future composition needs its own exact contract/cadence.

<!-- END SOURCE 63 -->


---

## 64. CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/PROOF_v1.md

Source bytes: 9000. SHA-256: 75dd8344bc24885ab2a28154a1315fdb683b2ac1ed813f4107c3276c94bd58f3.

<!-- BEGIN SOURCE 64 -->
# Marked affine-core structure: standalone candidate proof

Date: 2026-10-07 UTC. Version: v1. Status: candidate only.

## Theorem and full model

Let G be a finite loopless multigraph with vertex set V and exactly 31 distinct edge objects. For each unordered pair of distinct vertices, at most two edge objects have that endpoint pair. Let lambda be a bijection from the edge objects onto the nonzero vectors of F_2^5. Edge orientations, if assigned, are arbitrary; connectivity and endpoint pairs in this theorem refer to the underlying undirected graph. The original vertex set is retained, including all isolated or unused vertices.

Fix a nonzero vector a in F_2^5 and distinct marked vertices u,v in V. Let F be a family of distinct linear functionals h:F_2^5 -> F_2 satisfying h(a)=1. For each h in F, let G_h be the full spanning subgraph consisting of all edges e for which h(lambda(e))=0. Assume that G_h has exactly one connected component containing an edge, that this component has five vertices, and that its vertex set W_h does not contain both u and v. All other vertices of G_h are isolated.

Then |F|<=6. If |F|>=3, there is a set Z contained in V with exactly six elements such that W_h is contained in Z for every h in F and u,v are not both in Z.

Neither adjacency of u and v nor a doubled endpoint pair is assumed.

## 1. Linear incidences, proved in the stated domain

All linear algebra here is over F_2. The dual space of F_2^5 has five coordinate functionals as a basis: a linear functional is uniquely determined by its values on the five standard basis vectors. Thus it has 32 elements, and F is finite.

We will use the following kernel count, with its justification. If r linearly independent functionals on F_2^5 are specified, extend them to a basis of the dual space. Such an extension can be obtained by repeatedly choosing a functional outside the span of the current independent list until that span is the full five-dimensional dual space. The map taking a vector to the five values of the resulting basis of functionals is injective: if all five values vanish, all functionals vanish on that vector, including the coordinate functionals, so the vector is zero. The map is therefore bijective between two sets each of size 32. Requiring the first r values to vanish leaves exactly 2^(5-r) choices for the remaining values. Hence the common kernel contains exactly 2^(5-r) vectors, of which exactly one is zero.

Every h in F is nonzero because h(a)=1. Each kernel consequently has 15 nonzero vectors, so its full kernel graph G_h has exactly 15 edge objects by the label bijection.

Two distinct members h,k of F are independent. A dependence between two nonzero functionals over F_2 would have both coefficients equal to one and would say h=k. Their kernels therefore have exactly seven common nonzero vectors. The full kernel graphs share precisely seven edge objects, since an edge belongs to both if and only if its label belongs to both kernels. Their edge union has 15+15-7=23 edge objects.

Any three distinct members h_1,h_2,h_3 of F are also independent. A nonempty dependence with one term would make a functional zero, and one with two terms would identify two of them. The only other possible dependence is h_1+h_2+h_3=0. Evaluating it at a yields 1+1+1=0, which is false in F_2. Their kernels consequently have exactly three common nonzero vectors.

This triple-independence argument uses only the common condition h(a)=1. It requires no second fixed vector or second prescribed functional value.

## 2. Capacities and distinct supports

For any t-element vertex set S, at most t(t-1) edge objects of G can have both endpoints in S. Indeed, looplessness leaves exactly t(t-1)/2 unordered pairs, and each pair supports at most two edge objects. In particular the capacities on three, four, and five vertices are six, twelve, and twenty, respectively. These bounds apply to all edge objects of G together, not separately to its subgraphs.

By hypothesis every edge of G_h has both endpoints in W_h: every component outside its unique component containing an edge is isolated. Each W_h has five elements.

Take distinct h,k in F. Their seven common edges all have both endpoints in W_h intersect W_k. If this intersection had at most three vertices, its capacity would be at most six, a contradiction. Hence |W_h intersect W_k|>=4.

The supports cannot be equal. If W_h=W_k, all 23 edges in the union of the two kernel graphs would lie on that five-element set, whose capacity is twenty. Therefore W_h and W_k are distinct, and two distinct five-element sets intersect in at most four elements. We have proved

|W_h intersect W_k|=4 for all distinct h,k in F.

In particular the map h -> W_h is injective.

## 3. Excluding three supports with a common four-element core

Suppose three distinct members of F have supports of the form

W_1=C union {p}, W_2=C union {q}, W_3=C union {r},

where |C|=4 and p,q,r are distinct vertices outside C. We show this is impossible.

Let K_i be the set of nonzero vectors annihilated by h_i. Each pairwise intersection K_i intersect K_j has seven elements. The triple intersection T=K_1 intersect K_2 intersect K_3 has three elements, by Section 1. The three sets

(K_1 intersect K_2) minus T,
(K_1 intersect K_3) minus T,
(K_2 intersect K_3) minus T

are pairwise disjoint: membership in two of them would give membership in all three K_i and hence in T. Each has four elements. Together with T, they give 3+4+4+4=15 distinct labels belonging to at least two of the kernels.

The edge carrying any of these labels belongs to at least two full kernel graphs. Its endpoints therefore lie in the intersection of the corresponding supports, which in the displayed configuration is C for every pair. The label bijection now places fifteen distinct edge objects on C. This contradicts the twelve-edge capacity of a four-element set. The displayed three-support configuration is impossible.

## 4. The common six-element container

Assume |F|>=3, and choose two distinct members with supports W_1 and W_2. By Section 2 there is a four-element set C and distinct vertices p,q outside C such that

W_1=C union {p}, W_2=C union {q}.

Put Z=C union {p,q}; it has six elements.

Consider the support W of any other member of F. Set t=|W intersect C|. Since W intersects each of W_1 and W_2 in four elements, we have

t+1_{p in W}=4 and t+1_{q in W}=4.

The indicator values are either zero or one, so t is either four or three.

If t=4, both indicators are zero. Since W has five elements, it has the form C union {r} for a vertex r outside C union {p,q}. Together with W_1 and W_2 this is precisely the impossible configuration of Section 3. Thus t cannot be four.

If t=3, both indicators are one. Those three elements of C together with p and q account for all five elements of W, so W is contained in Z.

This proves that every support other than the first two is contained in Z; the first two are contained in Z by construction. No vertex outside Z can occur in any of the supports.

## 5. The marked vertices and the family bound

Still assume |F|>=3. Distinct members have distinct supports, and every support is a five-element subset of the six-element set Z. Therefore each support omits exactly one vertex of Z, with different supports omitting different vertices. There are at least three distinct omitted vertices.

If both u and v belonged to Z, at least one of these three omitted vertices would be different from u and v, since u and v are just two distinct vertices. The corresponding support would contain both u and v, contrary to the hypothesis. Thus u and v are not both in Z.

There are exactly six five-element subsets of Z: each is determined uniquely by its single omitted vertex, and each of the six vertices can be omitted. Injectivity of h -> W_h gives |F|<=6 when |F|>=3. When |F| is zero, one, or two, the same bound is immediate. This proves both required conclusions.

## Scope check and provenance

The proof uses only the stated graph, label, functional, and marked-support hypotheses. Original isolated vertices are never removed or identified. Orientations have no effect because the argument uses only endpoints and undirected components. No edge is required to join u to v, and no multiplicity-two pair is required to exist. Although a is necessarily one of the labels, the location of its edge is never used. There is no second fixed label in the argument.

The permitted conditional doubled-pair reconstruction supplied provenance for the candidate mechanism, not an assumed lemma. All linear incidences, edge capacities, and support-set arguments needed for this theorem were proved above. No probability claim, game claim, validation of that source theorem, or conclusion concerning the infinite target in STATEMENT.md is made. No defect was found in this broader structural assertion during production. This is an immutable candidate submission, not an independent audit or promotion.

<!-- END SOURCE 64 -->


---

## 65. CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/CONTRACT_v2.md

Source bytes: 1246. SHA-256: 44147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33.

<!-- BEGIN SOURCE 65 -->
# Marked affine-core structure: theorem contract v2

Let G be a finite loopless multigraph with original vertex set V and exactly 31 distinct edge objects. At most two edge objects have any given unordered pair of distinct endpoints. All isolated or unused vertices remain in V. Edges may have arbitrary orientations, which are ignored for connectivity and endpoint multiplicity. Let lambda be a bijection from the edge objects of G to F_2^5 minus {0}.

Fix any nonzero vector a in F_2^5 and any two distinct marked vertices u,v in V. There is no adjacency assumption on u,v and no requirement that G have a doubled pair.

Let F be any family of distinct linear functionals h:F_2^5 -> F_2 with h(a)=1. For every h in F, form the full spanning kernel graph G_h on V by including exactly those edge objects e satisfying h(lambda(e))=0. Assume G_h has exactly one component containing an edge, that this component has exactly five vertices, and that all other vertices are isolated. Denote the vertex set of that component by W_h, and assume that W_h does not contain both u and v.

Then |F|<=6. Moreover, if |F|>=3, there exists Z contained in V with exactly six elements such that W_h is contained in Z for every h in F and u,v are not both in Z.

<!-- END SOURCE 65 -->


---

## 66. AUDITS/MARKED_AFFINE_CORE_STRUCTURE_v1/PROMOTION_v1.md

Source bytes: 2336. SHA-256: 469ee49242fdbcf0177c52415cc95b5b28b3247d69e285240c6eff56a02a3ca7.

<!-- BEGIN SOURCE 66 -->
# MAC001 v1 promotion record
2026-10-07 22:57 UTC. Status: promoted. Root read the full proof, corrected contract and brief, author and correction records, leakage, hostile audit, independent reconstruction, comparison and all manifests. Exact theorem is CONTRACT_v2; no imported mathematical premises.

Bindings (SHA256):
- Proof v1: 75dd8344bc24885ab2a28154a1315fdb683b2ac1ed813f4107c3276c94bd58f3
- Contract v2: 44147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33
- Brief v2: db5c26fd71bd311b7688ed9b922f339e4c27862129d6bc5c24d8b85ee7fbb142
- Author manifest v1: ff3856ddd9db674fe64dab5676e1bd06d8e844946451054edc045e64b90b3b66
- Correction record: 6abca2a3912f3543b7240664531473bfb06919b6dece0a353779d99146e7f93f
- Leakage v2 PASS: b51d60f3d3b6c04e8c07ae0e5eeec305c6b31cf8b30bdc5efab58f9ce0037706
- Hostile v1 PASS: 447b667ab8dfa15cef9eb76bfa141c28a155fee5c53fc76d2e335c51002316a8
- Hostile manifest: 77c68ca085c4857c3c69f8f6dc8b449bedff7eb9a32bab262b58e4f5840b73ec
- Reconstruction v1: 57f067922a4f4fef5df86772ad4bf5cf2403c2c82b72edfc85b9fd65a7c1cecd
- Reconstruction manifest: d72c381eee9d295156fcbcc8c5ebdeb2ff095dc1b9212dd3b402534de40ca11b
- Comparison v1 PASS: a5bda37c7e356e07552506548bbbcfe036ea6c28a45a5ad7d5289260ee376409
- Comparison manifest: 30ba1a461d8da3e720927e2148bb04f093cce62bfa7cda645b1977a1a59ea5cb
- Current checklist r6: 4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd, unchanged since hostile audit; no supplement needed.

All current bytes were rehashed and matched. The amendment-bound comparison explicitly reconciles 15 core objects versus capacity 12 with 27 union objects versus capacity 24: these count the same exceptional configuration. The exact version is verifier-backed and recorded as promoted P0034. No cross-family/human audit or mathematical execution occurred. The original contract-v1 leakage failure remains; removing its derived count changed no theorem or proof. Author v1 provenance is not asserted to create the corrected v2 packet.

This supplies only the finite structural theorem, not a conditional probability theorem or game conclusion. Source conditional reconstruction is provenance, re-proved internally here, not an assumed premise or retroactively validated candidate. Future modular use must cite this exact contract. S0001 remains unresolved.

<!-- END SOURCE 66 -->


---

## 67. CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/PREMISE_PLACEMENT_ADDENDUM_v1.md

Source bytes: 728. SHA-256: 07d089034bc3c79ea77a1cc0f8d1c125a5ff119c26656e5b5b1648bc7d68166e.

<!-- BEGIN SOURCE 67 -->
# Premise placement correction
2026-10-07 23:01 UTC. Administrative correction only, no mathematical edit. Author wrote the unchanged MAC001 statement at campaign-root PREMISES/MAC001_STATEMENT_v1.md rather than the candidate-adjacent path referenced by this packet. Root copied its exact bytes to this candidate's PREMISES/MAC001_STATEMENT_v1.md; both SHA256 values equal44147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33. No proof, contract, brief or author manifest changed. The first fresh leakage read found the absent file and returned no verdict, recorded as a missing-path attempt, not hidden exposure or a mathematical failure. Continue the same checker after it hashes the now-present unchanged premise.

<!-- END SOURCE 67 -->


---

## 68. CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/PACKET_CORRECTION_v1.md

Source bytes: 706. SHA-256: 6abca2a3912f3543b7240664531473bfb06919b6dece0a353779d99146e7f93f.

<!-- BEGIN SOURCE 68 -->
# Reconstruction packet correction

2026-10-07 22:44 UTC. Status: candidate. Leakagev1 FAILc6f870c65fae1cca9b2101d7ed8a745d8e091eb4881e52c6292d2d0ffba42807 is preserved. Root fully read it. CONTRACT_v2 removes only the derived numerical kernel-edge count sentence from CONTRACT_v1, and changes its heading version. BRIEF_v2 points to the corrected contract and changes its heading. No hypothesis, required conclusion, model definition or mathematical proof was changed. The exact proof75dd8344bc24885ab2a28154a1315fdb683b2ac1ed813f4107c3276c94bd58f3 remains untouched. New reconstruction packet requires a fresh leakage check before further gates. No old failure is erased or unchanged packet resubmitted.

<!-- END SOURCE 68 -->

<!-- UB006 END SOURCE 19 -->


## Section 20: EVIDENCE/DELIVERY/Levine_half_quantized_upper_bound_UB005_MANIFEST_v1.json

Source bytes: 31818

SHA-256: 6de4cb2899d5e86b98bbd22923c483e3c1d74fc691a50a276726c1f5a99e8091

<!-- UB006 BEGIN SOURCE 20 -->
{
  "kind": "administrative byte-preserving delivery assembly; no mathematical review",
  "artifact": "EVIDENCE/DELIVERY/Levine_half_quantized_upper_bound_UB005_v1.md",
  "artifact_bytes": 305916,
  "artifact_sha256": "27cd54f8b9b98decdcd908034ec6c1970f08c7b8503bb6dc7d4a9de19821026f",
  "assembly_source": "/tmp/assemble_Levine_UB005_delivery_v1.py",
  "assembly_source_sha256": "585dbeeddde81f60faaef56c8004e9e8a25ee1c66d946a8dbe27b8c2ad556fd9",
  "expected_runtime_seconds": "1-3",
  "timeout_seconds": 30,
  "embedded_sources": [
    {
      "section": 1,
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md",
      "bytes": 2770,
      "sha256": "bc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669",
      "body_start_byte": 10227,
      "body_end_byte_exclusive": 12997
    },
    {
      "section": 2,
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md",
      "bytes": 11932,
      "sha256": "263ef23e4d3e9fdea5760c4e7a2b72f5eea23921f76026260eca12fa40858b39",
      "body_start_byte": 13212,
      "body_end_byte_exclusive": 25144
    },
    {
      "section": 3,
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/BRIEF_v1.md",
      "bytes": 1151,
      "sha256": "0797bf02fda1794f2195d0fab4b2cac25352712e554b4640f8fe2f9c4148f68b",
      "body_start_byte": 25358,
      "body_end_byte_exclusive": 26509
    },
    {
      "section": 4,
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md",
      "bytes": 6164,
      "sha256": "0fcac75a9f03a9696dab2ca92f5290125edab0d3da8e406e5ec63d0425c9f329",
      "body_start_byte": 26739,
      "body_end_byte_exclusive": 32903
    },
    {
      "section": 5,
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md",
      "bytes": 3407,
      "sha256": "7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc",
      "body_start_byte": 33133,
      "body_end_byte_exclusive": 36540
    },
    {
      "section": 6,
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md",
      "bytes": 4579,
      "sha256": "0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2",
      "body_start_byte": 36771,
      "body_end_byte_exclusive": 41350
    },
    {
      "section": 7,
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md",
      "bytes": 2341,
      "sha256": "7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd",
      "body_start_byte": 41581,
      "body_end_byte_exclusive": 43922
    },
    {
      "section": 8,
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md",
      "bytes": 999,
      "sha256": "5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d",
      "body_start_byte": 44152,
      "body_end_byte_exclusive": 45151
    },
    {
      "section": 9,
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md",
      "bytes": 1104,
      "sha256": "69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83",
      "body_start_byte": 45382,
      "body_end_byte_exclusive": 46486
    },
    {
      "section": 10,
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md",
      "bytes": 1812,
      "sha256": "cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8",
      "body_start_byte": 46719,
      "body_end_byte_exclusive": 48531
    },
    {
      "section": 11,
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "bytes": 3364,
      "sha256": "71021b09def48f3f5411f41ab9d9aef75afbbd99e949763e691816076c979508",
      "body_start_byte": 48748,
      "body_end_byte_exclusive": 52112
    },
    {
      "section": 12,
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/LEAKAGE_v1.md",
      "bytes": 7200,
      "sha256": "e8b49b1f07e8e1c8e8574296571bac7a964f6319c9b08e7ae872885fccc08eb0",
      "body_start_byte": 52327,
      "body_end_byte_exclusive": 59527
    },
    {
      "section": 13,
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_v1.md",
      "bytes": 20388,
      "sha256": "0bb5818e1f4c0432bc759091e3daabd47fd4f44cf5ae5833dce066983670d25a",
      "body_start_byte": 59743,
      "body_end_byte_exclusive": 80131
    },
    {
      "section": 14,
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_INPUT_MANIFEST_v1.md",
      "bytes": 6178,
      "sha256": "20a767d376669d58dc7abba589b8a72b894bf47ad7a05a512d95d890d34045f2",
      "body_start_byte": 80361,
      "body_end_byte_exclusive": 86539
    },
    {
      "section": 15,
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md",
      "bytes": 13008,
      "sha256": "1ed9c1e3c6efd4072a8dc492103502df064de813ba4c38659d2ca251302080f0",
      "body_start_byte": 86762,
      "body_end_byte_exclusive": 99770
    },
    {
      "section": 16,
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md",
      "bytes": 4687,
      "sha256": "d28fb8c1834d37b07137f55e603e8ee97f60ca11da614694328a05d0f07c472e",
      "body_start_byte": 100007,
      "body_end_byte_exclusive": 104694
    },
    {
      "section": 17,
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_v1.md",
      "bytes": 16459,
      "sha256": "1d18fba2c852eed6a0a0e2d325d581eaad1d8b58216a633adaf62b44671a2667",
      "body_start_byte": 104913,
      "body_end_byte_exclusive": 121372
    },
    {
      "section": 18,
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md",
      "bytes": 6094,
      "sha256": "21f48acad6f7671d1e6941481976af11aeae5221b925569f4b649af435474248",
      "body_start_byte": 121605,
      "body_end_byte_exclusive": 127699
    },
    {
      "section": 19,
      "source": "CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROOF_v1.md",
      "bytes": 15530,
      "sha256": "8786164e33d6eb0cceb4ec8ffbec10b5db58f74e0146d7b12f308a3b4e7f0f6d",
      "body_start_byte": 127920,
      "body_end_byte_exclusive": 143450
    },
    {
      "section": 20,
      "source": "CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/CONTRACT_v1.md",
      "bytes": 4579,
      "sha256": "0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2",
      "body_start_byte": 143673,
      "body_end_byte_exclusive": 148252
    },
    {
      "section": 21,
      "source": "CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTED_STATEMENT_v1.md",
      "bytes": 4579,
      "sha256": "0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2",
      "body_start_byte": 148485,
      "body_end_byte_exclusive": 153064
    },
    {
      "section": 22,
      "source": "CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/SDA001_STATEMENT_v1.md",
      "bytes": 1104,
      "sha256": "69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83",
      "body_start_byte": 153295,
      "body_end_byte_exclusive": 154399
    },
    {
      "section": 23,
      "source": "CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/WRA001_STATEMENT_v1.md",
      "bytes": 794,
      "sha256": "f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc",
      "body_start_byte": 154629,
      "body_end_byte_exclusive": 155423
    },
    {
      "section": 24,
      "source": "AUDITS/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTION_v1.md",
      "bytes": 2010,
      "sha256": "8ff2b424cefbbf1ac5566341aab0ca2e0fe5d6386ae5dea88471901fc50513bc",
      "body_start_byte": 155643,
      "body_end_byte_exclusive": 157653
    },
    {
      "section": 25,
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROOF_v1.md",
      "bytes": 14716,
      "sha256": "5e4c9632b409b136bdd2c646cd00d47545e005ac52e10a8dda05a4703a1c31fe",
      "body_start_byte": 157863,
      "body_end_byte_exclusive": 172579
    },
    {
      "section": 26,
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/CONTRACT_v1.md",
      "bytes": 2341,
      "sha256": "7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd",
      "body_start_byte": 172791,
      "body_end_byte_exclusive": 175132
    },
    {
      "section": 27,
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/RANK_FOUR_SOURCE_COMBINATION_PROMOTED_STATEMENT_v1.md",
      "bytes": 2091,
      "sha256": "6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334",
      "body_start_byte": 175396,
      "body_end_byte_exclusive": 177487
    },
    {
      "section": 28,
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/RANK_THREE_SHARP_DELETION_PROMOTED_STATEMENT_v1.md",
      "bytes": 999,
      "sha256": "5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d",
      "body_start_byte": 177747,
      "body_end_byte_exclusive": 178746
    },
    {
      "section": 29,
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/SUBSPACE_DELETION_AVERAGING_PROMOTED_STATEMENT_v1.md",
      "bytes": 1104,
      "sha256": "69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83",
      "body_start_byte": 179009,
      "body_end_byte_exclusive": 180113
    },
    {
      "section": 30,
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/WEIGHTED_RANGE_AMPLIFICATION_PROMOTED_STATEMENT_v1.md",
      "bytes": 794,
      "sha256": "f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc",
      "body_start_byte": 180376,
      "body_end_byte_exclusive": 181170
    },
    {
      "section": 31,
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROMOTED_STATEMENT_v1.md",
      "bytes": 2341,
      "sha256": "7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd",
      "body_start_byte": 181392,
      "body_end_byte_exclusive": 183733
    },
    {
      "section": 32,
      "source": "AUDITS/QUANTIZED_JOINT_DEFECT_v1/PROMOTION_v1.md",
      "bytes": 1904,
      "sha256": "308c68b5616bc7ff208d1912424f9f2887f87f6e9a4e0983a146bd34d2e8b2ab",
      "body_start_byte": 183942,
      "body_end_byte_exclusive": 185846
    },
    {
      "section": 33,
      "source": "CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROOF_v1.md",
      "bytes": 11979,
      "sha256": "d02772fa6234435cebe44037a0e3486bc65d41da452779c0f9e14c4d14bf3e5f",
      "body_start_byte": 186059,
      "body_end_byte_exclusive": 198038
    },
    {
      "section": 34,
      "source": "CANDIDATES/RANK_THREE_SHARP_DELETION_v1/CONTRACT_v1.md",
      "bytes": 999,
      "sha256": "5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d",
      "body_start_byte": 198252,
      "body_end_byte_exclusive": 199251
    },
    {
      "section": 35,
      "source": "CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROMOTED_STATEMENT_v1.md",
      "bytes": 999,
      "sha256": "5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d",
      "body_start_byte": 199475,
      "body_end_byte_exclusive": 200474
    },
    {
      "section": 36,
      "source": "AUDITS/RANK_THREE_SHARP_DELETION_v1/PROMOTION_v1.md",
      "bytes": 1899,
      "sha256": "8685fbc32f9464dd0c44a42f2c63927023e169e7581790b39cfd6b136b01cf53",
      "body_start_byte": 200686,
      "body_end_byte_exclusive": 202585
    },
    {
      "section": 37,
      "source": "CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROOF_v1.md",
      "bytes": 5806,
      "sha256": "377adfd6c3d042bf1d4c54995b7667547c8839a064c64ea815b34b9be89ad2b5",
      "body_start_byte": 202799,
      "body_end_byte_exclusive": 208605
    },
    {
      "section": 38,
      "source": "CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/CONTRACT_v1.md",
      "bytes": 1104,
      "sha256": "69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83",
      "body_start_byte": 208822,
      "body_end_byte_exclusive": 209926
    },
    {
      "section": 39,
      "source": "CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROMOTED_STATEMENT_v1.md",
      "bytes": 1104,
      "sha256": "69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83",
      "body_start_byte": 210153,
      "body_end_byte_exclusive": 211257
    },
    {
      "section": 40,
      "source": "AUDITS/SUBSPACE_DELETION_AVERAGING_v1/PROMOTION_v1.md",
      "bytes": 2910,
      "sha256": "a7e80ab929b50cba8b90ebfbfc41551ab2ab886600d28c08a63f05c0f6f7f62f",
      "body_start_byte": 211471,
      "body_end_byte_exclusive": 214381
    },
    {
      "section": 41,
      "source": "CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROOF_v1.md",
      "bytes": 5263,
      "sha256": "6c313c27dd13b6706f8abba6d7ae0ae6d8d2064f39c4774de1600afa7e45ebee",
      "body_start_byte": 214596,
      "body_end_byte_exclusive": 219859
    },
    {
      "section": 42,
      "source": "CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/CONTRACT_v1.md",
      "bytes": 794,
      "sha256": "f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc",
      "body_start_byte": 220076,
      "body_end_byte_exclusive": 220870
    },
    {
      "section": 43,
      "source": "CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROMOTED_STATEMENT_v1.md",
      "bytes": 794,
      "sha256": "f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc",
      "body_start_byte": 221097,
      "body_end_byte_exclusive": 221891
    },
    {
      "section": 44,
      "source": "AUDITS/WEIGHTED_RANGE_AMPLIFICATION_v1/PROMOTION_v1.md",
      "bytes": 2918,
      "sha256": "8447fb59be84ed52c37df9ef39a9087a1eadd5b84ea9612ef464d6327bbfc1df",
      "body_start_byte": 222106,
      "body_end_byte_exclusive": 225024
    },
    {
      "section": 45,
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROOF_v1.md",
      "bytes": 10509,
      "sha256": "e8c928a1c9ad1a5f0de04d45f41af1f1c766ddf1fa7be59d4f136a1eda8aa635",
      "body_start_byte": 225240,
      "body_end_byte_exclusive": 235749
    },
    {
      "section": 46,
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/CONTRACT_v1.md",
      "bytes": 2091,
      "sha256": "6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334",
      "body_start_byte": 235967,
      "body_end_byte_exclusive": 238058
    },
    {
      "section": 47,
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md",
      "bytes": 857,
      "sha256": "44b4606f6b77bf33ffcdcff8d94e8d7938d95651386173a2b262ab18c350484a",
      "body_start_byte": 238314,
      "body_end_byte_exclusive": 239171
    },
    {
      "section": 48,
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md",
      "bytes": 1333,
      "sha256": "d8e13c0d5316e4ac96a85ee460c2631b77d647aff134787ae35ce29a503cc49f",
      "body_start_byte": 239434,
      "body_end_byte_exclusive": 240767
    },
    {
      "section": 49,
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md",
      "bytes": 1420,
      "sha256": "3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90",
      "body_start_byte": 241025,
      "body_end_byte_exclusive": 242445
    },
    {
      "section": 50,
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md",
      "bytes": 1285,
      "sha256": "9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe",
      "body_start_byte": 242704,
      "body_end_byte_exclusive": 243989
    },
    {
      "section": 51,
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_SINGLE_DOUBLE_v1/CLAIM_CONTRACT_v1.md",
      "bytes": 1255,
      "sha256": "db8b812b82ed0ef3aaa729de83ab932e9cdfae1abb70af40335f32c6d771b178",
      "body_start_byte": 244247,
      "body_end_byte_exclusive": 245502
    },
    {
      "section": 52,
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md",
      "bytes": 1393,
      "sha256": "9a9f85084125db86167d205fbb7dd27941bd531fa7e8c3b618cb8353e5d9bc43",
      "body_start_byte": 245766,
      "body_end_byte_exclusive": 247159
    },
    {
      "section": 53,
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTED_STATEMENT_v1.md",
      "bytes": 2091,
      "sha256": "6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334",
      "body_start_byte": 247387,
      "body_end_byte_exclusive": 249478
    },
    {
      "section": 54,
      "source": "AUDITS/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTION_v1.md",
      "bytes": 2104,
      "sha256": "fe0a0c321c2043a741b370eb61b0463c5520007e775074f994085418cc649ffa",
      "body_start_byte": 249693,
      "body_end_byte_exclusive": 251797
    },
    {
      "section": 55,
      "source": "CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PROOF_v1.md",
      "bytes": 13468,
      "sha256": "61396440aa10ca3c2a3448c67d992f6ed2e79dead86e6beefdc1ee6ba4e63268",
      "body_start_byte": 252016,
      "body_end_byte_exclusive": 265484
    },
    {
      "section": 56,
      "source": "CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/CONTRACT_v1.md",
      "bytes": 1812,
      "sha256": "cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8",
      "body_start_byte": 265705,
      "body_end_byte_exclusive": 267517
    },
    {
      "section": 57,
      "source": "CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PREMISES/CDP001_STATEMENT_v2.md",
      "bytes": 1458,
      "sha256": "79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58",
      "body_start_byte": 267755,
      "body_end_byte_exclusive": 269213
    },
    {
      "section": 58,
      "source": "CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PREMISES/R4C001_STATEMENT_v1.md",
      "bytes": 2091,
      "sha256": "6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334",
      "body_start_byte": 269451,
      "body_end_byte_exclusive": 271542
    },
    {
      "section": 59,
      "source": "AUDITS/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PROMOTION_v1.md",
      "bytes": 2213,
      "sha256": "65c41930f91c59d797a31933bcb72dd9486d864523be2cdffddbe0975ca19ec9",
      "body_start_byte": 271760,
      "body_end_byte_exclusive": 273973
    },
    {
      "section": 60,
      "source": "CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/PROOF_v1.md",
      "bytes": 10804,
      "sha256": "7cc5cf368713c0dced35803c83f86af8c36bdd67a71844b5abf029d48b363fcf",
      "body_start_byte": 274184,
      "body_end_byte_exclusive": 284988
    },
    {
      "section": 61,
      "source": "CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/CONTRACT_v1.md",
      "bytes": 1458,
      "sha256": "79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58",
      "body_start_byte": 285201,
      "body_end_byte_exclusive": 286659
    },
    {
      "section": 62,
      "source": "CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/PREMISES/MAC001_STATEMENT_v1.md",
      "bytes": 1246,
      "sha256": "44147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33",
      "body_start_byte": 286889,
      "body_end_byte_exclusive": 288135
    },
    {
      "section": 63,
      "source": "AUDITS/CONDITIONAL_DOUBLE_PAIR_v2/PROMOTION_v1.md",
      "bytes": 2427,
      "sha256": "7f489a902ad769b5ca94b88080208d3f222f3a62e3620352d39e6ec93d6139e9",
      "body_start_byte": 288345,
      "body_end_byte_exclusive": 290772
    },
    {
      "section": 64,
      "source": "CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/PROOF_v1.md",
      "bytes": 9000,
      "sha256": "75dd8344bc24885ab2a28154a1315fdb683b2ac1ed813f4107c3276c94bd58f3",
      "body_start_byte": 290987,
      "body_end_byte_exclusive": 299987
    },
    {
      "section": 65,
      "source": "CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/CONTRACT_v2.md",
      "bytes": 1246,
      "sha256": "44147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33",
      "body_start_byte": 300205,
      "body_end_byte_exclusive": 301451
    },
    {
      "section": 66,
      "source": "AUDITS/MARKED_AFFINE_CORE_STRUCTURE_v1/PROMOTION_v1.md",
      "bytes": 2336,
      "sha256": "469ee49242fdbcf0177c52415cc95b5b28b3247d69e285240c6eff56a02a3ca7",
      "body_start_byte": 301666,
      "body_end_byte_exclusive": 304002
    },
    {
      "section": 67,
      "source": "CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/PREMISE_PLACEMENT_ADDENDUM_v1.md",
      "bytes": 728,
      "sha256": "07d089034bc3c79ea77a1cc0f8d1c125a5ff119c26656e5b5b1648bc7d68166e",
      "body_start_byte": 304232,
      "body_end_byte_exclusive": 304960
    },
    {
      "section": 68,
      "source": "CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/PACKET_CORRECTION_v1.md",
      "bytes": 706,
      "sha256": "6abca2a3912f3543b7240664531473bfb06919b6dece0a353779d99146e7f93f",
      "body_start_byte": 305186,
      "body_end_byte_exclusive": 305892
    }
  ],
  "promotion_binding_checks": [
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md",
      "sha256": "263ef23e4d3e9fdea5760c4e7a2b72f5eea23921f76026260eca12fa40858b39",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md",
      "sha256": "bc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/BRIEF_v1.md",
      "sha256": "0797bf02fda1794f2195d0fab4b2cac25352712e554b4640f8fe2f9c4148f68b",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md",
      "sha256": "0fcac75a9f03a9696dab2ca92f5290125edab0d3da8e406e5ec63d0425c9f329",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md",
      "sha256": "7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md",
      "sha256": "0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md",
      "sha256": "7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md",
      "sha256": "5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md",
      "sha256": "69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md",
      "sha256": "cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/LEAKAGE_v1.md",
      "sha256": "e8b49b1f07e8e1c8e8574296571bac7a964f6319c9b08e7ae872885fccc08eb0",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_v1.md",
      "sha256": "0bb5818e1f4c0432bc759091e3daabd47fd4f44cf5ae5833dce066983670d25a",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_INPUT_MANIFEST_v1.md",
      "sha256": "20a767d376669d58dc7abba589b8a72b894bf47ad7a05a512d95d890d34045f2",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md",
      "sha256": "1ed9c1e3c6efd4072a8dc492103502df064de813ba4c38659d2ca251302080f0",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md",
      "sha256": "d28fb8c1834d37b07137f55e603e8ee97f60ca11da614694328a05d0f07c472e",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_v1.md",
      "sha256": "1d18fba2c852eed6a0a0e2d325d581eaad1d8b58216a633adaf62b44671a2667",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md",
      "sha256": "21f48acad6f7671d1e6941481976af11aeae5221b925569f4b649af435474248",
      "promotion_record": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROOF_v1.md",
      "sha256": "8786164e33d6eb0cceb4ec8ffbec10b5db58f74e0146d7b12f308a3b4e7f0f6d",
      "promotion_record": "AUDITS/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/CONTRACT_v1.md",
      "sha256": "0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2",
      "promotion_record": "AUDITS/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROOF_v1.md",
      "sha256": "5e4c9632b409b136bdd2c646cd00d47545e005ac52e10a8dda05a4703a1c31fe",
      "promotion_record": "AUDITS/QUANTIZED_JOINT_DEFECT_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/CONTRACT_v1.md",
      "sha256": "7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd",
      "promotion_record": "AUDITS/QUANTIZED_JOINT_DEFECT_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROOF_v1.md",
      "sha256": "d02772fa6234435cebe44037a0e3486bc65d41da452779c0f9e14c4d14bf3e5f",
      "promotion_record": "AUDITS/RANK_THREE_SHARP_DELETION_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/RANK_THREE_SHARP_DELETION_v1/CONTRACT_v1.md",
      "sha256": "5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d",
      "promotion_record": "AUDITS/RANK_THREE_SHARP_DELETION_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROOF_v1.md",
      "sha256": "377adfd6c3d042bf1d4c54995b7667547c8839a064c64ea815b34b9be89ad2b5",
      "promotion_record": "AUDITS/SUBSPACE_DELETION_AVERAGING_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/CONTRACT_v1.md",
      "sha256": "69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83",
      "promotion_record": "AUDITS/SUBSPACE_DELETION_AVERAGING_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROOF_v1.md",
      "sha256": "6c313c27dd13b6706f8abba6d7ae0ae6d8d2064f39c4774de1600afa7e45ebee",
      "promotion_record": "AUDITS/WEIGHTED_RANGE_AMPLIFICATION_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/CONTRACT_v1.md",
      "sha256": "f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc",
      "promotion_record": "AUDITS/WEIGHTED_RANGE_AMPLIFICATION_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROOF_v1.md",
      "sha256": "e8c928a1c9ad1a5f0de04d45f41af1f1c766ddf1fa7be59d4f136a1eda8aa635",
      "promotion_record": "AUDITS/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/CONTRACT_v1.md",
      "sha256": "6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334",
      "promotion_record": "AUDITS/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PROOF_v1.md",
      "sha256": "61396440aa10ca3c2a3448c67d992f6ed2e79dead86e6beefdc1ee6ba4e63268",
      "promotion_record": "AUDITS/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/CONTRACT_v1.md",
      "sha256": "cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8",
      "promotion_record": "AUDITS/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/PROOF_v1.md",
      "sha256": "7cc5cf368713c0dced35803c83f86af8c36bdd67a71844b5abf029d48b363fcf",
      "promotion_record": "AUDITS/CONDITIONAL_DOUBLE_PAIR_v2/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/CONTRACT_v1.md",
      "sha256": "79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58",
      "promotion_record": "AUDITS/CONDITIONAL_DOUBLE_PAIR_v2/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/PROOF_v1.md",
      "sha256": "75dd8344bc24885ab2a28154a1315fdb683b2ac1ed813f4107c3276c94bd58f3",
      "promotion_record": "AUDITS/MARKED_AFFINE_CORE_STRUCTURE_v1/PROMOTION_v1.md",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/CONTRACT_v2.md",
      "sha256": "44147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33",
      "promotion_record": "AUDITS/MARKED_AFFINE_CORE_STRUCTURE_v1/PROMOTION_v1.md",
      "result": "MATCH"
    }
  ],
  "validation": {
    "exclusive_output_creation": "PASS",
    "all_embedded_bodies_equal_current_sources": "PASS",
    "all_embedded_lengths_and_sha256": "PASS",
    "all_requested_main_and_dependency_proof_contract_promotion_hashes": "PASS",
    "five_main_dependency_interfaces_and_corrected_MAC_contract_identity": "PASS",
    "final_artifact_full_readback": "PASS",
    "mathematical_execution": false,
    "new_review_or_promotion": false,
    "source_modifications": false,
    "full_source_closure": false
  },
  "closure_exclusions": [
    "Six inherited graph source proofs",
    "E4 computational archive and underlying source proof",
    "Dependency audit reports beyond main gates are not reproduced; existing dependency promotions are included"
  ],
  "inspection_scope": "Only the named main and nine dependency candidate/audit directories, including admitted E4 statement; source paths mentioned inside them were not followed outside this scope."
}

<!-- UB006 END SOURCE 20 -->

<!-- UB007 END SOURCE 49 -->


## Section 50: EVIDENCE/DELIVERY/Levine_all_dimension_upper_bound_UB006_MANIFEST_v1.json

Source bytes: 32641

SHA-256: 8c524922f66fe9b1dfc9dfb29394f14e4202870f765f7333a18cd4429175558f

<!-- UB007 BEGIN SOURCE 50 -->
{
  "kind": "administrative byte-preserving UB006 delivery assembly; no mathematical verification",
  "artifact": "EVIDENCE/DELIVERY/Levine_all_dimension_upper_bound_UB006_v1.md",
  "artifact_bytes": 466011,
  "artifact_sha256": "84dc93aa24d99c20801fe5ea9e2a2df9c3416c857389aced9879e60d8e83412a",
  "assembly_source": "EVIDENCE/DELIVERY/assemble_Levine_all_dimension_upper_bound_UB006_v1.py",
  "assembly_source_bytes": 14184,
  "assembly_source_sha256": "0a55642f72bc1da1df362599182f09d8234546ab34655ec19e7345cff90feef2",
  "expected_runtime_seconds": "1-3",
  "timeout_seconds": 30,
  "embedded_sources": [
    {
      "section": 1,
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/CONTRACT_v1.md",
      "bytes": 3780,
      "sha256": "408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088",
      "body_start_byte": 8008,
      "body_end_byte_exclusive": 11788
    },
    {
      "section": 2,
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PROOF_v1.md",
      "bytes": 14660,
      "sha256": "a4be90d3b0e159c180d1c71c86bba6cc2d82342e437ba485a913f2f3e63708f9",
      "body_start_byte": 12016,
      "body_end_byte_exclusive": 26676
    },
    {
      "section": 3,
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/BRIEF_v1.md",
      "bytes": 819,
      "sha256": "50d887bf85ff6ffc05090a0c0931b7384b3ca8d7a36e84e5503cd3e0b745944a",
      "body_start_byte": 26902,
      "body_end_byte_exclusive": 27721
    },
    {
      "section": 4,
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md",
      "bytes": 9650,
      "sha256": "3e17c18f6db79aac17cc9d159edf4eafe1c3d2c23b5ceaa41913a29fd68e9aaf",
      "body_start_byte": 27964,
      "body_end_byte_exclusive": 37614
    },
    {
      "section": 5,
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/E4_STATEMENT_v1.md",
      "bytes": 3407,
      "sha256": "7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc",
      "body_start_byte": 37857,
      "body_end_byte_exclusive": 41264
    },
    {
      "section": 6,
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md",
      "bytes": 4579,
      "sha256": "0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2",
      "body_start_byte": 41508,
      "body_end_byte_exclusive": 46087
    },
    {
      "section": 7,
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md",
      "bytes": 2341,
      "sha256": "7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd",
      "body_start_byte": 46331,
      "body_end_byte_exclusive": 48672
    },
    {
      "section": 8,
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md",
      "bytes": 999,
      "sha256": "5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d",
      "body_start_byte": 48915,
      "body_end_byte_exclusive": 49914
    },
    {
      "section": 9,
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md",
      "bytes": 1104,
      "sha256": "69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83",
      "body_start_byte": 50158,
      "body_end_byte_exclusive": 51262
    },
    {
      "section": 10,
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md",
      "bytes": 1812,
      "sha256": "cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8",
      "body_start_byte": 51508,
      "body_end_byte_exclusive": 53320
    },
    {
      "section": 11,
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/PROMOTION_v1.md",
      "bytes": 4719,
      "sha256": "569dd7c3bec3642c9ff4db5409e734efddb5cd8a0d34a4c082de4bb5ccac8675",
      "body_start_byte": 53550,
      "body_end_byte_exclusive": 58269
    },
    {
      "section": 12,
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/LEAKAGE_v1.md",
      "bytes": 6957,
      "sha256": "a79658c6453cfd0d223fb19c957a32c189ba18b6fceb0602de685710a2df9f86",
      "body_start_byte": 58497,
      "body_end_byte_exclusive": 65454
    },
    {
      "section": 13,
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/HOSTILE_v1.md",
      "bytes": 16030,
      "sha256": "c11b26a33e2e5f296bb0a50d241c474799947381bebfc1b90af54ae704be5cce",
      "body_start_byte": 65683,
      "body_end_byte_exclusive": 81713
    },
    {
      "section": 14,
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/HOSTILE_INPUT_MANIFEST_v1.md",
      "bytes": 3890,
      "sha256": "916e963678e69ddee885d83dc7555ab90189d8dd3f5356a84697a0a8e73eec06",
      "body_start_byte": 81956,
      "body_end_byte_exclusive": 85846
    },
    {
      "section": 15,
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/RECONSTRUCTION_v1.md",
      "bytes": 11298,
      "sha256": "ef6daf6a9a748ded8ed8cc9669b219fa4abdb9eb40e05fc26f3ed6d7a3d6f2c3",
      "body_start_byte": 86082,
      "body_end_byte_exclusive": 97380
    },
    {
      "section": 16,
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md",
      "bytes": 5007,
      "sha256": "71bc16981e074bc0cfdefe8f0b9404df82a1b97968e3a68e71bdb845fa82d3ce",
      "body_start_byte": 97630,
      "body_end_byte_exclusive": 102637
    },
    {
      "section": 17,
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/COMPARISON_v1.md",
      "bytes": 18217,
      "sha256": "9311b514bb502e24789223e8fe4b39172d498c554d2182183478740161507931",
      "body_start_byte": 102869,
      "body_end_byte_exclusive": 121086
    },
    {
      "section": 18,
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md",
      "bytes": 6425,
      "sha256": "585742ffe8ea837aeb9d8d97265e63a4c0b728a22e23719d7560f5a05823944e",
      "body_start_byte": 121332,
      "body_end_byte_exclusive": 127757
    },
    {
      "section": 19,
      "source": "EVIDENCE/DELIVERY/Levine_half_quantized_upper_bound_UB005_v1.md",
      "bytes": 305916,
      "sha256": "27cd54f8b9b98decdcd908034ec6c1970f08c7b8503bb6dc7d4a9de19821026f",
      "body_start_byte": 127997,
      "body_end_byte_exclusive": 433913
    },
    {
      "section": 20,
      "source": "EVIDENCE/DELIVERY/Levine_half_quantized_upper_bound_UB005_MANIFEST_v1.json",
      "bytes": 31818,
      "sha256": "6de4cb2899d5e86b98bbd22923c483e3c1d74fc691a50a276726c1f5a99e8091",
      "body_start_byte": 434163,
      "body_end_byte_exclusive": 465981
    }
  ],
  "promotion_binding_checks": [
    {
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/CONTRACT_v1.md",
      "sha256": "408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PROOF_v1.md",
      "sha256": "a4be90d3b0e159c180d1c71c86bba6cc2d82342e437ba485a913f2f3e63708f9",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/BRIEF_v1.md",
      "sha256": "50d887bf85ff6ffc05090a0c0931b7384b3ca8d7a36e84e5503cd3e0b745944a",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md",
      "sha256": "3e17c18f6db79aac17cc9d159edf4eafe1c3d2c23b5ceaa41913a29fd68e9aaf",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/E4_STATEMENT_v1.md",
      "sha256": "7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md",
      "sha256": "0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md",
      "sha256": "7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md",
      "sha256": "5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md",
      "sha256": "69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83",
      "result": "MATCH"
    },
    {
      "source": "CANDIDATES/ALL_DIMENSION_QUANTIZED_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md",
      "sha256": "cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8",
      "result": "MATCH"
    },
    {
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/LEAKAGE_v1.md",
      "sha256": "a79658c6453cfd0d223fb19c957a32c189ba18b6fceb0602de685710a2df9f86",
      "result": "MATCH"
    },
    {
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/HOSTILE_v1.md",
      "sha256": "c11b26a33e2e5f296bb0a50d241c474799947381bebfc1b90af54ae704be5cce",
      "result": "MATCH"
    },
    {
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/HOSTILE_INPUT_MANIFEST_v1.md",
      "sha256": "916e963678e69ddee885d83dc7555ab90189d8dd3f5356a84697a0a8e73eec06",
      "result": "MATCH"
    },
    {
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/RECONSTRUCTION_v1.md",
      "sha256": "ef6daf6a9a748ded8ed8cc9669b219fa4abdb9eb40e05fc26f3ed6d7a3d6f2c3",
      "result": "MATCH"
    },
    {
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md",
      "sha256": "71bc16981e074bc0cfdefe8f0b9404df82a1b97968e3a68e71bdb845fa82d3ce",
      "result": "MATCH"
    },
    {
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/COMPARISON_v1.md",
      "sha256": "9311b514bb502e24789223e8fe4b39172d498c554d2182183478740161507931",
      "result": "MATCH"
    },
    {
      "source": "AUDITS/ALL_DIMENSION_QUANTIZED_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md",
      "sha256": "585742ffe8ea837aeb9d8d97265e63a4c0b728a22e23719d7560f5a05823944e",
      "result": "MATCH"
    },
    {
      "source": "STATEMENT.md",
      "sha256": "f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5",
      "result": "MATCH"
    }
  ],
  "promotion_hash_not_freshly_checked": {
    "source": "AUDIT_CHECKLIST.md",
    "sha256": "5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4",
    "reason": "Outside allowed read scope; retained solely as promotion-attested r7 binding"
  },
  "predecessor_packet_check": {
    "source": "EVIDENCE/DELIVERY/Levine_half_quantized_upper_bound_UB005_v1.md",
    "manifest": "EVIDENCE/DELIVERY/Levine_half_quantized_upper_bound_UB005_MANIFEST_v1.json",
    "bytes": 305916,
    "sha256": "27cd54f8b9b98decdcd908034ec6c1970f08c7b8503bb6dc7d4a9de19821026f",
    "result": "MATCH"
  },
  "predecessor_nested_body_checks": [
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md",
      "bytes": 2770,
      "sha256": "bc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROOF_v1.md",
      "bytes": 11932,
      "sha256": "263ef23e4d3e9fdea5760c4e7a2b72f5eea23921f76026260eca12fa40858b39",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/BRIEF_v1.md",
      "bytes": 1151,
      "sha256": "0797bf02fda1794f2195d0fab4b2cac25352712e554b4640f8fe2f9c4148f68b",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/AUTHOR_INPUT_MANIFEST_v1.md",
      "bytes": 6164,
      "sha256": "0fcac75a9f03a9696dab2ca92f5290125edab0d3da8e406e5ec63d0425c9f329",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/E4_STATEMENT_v1.md",
      "bytes": 3407,
      "sha256": "7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/PMT_STATEMENT_v1.md",
      "bytes": 4579,
      "sha256": "0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/QJD_STATEMENT_v1.md",
      "bytes": 2341,
      "sha256": "7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/R3S_STATEMENT_v1.md",
      "bytes": 999,
      "sha256": "5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/SDA_STATEMENT_v1.md",
      "bytes": 1104,
      "sha256": "69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PREMISES/HRP_STATEMENT_v2.md",
      "bytes": 1812,
      "sha256": "cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/PROMOTION_v1.md",
      "bytes": 3364,
      "sha256": "71021b09def48f3f5411f41ab9d9aef75afbbd99e949763e691816076c979508",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/LEAKAGE_v1.md",
      "bytes": 7200,
      "sha256": "e8b49b1f07e8e1c8e8574296571bac7a964f6319c9b08e7ae872885fccc08eb0",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_v1.md",
      "bytes": 20388,
      "sha256": "0bb5818e1f4c0432bc759091e3daabd47fd4f44cf5ae5833dce066983670d25a",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/HOSTILE_INPUT_MANIFEST_v1.md",
      "bytes": 6178,
      "sha256": "20a767d376669d58dc7abba589b8a72b894bf47ad7a05a512d95d890d34045f2",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md",
      "bytes": 13008,
      "sha256": "1ed9c1e3c6efd4072a8dc492103502df064de813ba4c38659d2ca251302080f0",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md",
      "bytes": 4687,
      "sha256": "d28fb8c1834d37b07137f55e603e8ee97f60ca11da614694328a05d0f07c472e",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_v1.md",
      "bytes": 16459,
      "sha256": "1d18fba2c852eed6a0a0e2d325d581eaad1d8b58216a633adaf62b44671a2667",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/HALF_QUANTIZED_UNIVERSAL_BOUND_v1/COMPARISON_INPUT_MANIFEST_v1.md",
      "bytes": 6094,
      "sha256": "21f48acad6f7671d1e6941481976af11aeae5221b925569f4b649af435474248",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROOF_v1.md",
      "bytes": 15530,
      "sha256": "8786164e33d6eb0cceb4ec8ffbec10b5db58f74e0146d7b12f308a3b4e7f0f6d",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/CONTRACT_v1.md",
      "bytes": 4579,
      "sha256": "0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTED_STATEMENT_v1.md",
      "bytes": 4579,
      "sha256": "0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/SDA001_STATEMENT_v1.md",
      "bytes": 1104,
      "sha256": "69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/PARAMETERIZED_MULTISCALE_TRANSFER_v1/WRA001_STATEMENT_v1.md",
      "bytes": 794,
      "sha256": "f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/PARAMETERIZED_MULTISCALE_TRANSFER_v1/PROMOTION_v1.md",
      "bytes": 2010,
      "sha256": "8ff2b424cefbbf1ac5566341aab0ca2e0fe5d6386ae5dea88471901fc50513bc",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROOF_v1.md",
      "bytes": 14716,
      "sha256": "5e4c9632b409b136bdd2c646cd00d47545e005ac52e10a8dda05a4703a1c31fe",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/CONTRACT_v1.md",
      "bytes": 2341,
      "sha256": "7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/RANK_FOUR_SOURCE_COMBINATION_PROMOTED_STATEMENT_v1.md",
      "bytes": 2091,
      "sha256": "6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/RANK_THREE_SHARP_DELETION_PROMOTED_STATEMENT_v1.md",
      "bytes": 999,
      "sha256": "5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/SUBSPACE_DELETION_AVERAGING_PROMOTED_STATEMENT_v1.md",
      "bytes": 1104,
      "sha256": "69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/DEPENDENCIES/WEIGHTED_RANGE_AMPLIFICATION_PROMOTED_STATEMENT_v1.md",
      "bytes": 794,
      "sha256": "f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/QUANTIZED_JOINT_DEFECT_v1/PROMOTED_STATEMENT_v1.md",
      "bytes": 2341,
      "sha256": "7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/QUANTIZED_JOINT_DEFECT_v1/PROMOTION_v1.md",
      "bytes": 1904,
      "sha256": "308c68b5616bc7ff208d1912424f9f2887f87f6e9a4e0983a146bd34d2e8b2ab",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROOF_v1.md",
      "bytes": 11979,
      "sha256": "d02772fa6234435cebe44037a0e3486bc65d41da452779c0f9e14c4d14bf3e5f",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/RANK_THREE_SHARP_DELETION_v1/CONTRACT_v1.md",
      "bytes": 999,
      "sha256": "5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/RANK_THREE_SHARP_DELETION_v1/PROMOTED_STATEMENT_v1.md",
      "bytes": 999,
      "sha256": "5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/RANK_THREE_SHARP_DELETION_v1/PROMOTION_v1.md",
      "bytes": 1899,
      "sha256": "8685fbc32f9464dd0c44a42f2c63927023e169e7581790b39cfd6b136b01cf53",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROOF_v1.md",
      "bytes": 5806,
      "sha256": "377adfd6c3d042bf1d4c54995b7667547c8839a064c64ea815b34b9be89ad2b5",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/CONTRACT_v1.md",
      "bytes": 1104,
      "sha256": "69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROMOTED_STATEMENT_v1.md",
      "bytes": 1104,
      "sha256": "69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/SUBSPACE_DELETION_AVERAGING_v1/PROMOTION_v1.md",
      "bytes": 2910,
      "sha256": "a7e80ab929b50cba8b90ebfbfc41551ab2ab886600d28c08a63f05c0f6f7f62f",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROOF_v1.md",
      "bytes": 5263,
      "sha256": "6c313c27dd13b6706f8abba6d7ae0ae6d8d2064f39c4774de1600afa7e45ebee",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/CONTRACT_v1.md",
      "bytes": 794,
      "sha256": "f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROMOTED_STATEMENT_v1.md",
      "bytes": 794,
      "sha256": "f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/WEIGHTED_RANGE_AMPLIFICATION_v1/PROMOTION_v1.md",
      "bytes": 2918,
      "sha256": "8447fb59be84ed52c37df9ef39a9087a1eadd5b84ea9612ef464d6327bbfc1df",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROOF_v1.md",
      "bytes": 10509,
      "sha256": "e8c928a1c9ad1a5f0de04d45f41af1f1c766ddf1fa7be59d4f136a1eda8aa635",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/CONTRACT_v1.md",
      "bytes": 2091,
      "sha256": "6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md",
      "bytes": 857,
      "sha256": "44b4606f6b77bf33ffcdcff8d94e8d7938d95651386173a2b262ab18c350484a",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md",
      "bytes": 1333,
      "sha256": "d8e13c0d5316e4ac96a85ee460c2631b77d647aff134787ae35ce29a503cc49f",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md",
      "bytes": 1420,
      "sha256": "3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md",
      "bytes": 1285,
      "sha256": "9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_SINGLE_DOUBLE_v1/CLAIM_CONTRACT_v1.md",
      "bytes": 1255,
      "sha256": "db8b812b82ed0ef3aaa729de83ab932e9cdfae1abb70af40335f32c6d771b178",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/DEPENDENCIES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md",
      "bytes": 1393,
      "sha256": "9a9f85084125db86167d205fbb7dd27941bd531fa7e8c3b618cb8353e5d9bc43",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTED_STATEMENT_v1.md",
      "bytes": 2091,
      "sha256": "6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/RANK_FOUR_SOURCE_COMBINATION_v1/PROMOTION_v1.md",
      "bytes": 2104,
      "sha256": "fe0a0c321c2043a741b370eb61b0463c5520007e775074f994085418cc649ffa",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PROOF_v1.md",
      "bytes": 13468,
      "sha256": "61396440aa10ca3c2a3448c67d992f6ed2e79dead86e6beefdc1ee6ba4e63268",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/CONTRACT_v1.md",
      "bytes": 1812,
      "sha256": "cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PREMISES/CDP001_STATEMENT_v2.md",
      "bytes": 1458,
      "sha256": "79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PREMISES/R4C001_STATEMENT_v1.md",
      "bytes": 2091,
      "sha256": "6dbf17fc9f2b87f2deda8f5df2c456c0523b98513fc7fca928b336c468900334",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/SHARP_HIGH_RANK_ODD_PROBABILITY_v2/PROMOTION_v1.md",
      "bytes": 2213,
      "sha256": "65c41930f91c59d797a31933bcb72dd9486d864523be2cdffddbe0975ca19ec9",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/PROOF_v1.md",
      "bytes": 10804,
      "sha256": "7cc5cf368713c0dced35803c83f86af8c36bdd67a71844b5abf029d48b363fcf",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/CONTRACT_v1.md",
      "bytes": 1458,
      "sha256": "79f5dd3ae943bab9054028d27d912c70bad24a23d4ee2dca303b6e2e3e9d0f58",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/PREMISES/MAC001_STATEMENT_v1.md",
      "bytes": 1246,
      "sha256": "44147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/CONDITIONAL_DOUBLE_PAIR_v2/PROMOTION_v1.md",
      "bytes": 2427,
      "sha256": "7f489a902ad769b5ca94b88080208d3f222f3a62e3620352d39e6ec93d6139e9",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/PROOF_v1.md",
      "bytes": 9000,
      "sha256": "75dd8344bc24885ab2a28154a1315fdb683b2ac1ed813f4107c3276c94bd58f3",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/CONTRACT_v2.md",
      "bytes": 1246,
      "sha256": "44147ca4a80ebb83730d070f77c3ca617b2906478a3af745a6ab0d8f41a22c33",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "AUDITS/MARKED_AFFINE_CORE_STRUCTURE_v1/PROMOTION_v1.md",
      "bytes": 2336,
      "sha256": "469ee49242fdbcf0177c52415cc95b5b28b3247d69e285240c6eff56a02a3ca7",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/CONDITIONAL_DOUBLE_PAIR_v2/PREMISE_PLACEMENT_ADDENDUM_v1.md",
      "bytes": 728,
      "sha256": "07d089034bc3c79ea77a1cc0f8d1c125a5ff119c26656e5b5b1648bc7d68166e",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    },
    {
      "source": "CANDIDATES/MARKED_AFFINE_CORE_STRUCTURE_v1/PACKET_CORRECTION_v1.md",
      "bytes": 706,
      "sha256": "6abca2a3912f3543b7240664531473bfb06919b6dece0a353779d99146e7f93f",
      "result": "MATCH against unchanged predecessor manifest; original source not reopened"
    }
  ],
  "status_only_inputs": [
    {
      "source": "STATEMENT.md",
      "bytes": 3338,
      "sha256": "f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5"
    },
    {
      "source": "PROVED.md",
      "bytes": 25724,
      "sha256": "1ac69fde9c9a021aef2223f4b586b74e03a3c58fd66e7e4368aab0ccd5a557fc"
    }
  ],
  "validation": {
    "exclusive_output_creation": "PASS",
    "all_20_embedded_bodies_equal_allowed_sources": "PASS",
    "all_embedded_lengths_and_hashes": "PASS",
    "all_18_in_scope_promotion_hash_bindings": "PASS",
    "all_68_predecessor_nested_body_lengths_and_hashes": "PASS",
    "full_packet_readback": "PASS",
    "all_22_allowed_inputs_unchanged": "PASS",
    "mathematical_execution": false,
    "new_mathematical_verification": false,
    "source_edits": false,
    "outside_family_audit": false,
    "full_independent_source_closure": false
  },
  "closure_exclusions": [
    "Six inherited graph source proofs",
    "E4 computational archive and underlying source proof",
    "Dependency audit reports beyond main gates are not reproduced; existing dependency promotions are included"
  ],
  "inspection_scope": "Only 20 embedded inputs plus STATEMENT.md and PROVED.md for status; embedded references not followed. Initial listings exposed filenames/sizes in delivery and the two named UB006 directories, not additional mathematical content.",
  "manifest_integrity_note": "This JSON does not self-hash. Its final byte count and SHA-256 are printed after exact read-back; assembly source is bound above."
}

<!-- UB007 END SOURCE 50 -->


## Section 51: EVIDENCE/DELIVERY/Levine_all_dimension_upper_bound_UB006_CHECKLIST_SUPPLEMENT_v1.json

Source bytes: 10544

SHA-256: 483d032283d6793b12fc41b5ccee5b5c2dea50d8a21048d44b4fb5caa703bd3b

<!-- UB007 BEGIN SOURCE 51 -->
{
  "kind": "Post-assembly administrative allowlist supplement; no mathematical review",
  "authorization": "Parent explicitly allowed reading and embedding AUDIT_CHECKLIST.md r7 after the exclusive UB006 v1 packet, manifest, and assembly source had already been finalized; those original bytes are preserved.",
  "original_manifest": "EVIDENCE/DELIVERY/Levine_all_dimension_upper_bound_UB006_MANIFEST_v1.json",
  "original_manifest_sha256": "8c524922f66fe9b1dfc9dfb29394f14e4202870f765f7333a18cd4429175558f",
  "source": "AUDIT_CHECKLIST.md",
  "source_bytes": 9408,
  "source_sha256": "5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4",
  "promotion_binding_result": "MATCH; all 19 distinct promotion-record hashes now checked against allowed current files across original assembly and this supplement",
  "source_body_utf8": "# Audit checklist — append-only\n\nEntries are append-only. Corrections and new revisions must be added as new entries rather than replacing earlier records.\n\n## r0 — 2026-10-07 UTC — setup only\n\nNo mathematical findings exist. No result audit has been attempted. Every unchecked item below is a future gate, not evidence of a completed check.\n\n- [ ] Confirm the authoritative source and exact conventions.\n- [ ] Freeze the exact target and baseline revisions.\n- [ ] Establish that a submitted result is a complete proof or refutation of that exact target.\n- [ ] Confirm that finite verification, a special-class result, or a theorem-strength reduction is not being substituted for completion.\n- [ ] Complete and record the leakage check.\n- [ ] Complete and record the hostile audit.\n- [ ] Complete and record independent reconstruction.\n- [ ] Compare the claimed result and independent reconstruction against the frozen target; resolve discrepancies.\n- [ ] Record the evidence and decision supporting any promotion.\n\nPermitted user-supplied status labels: candidate; self-audited; verifier-backed; promoted; independently audited; retracted.\n\nMathematical findings in r0: none.\n\n## r1 — 2026-10-07 UTC — source clarification and baseline freeze\n\nThe parent supplied source clarification from https://github.com/willdguo/levine_hat_problem/blob/main/STATEMENT.md, blob 7e1744a9f28bd98b8c2fb797a09a3963d7838062. This scaffolding worker did not independently retrieve or audit that source.\n\n- Statement baseline frozen: S0001.\n- Conventions recorded: independent infinite fair-sign sequences; deterministic measurable index choices; the exact joint winning event; supremum over all countably infinite measurable strategies; no finite-prefix restriction; null modifications irrelevant; attainment not assumed.\n- Exact target retained: V_2 = 7/20.\n- Required proof obligations retained: universal upper bound and explicit lower-bound witness with proof.\n- Background bounds remain unverified and are not promoted dependencies.\n- Other baseline revisions are not yet frozen.\n- No different-model-family auditor is available.\n- Full user protocol will be recorded by the parent.\n- No leakage check, hostile audit, independent reconstruction, result comparison, or promotion has occurred.\n\nThis entry updates the current status without altering the historical r0 checklist. No mathematical search or computation has been performed. Mathematical findings in r1: none.\n\n## r2 — 2026-10-07 UTC — stable audit item identifiers\n\nThese identifiers persist across later revisions. Append status changes and evidence under the same identifier; do not overwrite previous entries or treat an unperformed check as passed.\n\n- AC-001 — Source and conventions: recorded from the parent's clarification, with the source blob in S0001; no independent source audit by this scaffolding worker.\n- AC-002 — Exact statement freeze: completed as S0001 for “Conjecture. V_2 = 7/20”.\n- AC-003 — Remaining baseline and full protocol freeze: pending parent setup.\n- AC-004 — Exact-target completeness: pending; require a complete proof or refutation of S0001.\n- AC-005 — Insufficient-result exclusion: pending; finite verification, special classes, and theorem-strength reductions cannot substitute for the full target.\n- AC-006 — Leakage check: not performed.\n- AC-007 — Hostile audit: not performed.\n- AC-008 — Independent reconstruction: not performed.\n- AC-009 — Comparison: not performed; compare the claimed result, reconstruction, and frozen target and resolve discrepancies.\n- AC-010 — Promotion decision and supporting evidence: none.\n- AC-011 — Auditor independence and model-family disclosure: no different-model-family auditor is available; do not represent same-family review as different-family review.\n- AC-012 — Historical-source scope separation: historical ledgers under EVIDENCE/SOURCE_BASELINE concern the earlier rank-4 57/160 target, as reported by the parent; they do not automatically establish failure or success for the universal infinite-game target S0001. Historical files remain unchanged.\n- AC-013 — Result status integrity: no result currently carries any of the user-supplied status labels; record evidence for every later status transition and any retraction.\n\nMathematical findings in r2: none. This entry adds procedural identifiers and scope safeguards only.\n\n## r3 — 2026-10-07 — source-labelled mathematical audit checks\n\nThese are failure-mode checks, not promoted lemmas. Immature search contexts retain their pinned r2 route snapshots and do not receive this cross-route list.\n\n- AC-014 — Output/observation alignment: different observed triples can occupy four distinct coordinates; verify actual common coordinate set and output range. Source OPERATOR W2.\n- AC-015 — First-level objective uses transpose pairing sum a_ij b_ji, not entrywise pairing; justify all infinite rearrangements. Source OPERATOR kill/W1/W2.\n- AC-016 — Explicit maps and null fallbacks must be defined on all sequences; selected index need not be a stopping time; freshness comes from a proved deterministic-cut or opposite-sequence independence. Source RENEWAL kill/W1.\n- AC-017 — Antipodal collision energy and higher-odd energy are distinct; omitting either can invalidate a stability inequality. Source OPERATOR W1/W2.\n- AC-018 — Finite tests cannot establish dimension-uniform claims; exact witness evaluation must be independent of heuristic optimizer correctness. Source OPERATOR W1/W2.\n- AC-019 — Auxiliary inequality counterexample is not a game-value counterexample; compute actual winning probability and state exact scope. Source all initial kill checks.\n- AC-020 — A claimed symmetry must preserve joint constraints and correlations, not merely marginal distributions. Source EXTREMAL and ORBITS kill.\n\n## r4 — 2026-10-07 — residual and unrestricted-score safeguards\n- AC-021 — An unrestricted opponent can choose an input coordinate unused by a finite selector, whose score is zero. Include zero when optimizing over unrestricted coordinate choices; finite-coordinate range alone may differ if all retained scores have the same sign. Source RO001 exact witness and COSET_RECURSION kill.\n- AC-022 — Conditioning output colors to agree changes their joint law. Collapsing input coordinates does not justify replacing a conditioned coloring expectation by its unconditional version; label identification must produce and verify a new actual selector and its independent coloring law. Source RO001 and CR-CLOSE-001.\n\n## r5 — 2026-10-07 — inactive coordinates, actual contexts, and transfer safeguards\n- AC-023 — A positive-mass capacity-inactive output is not a zero-output label. An equality selector can retain first-character dependence at a coordinate outside the opponent's current output support; activating that coordinate changes both output and comparison terms. Check support-changing perturbations using actual maps and all new moments. Source QUADRANT_ALIGNMENT W3 / QO001.\n- AC-024 — Actual one-action-per-context constraints and mean-dependent source laws must survive a relaxation. A signed Hilbert field, an incompatible multi-action vector, or a metric-funding obstruction is not an improving policy. Convexified optimization needs an explicit deterministic-realization or vertex-rounding argument. Sources MULTIMENU_GATES W2, JOINT_GATE_RESPONSE kill, OVERLAPPING_MEMORY W2.\n- AC-025 — A symmetry of the underlying fair source need not preserve a residual envelope, score objective, or conditioning law. Before quotienting an exact computation, prove each transformation preserves the exact asserted quantity and reconstruct actual representatives. Source PAIRED_BIN_MODES W3 withdrawn plan v1 and corrected v2.\n- AC-026 — Scalar expected-maximum invariance does not imply centroid-matrix transfer. Raw score regularity can disappear in pairwise differences through common-term cancellation; preserve transpose alignment, energy factors, dimensional hypotheses, and countable/nonattainment limits. Source GAUSSIAN_REGULARITY kill.\n\n## r6 — 2026-10-07 — free-mode affine-root safeguard\n- AC-027 — The three coarse root shifts need not sum to zero when free-coordinate moments are present. Compute their actual sum before assuming L<=0<=U or using a zero-sum root identity. In the two-bin coherent model the sum is x nu+y xi; the three-bin model also retains the third free term. Check whether every root-range argument or simplification remains valid without the false centering assumption. Source PB001 v2 independent reconstruction v1, Section4 (root-found false sentence; repair pending, no promotion).\n\n## r7 — 2026-10-07 — oriented constraint complement safeguard\n- AC-028 — Global complementation of original vertex bits preserves active labels but flips every active oriented right-hand side. It need not preserve the minimum number of violated linear equations. A statewise loss table or symmetry quotient must retain both colorings or prove the exact minimum/maximum correspondence and averaging factor. Check balanced cuts and even expressions separately; do not infer loss invariance from cut-set invariance. Source SIGNED_CIRCUIT_FRUSTRATION preparatory corrected report and EVIDENCE/SIGNED_CIRCUIT_FRUSTRATION/COMPLEMENT_CAUTION_v1.md (candidate failure-mode example, not a promoted theorem).\n",
  "validation": "Exact UTF-8 source-body round trip, source preservation, and serialized manifest read-back checked administratively. No mathematical verification, proof edits, or status advancement."
}

<!-- UB007 END SOURCE 51 -->
