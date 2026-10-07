# Levine’s two-player hat problem: universal upper bound 265/744

Result: V₂ ≤ 265/744 = 57/160 − 1/14880.

Status: promoted on 7 October 2026. This covers every deterministic measurable strategy pair on infinite independent fair-sign stacks. It remains 23/3720 above 7/20, so the conjecture is unresolved.

No cross-family or human audit has run. The inherited rank-four computational theorem is used at its recorded interface; its historical certificate has not been rerun in this campaign.

The exact proof below passed leakage review, hostile audit, proof-blind reconstruction and comparison under the user’s clarified equivalent-presentation/shared-lemma rule. Historical candidate wording and earlier comparison records are preserved; no mathematical proof bytes were silently edited. Shared lemmas are linked for bookkeeping and are proved within the argument.

Outside-referee priorities: the inherited rank-four certificate; graph-selected cut event and its actual-bit probability; coefficient/range normalization; separation and full measurable transfer.

## Exact upper-bound proof (unchanged)

# UB002: oriented universal bound — proof v1

2026-10-07 UTC. Status: candidate, frozen. The sole imported mathematical premises are the exact promoted E4-SOURCE v1 and HRD001 v1 interfaces copied unchanged in this package. Their status and limitations do not confer a verdict on this proof. No independent reconstruction, audit, search-wave credit, promotion, or exact-target completion is claimed.

## 1. Objects and theorem

Write G_d=F_2^d, with its usual nondegenerate dot product, and J_d=(G_d minus {0}) × F_2. Every x in G_d, including zero, is a row. For j=(a,b), let L_j(x) be the integer bit (a·x+b mod 2). Thus L_(a,0)(x)+L_(a,1)(x)=1.

A complete partition pi of J_d consists of nonempty actual classes covering every labelled token exactly once. Give each actual class c one independent uniform bit e_c, shared by all tokens in c. Define

S_pi(x,e)=sum_{(a,b) in J_d} L_(a,b)(x)e_{c_pi(a,b)},
A_d(pi)=E_e max_{x in G_d} S_pi(x,e).

All class counts and identifications are allowed. The partition is all-separated when the two tokens of every frequency a belong to different classes. For d=5 there are 62 labelled tokens and 32 rows.

Let S={-1,1}^N, N={1,2,...}, have its product sigma-algebra and fair product probability measure nu. For independent X,Y of law nu and arbitrary deterministic measurable maps f,g:S→N, define success by X_{f(Y)}=Y_{g(X)}=1. Let V_2 be the supremum of its probability over all such pairs.

**Theorem.** Every complete rank-five partition satisfies A_5(pi)≤265/12. Every measurable strategy pair just specified has success probability at most 265/744, so V_2≤265/744.

The two dependency interfaces, whose full exact texts are copied in E4_SOURCE_v1.md and HRD001_STATEMENT_v1.md, are:

- E4-SOURCE v1: every complete all-separated rank-four partition with all sixteen rows and its independent actual class bits satisfies A_4≤171/16. All orientations, disconnected class graphs, repeated edges and class counts are included. Its inherited source limitations are retained unchanged.
- HRD001 v1: for d≥2, A⊆G_d minus {0} containing an odd-cardinality subset with vector sum zero, arbitrary nonzero real c_a, m=min_a |c_a|, and k=2^(d-1)-1, put F(x)=sum_{a in A} c_a(-1)^(a·x) and F_H(x)=sum_{a in A intersect H} c_a(-1)^(a·x). With H ranging over all linear hyperplanes and every range taken over the full G_d, sum_H range(F_H)-k range(F)≥2m. Empty restrictions are zero.

All arguments other than these two invocations are given below. In particular no component reduction, lattice rounding, previous numeric theorem, or source transfer theorem is a premise.

## 2. Selecting three frequency labels in the actual graph

Fix an all-separated rank-five partition. Its graph has one vertex per actual class and, for each nonzero a, one edge joining c(a,0) to c(a,1). The graph is loopless, has exactly 31 distinctly labelled edges, and has no isolated vertices. Parallel edges and disconnected components are permitted. Write v for its number of vertices.

We prove that some frequency triangle T={a,b,a+b} has a bipartite three-edge graph.

If v≥4, the degree sum is 62, so a vertex w has degree at most floor(62/v)≤15. It has positive degree. Choose an incident label a. The 30 nonzero labels different from a fall into 15 disjoint pairs {b,a+b}; each gives one frequency triangle through a. Each other edge incident to w has one label in exactly one of those pairs, so excludes at most one triangle. There are at most 14 such edges. Some triangle through a therefore has no other edge incident to w. Its selected three-edge graph has degree one at w.

A loopless multigraph with only three edges can have an odd cycle only if those three edges form a three-cycle: every odd cycle has at least three edges, and a shortest odd cycle is a simple cycle (a closed walk with a repeated vertex can be split until an odd simple cycle remains). The degree-one edge cannot lie in a three-cycle. The selected graph has no odd cycle and is bipartite: in each connected component, assign a vertex its distance parity from a root; an edge violating opposite parity would create an odd closed walk and hence an odd cycle.

