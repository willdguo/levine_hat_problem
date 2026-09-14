# INCIDENCE W3 — decorated circuits in an actual small-deficit family

Immutable version: SEARCH_DELIVERABLE_W3_v1.md. Assignment: SEARCH_BRIEF_W3_v1.md. This is a bounded reactivation of matured INCIDENCE, with no new independent-wave credit.

All new mathematical claims and finite computations here have status **self-audited only**. None is verifier-backed, independently audited, or promoted. The exact target S-0001 remains unresolved. Cross-family independent review and proof-blind reconstruction have not run.

## Outcome

The literal five-class witness is reconstructed directly from affine-bit counts. It is all separated and every restriction is nonsharp, with

`A4=167/16, D=19/32<21/32, E Delta=29/16`.

The old whole-support circuit feature fails on this admissible witness: `B_circ=0`, so `D+B_circ=19/32`, short of its sufficient threshold by exactly `1/16`. This is an obstruction to that auxiliary sufficient criterion, not to S-0001. Absolute minimum class count among such obstructions is not established; this is the five-class literal witness supplied for W3 and the smallest supplied near-tight candidate by class count.

A new feature counts feasible cuts whose frequency support has exactly one linear relation, even when the support is larger than its circuit. It gives `B_rel1=1/8` on every orientation of this witness's labelled graph. The mechanism is a triangle with two independent extra frequencies. Four explicit disjoint triples of planes recover that contribution using the inherited proper-subset packing theorem. Thus the existing general subset certificate succeeds here, although whole-support circuits do not.

The structural family consists of all32768 endpoint orientations of the same fixed labelled undirected class graph. An analytic graph argument proves every member is nonsharp. A complete exact finite enumeration gives `D>=19/32` and `A4<=167/16` throughout that family. Its local-deficit minimum lies inside the actual incidence-tight region, unlike the W2 families. No assertion that arbitrary small-D partitions resemble this graph is made.

## Exact inputs, execution and artifacts

The complete read manifest is INPUT_MANIFEST_W3_v1.md. The first input was SEARCH_BRIEF_W3_v1.md. Other external-to-W3 mathematical inputs were exactly S-0001; the three allowed INCIDENCE baseline snapshots; KILL_DELIVERABLE_v1.md, SEARCH_DELIVERABLE_W1R2_v1.md, SEARCH_DELIVERABLE_W2_v2.md and ERRATUM_W2_v1.md in that route; ROOT_NEAR_TIGHT_RECORD_v1.md in ZONOTOPE; and the three specifically allowlisted near_tight_search source/plan/output files. No cited source archive, other live route, current root record, candidate, audit, outside conversation, public source, or unlisted file supplied mathematical premises. No subagent was used.

Manifest and working proof were saved immediately. Before execution, the named source `EVIDENCE/INCIDENCE/c5_w3_v1.cpp`, runner `run_c5_w3_v1.py`, and `PLAN_c5_w3_v1.md` were saved and sent to root. Root inspected them and explicitly confirmed registration before running. Absence of every intended generated path was checked. The named runner then ran exactly once with compile timeout30s and run timeout60s. It exited0; runtime was0.45944845816120505s. Compilation produced an empty successful log. Neither source nor runner changed after registration, and no output was overwritten.

The following immutable evidence is under EVIDENCE/INCIDENCE:

* `c5_w3_v1.certificate.txt`: all8192 literal row scores, all local/global maxima and maximizing rows, all32 shared-state losses, and all16 distinct cut supports.
* `c5_w3_v1.orientations.tsv`: one exact score record for each of32768 orientations, in increasing orientation-mask order.
* `c5_w3_v1.output.txt`: exact summary, extrema, and full score histogram.
* `c5_w3_v1.compile.log`, `c5_w3_v1.run.log`, `c5_w3_v1.bin`.

The source uses direct affine-bit counts, not the discovery program's Fourier recurrence. This difference does not confer independent verification: the present worker authored and self-audited the new program. The original discovery output is not used as a proof premise for any required numerical value.

## Literal reconstruction and exhaustive-certificate proof

