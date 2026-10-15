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
