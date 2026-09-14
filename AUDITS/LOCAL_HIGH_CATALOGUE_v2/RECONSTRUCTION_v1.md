# Proof-blind independent reconstruction of LHC-1, v1

Mathematical status: **candidate**. This is a complete finite reconstruction of the stated local theorem, supported by the exact exhaustive and independently checked artifacts below. It is not a verdict on an author's proof, which was never read, and it does not promote the claim. Cross-family review has not run within this reconstruction.

## 1. Inputs, dependencies, and theorem

The exclusive inputs were S-0001 in `STATEMENT.md`, `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md`, and `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/PREAUDIT_BRIEF_v2.md`, with the exact identities in `RECON_INPUT_MANIFEST_v1.md`. No references were followed; no author proof, earlier candidate version, other audit or evidence, route, registry, checklist, FAILED/PROVED material, web material, child agent, or outside mathematical help was read or used. Subsequent reads were confined to this reconstruction's own artifacts. Root supplied operational compiler selection and explicit advance run registrations only.

Promoted dependencies: **none**. The proof uses the definitions, elementary finite group and set arguments proved below, two supplied-in-full programs, and their completed exact output certificates. In particular, it does not invoke a previously known rank-three bound, a sharp-catalogue identification theorem, or any rank-four result.

Let F be F_2^3, encoded as 0 through 7 with low-bit-first coordinates. Let rho be an arbitrary partition of the fourteen distinct tokens `(a,b)`, a=1,...,7, b in F_2, into C nonempty classes. The sole hypothesis is separation: `c(a,0) != c(a,1)` for every a. Thus every C from 2 through 14 is included. Class bits e_v are independent uniform bits, with one bit shared by every token in its class. Define, with all eight rows including zero and every class-bit assignment included,

    S_rho(e,x) = sum_(a=1)^7 sum_(b=0)^1 e_(c(a,b)) (a dot x+b mod 2),
    A3(rho) = 2^(-C) sum_(e in {0,1}^C) max_(x in F) S_rho(e,x).

The final parenthesis is the integer 0 or 1. No connectivity, degree, class-size, simplicity, or other condition is imposed.

The equivalence group acts on the entire partition by

    c'(Ma,b) = c(a,b+q_a),

where M is any member of GL(3,2), q_a is bit a-1 of q, and

    H = {q : XOR_(a:q_a=1) a = 0}
      = {0,7,25,30,42,45,51,52,75,76,82,85,97,102,120,127}.

Arbitrary bijective class renamings are also allowed. Canonicalization scans `(1,0),(1,1),...,(7,0),(7,1)` and names classes 0,1,... on first appearance. An ordered pair uv specifies exactly the classes of `(a,0),(a,1)`; its endpoints are never sorted.

The reconstructed theorem is the following full assertion. For **every** separated rho, `A3(rho)>5` if and only if rho belongs to exactly one of the fourteen pairwise disjoint orbits in this table. All scores are the original A3 scores, and sizes count distinct canonical fourteen-token tuples at the fixed frequency labels and constants.

| ID | Ordered pairs at frequencies 1,...,7 | A3 | Orbit size |
|---|---|---:|---:|
| M1 | (01,01,02,03,04,31,41) | 161/32 | 1344 |
| M2 | (01,01,02,03,13,43,23) | 161/32 | 2688 |
| M3 | (01,01,02,03,31,41,04) | 161/32 | 1344 |
| M4 | (01,01,23,02,12,13,42) | 161/32 | 2688 |
| M5 | (01,02,03,04,12,24,34) | 161/32 | 2688 |
| M6 | (01,02,12,03,13,24,04) | 161/32 | 2688 |
| N3 | (01,02,03,04,14,24,35) | 161/32 | 1344 |
| N7 | (01,02,35,04,14,24,03) | 161/32 | 1344 |
| U | (01,02,12,03,14,15,06) | 321/64 | 1344 |
| S1 | (01,01,02,03,13,13,03) | 81/16 | 672 |
| S0 | (01,01,23,02,12,13,03) | 81/16 | 1344 |
| S2 | (01,01,23,04,14,14,04) | 81/16 | 112 |
| S3 | (01,02,03,04,14,24,34) | 81/16 | 448 |
| S4 | (01,02,03,04,14,24,54) | 81/16 | 1344 |