Let p_a=(c(a,0),c(a,1)). In frequency order a=1,...,15 the literal endpoints are

`(3,2),(4,3),(1,0),(2,0),(0,3),(3,1),(0,1),(2,3),(4,0),(0,2),(3,0),(3,4),(4,1),(1,2),(1,3)`.

Every pair has distinct endpoints, every class0,...,4 occurs, and these thirty tokens define the whole partition. Low-bit-first frequency, row and normal labels are used throughout. Put z=0 for the global score and z=1,...,15 for H_z. Define the integer count

`K_(z,c)(x)=sum_(a!=0, z=0 or a dot z=0) sum_(b in {0,1}, c(a,b)=c) (a dot x xor b)`.

This definition includes every relevant token exactly once and uses the actual integer affine bit0 or1. For a class mask e let c be its least significant active class and e'=e without that bit. Define

`R_(z,0)(x)=0, R_(z,e)(x)=R_(z,e')(x)+K_(z,c)(x)`.

Induction on the number of active classes proves that R is exactly S_(H,e)(x), or S_e(x) for z=0. In the implementation e'<e, so every needed earlier row is already computed. The source loops over all a=1,...,15, b=0,1, c=0,...,4 as applicable, x=0,...,15, z=0,...,15 and e=0,...,31. It therefore neither omits nor duplicates any term in the defining sum for each fixed state and row. Shared class labels remain unchanged across all planes.

Let `m_(z,e)=max_(x=0,...,15) R_(z,e)(x)` and `M_z=sum_(e=0,...,31)m_(z,e)`. All row values are nonnegative, so initializing each maximum at0 and comparing all sixteen rows is exact, including e=0. Every functional on H_z extends to the ambient space, since a basis of H_z extends to a basis of F2^4. Thus evaluating all sixteen ambient rows gives exactly the required local maximum. Locally absent class bits merely duplicate identical scores in the32-state average; their averaging still equals the induced partition score. Consequently

`A4=M_0/32, A3(pi|H_z)=M_z/32`.

All row entries are at most15; a global maximum sum is at most480, each local sum at most224, and a sum of fifteen local sums at most3360. These and the orientation counts fit signed32-bit integers. No floating-point arithmetic enters any score, threshold, or certificate.

The certificate contains the full row vectors and every maximum/argmax. Its resulting local numerator vector is

`(M_1,...,M_15)=(158,160,157,161,160,160,161,161,160,160,156,161,160,160,161)`.

In mask order e=0,...,31 the global maxima are

`(0,6,6,10,4,8,10,12,8,10,12,14,10,12,14,15,4,9,9,11,7,10,13,15,9,13,13,15,11,14,15,15)`.

They sum to334. The fifteen local numerator sums total2396. Every local numerator is below162, which is81/16 on denominator32; hence every restriction is nonsharp under the fixed score/catalog identity. The separate catalog proof below removes any reliance on computation for nonsharpness.

Sevenfold incidence gives, statewise,

`Delta(e)=sum_(z=1,...,15)m_(z,e)-7m_(0,e)>=0`.

Indeed evaluate all local deficits at a global maximizing row; every nonzero frequency lies in seven H_z. In mask order, the exact losses are

`(0,2,0,1,4,6,0,2,0,3,0,1,1,6,0,0,0,1,0,6,6,6,0,0,2,1,0,0,6,4,0,0)`.

They sum to58, agreeing with2396-7*334. Therefore

`A4=334/32=167/16, D=(15*161-2396)/32=19/32, E Delta=58/32=29/16`.

These are exact consequences of the exhaustively specified recurrence and certificate, not statistical estimates. No manual comparison of all8192 generated entries or independent verifier run is claimed.

## Exact defect of the whole-support circuit criterion

The class graph is connected: class0 is adjacent to each of the other four classes. Thus C=5, kappa=1 and q=C-kappa=4. Complementary masks give the same cut, so its15 nonzero cut supports consist of five singleton cuts and ten pair cuts. Their sizes are:

| Vertex subset | Cut size |
|---|---:|
| 0,1,2,3,4 respectively | 7,6,5,8,4 |
| 01,02,03,04,12,13,14,23,24,34 respectively | 9,8,11,9,9,10,8,9,9,8 |