If v≤3, looplessness implies v≥2. There are at most three unordered endpoint pairs and 31 edges, so two different labels a,b have parallel edges. Their third frequency a+b is nonzero and different from a,b. The three selected edges cannot form a three-cycle because two are parallel. The same no-odd-cycle argument makes their graph bipartite.

Thus in all cases a fixed triangle T as required exists. The proof does not require connectedness, distinct endpoint pairs, any endpoint orientation, or an upper bound on the total number of classes.

## 3. Hyperplane restrictions and actual-bit identities

Let H range over the linear frequency hyperplanes of G_5. Every such hyperplane is the kernel of a nonzero linear functional. Over F_2 distinct nonzero functionals have distinct kernels: the quotient by the kernel has dimension one, with exactly one nonzero functional. There are therefore 31 hyperplanes. A fixed nonzero frequency a belongs to 15 of them, because its annihilator in the dual space has dimension four and contains 15 nonzero functionals.

For each H and the same actual assignment e, let S_H(x,e) be S_pi restricted to the tokens with nonzero frequency in H. Then, for every row and assignment,

sum_H S_H(x,e)=15 S_pi(x,e).

Define

D(e)=(1/15)sum_H max_x S_H(x,e)-max_x S_pi(x,e).

The preceding identity and the inequality maximum of a sum ≤ sum of maxima give D(e)≥0 pointwise.

Complement every actual class bit, denoting the assignment by ebar. Every row selects exactly one token per frequency, so

S_pi(x,ebar)=31-S_pi(x,e),
S_H(x,ebar)=15-S_H(x,e).

Thus, writing range(Q)=max_x Q(x)-min_x Q(x) on the full row space,

D(e)+D(ebar)=(1/15)sum_H range(S_H(.,e))-range(S_pi(.,e)).  (3.1)

These are identities for the original shared bits, not independent bits introduced per edge or per hyperplane.

Call a frequency active if its endpoint bits differ, and let A(e) be the active set. For active a set t_a=e_{c(a,0)}. Its contribution is 1_{a·x=t_a}: when t_a=1 the term is L_(a,0), and when t_a=0 it is L_(a,1). An inactive frequency contributes the common endpoint bit, a row constant. Consequently

S_pi(x,e)=B_e+|A(e)|/2+F_e(x),
F_e(x)=sum_{a in A(e)} [(-1)^t_a/2](-1)^(a·x),

where B_e is the sum of the common bits of inactive frequencies. The same decomposition restricted to H expresses S_H as a constant plus (F_e)_H. Ranges are unchanged by these constants.

If A(e) contains an odd vector relation, HRD001 applies with d=5, A=A(e), coefficients c_a=(-1)^t_a/2, m=1/2, k=15 and the full 32-row domain. All coefficients are nonzero, all extra active labels and relations are permitted, and empty restrictions have zero range. Its conclusion, divided by 15 and combined with (3.1), is

D(e)+D(ebar)≥1/15.  (3.2)

This is a direct application of the exact promoted theorem. Its range-defect mechanism is not reproved here.

## 4. Probability on actual bits and expected defect

Fix the bipartite frequency triangle T from Section 2. Let E_T be the event that all three selected graph edges are active. Its equations on the v actual independent bits are e_u+e_w=1 over F_2 for every selected edge uw. Bipartiteness makes the equations consistent: assign bits by a two-coloring on each component of the selected graph, extending arbitrarily to unused vertices.

Let r be the rank over F_2 of this three-equation system on the v actual vertex variables. Then r≤3. A consistent rank-r system has 2^(v-r) solutions: row reduction leaves v-r freely assignable variables and determines the r pivot variables uniquely. Each complete actual assignment has probability 2^-v. It follows that

P(E_T)=2^-r≥1/8.

This counts the real shared-bit law, including parallel edges and all vertices. The active states of the three edges are not assumed independent. The other 28 edges are unrestricted.

Global bit complementation is a fixed-point-free involution of the 2^v actual assignments, preserving their uniform measure and E_T. On E_T the active set contains the odd zero-sum relation T, irrespective of all additional active edges. Apply (3.2) to each complementary pair in E_T. Each pair has combined slack at least 1/15 and probability weight 2^-v per assignment. Hence

E[D 1_{E_T}]≥P(E_T)/(2·15)≥1/240.

Since D≥0 outside E_T as well, E D≥1/240. No assumption about the number of realizations of an exact cut, the component count, or overlaps among multiple triangle events is used.

## 5. All-separated rank-five score

For every H restrict the original partition to J_H=(H minus {0})×F_2, retaining precisely the nonempty intersections with original classes. Distinct surviving classes are still distinct, and the two tokens of each surviving frequency remain in different classes. Their bits are a subcollection of the original independent fair bits; a class occurring several times keeps its single bit. Thus each restriction has exactly the class-bit law of an all-separated rank-four partition. Restrictions for different H need not be independent.

To check its rows, choose an isomorphism i:F_2^4→H. Every linear functional on H extends to G_5 by extending a basis. The nondegenerate dot product identifies extensions with global rows x. Therefore as x ranges over G_5, its restrictions to H give every functional on H. The restriction map has a one-dimensional kernel, so each of the sixteen local rows occurs twice. Under i, the affine columns and their b labels are exactly the rank-four columns. A repeated row does not change a maximum. This argument does not assume that the dot product restricted to H is nondegenerate.