Consequently `5<A3(rho)<81/16` holds if and only if rho belongs to exactly one of M1,...,M6,N3,N7,U. There are no other scores above five and no separated partition with score greater than 81/16. There are 21,392 canonical tuples above five: 3,920 at 81/16, 16,128 at 161/32, and 1,344 at 321/64. The nonsharp portion contains 17,472 tuples.

The full sharp set also equals the literal catalogue defined by

    T0=(01,01,23,02,12,13,03), T1=(01,01,02,03,13,13,03),
    T2=(01,01,23,04,14,14,04), T3=(01,02,03,04,14,24,34),
    T4=(01,02,03,04,14,24,45).

For T0,T1,T2 use exactly the masks with `par(q&75)=par(q&51)=0`. For T3 use exactly those with `par(q&75)=par(q&45)=par(q&30)=0`. For T4 use exactly those with `par(q&75)=1` and `par(q&45)=par(q&30)=0`. In each case perform the endpoint mask, every GL frequency transport, and class canonicalization. The five resulting sets are disjoint, have respective cardinalities 1344,672,112,448,1344, and equal respectively the full orbits S0,S1,S2,S3,S4. Here par is set-bit parity and & is bitwise AND. In particular T4's literal ending 45 and S4's ending 54 are both retained exactly in their respective roles.

The complete 21,392-member catalogue is retained, with every tuple, exact rational score, and orbit identifier, in `EVIDENCE/LOCAL_HIGH_RECON_v2/catalogue_v3.csv`.

## 2. Proof of score preservation and exact symmetry group

For t in F define the mask q(t) by q(t)_a=a dot t. The three masks q(1),q(2),q(4) lie in H: in each case the XOR of the four frequencies whose specified coordinate is 1 is zero. By linearity every q(t) lies in H. The map t to q(t) is injective since evaluation at a=1,2,4 recovers t, so these masks form a three-dimensional subspace. Let J be the mask 127. The XOR of all seven nonzero vectors is zero, so J lies in H. Each nonzero q(t) has four ones, whereas J has seven; hence J is outside that subspace. Finally the linear map from seven mask bits to their selected-frequency XOR is surjective because its columns include 1,2,4, so its kernel H has dimension four. Therefore

    H = {q(t)+jJ : t in F, j in F_2}.

A q(t) endpoint mask replaces S_rho(e,x) by S_rho(e,x+t). This permutes all eight rows and preserves each assignment's maximum, including assignments whose maximizing row is zero.

For the J mask let `T(e)=sum_(a,b) e_(c(a,b))`, counting repeated class bits once for each token. Exactly one of the two tokens at each frequency contributes to each row, so

    S_(rho,J)(e,x) = T(e)-S_rho(e,x)
                    = T(e)-7+S_rho(1-e,x).

Taking the row maximum and then expectation preserves A3: E[T(e)]=14/2=7, while e to 1-e is a bijection of all 2^C equiprobable assignments. This argument allows arbitrary shared classes; it does not require the tokens or local scores to be independently randomized.

For a pure frequency transport M, substitution into the dot product gives S_(rho,M)(e,x)=S_rho(e,M^T x). The invertible transpose permutes F. Bijective class renaming merely permutes assignment coordinates. Thus every stated equivalence action preserves A3.