A frequency circuit in rank four has size3,4 or5. The only possible cut supports of these sizes are

`K_2={1,4,8,10,14}, K_4={2,9,12,13}`.

Their total frequency xors are9 and10, respectively, both nonzero; hence neither support is a circuit. The full cut-support certificate independently lists all sixteen supports. There are no feasible whole-support frequency circuits, and so the W1 feature is exactly `B_circ=0` for every orientation. In particular the literal witness gives the exact auxiliary defect

`21/32-D-B_circ=1/16>0`.

This defeats the proposed universal sufficient assertion from W1 that D+B_circ always reaches21/32 in the small-D regime. It supplies no target violation; the literal A4 is below171/16.

## Claim IW3-1: one relation with independent extra frequencies

This claim applies to every all-separated partition, including disconnected graphs, arbitrary parallel edges and arbitrary class counts. No sharpness assumption is used.

For a feasible class-graph cut support K, let r(K) be the binary rank of its distinct frequency vectors. Suppose `|K|-r(K)=1`. There is then exactly one nonempty zero-xor subset T of K. It is a circuit: a smaller dependent subset would be a different nonzero relation. Its size k is3,4 or5, and the elements outside T are independent extra directions in the sense that deleting any element of T leaves an independent set containing all of K\T. Also |K|<=5 because r(K)<=4.

Fix a class-bit state e whose cut support is K. Agreeing endpoint bits at a give a row-independent constant; differing bits give exactly one active affine term, maximized by the demand

`a dot x=t_a, where t_a=e_(c(a,0))`.

If xor_(a in T)t_a=0, every demand in K is consistent because this is its only relation. A common row maximizes all local restrictions, so Delta=0.

If xor_(a in T)t_a=1, at least one demand must fail globally. Deleting any element of T leaves an independent set of at most four equations, so all remaining demands can be met. Exactly one failure is therefore necessary and sufficient. Within H, the demands have a relation precisely when T is contained in H: any relation there is a relation in K. Thus the local minimum failure count is1 for T subset H and0 otherwise. The number of planes containing T is `2^(4-r(T))-1=2^(5-k)-1`. Summing the raw demand counts by sevenfold incidence and canceling constants gives the exact loss

`Delta(e)=7-[2^(5-k)-1]=8-2^(5-k)`.

Its values are4,6,7 for k=3,4,5. Extra independent frequencies do not change the loss. This is the substantive extension beyond a support that is itself a circuit.

For probability normalization, a feasible cut support has exactly2^kappa producing assignments: one independent whole-component flip per class-graph component, proved by propagating bits along a spanning forest. Its probability is2^(-q). Let rho_(K,T) be1/2 if some component contains an odd number of T edges; otherwise let it be the fixed parity xor_(a in T)e_(c(a,0)), equal to0 or1 for any cut-producing assignment. Flipping a whole component changes that parity exactly by the number of its T edges modulo two. This proves both the stated fraction and independence of the definition from the chosen assignment.

Define the explicit feature

`B_rel1(pi)=2^(-q) sum_(feasible K with |K|-r(K)=1) [8-2^(5-|T|)] rho_(K,T)`.

The events for different supports K are disjoint, and their exact nonnegative contributions may be summed. Thus

`E Delta_pi >= B_rel1(pi)`.                                  (IW3-1)

When K is itself a circuit this reproduces the W1 contribution, so `B_rel1>=B_circ`. The features must not be added together: B_rel1 already includes the old circuit events. A triangle T is odd, so rho=1/2 in every graph. In particular any feasible cut having one triangle relation and otherwise independent frequencies gives

`E Delta >= 2^(1-q)`.

This is a quantitative bound for a structurally defined class beyond the individual witness; it does not assert that all target partitions lie in that class.

## Claim IW3-2: its exact witness value and explicit subset packing