E4-SOURCE v1 consequently gives E max_x S_H(x,e)≤171/16 for each H. By the defining identity for D and Section 4,

A_5(pi)=(1/15)sum_H E max_x S_H(x,e)-E D
≤(31/15)(171/16)-1/240
=5301/240-1/240
=265/12.  (5.1)

Every orientation, class count, repeated edge and disconnected graph is covered.

## 6. Domination of nonseparated partitions

Let pi now be any complete rank-five partition. Suppose the two tokens of frequency a share a class c. Delete just those two tokens temporarily, retaining the induced nonempty classes on all remaining tokens. Let R(x,z) be their score under the inherited independent fair bits z.

The deleted pair contributes the row-constant bit e_c because its two columns sum to one. This remains true if class c also controls tokens in R. Pointwise max_x S_pi(x,e)=max_x R(x,z)+e_c, so by linearity of expectation

A_5(pi)=E_z max_x R(x,z)+1/2.  (6.1)

No independence between e_c and R is needed. If c becomes empty on deletion, its discarded bit simply has mean 1/2; the displayed formula still holds.

Restore the two tokens as two distinct fresh singleton classes with independent fair bits u,v, independent also of z, leaving every other class relation unchanged. Call the resulting complete partition pi'. For each fixed z, the expectation of the row maximum is at least the maximum of the expectations, whence

E_{u,v} max_x [R(x,z)+uL_(a,0)(x)+vL_(a,1)(x)]
≥max_x [R(x,z)+(L_(a,0)(x)+L_(a,1)(x))/2]
=max_x R(x,z)+1/2.