GL preserves H because `XOR_(a:q_a=1) Ma = M(XOR_(a:q_a=1) a)`. Consequently the mask and linear actions form a group. There are `(8-1)(8-2)(8-4)=168` invertible matrices, obtained by choosing the independent images of 1,2,4. The 168 choices and 16 masks give 2688 distinct token permutations: their frequency parts determine M, and their constant-bit parts then determine q. They preserve separation and class count. Canonicalization simply realizes the quotient by class names. No extra endpoint swaps or affine constant changes are silently included.

## 3. Exact complete partition generation

A canonical tuple p=(p_0,...,p_13) is a restricted-growth string: p_0=0 and

    0 <= p_i <= 1+max_(j<i) p_j.

Require additionally `p_(2a-2) != p_(2a-1)` for a=1,...,7. These conditions give every separated partition exactly once, by the definition of first-appearance class names. The recursive enumerator tries every allowed class at the next position. It never assumes a class count, graph structure, or relation between different frequencies.

The symmetry test compares p to the canonical tuples of its group images. Its partial pruning is valid as follows. In a partial tuple of length n, scan a transformed tuple only until the first token whose source is unknown. Every canonical name before that point is already fixed, independently of any extension. If this fully known prefix is lexicographically smaller than p's prefix, every full extension is nonminimal in its orbit and may be discarded. If an unknown source is encountered before a strict comparison, that transformation supplies no rejection. At a complete tuple all 2688 transformations are tested. Therefore the least tuple in every orbit survives every recursion boundary and every other complete tuple is rejected.

The enumerator source `enumerate_v1.cpp` implements this recursion and test, using independent basis images for GL and q(t)+jJ for H. The completed registered run retained 27,329 orbit representatives, and it wrote **every one**, including all low-score representatives, to `representatives_v2.csv`. The following independent coverage certificate removes reliance on the correctness of this generator or its pruning implementation.

## 4. Independent validation of every exclusion and domain boundary

The separate source `verify_v2.cpp` enumerates all 512 binary 3-by-3 matrices and retains exactly those whose eight images are distinct. It independently enumerates all 128 masks and retains exactly those satisfying the selected-frequency XOR condition; it also checks equality with the literal H list. It obtains 168 matrices and 16 masks.

For every recorded representative, this verifier forward-transports the original labelled tokens, canonicalizes the result, generates all 2688 images, sorts and deduplicates them, and checks that the recorded tuple is the minimum. It checks canonical restricted-growth conditions and separation on each generated image. The recorded minima are strictly ordered and distinct. Two full group orbits that meet are equal; equal finite orbits have the same minimum. Thus the verified orbits are pairwise disjoint subsets of the exact separated domain. This proves disjointness for all 27,329 orbits, not only the displayed high orbits.

Independently, let S(n,C) be the number of partitions of n labelled objects into C nonempty classes. The recurrence

    S(0,0)=1,
    S(n,C)=C*S(n-1,C)+S(n-1,C-1)

follows by either placing the last object into one of C existing classes or giving it a new singleton class. All other out-of-range initial values are zero. Inclusion-exclusion on the seven forbidden endpoint equalities gives the exact number of separated partitions with C classes:

    D_C = sum_(j=0)^7 (-1)^j binom(7,j) S(14-j,C).

Indeed, imposing any chosen j forbidden equalities contracts j disjoint pairs, leaving precisely 14-j labelled objects. The choice of the j frequencies affects no other constraint in that intersection count.

The verifier independently computed D_C and compared it with the sum of sizes of the verified disjoint orbits having that class count. Every boundary agrees:

| C | Independent D_C | Sum of verified orbit sizes |
|---:|---:|---:|
| 0 | 0 | 0 |
| 1 | 0 | 0 |
| 2 | 64 | 64 |
| 3 | 46,592 | 46,592 |
| 4 | 1,446,368 | 1,446,368 |
| 5 | 9,196,992 | 9,196,992 |
| 6 | 20,447,056 | 20,447,056 |
| 7 | 20,453,376 | 20,453,376 |
| 8 | 10,564,304 | 10,564,304 |
| 9 | 3,047,520 | 3,047,520 |
| 10 | 511,392 | 511,392 |
| 11 | 50,400 | 50,400 |
| 12 | 2,842 | 2,842 |
| 13 | 84 | 84 |
| 14 | 1 | 1 |
| Total | 65,766,991 | 65,766,991 |