Only K_2 among this graph's cuts has nullity one. Its unique relation is `T={4,10,14}`, since4 xor10 xor14=0; adjoining1 and8 raises the rank to four. For example {1,4,8,10} is independent: it includes basis directions1,4,8 and10 adds direction2. K_4 is independent: coefficients in a zero sum of2,9,12,13 first force the coefficient of2 to zero (bit1), then those of9 and12 equal that of13 (bits0 and2), and bit3 forces all three to zero. Every other nonempty cut has at least six frequencies and hence nullity at least two.

Connectedness gives q=4 and the triangle is odd. Hence, for every orientation of this graph,

`B_rel1=2^(-4)*4*(1/2)=1/8`.

For the literal orientation the contributing state is e=4, only class2 active. At frequencies1,4,8,10,14 its desired right sides are0,1,1,0,0. The triangle parity is1. Row x=14 meets four demands and fails only the demand at14; the exhaustive row certificate also lists maximizing rows10,12,14. The only planes containing T are H1,H10,H11. Therefore the local maximum sum is35-3=32, the global maximum is4 and `Delta(4)=4`. The complementary state has triangle parity0 and loss0. The single contributing assignment has probability1/32 under the original five class bits, giving1/8.

There is also an explicit inherited proper-subset certificate. Let J={0,1,10,11}, and for t in J put

`B_t={H_(4 xor t), H_(2 xor t), H_(6 xor t)}`.

The three normal vectors in a triple have the three distinct nonzero pairs of dot products with4 and10. Translation by J, the common orthogonal kernel of4 and10, preserves those pairs. Consequently the four triples are disjoint and cover exactly the twelve planes containing only one of the three frequencies of T. Each triple collects all three incompatible triangle demands. The other frequencies1,8 are independent of T and can always be satisfied simultaneously. On e=4 the joint maximum of a triple therefore loses exactly one relative to the sum of its three local maxima: `lambda_(B_t)(4)=1`.

For completeness the packing inequality is direct. At a global maximizing row x*, each local deficit m_H-S_(H,e)(x*) is nonnegative. For any B, lambda_B is at most the sum of these deficits over B. Summing over disjoint triples gives Delta at least their total lambda. Discarding all other states, whose lambdas are nonnegative, yields

`E Delta >= sum_(t in J) E lambda_(B_t) >=4/32=1/8`.

Thus `D+sum E lambda >=19/32+4/32=23/32>21/32` on the literal witness. This resolves the actual residual for that witness through an explicit proper-subset feature, without using its much larger exact global mismatch as the premise.

Every pair lambda is zero on the contributing state: two single triangle demands can be met; a whole-triangle local maximum can be met while satisfying any chosen singleton demand; two whole-triangle restrictions admit the same choice of one failed triangle demand. All independent extra demands can be met in each case. This is an event-level pair-certificate hole. It does not calculate or refute the witness's complete expected pair feature.

## Claim IW3-3: a complete orientation family inside the small-D regime

Define F as the32768 partitions obtained by independently swapping the two endpoints at any subset of the fifteen literal frequencies. This is a complete structural family with a fixed labelled undirected multigraph and every possible orientation, without a symmetry quotient. Every member is separated, and class0 is adjacent to every other class, so all five classes occur and the graph remains connected. Its B_circ=0 and B_rel1=1/8 follow from the preceding orientation-independent support analysis.

Here is a direct nonsharpness proof for every member. Class0's star contains triangle {3,4,7}, class1's contains {3,13,14}, and class2's contains {4,10,14}. No hyperplane can omit such a star: an odd zero-xor set cannot have dot product1 everywhere. Class3's eight star frequencies are exactly a dot11=1, so it disappears exactly in H11. Class4's four independent frequencies have unique normal10 taking value1 on them all, so it disappears exactly in H10. Thus H10 and H11 have four surviving classes; every other plane has five.

Every five-class local graph is connected. Otherwise, since all five vertices have positive local degree, its components split2+3. The corresponding global pair cut must lie in the eight-frequency affine complement of that hyperplane. All pair cuts have size at least8. The only size8 cuts are02,14,34; they contain triangles {1,8,9}, {2,12,14}, {1,8,9}, respectively. No affine hyperplane complement contains a triangle, so none of these cuts can be omitted from a hyperplane. Larger cuts cannot fit in its eight-element complement. This proves connectedness and excludes the disconnected five-class template T2.

