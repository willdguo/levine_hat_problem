# INCIDENCE W6 — all connected near-simple C8/C9 all-low cases

Immutable deliverable: SEARCH_DELIVERABLE_W6_v1.md. All new assertions are **self-audited only**. This is a matured same-family continuation with no additional independent-wave credit. No mathematical executable was run, no cross-family review or proof-blind reconstruction has occurred, and no claim is promoted. S-0001 remains unresolved because its other branches and the required promotion process remain separate.

## Mathematical outcome

For every connected class graph with fifteen distinctly frequency-labelled edges, C=8 or9, and m=14 or15 distinct unordered endpoint pairs, the actual condition that all fifteen original local scores are at most5 implies

    A4<=171/16.                                               (W6-T)

Every original frequency placement, endpoint orientation and class-bit assignment is included. The new probability bounds are:

| Hypothesis | Proven lower bound for p |
|---|---:|
| Simple C8, minimum degree at least two | 25/64 |
| Simple C8, exactly one bridge | 53/128 |
| Simple C8, two bridges | 29/64, inherited W5 |
| Simple C9, minimum degree at least two | 47/128 |
| Simple C9, sole bridge with a leaf | 93/256 |
| Simple C9, exactly two bridges | 51/128 |
| Simple C9, three bridges | 55/128, inherited W5 |
| Exactly one doubled edge, any cut rank q>=7 | 23/64 |

Thus p>=3/8 is proved for every simple connected C8 graph. The stronger auxiliary probability statement is neither proved nor refuted for every C9 or one-duplicate graph. Exact quantization of the original C-bit score supplies the needed compensation, so those unresolved strengthenings do not leave a gap in (W6-T).

The complete paper proofs are frozen in the personally created own-route files SIMPLE_C8_PROOF_W6_v1.md, SIMPLE_C9_TARGET_PROOF_W6_v1.md and ONE_DUPLICATE_PROOF_W6_v1.md. Their exact arguments are summarized and assembled below; they are mathematical components of this deliverable, not empirical evidence or unaudited execution outputs.

## Input and execution record

INPUT_MANIFEST_W6_v1.md records the fixed brief and exact allowed inputs. An initial batched read was truncated; SEARCH_DELIVERABLE_W5_v1.md and SEARCH_DELIVERABLE_W4_v2.md were subsequently read in full. Root expressly added ROOT_QUANTIZATION_C8C9_v1.md, which was read and recorded. No other live route, current mutable root record, candidate/audit/archive, public source, child agent or mathematical execution supplied an input. Immediate working derivations were saved in EARLY_PROOF_W6_v1.md before the new complete proofs.

Every new bound below was derived on paper and checked internally for the stated graph and original-state edge cases. No computational source, runner, runtime assertion, numerical sampling, finite enumeration, registered execution or unchanged rerun is claimed. All proof statuses remain at most self-audited.

## Original-state setup and exact score thresholds

Write q=C-kappa for the binary graphic cut rank. Quotienting the original fair class states by component-constant states produces a uniform space of2^q cuts; every quotient cut retains its actual edge support and equal original-state multiplicity. A frequency hyperplane H has seven edge labels. If its graphic rank is r_H, the good-cut subspace U_H consists of states vanishing on those seven edges and has dimension q-r_H. The good supports are exactly the union of the fifteen U_H.

The own-route paired-loss proof, reconstructed in W5, uses the actual shared original class bits and yields E Delta>=p/2. Sevenfold incidence and all fifteen actual local scores at most5 give

    7A4<=75-E Delta<=75-p/2.                                 (3)

No rank histogram or frequency-uniform orientation model is substituted for the actual local scores.

For C8, N=256 A4 is an integer. A violation would require N>=2737, while (3) gives7N<=19200-128p. Since7*2737=19159, the strict inequality p>41/128 suffices. For connected C8, at least42 bad quotient cuts therefore suffice. Equality p=41/128 does not suffice by this arithmetic.

For C9, N=512 A4 is an integer. A violation would require N>=5473, while7N<=38400-256p. Since7*5473=38311, the strict inequality p>89/256 suffices, or at least90 bad cuts for a connected C9 graph. Equality p=89/256 is not claimed sufficient. These denominators are the actual class counts, never the cut ranks.

## Simple C8: the structural histogram bound

Every simple seven-edge local graph has rank at least four. At rank four it is either connected on five active vertices or K4+K2 on six active vertices. Let n4 count rank-four local planes, I count vertex/hyperplane isolations, and J count rank-four planes of the second type. Then3n4-J<=I for C8. Every global K4 can be included in at most one frequency hyperplane, because its six labels cannot fit in an intersection of only three labels; hence J<=K, the global K4 count.