A subset of a finite set with the same cardinality is the whole set. Since the verified orbits are disjoint subsets of the separated domain and attain these exact counts, they cover **every** separated partition. In particular no incorrect pruning, missed class-count case, or unsupported exclusion can remain hidden behind a favourable high-score total: any missed orbit would force a strict deficit, and overlaps have been excluded independently. `orbit_certificate_v3.csv` retains every representative, its class count and exact score, and its independently computed orbit size.

## 5. Exact original-objective evaluation

For any fixed partition put

    w_(v,x) = sum_(tokens (a,b) in class v) (a dot x+b mod 2).

Then S_rho(e,x)=sum_v e_v w_(v,x), directly from the original objective. The enumerator visits all 2^C assignments in Gray-code order, updating the eight row totals when the single changed bit is flipped. It sums their maxima and divides by 2^C, reducing by the integer gcd.

The independent verifier reconstructs w from the fourteen original tokens and evaluates assignments in ordinary subset order. It initializes all eight totals of the empty subset to zero. If v is the least selected class and E'=E without v, it sets

    total(E,x)=total(E',x)+w_(v,x).

Induction on the number of selected classes proves that this is the original objective for every row and assignment. It sums the maximum over all eight rows for each assignment and reduces the exact fraction. Every one of the 27,329 representative scores agrees between these two implementations. In particular the zero assignment, zero row, singleton classes, and C=14 boundary are evaluated explicitly.

All mathematical computation is integer arithmetic. Each row total is between 0 and 7, so the accumulated score numerator is at most 7*2^14 and no floating-point comparison is used. The 14-nibble tuple encoding occupies at most 56 bits. The Stirling and inclusion-exclusion arithmetic is safe in signed 64-bit integers: S(14-j,C) <= 14^(14-j), and the sum of absolute inclusion-exclusion terms is at most 128*14^14 < 128*16^14 = 2^63. In the completed certificate there are 27,329 records, each orbit of size at most 2688, so every accumulated covered count is less than 2^27. Floating-point timestamps in the administrative runners have no mathematical role.

## 6. Attainments, high-score classification, and sharp-set equality

The verifier constructs the fourteen literal displayed seeds, canonicalizing only class names. This matters for N7, whose label 5 appears before label 4; the displayed partition is retained unchanged up to that permitted renaming. For each seed it directly evaluates the original A3 objective and constructs its complete group orbit. It checks the exact score and cardinality against section 1's table, and rejects any duplicate member across the fourteen seed orbits. Thus all fourteen seed attainments, orbit sizes, and pairwise disjointness are certified independently of the main enumerator.

For every independently rescored representative with A3>5, the verifier requires exact equality with one of these fourteen seed-orbit minima, together with equality of its score and orbit cardinality. It then requires that every seed minimum was encountered. There are exactly fourteen above-five representatives. The remaining 27,315 representatives have scores at most five. By full coverage and score preservation, this proves both directions of the universal fourteen-orbit classification. The strict inequalities `5<321/64<161/32<81/16` then give the stated nine-orbit classification and exclude all scores above 81/16.

Separately, the verifier constructs each T0,...,T4 literal template and tests each of the 128 masks against that template's specified parity equations. For every allowed mask it performs all GL transports and canonicalizes. It sorts these full image sets and compares them exactly to the already constructed S0,...,S4 orbit sets respectively. Each comparison passes. It also checks that these five literal sets are pairwise disjoint and that their union has 3,920 members. Because the universal classification has already identified every partition with score 81/16, these exact comparisons prove equality with the entire sharp set, not merely inclusion of some sharp examples.

Finally, the verifier directly recomputes the **original** A3 score of every canonical tuple in the fourteen-orbit union, independently of using score invariance to transfer a seed's value. It checks its prescribed orbit score and checks that literal-sharp membership is equivalent to its score being 81/16. It emits the full sorted catalogue with one row per distinct tuple:

| Exact score | Retained members |
|---:|---:|
| 81/16 | 3,920 |
| 161/32 | 16,128 |
| 321/64 | 1,344 |
| Total | 21,392 |

This proves all required seed attainments, converse membership statements, uniqueness, orbit sizes, literal-catalogue equivalence, and retained-object requirements of LHC-1 for the exact complete domain.

## 7. Immutable execution and evidence

Every mathematical program and runner was saved before execution, with named plans, finite cost estimates, actual 120-second compiler and 7200-second mathematical-executable timeouts, DEVNULL stdin, explicit output/log paths, and advance root operational registration. The registered enumeration runner v2 and verification runner v3 each ran exactly once. Both compilation and mathematical execution returned zero; the verifier emitted `PASS complete_domain=65766991 orbits=27329 catalogue=21392`.

All earlier drafts, source versions, and unexecuted runners/plans remain preserved. The initial verifier's seed-input normalization defect was found by self-review before any execution and corrected only in new source verify_v2.cpp; RECON_WORK_v2.md records it. No executed result was overwritten or discarded.

All evidence paths in the following table are under `EVIDENCE/LOCAL_HIGH_RECON_v2/`:

| Artifact | SHA-256 |
|---|---|
| enumerate_v1.cpp | c63ec961e745c37122ef457898e8e64e509ef93a5e83c6593506b0a4253dd4d9 |
| run_enumerate_v2.py | 1248073074348040eb1860b72c27eb8d93ba08f9e57cdae5fc4778178680c7db |
| RUN_PLAN_v2.md | 420df1e54cc51ac71d1d17c195974620a456648b2655be408431465623605a95 |
| representatives_v2.csv | 817b01b6a07d9be3b2e9e4b9f7968ea4e115de9391db9882551c736ef3792008 |
| enumeration_summary_v2.txt | 0628a8909e2325714f3c41d8da1e9f45f9558717cab6d66f90505688ab7b844b |
| verify_v2.cpp | a80b731ab2b967e220e2c56ae7d010a7cb1e03bc27a2d56ad2388c4e10937160 |
| run_verify_v3.py | 6d030a6def9b47aada69dd4e5e5b7c519fcfc3dd3ca4d01a8b51b836b11dc654 |
| VERIFY_PLAN_v3.md | f5492f8145b83a2cde1a8bea7b86d2eee7695fe21bdf7951af5f5fef337536fa |
| orbit_certificate_v3.csv | 9ad0cde488d3606b1ae01c9de8f4c84348739a59458c73afc0088c263ffb5c7f |
| catalogue_v3.csv | 5ca0b053ad73d9c3df0aaba8c21183cc4276bfd0683e533157c357b72e4f98fb |
| verification_summary_v3.txt | ea5520ade6bb6ef5029fb886d218f9f58306166bc7313bcde746c2f3b6c6fbc3 |

`enumeration_run_v2.sha256` and `verification_run_v3.sha256` additionally identify the exact binaries, run receipts, and every compile/execution log. `RECON_EVIDENCE_MANIFEST_v1.md` records the complete evidence inventory, including unexecuted versions and this reconstruction.

The programs are algorithmically independent implementations within this one proof-blind reconstruction; they are not different-family auditors. This complete candidate reconstruction settles the exact local classification conditional on the ordinary verifiability of the supplied finite computation, without asserting the campaign's promotion status or the remaining rank-four none-sharp theorem. The remaining campaign cadence, including hostile audit, exact comparison, leakage checks, and any required outside-family review, belongs to the parent process.