The other five-class template T3 is simple and has sorted degrees(4,4,2,2,2). All five-class planes except H5 and H14 contain a parallel edge, witnessed below. H5 and H14 are simple with sorted degrees(4,3,3,2,2), so they also differ from T3.

| Plane normal | Parallel frequency pair |
|---|---|
| 1 | 4,10 |
| 2 | 1,8 |
| 3 | 3,7 |
| 4 | 1,8 |
| 6 | 1,8 |
| 7 | 5,11 |
| 8 | 3,7 |
| 9 | 6,15 |
| 12 | 2,12 |
| 13 | 2,12 |
| 15 | 6,15 |

The four-class planes H10 and H11 have sorted degrees(4,4,4,2) and(5,4,3,2), respectively. The four-class templates T0,T1 have degrees(4,4,3,3) and(5,4,4,1). They cannot match. T4 has six classes. These exhaust the literal catalog, and its frequency permutations, endpoint swaps and class renamings preserve the graph invariants used. This proof is unaffected by any orientation choice.

For the quantitative family bound, the registered source visits orientation masks q=0,...,32767 in order and swaps precisely the frequencies indicated by q. Every orientation occurs once; none is omitted or identified by an unproved symmetry. For each orientation it applies the proved32-state recurrence to the global score and all15 local scores and writes their integer totals to the orientation certificate. The exact histogram reports

`number of orientations=32768, number nonsharp=32768, min D=19/32, max A4=334/32=167/16`.

Both extrema occur together; the histogram entry (global numerator334, deficit numerator19, sharp count0) has count32. No orientation has smaller deficit or larger global score. The full orientation certificate permits every comparison to be checked; it is not a stochastic sample or an orbit-size guess.

Combining just the family deficit bound with the analytical feature already gives `D+E Delta>=23/32`. Reconstructing incidence, `D+E Delta=2415/32-7A4`, so `A4<=299/28`. Since32*A4 is integral for five classes, this implies `A4<=341/32<171/16`. The separately retained direct global enumeration gives the stronger exact family maximum167/16. It is not needed for the incidence mechanism to pass its small-D test.

The family computation is a completely specified finite proof procedure with exact arithmetic and complete orientation coverage. Its implementation and outputs remain self-audited, not independently certified. It covers this fixed labelled graph family only.

## Decisive universal test and exact remaining gap

For general none-sharp separated partitions, the admitted external rank-three gap theorem from BASELINE_PROVED_P0001.md supplies A3<=161/32 and D>=0. That external theorem was not rerun here. Sevenfold incidence then makes `D+E Delta>=21/32` equivalent to the target; merely asserting it is not progress.

IW3-1 gives an independently specified feature B_rel1, built from class cuts, binary ranks and one relation parity, rather than from the global maximum. The next falsifiable universal sufficient assertion is

`For every admissible pi with D<21/32, D+B_rel1(pi)>=21/32.`

This assertion is **unproved**. W3 verifies it on an entire explicit family intersecting that region, but establishes no structural classification that puts every target partition there. In particular, graphs with no nullity-one cut support have B_rel1=0, and cut-space dimension q dilutes the event probabilities. No inference that small D excludes these possibilities is justified. Feasible supports of nullity at least two are discarded by this feature and may require a different certificate.

A decisive next test is therefore to construct and exactly verify an admissible small-D partition with `D+B_rel1<21/32`, or prove a structural theorem forcing enough one-relation cut events in every such partition. An exact violating example would kill only that sufficient criterion. If it fails, preserve its residual `max(0,21/32-D-B_rel1)` and seek contributions from supports with multiple relations or from an explicitly nonovercounting proper-subset packing. Simply calling the missing coverage lemma routine, or assuming all small-D objects resemble F, would restate the unresolved problem.

No target proof, target refutation, route closure, promotion, independent-wave credit or campaign completion is claimed. The substantial frozen outcomes are the exact small-D circuit-feature obstruction, the general one-relation cut lemma, the explicit successful triple certificate, and the complete fixed-graph orientation-family result.