For a vertex of degree d, isolation in H requires its incident labels to lie in the complementary affine eight-set. If those labels span s dimensions, there are either zero or2^(4-s) normals, while affine containment requires d<=2^(s-1). Thus the uniform isolation upper bounds are phi(1)=8, phi(2)=4, phi(3)=phi(4)=2, and phi(d)=1 for5<=d<=8.

When the minimum degree is at least two, let t count degree-two vertices and h degree-seven vertices. Four degree-two vertices would leave at least seven edges on the remaining four vertices, impossible, so t<=3. The degree sum gives30>=24-t+4h. The phi bounds imply I<=17+t+h/2, at most20 except potentially t=3,h=2. In that case the other degrees are3,3,4 and the exact phi sum is20. Hence I<=20.

Also K<=6. The elementary clique counts proved fully in SIMPLE_C8_PROOF_W6_v1.md are: at most six K4s on six vertices with thirteen edges, at most five with twelve or ten edges, and at most two with nine edges. Deleting a vertex of degree at most three gives at most six K4s on seven vertices with thirteen edges and at most five with twelve edges. In the original eight-vertex graph, deleting a degree-two vertex loses no K4 and leaves thirteen edges on seven vertices; if all degrees are at least three, some degree is three, and deleting it loses at most one K4 while leaving twelve edges. This proves K<=6 without enumeration. Therefore3n4<=I+J<=26, and n4<=8.

The good-cut count is at most1+7n4+3(15-n4)=46+4n4<=78 among128, giving p>=25/64.

A fixed bridge can occur in at most one rank-four hyperplane. Such a plane consists of that bridge and K4. Two such planes would require two K4 edge sets to intersect in two edges, whereas the intersection has binom(t,2) edges for t shared vertices, never two. If there is one bridge, at most eight other planes avoid it, so n4<=9. Those eight good subspaces share the same nonzero bridge cut, producing seven additional overcounts beyond their common zero. Thus the good count is at most46+4*9-7=75 and p>=53/128. Two bridges are the already established W5 family; more are impossible at q7. Every simple connected C8 graph is therefore covered with p>=3/8.

## Simple C9: degree/core counts and original-score rounding

For C9 the same rank-four classification gives4n4-J<=I. When the minimum degree is at least two, let t count degree-two vertices. All K4s lie on the other9-t vertices. The complete elementary bounds in SIMPLE_C9_TARGET_PROOF_W6_v1.md give:

| t | Upper bound for I | Upper bound for K |
|---|---:|---:|
| 7 | 30 | 0 |
| 6 | 28 | 0 |
| 5 | 27 | 1 |
| 4 | 25 | 5 |
| 3 | 24 | 5 |
| 2 | 22 | 5 |
| 1 | 20 | 6 |
| 0 | 18 | 6 |

Eight degree-two vertices are impossible by the total degree sum. For t>=4 the phi and core-size bounds give the displayed rows directly. For t=3, deleting those vertices leaves six vertices with at most eleven edges: three mutual deleted edges would form a disconnected degree-two triangle. For t=2 deletion leaves seven vertices with at most twelve edges. For t=1 it leaves eight vertices with thirteen edges; deleting a vertex of degree at most three reduces to the C8 note's elementary bounds and gives K<=6. For t=0, delete a degree-three vertex from the original graph, losing at most one K4; the remaining eight vertices and twelve edges have at most five K4s by the same deletion argument. All entries retain arbitrary original frequency labels.

Thus I+K<=30, n4<=7, and the good-cut count is at most1+15n4+7(15-n4)=106+8n4<=162 among256. This gives p>=94/256=47/128.

With two bridges, a rank-four plane contains at most one bridge. At most four planes avoid both bridge labels, and for each bridge at most one rank-four plane contains it. Hence n4<=6 and p>=102/256. Three bridges are covered by W5; more are impossible at q8.

For a sole bridge with a leaf, delete that leaf to obtain a connected simple eight-vertex core with fourteen edges and minimum degree at least two. Add any missing simple edge with the removed bridge's frequency. The C8 minimum-degree histogram theorem gives at most eight rank-four planes in this completion. Every original rank-four plane stays rank four in the completion: on planes avoiding the bridge frequency the rank is unchanged; on planes containing it, the original bridge adds one to core rank, while the added edge adds at most one, and simple seven-edge ranks cannot drop below four. Therefore the original n4<=8. The eight bridge-avoiding good subspaces share a nonzero bridge cut, giving a good count at most106+8*8-7=163 and p>=93/256.

These cases exhaust simple connected C9: no leaves means minimum degree at least two, while two leaves imply two bridges. The weakest bound93/256 gives7N<=38400-93=38307. Since7*5472=38304 and7*5473=38311, N<=5472 and A4<=171/16. This is the exact required original-score correction; the stronger universal p>=3/8 claim is unnecessary here.

## One duplicate: a new conditional triangle-union bound