Average in z and compare (6.1): A_5(pi')≥A_5(pi). Other complementary token pairs retain their former class relations, and the two new singleton classes contain no other tokens. Thus the operation removes the selected co-classed pair without introducing another one. After at most 31 operations the partition is all-separated, say sigma, with A_5(pi)≤A_5(sigma). Section 5 now proves A_5(pi)≤265/12 for every complete partition, including the one-class case. This domination is established internally and is not imported from a source theorem.

## 7. Transfer to every measurable infinite strategy

Fix any deterministic measurable f,g:S→N. On an explicit product probability space choose independent uniform rows R_1,R_2,... in G_5, an independent uniform token J in J_5, and an independent stack Y with law nu. For each token j define a stack Z^j by Z^j_k=2L_j(R_k)-1, and put X=Z^J.

Each column L_(a,b) is balanced. Indeed a≠0 admits a vector h with a·h=1; the fixed-point-free pairing x with x+h flips the column, so exactly sixteen rows have column value one. For fixed j the independent rows therefore make the coordinates of Z^j independent fair signs. Its finite-coordinate distributions, and hence its distribution on the product sigma-algebra, are nu. Conditional on any J=j, X has that same law; therefore X has law nu. Since X is a function of (R,J), it is independent of Y. Our constructed (X,Y) has exactly the game's stipulated joint distribution. Independence among the 62 different stacks Z^j is neither asserted nor needed.

For fixed R define k_j=g(Z^j) in N, and partition all 62 tokens by equality of these integers. Denote this complete partition by pi_R. For each actual class c let k_c be its common integer and e_c(Y)=1_{Y_(k_c)=1}. Distinct classes have distinct indices, so integrating in the independent product stack Y with R fixed gives exactly independent fair bits on the actual classes, shared across their occurrences. The partition may have any identifications, which is why Section 6 was needed.

For fixed R,Y, average the success indicator over uniform J. The result is

(1/62)sum_j 1_{Z^j_(f(Y))=1}1_{Y_(g(Z^j))=1}
=(1/62)sum_j L_j(R_(f(Y))) e_{c_pi_R(j)}(Y)
≤(1/62)max_{x in G_5} sum_j L_j(x)e_{c_pi_R(j)}(Y).  (7.1)

The inequality is pointwise since R_(f(Y)) is one of the allowed rows. It does not require bounded f, a finite-prefix strategy, or independence between f(Y) and the selected bits. Integrating first in Y yields a bound A_5(pi_R)/62≤265/(12·62)=265/744 for each fixed R. Integrating in R proves the same bound for this strategy pair. Taking the supremum over all pairs proves V_2≤265/744 without any attainment assumption.

For completeness, all integrations above are valid ordinary iterated product integrals. Each Z^j is a measurable map into the product sigma-algebra since each coordinate is measurable, and each k_j=g(Z^j) is measurable with countable discrete range. The equality event k_j=k_l is the countable union over q of {k_j=q,k_l=q}; thus each finite partition event is measurable. Selected-coordinate events satisfy

{Y_(k_j)=1}=union_{q≥1} ({k_j=q} intersect {Y_q=1}),
{R_(f(Y))=x}=union_{q≥1} ({f(Y)=q} intersect {R_q=x}).

Every sum and maximum in (7.1) is finite and bounded measurable. One can express every token bit directly as 1_{Y_(k_j)=1}, avoiding any measurable choice of names for variable classes. This justifies iterated integration even though an individual infinite row sequence has probability zero. The finitely many partition values also make R↦A_5(pi_R) measurable.

Changing f or g on a nu-null input set does not change the game's value. The construction respects this as well: Y and each Z^j have law nu, and only finitely many Z^j occur, so modifications affect at most a finite union of null events. All countably infinite measurable strategies in the frozen statement are included, without approximation or truncation.

## 8. Exact comparison and status

The numerical improvement over the stated background ceiling is exact:

57/160-265/744=(5301-5300)/14880=1/14880>0.

The candidate remains above the exact conjectured target:

265/744-7/20=(1325-1302)/3720=23/3720>0.

Thus it supplies a strict upper-bound improvement if established through its own required review, not a proof or refutation of V_2=7/20. No lower-bound witness is produced or assumed. The background lower and upper claims in STATEMENT.md are not mathematical dependencies of this proof; the comparison with the displayed number 57/160 is arithmetic only.

E4 and HRD001 are the sole imported theorem premises. The graph selection, actual-bit probability and complementation, all-separated score deduction, nonseparated domination and complete measurable transfer have been proved here. The authorized W3 v2 and UB001 proof supplied author exposure and technique context, not premises or inherited verdicts. The old CD001/lattice mechanism is not used. HRD001 is applied through its exact promoted interface rather than reproved. No mathematical execution, audit, outside-route read, independent-wave claim or promotion has been performed. This completed version is immutable; any substantive mathematical change requires a new version.

## Exact rank-four dependency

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

## Promoted range-defect dependency

# HRD001 v1 — exact promoted statement
Status: promoted. Full cadence and exact proof hash in AUDITS/HYPERPLANE_RANGE_DEFECT_v1/PROMOTION_v1.md. No outside-family/human audit. Dependencies: none.

For every integer d>=2, let V=F_2^d with its usual nondegenerate dot product. Let A be a subset of V minus zero containing a subset T of odd cardinality with sum(T)=0. For each a in A choose an arbitrary nonzero real coefficient c_a. Put m=min_{a in A}|c_a|, k=2^{d-1}-1, F(x)=sum_{a in A}c_a(-1)^{a dot x}. Let H range over all linear hyperplanes of V and put F_H(x)=sum_{a in A intersect H}c_a(-1)^{a dot x}, always with x ranging over all V. Write range(G)=max_xG(x)-min_xG(x). Then

sum_H range(F_H)-k range(F)>=2m.

No graph, probability, integer coefficient or restriction on additional relations is assumed. Empty restrictions are zero functions. The claim applies exactly on the full finite row domain above.

## Range-defect proof (unchanged)

# HRD001 v1 proof
Status: candidate. Frozen2026-10-07. No imported mathematical dependencies or computation.

Use the exact contract notation. A is nonempty since it contains an odd subset; m>0. Distinct binary characters chi_a(x)=(-1)^{a dot x} are orthogonal under uniform averaging over V. Indeed chi_a chi_b=chi_{a+b}; for a+b nonzero, translating x by a vector v with (a+b) dot v=1 reverses its sign and proves zero average. Each chi_a with a nonzero has mean zero. Thus E_x F(x)chi_a(x)=c_a for every a in A. In particular F is nonconstant, since a constant function would have zero such average.

Choose rows x_+ and x_- attaining the maximum and minimum of F, respectively. Since F is nonconstant, z=x_++x_- is nonzero. Its annihilator H_0={a:a dot z=0} is one of the linear hyperplanes. The odd relation T forces A intersect H_0 nonempty: otherwise every a in T would have a dot z=1, whence 0=(sum_T a) dot z=sum_T1=1 in F_2, a contradiction. Choose a_0 in A intersect H_0.

We show range(F_{H_0})>=2|c_{a_0}|>=2m. Write u=max F_{H_0}, l=min F_{H_0}, and b=(u+l)/2. Character orthogonality gives E F_{H_0}chi_{a_0}=c_{a_0} and E chi_{a_0}=0. Hence
|c_{a_0}|=|E (F_{H_0}-b)chi_{a_0}|<=E|F_{H_0}-b|<=(u-l)/2.
This proves the assertion for arbitrary real coefficients, without assuming integer-valued scores. It also shows the chosen restriction is nonconstant. Other restrictions may be empty and then have range zero.

For every H define
R_H=range(F_H)-[F_H(x_+)-F_H(x_-)].
Each R_H>=0 by the definition of maximum and minimum. For H_0, every a dot x_+ equals a dot x_-, so the bracketed difference is zero; consequently R_{H_0}=range(F_{H_0})>=2m.

Every nonzero a belongs to exactly k=2^{d-1}-1 hyperplanes: nonzero functionals vanishing on a are the nonzero elements of a (d-1)-dimensional annihilator space, and over F_2 distinct nonzero functionals have distinct kernels. Therefore sum_H F_H(x)=k F(x) for every row x. Subtracting the values at x_+ and x_- yields
sum_H R_H=sum_H range(F_H)-k range(F).
The left side is at least R_{H_0}>=2m, proving the contract. All sums and extrema are finite, so no rearrangement or limiting assumptions occur. d=2 has k=1 and the same proof; no claim for d=1 is needed. Extra linear relations or signs among coefficients are unrestricted. QED.

## Shared-lemma bookkeeping

# UB002 v1 shared-lemma bookkeeping addendum
Created after user amendment Sentinel_b330acae2c0081918a78b01dd2aed8b6. This is an immutable bookkeeping addendum, not an edit to the frozen mathematical proof, claim contract, original author exposure, or reconstruction input history.

Shared graph-selection statement: for any loopless multigraph with its31 labelled edge occurrences indexed by every nonzero vector of F2^5, there are distinct nonzero a,b such that the three occurrences a,b,a+b form a bipartite graph. Isolated vertices may be discarded for counting only; no actual probability law is changed.

Original internal occurrence: CANDIDATES/ORIENTED_UNIVERSAL_BOUND_v1/PROOF_v1.md section2, proofSHA6e3dbb6700ea4a1b50072e76980f13945c8700d615916322b96549ef95078cd8. Alternative internal occurrence: AUDITS/ORIENTED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md section4, SHA1d231b01a4488db0dda20721b1a87bee24cb9c9e25dddc2f2284ac26b197b35a.

Shared-lemma candidate source for bookkeeping: G-FEO001v1 in CANDIDATES/FANO_EDGE_EQUIVALENCE_v1/GROUP_MANIFEST_v1.md, originating exactgraphlemma CANDIDATES/FANO_EDGE_OBSTRUCTION_v1/CONTRACT_v1.md SHA30b840802324e7a4566e97b8712527685857fe18234b69e0b5d0d71d47bec8fd. That seven-frequency assertion implies this rank-five selection statement by restricting anyrank-five edge labelling to an injective three-dimensional linear subspace; its nonzero labels retain their actual distinct occurrences/endpoints. The local set-family fact behind that source is G-TIO001v1. These are source/identity links, not newly assumed mathematical premises or an assertion that the original author read later files.

Both compared UB002 presentations supply complete internal graph-selection proofs. Their sole imported mathematical premises remain the exact promoted E4 and HRD001 statements. No unverified graph lemma is being used as an assumed premise, and its bookkeeping status confers no audit status. UB002 remains a distinct numerical/infinite-strategy contribution: its central objective is an actual expected hyperplane deficit and complete measurable transfer, not novelty of the shared graph-selection existence lemma. A fresh comparator under the user amendment must check these claims rather than assume that this addendum licenses a pass. Old comparisonFAIL remains immutable underitsoriginalinstruction.

## Shared graph lemma

# FEO001 v1 exact contract
Status: candidate. Frozen2026-10-07. Promoted dependencies: none.

For every finite set U and every map E from F_2^3 minus {0} to the set of two-element subsets of U, there exist distinct nonzero a,b such that the three labelled edge occurrences E(a), E(b), E(a+b), regarded as an undirected multigraph on U, form a bipartite graph. The map E need not be injective: parallel occurrences are permitted, but loops are excluded by the two-element-subset codomain. Unused vertices and disconnected components are permitted. If no map exists for a particular U, the universal statement for that U is vacuous. Required output is a complete analytic proof of this exact claim. No rank-five score, probability law, strategy or game-value conclusion is part of the contract.
# FEO001 v1 proof
Status: candidate. No imported premises or computation.

A loopless multigraph having exactly three edge occurrences is nonbipartite only when those occurrences form a triangle on three distinct vertices. To justify this fact, a graph without odd cycles is bipartite by coloring each connected component according to path-length parity from a chosen root; contradictory parities would produce an odd closed walk, from which deleting repeated-vertex subwalks extracts an odd simple cycle. With at most three edges and no loops, the only possible odd simple cycle is a triangle. Conversely a triangle is nonbipartite. Parallel occurrences cause no exception.

Suppose for contradiction that for every distinct nonzero s,t, the three labelled edges E(s),E(t),E(s+t) form a triangle. Choose a basis a,b,c of F_2^3. The three edges E(a),E(b),E(c) are distinct as unordered endpoint pairs and pairwise intersect: for each pair its corresponding frequency line is assumed to be a triangle. Write E(a)={u,v} and E(b)={u,w}, with u,v,w distinct. An edge distinct from these two and meeting both is either {v,w} or {u,z} with z outside {u,v,w}. Thus the three basis edges either form a triangle or form a three-edge star with three distinct leaves.

In the triangle case, E(c)={v,w}. The assumed triangle on a,b,a+b forces E(a+b)={v,w}=E(c). Since a+b and c are distinct nonzero vectors, the three occurrences on a+b,c,a+b+c must also form a triangle under the assumption. Two of them are parallel, a contradiction.

In the star case, E(c)={u,z}, with z different from u,v,w. The assumed triangle on a,b,a+b again forces E(a+b)={v,w}, which is disjoint from E(c). Those two edges cannot both be edges of a triangle. The same line a+b,c,a+b+c contradicts the assumption.

Both cases are impossible. Some frequency line therefore fails to give a triangle. Its three nonloop edge occurrences form a bipartite multigraph by the first paragraph. This proves the exact contract for every U and every allowed E. No injectivity, connectivity or additional vertex hypothesis was used. QED.

## Promotion record

# UB002 v1 promotion — universal 265/744 bound
Date2026-10-07 20:11UTC. Status: promoted. No outside-model-family or human audit has run or is available. ExactS0001remainsunresolved.

Exactresult: everycompletepartitionof62rank-fiveaffinetokens withall32rows/actualindependentclassbits hasA5<=265/12; everydeterministicmeasurableinfinitepair haswinprobability<=265/744, henceV2<=265/744. This improves57/160by1/14880, butremains23/3720above7/20. No finiteprefix/attainmentassumption.
Exactproof6e3dbb6700ea4a1b50072e76980f13945c8700d615916322b96549ef95078cd8; contractf9cef92f7237467c99f59194261365bf37f00e16d329e1c8271aaa3933190d3f; briefa19c876fa575e30c139df3d969864a6fa0b28c030539a7d7c7a1573d883ae88b; authormanifest8011ddfe8397cf56c20ce468bb535a9186aa7803e855175d941e406797e1977b.

Soleimportedmathematicalpremises areE4_SOURCE_v1.md SHA7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc andHRD001_STATEMENT_v1.md SHAf4408de2f9865b52f4b6ae75f788f39d8f93787a4b4f9d5c93ad49a62788363d. E4inheritedarchivallimitsremain; nofreshcomputationalreplay. Sharedgraphlemma isprovedinsidebothcheckedproofs andcitedforbookkeeping viaaddendum45794f78d885a00d557e9976bc2eef237ca63a60e90df0d733863eea573d1370 andG-FEO001/FEO001exactcontract; itisnotanadditionalassumedpremise. FEO/TIOnowseparatelypromotedP0019/P0018, buttheirpromotionisnotneededtoreplaceinternalproofs.

Rootfullyreadallcandidate/dependency/input/gaterecordsandrehashedexactbytes. Currentchecklistr6 SHA4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd matcheshostilewithnonewmathematicalitems; nosupplementrequired. Gates:
- LeakagePASSa668d56abdbc3022b07be61ee6007309f0f66c98d7365659d08f66b10cc82a6f
- HostilePASS0f4985ef74e114e8c5bcaa1f08e55d9267b2139571c4044ffb70fd2309c74aa0
- Completeproofblindreconstruction1d231b01a4488db0dda20721b1a87bee24cb9c9e25dddc2f2284ac26b197b35a; manifest4d4312322876d44b5f774531760b798f7d01a9e2cf1f13a12b7892429d213c24
- Newapplicableshared-lemmacomparisonPASS07b0b3b1649ddb6658dd23eedc5f33886d0f474e9ba25f5fea00cf86c0257820; manifest5079dae090b025550d8a19f76f6212de003b907acbb5de23f5fe951afc56ddd0

Exactuseramendmentbdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441 permitsdifferentfullyprovedlocalargumentsfortheidenticalincidentalgraphlemma, retainingthenumericalcandidateasdistinct. Freshcomparisonexplicitlychecks F_recon=2F_author,E D=E Delta/60,actualbitlaw,unboundedmeasurabletransfer andeveryquantifier. It findsnochangedcentralexpected-defectmechanismormissingmathematics. OldstrictFAIL880f09cfe709453c12b99c956ba410599075edcf54287f64a4c8ada55c157822 remainsimmutableunderitsoriginalinstruction; no mathematicalfailure orrecord erased. No proof/contract/brief edit; newverdictisboundtoexplicitlychangedusercriteria, notanunchangedretryunderoldcriteria.

Allcurrentrequiredgatespass; exactprimarycandidateverifier-backedandpromotedbythisrecord/PROVEDP0020. Reconstructionisvalidationartifact, notaseparatelypromotedalternativecandidate. Group/bookkeepingrecordsretainprovenancewithoutalteringauthorhistory. Laterstrongerprobabilitylemmasremaincandidateuntiltheirowncadence; nofutureboundinheritsmorethanweakestpremise.

Outside-referee priorities: inheritedE4finitecertificatechain/scope; actualgraphselectionandactivationrank; HRDcoefficient/rangeandcomplementfactors; nonseparateddominationandallmeasurabletransfer. A substantivefailure retractsthisexactversionandallcontractdependents. Cross-familyauditunavailable, notsimulated. This upperbounddoesNOTsettleV2=7/20; campaignmustremainrunning.

## Applicable comparison and dependency check

# UB002 v1 — fresh shared-lemma comparison v1

Frozen: 2026-10-07 UTC. Verdict: **PASS under PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md**, relative only to the supplied exact E4-SOURCE v1 and HRD001 v1 mathematical premises.

This verdict compares the exact frozen UB002 author proof against its exact independent reconstruction and contract under the user's new equivalence/shared-lemma directive. It is not promotion, a replacement of an old verdict, a new independent reconstruction, a source re-audit, an outside-family review, or completion of the frozen conjecture. No previous comparison was read or changed. The amendment's and bookkeeping addendum's assertions were not treated as evidence that the mathematics passes.

## 1. Exact claim, object, hypothesis and output correspondence

The author and reconstructed arguments prove both required outputs: A_5(pi) <= 265/12 for every complete partition of the 62 labelled tokens, and p(f,g) <= 265/744 for every deterministic measurable infinite strategy pair, hence V_2 <= 265/744. Both retain all 32 rows, including zero; one independent fair bit per actual class, shared across all its occurrences; all class counts; all endpoint orientations; parallel edges and disconnected graphs; and complementary tokens in the same class before the internal separation reduction. Neither assumes realizability of a partition by strategies.

The infinite scope is exactly the frozen product-sign space, with arbitrary measurable N-valued choices depending on the entire infinite input. Neither proof truncates indices, imposes a prefix restriction, assumes attainment, or relies on the background numerical bounds as theorems. The brief contains the exact contract after its proof-blind instruction. The two input manifests distinguish author exposure from reconstruction inputs; those declarations are preserved as declarations, not retrospectively expanded by this comparison.

## 2. Graph-selection lemma: both proofs are complete

The identical intermediate needed by both UB002 presentations is: in a loopless multigraph with one edge occurrence for every nonzero frequency in F_2^5, some frequency triple {a,b,a+b} has a bipartite three-edge graph. Isolated vertices, if present in this general formulation, can simply be ignored. Actual partition graphs have none.

Author section 2 proves this directly by degree counting. When v >= 4, the average degree is 62/v and there is a positive-degree vertex of degree at most 15. For one incident label a, the other 30 frequencies give exactly 15 disjoint pairs {b,a+b}. At most 14 other incident edges exclude at most 14 such pairs. A remaining triple has degree one at the chosen vertex. Three loopless edge occurrences with a degree-one edge cannot contain an odd cycle, whose only possible length here is three. When v <= 3, two of the 31 occurrences share an unordered endpoint pair; the frequency triple through these labels cannot be a three-cycle either. The supplied odd-cycle/parity argument establishes bipartiteness, including multigraphs and disconnected components. No class-count gap remains.

Reconstruction section 4 instead supposes every frequency triple is a three-cycle. For independent a,b,c, the three endpoint pairs E_a,E_b,E_c must be distinct and pairwise incident: each pair of distinct labels belongs to one of the assumed three-cycles, which excludes equal endpoint pairs. Three such pairs are either a triangle or a star with distinct leaves, as proved by the displayed endpoint classification. In the triangle case E_(a+b) has the same endpoint pair as E_c, contradicting the three-cycle required for the distinct labels a+b,c,a+b+c. In the star case E_(a+b) is disjoint from E_c, giving the same contradiction. Independence ensures all labels used in that final line are distinct and nonzero. Thus some triple is not a triangle; its simple graph has at most three edges and no triangle, so is a forest and therefore bipartite. This proof also handles repeated occurrences and disconnected graphs without an assumption on the ambient number of classes.

These are genuinely different local proofs of the same incidental existence statement. The verdict does not pretend degree counting and the incidence contradiction are literally the same proof. Under the new directive, their local difference is not a changed central numerical/infinite-strategy mechanism and does not force failure.

## 3. Actual-bit event and probability correspondence

Both proofs fix the graph-selected triple before randomizing actual class bits. The author counts solutions to its consistent three-equation cut system, giving probability 2^(-r) >= 1/8. The reconstruction collapses parallel occurrences, obtains a forest with q <= 3 distinct edges, and counts its proper two-colorings, giving probability 2^(-q) >= 1/8. These describe exactly the same event. For a forest, each new edge imposes one independent equation, so r=q; unused vertices add unconstrained bits in both counts. Neither proof assumes independence of edge-active indicators or restricts the other 28 edges. Global complementation preserves the actual-bit law and the event.

## 4. Normalization and central expected-defect correspondence

Let F_A be the author's character sum with coefficients (-1)^t/2 on active frequencies. Let F_R be the reconstruction's sum with coefficients e_(a,1)-e_(a,0). For every actual assignment, F_R=2F_A, including each hyperplane restriction. Both sums use the full row space, and row-constant inactive contributions disappear from ranges.

The reconstruction's Delta is sum_H range((F_R)_H) - 15 range(F_R). The author's exact paired identity consequently reads D(e)+D(ebar)=Delta(e)/30. Complement symmetry gives E[D]=E[Delta]/60. This explicitly verifies the factor of two from coefficient normalization, the factor of two from pairing, and the factor of fifteen from hyperplane incidence.

On the common event, HRD001 applies to the active support, which contains the odd zero-sum triple. All its coefficients are nonzero. The author uses m=1/2, k=15; the reconstruction uses m=1, k=15. Thus Delta >= 2, equivalently D(e)+D(ebar) >= 1/15. Off the event each relevant defect is nonnegative by maximum/range subadditivity. Probability >= 1/8 yields E[Delta] >= 1/4, equivalently E[D] >= 1/240. The expected hyperplane deficit is therefore the same mathematical mechanism with the same constant, not a compatibility assumption or numerical coincidence.

There are exactly 31 hyperplanes and each nonzero frequency belongs to 15. Both proofs preserve actual class identifications when restricting and use the induced independent fair class bits, without requiring independence across hyperplanes. Both justify that all sixteen rank-four rows occur among restrictions of the 32 global rows. The author's extension-of-functionals argument and the reconstruction's surjective four-coordinate map both avoid any invalid assumption that the dot product restricted to a hyperplane is nondegenerate.

E4 therefore supplies the required bound for every restriction. In the author's normalization, (31/15)(171/16)-1/240=265/12. In the reconstruction's normalization, E range(F_H) <= 51/4, then 15 E range(F_R) <= 31(51/4)-1/4=395, and A_5=31/2+E range(F_R)/4 <= 265/12. The last objective identity follows from complementation of every actual bit, not from separate edge-bit symmetry. These are exactly equivalent deductions.

## 5. Separation and all-partition coverage

Author section 6 and reconstruction section 1 prove the same monotone separation lemma internally. A co-classed complementary pair contributes its common bit as a row constant, even if that bit also occurs in the remaining score. Linearity, not independence, gives the old expected maximum as the remainder's expected maximum plus 1/2. Restoring the pair with two fresh independent singleton bits gives an expected maximum at least that value by maximum-of-expectations <= expectation-of-maximum. The remaining class-bit marginal law is unchanged, including when the old class disappears. No other complementary relation is altered or created, so finitely many steps reach an all-separated partition. This covers the one-class partition, all loops before separation, and all other identifications. No nonseparated source theorem is imported.

## 6. Full measurable transfer correspondence

The author samples countably many independent uniform rows, synthesizes 62 coupled stacks Z^j, partitions their g-values, and integrates over an independent Y. The reconstruction synthesizes Y^t instead, partitions their f-values, and integrates over an independent X. These constructions correspond by exchanging the roles of the two independent players and of f and g. The win event is symmetric under that exchange; since both strategies are arbitrary, the correspondence changes no hypothesis or output.

Every individual synthetic stack has the complete fair product law because a nonzero affine column is balanced and distinct coordinates use independent rows. The separate real stack is independent of all rows. At fixed rows, distinct partition classes are distinct selected integer coordinates of that real stack, so their bits have exactly the stipulated independent actual-class law. The pointwise score inequality uses the single selected row, despite its possibly dependent and unbounded index, and then bounds it by the maximum over all 32 rows. The author's extra uniform token averages the same 62 indicators that the reconstruction sums explicitly. Both yield 62p <= 265/12.

The proofs justify coordinatewise measurable synthetic stacks, measurable composition with f and g, countable selected-coordinate events, finitely determined random partitions, and bounded finite sums/maxima. Bounded product integration is valid without conditioning on a positive-probability infinite row realization or choosing measurable class names. Null modifications affect only finitely many synthetic-stack null events plus the real-stack null event. Thus the full measurable transfer is supplied, not merely asserted or inherited.

## 7. Dependency and bookkeeping disposition

PASS for bookkeeping adequacy with the following exact scope. E4_SOURCE_v1.md and HRD001_STATEMENT_v1.md remain the only imported mathematical premises, at hashes recorded in the input manifest. Their stated limitations are retained. No graph-source candidate or group verdict is promoted or presumed true here.

The addendum records the two internal rank-five occurrences and their exact proof hashes correctly. Its external bookkeeping identity is G-FEO001 v1, whose group manifest points to the exact FEO001 v1 contract, SHA256 30b840802324e7a4566e97b8712527685857fe18234b69e0b5d0d71d47bec8fd. That contract is a seven-frequency, rank-three statement; it is not literally the 31-frequency statement. The addendum correctly identifies the implication: restrict rank-five labels to the seven nonzero vectors of any injected three-dimensional subspace, apply the seven-frequency assertion there, and preserve all endpoint pairs and distinct labelled occurrences. This records an exact source/instance relationship rather than silently identifying different quantifiers.

Only the allowed group manifest and contract were inspected for that bookkeeping identity. No FEO proof, reconstruction, group audit, or referenced G-TIO001 file was read or independently certified. The group manifest's G-TIO001 link is transitive provenance only; no mathematical use of an unseen lemma is required. Both UB002 presentations supply their own complete graph-selection proofs, and the reconstruction explicitly proves its small incidence classification. The candidate status of the source group therefore causes no missing mathematical premise.

UB002 should remain distinct from the graph-selection candidate: its required numerical expected-defect bound and universal measurable-strategy conclusion are absent from FEO001's contract. The shared graph existence lemma is an intermediate tool, not the new central output for which UB002 seeks credit. The addendum also does not assert an anachronistic author read of later source files; its original author exposure record remains unchanged. No merge of UB002 into G-FEO001 is required by the new directive.

## 8. Final verdict and limits

**PASS**: exact claim, hypotheses, objects, dependencies, normalization, actual-bit probability, separation, central mechanism, and full finite/infinite outputs correspond and are mathematically complete relative to the two admitted interfaces. The graph-selection difference is a fully proved shared incidental lemma with adequate exact-source bookkeeping, not a changed central novel mechanism.

The arithmetic comparisons are 57/160-265/744=1/14880 and 265/744-7/20=23/3720. Hence this remains an upper-bound improvement above the target, not a proof or refutation of V_2=7/20; it supplies no lower witness. No mathematical computation, search, enumerator, optimizer, or verifier was run. Only exact-file reading, administrative hashing and exclusive creation of these two records occurred. Original files and historical verdicts are untouched. Promotion and other version-bound gates remain separate.