The full proof in ONE_DUPLICATE_PROOF_W6_v1.md establishes the following linear-algebra lemma. Let a,b be distinct nonzero frequencies, X=F2^4 minus {0,a,b}, and let f(x), x in X, be nonzero linear forms spanning dimension r>=6. Under the uniform r-dimensional state law, the union of all events that a frequency triangle wholly in X has all three forms equal to one has probability at least7/32.

Here is the proof mechanism with its exact rank restrictions. A map on X that is additive on every permitted triangle extends linearly to F2^4. To verify extension, put c=a+b and P=span(a,b). For x outside P, f(x)+f(x+a) is independent of x: compare two different nonzero P-cosets using their triangle identities, and connect points in the same coset through a different coset. Let this common value be A, and put C=f(c). Define the missing values g(a)=A, g(b)=A+C, g(0)=0. The identities f(x+c)=f(x)+C verify all sums with P, and the original identities verify sums of different nonzero cosets. This constructs the claimed linear extension without assuming any nonvanishing property.

An inconsistent all-one triangle of nonzero forms has form-sum zero; this is the only possible odd dependence among three nonzero forms. If a consistent triangle has codimension at most two, its probability is already at least1/4. Otherwise all nonempty triangle events are affine spaces of codimension three. They cannot all be empty, since punctured additivity would force rank at most four. They cannot all be one event with three-dimensional normal space L1: modulo L1 the map extends linearly, with a kernel containing that event's two-dimensional frequency triangle, forcing total rank at most3+2=5.

Take two distinct events E1,E2. If disjoint, their union has probability1/4. If their joint normal span has dimension at least five, their union has probability at least1/8+1/8-1/32=7/32. The sole remaining case is a nonempty intersection with joint normal span L of dimension four, giving union probability3/16.

In that remaining case, not every triangle event can be contained in E1 union E2. Indeed an additional codimension-three affine space covered by that union is either one of the two, or its intersections with them are complementary parallel affine hyperplanes. Their common direction has dimension r-4 and equals the intersection of the directions of E1,E2. Therefore its normal space lies in L. If all triangle events were covered, the map modulo L would consequently be additive on every triangle and extend linearly. Its kernel contains the two distinct frequency triangles, whose span has dimension at least three, so its image has dimension at most one. This forces total rank at most4+1=5, contrary to r>=6.

A third event outside the first two contributes at least1/32: each proper intersection has at most half its size; unless the two halves cover it, their union covers at most three quarters. One quarter of a codimension-three event has ambient probability1/32. Thus the full triangle union has probability at least3/16+1/32=7/32, proving the lemma. This is an exact affine-space argument, not a sampled triangle search.

Apply it to the original graph as follows. Let a,b label the doubled edge form u, and let t be the distinct edge form at c=a+b. The event {u=t=1} is bad and has probability1/4. Conditional on u=0, exactly a,b become zero forms; all other thirteen remain nonzero because no other unordered edge joins those endpoints. Their span has dimension q-1>=6, as restriction to ker(u) quotients the edge-form span by exactly span(u). The conditional triangle-union lemma gives bad probability at least7/32 on that branch. It is disjoint from {u=t=1}, and the branch itself has probability1/2. Hence

    p>=1/4+(1/2)(7/32)=23/64.                                (4)

The contraction here describes the exact conditional law of the original bits. It neither changes the original partition nor introduces independent local states or a free orientation average.

For connected C8, (4) gives at least46 bad cuts among128 and7N<=19200-46=19154. The next numerator2737 would require19159, so N<=2736. For connected C9, (4) gives at least92 bad cuts among256 and7N<=38400-92=38308. The next numerator5473 would require38311, so N<=5472. Both give A4<=171/16 under the actual all-local<=5 hypothesis and retain the required strict thresholds.

## Exact scope and remaining work

The new results establish (W6-T), including the exceptional possibility of a rank-three K4-plus-duplicate local graph: the one-duplicate proof bypasses local-rank histograms entirely and imposes no exclusion of that case. All bridge attachments, degree-two chains, singleton classes and original label placements in the assigned connected family are retained.

Combined with the fixed own-route earlier results, these conclusions remove the connected C8/C9 near-simple obstruction in ROOT_ALL_LOW_ASSEMBLY_v1.md at self-audited status. That assembly still cannot infer that low-local scores persist through component averaging. Its high-local branch remains a separate dependency, as does the required independent review and promotion process. No full-domain S-0001 proof is asserted here.

For the auxiliary probability problem, remaining strengthenings include simple connected C9 with at most one bridge and connected one-duplicate C8/C9: the present lower bounds can be below3/8, and no exact counterexample to3/8 has been constructed. These are stronger questions than needed for the all-low score conclusion. The decisive next audit is reconstruction of the punctured affine-triangle lemma and the original denominator inequalities, followed by the separate high-local assembly; continuing to demand3/8 in these already compensated target subcases is not required for (W6-T).
