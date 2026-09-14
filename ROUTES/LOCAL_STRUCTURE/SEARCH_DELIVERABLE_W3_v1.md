# LOCAL_STRUCTURE W3 — two exact outside-template local maximizers

Frozen W3 deliverable. All new results have status **self-audited only**. No verifier, independent reconstruction, or cross-family audit has run. This is supporting local structure, not a proof or refutation of S-0001 and not new independent-wave credit. No executable mathematical computation was used.

## 1. Result and exact scope

For a separated rank-three partition let its class graph have seven edges, C vertices, and k connected components. Write

`beta=7-C+k`

for its binary graph-cycle rank. Vertices are nonempty token classes, so no isolated vertices are included.

**Theorem LS-W3-1.** Suppose the graph lies outside all five frequency-labelled template graph orbits in S-0001 and beta is at most two. Then `A3>=161/32` holds if and only if the partition is obtained from one of

`N3=(01,02,03,04,14,24,35)`,

`N7=(01,02,35,04,14,24,03)`

by an invertible linear frequency map, a class renaming, and endpoint swaps at a set of frequencies whose XOR is zero. Every such partition has score exactly `161/32`.

The two displays use the literal frequency order 1,...,7 and ordered endpoints `(c(a,0),c(a,1))`. Thus they are complete labelled witnesses, not abstract graphs. For each base graph there are sixteen permitted swap masks before any further symmetry identifications. The two frequency-labelled graph orbits are distinct.

**Additional universal restrictions.** Every forest class graph has `A3<=1271/256<5`. When beta is one, `A3>=5` forces the unique cycle to be a triangle whose three actual frequency labels XOR to zero; even then `A3<=321/64<161/32`. For beta two, the orientation-free test leaves a labelled diamond plus two bridges or a theta graph with path lengths 1,2,4; the theta's actual score is at most 5.

Thus an outside-template restriction at the maximum admitted nonsharp score either belongs to the explicit two-form family above or has at least three independent graph cycles. This is not a classification of the latter graphs, nor of every local score in [5,161/32).

## 2. Exact range accounting with all class bits retained

For a subset S of the actual classes, let f_S be its score on the eight rows and R(S) its range. The all-class complement satisfies `f_(S^c)=7-f_S`; hence

`A3=7/2+(1/2) E_S R(S)`.

Internal edges contribute constants. On the crossing set A, the score's variable part is the sum of the selected affine endpoints. Any two rows differ on precisely four of the seven frequencies, so R is at most four. The exact range table proved in the allowed W2 deliverable is:

* Sizes 0,1,2: range 0,1,2.
* Size 3: range 2 for a frequency line (XOR zero), otherwise 3.
* Size 4: range `4-2p` for a balanced four-set, otherwise 3; p is its selected-endpoint parity.
* Size 5: range `4-p` on its unique balanced four-subset.
* Size 6: range 4.

For completeness, size 7 also has range 4 for every orientation. The evaluation code has eight words, of weights zero and four. Its sixteen cosets are the zero coset, the seven unit-vector cosets, their complements, and the all-one coset. The representatives are distinct modulo the code: their nonzero differences have weights 1,2,5,6,7, never four. A unit coset has minimum 1 and maximum 5, since three nonzero evaluation words omit its coordinate and four contain it. The zero coset, its complement, and the complements of the unit cosets also have range four. These sixteen cosets exhaust all orientations.

Define r0(A) by replacing every relevant p in the table by zero. Then

`R(S)=r0(delta S)-2 I4(S) p4(S)-I5(S) p5(S)`,

where I4 detects a balanced four-cut and I5 a five-cut. No orientation or component bit is removed from the exact formula. Only the inequality `R<=r0` forgets their penalties, in the upper-bound direction.

There are seven frequency lines and seven balanced four-sets. Directly summing the table gives

`sum_(A subset {1,...,7}) r0(A)`

`=7+2*21+3*28+2*7+4*7+3*28+4*21+4*7+4=375`.

## 3. A universal graphic cycle-space bound

Let Z be the binary cycle space of the frequency-labelled class graph. Its orthogonal complement is the cut space. Uniform independent class bits give a uniform cut vector on Z-perp: the kernel consists precisely of the k independent component indicators. This statement concerns crossing sets; actual endpoint parities may still depend on those indicators.

For nonzero z in Z, put

`W(z)=sum_A r0(A) (-1)^|A intersection supp(z)|`.

The following exact table retains the only extra label datum needed by this upper bound:

| Support of z | W(z) |
|---|---:|
| size 2 | -5 |
| size 3, frequency XOR zero | 13 |
| size 3, frequency XOR nonzero | -3 |
| size 4 | -1 |
| size 5 | 1 |
| size 6 | 3 |
| size 7 | -11 |

There is no size-one cycle vector because the graph has no loops. Here is a derivation rather than a numerical enumeration. Write j for the support size, t=7-2j, and

`K1=t`, `K2=(t^2-7)/2`, `K3=(t^3-19t)/6`.

These are the signed sums over all one-, two-, and three-subsets, obtained by expanding products or counting intersections. Let L be the signed sum over the seven frequency lines. Since the unbalanced four-sets are exactly the complements of the independent triples,

`W= -[4+3K1+2K2+(1+(-1)^j)K3+(1-(-1)^j)L]`.

For odd j, the needed values of L are -7 for a line triple, 1 for an independent triple, 1 for a five-set, and -7 for the seven-set. For the independent triple the line intersections have counts 1,3,3 at sizes 0,1,2. For a two-set they have counts 2,4,1, giving signed sum -1; complementation of the odd-sized lines gives L=1 for a five-set. Substitution yields every table entry. For even j the L term cancels.

The character identity for a binary linear subspace gives

`E_(A uniform in Z-perp) r0(A) = [375+sum_(z in Z minus 0) W(z)]/128`.

Consequently every separated partition, disconnected or otherwise, obeys

`A3 <= 7/2 + [375+sum_(z in Z minus 0) W(z)]/256`.       (1)

When beta=0, (1) is `1271/256`. When beta=1, score at least 5 requires W>=9; the sole table entry meeting this is a dependent triple, with W=13. A three-edge nonzero graph-cycle vector is a triangle. The resulting bound is `321/64`.

When beta=2, score at least 161/32 requires the sum of the three W values to be at least 17. Without a dependent triple it is at most 9. Choose one dependent triple L and let c be a second nonzero cycle vector. The third is L+c. Classifying by the support size of c and its intersection with L leaves exactly two cases reaching 17:

1. A second dependent triple and their size-four symmetric difference: W total `13+13-1=25`.
2. Supports of sizes five and six, with the five-set meeting L in one edge: W total `13+1+3=17`.

For a check of exhaustiveness, the other unordered support-type pairs for c,L+c give totals 1,5,9,or13: `(4,7)`, `(2,independent 3)`, `(2,5)`, `(independent 3,4)`, `(independent 3,6)`, or `(4,5)`. A singleton symmetric difference is prohibited by separation. Two distinct frequency lines meet in one frequency.

In case 1 the two triangles share one edge and have distinct third vertices; otherwise their union would have cycle rank at least three. They form a diamond, and the remaining two edges are bridges. In case 2 the size-five support is a simple cycle: if it decomposed into smaller cycles, those would provide additional nonzero vectors not among the given three. Its union with L uses all seven edges. Extra shared vertices would again raise the cycle rank. Thus the graph is the theta with path lengths 1,2,4.

## 4. The theta obstruction, including endpoint constants

Normalize the shared edge to a=1 and the other two edges of the short triangle to b=2,c=3. The long path uses B={4,5,6,7} in some order. There are 32 cut vectors, and (1) gives orientation-free range sum 98, or score 161/32 before penalties.

Every five-cut omits one of b,c and one element v of B. There are eight such cuts. Its unique balanced four-subset also omits w=u+v, where u is the omitted member of {b,c}. For each fixed u, the pairing v with u+v is a perfect matching of the four long-path edge positions. Two five-cuts paired this way have exactly the same retained four frequencies.

Orient all three paths from the first branch vertex to the second as a base convention. The entire five-cut has even selected-endpoint parity: on each active path the selected constants alternate, and the short-triangle contribution and the three active long-path edges each have even parity. If the two omitted long-path positions are i<j, the retained-four parity for these two cuts differs by `j-i-1 mod 2`. This also follows by toggling the vertices between the two omitted positions: precisely the retained crossing edges strictly between them reverse selected constants. Any endpoint swaps add the same parity to both retained four-sets, preserving this difference.

If the same-parity position matching `(1,3),(2,4)` corresponds to b or c, its two pairs each contain an odd retained-four parity. Hence at least two five-cuts lose one unit of range.

Otherwise that matching corresponds to a. After choosing frequency coordinates and, if necessary, interchanging the names b,c, the long-path order is represented by `(4,6,5,7)`. For u=b the two retained-four masks are 85 and 45, with base parities 1,1, each repeated twice. For u=c they are 51 and 75, with base parities 1,0, each repeated twice. Both pairs of masks XOR to 120. Thus after arbitrary endpoint swaps, the XOR of the two actual parities in the b group differs by one from that in the c group. Some group has unequal parities, again forcing at least two odd five-cuts. The argument depends only on the position matching, so also covers the exchanged b,c naming.

Therefore every theta orientation has range sum at most 96 and

`A3<=7/2+96/64=5`.                                      (2)

Balanced-four penalties, if present, only lower this bound.

## 5. Completing the diamond classification above 5

Normalize the diamond vertices as U,V,I,J with vertex potentials 0,4,1,2. Its edges have frequencies

`UI=1, UJ=2, UV=4, IV=5, JV=6`.

The remaining bridge frequencies are 3 and 7. Every cycle has frequency XOR zero, so vertex potentials extend along the bridges; in disconnected components choose a root potential arbitrarily.

The cut space is defined by even intersection with the two frequency lines {1,4,5} and {2,4,6}. Its balanced vectors are exactly the eight evaluation vectors `(a dot x)_(a=1,...,7)`, x in F2^3. To verify completeness, the orthogonal complement of the evaluation space is the four-dimensional frequency-dependence code. The cycle space is contained in that code and intersects the three-dimensional evaluation space in the span of the symmetric difference {1,2,5,6}. The rank of frequency XOR restricted to the five-dimensional cut space is therefore two, so its balanced kernel has dimension three. The eight evaluation vectors already lie in it.

Thus its seven nonempty balanced cuts are all seven balanced four-sets. Its cut-size inventory is

| Size | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Number | 1 | 2 | 3 | 8 | 11 | 6 | 1 |

This can also be recovered directly from the two stated parity equations. The triples are independent; among the four-sets seven are balanced. Consequently the orientation-free range sum is 100, agreeing with (1), and its score bound is 81/16.

For a chosen component gauge, balanced class selections are `s_v(x)=v dot x` plus that component's fixed root bit. Their selected-endpoint parity p(x) is a polynomial of degree at most two in x, with p(0)=0 for the zero gauge. In a connected graph there is just the all-class complement gauge, which does not change balanced-four parity. A nonzero such polynomial has an even number of ones on F2^3: every monomial of degree at most two has even total parity over the eight inputs. Therefore it has at least two ones. Each costs two range units, yielding

`p not identically zero  ==>  A3<=81/16-4/64=5`.          (3)

Disconnected diamond graphs also have score at most 5. They have a tree component containing a nonempty subset of {3,7}, whose total frequency XOR g is 3,7,or4, never zero. Flipping that component's class bits adds the nonzero linear function g dot x to p(x). In each pair of component gauges, the four x with g dot x=1 contribute a total of four odd parities, so the average number of odd balanced cuts is at least two. Averaging the same four-unit penalty proves (3) for this case without treating component bits as independent local copies of shared classes.

It remains to classify connected diamond graphs in which p can vanish identically. Orientation changes add a linear polynomial. Thus a necessary condition is that the quadratic polarization be zero. For vertex potentials u,v on an edge, this polarization is the alternating matrix represented by u wedge v. The diamond contributes `3 wedge 4`.

There are exactly two connected ways to add two bridges without another cycle:

* **Two leaves**, attached at potentials r,s in {0,1,2,4}, with frequencies 3,7. The polarization is `3 wedge 4+r wedge 3+s wedge 7`. In the exterior basis (1 wedge 2,1 wedge 4,2 wedge 4), its vanishing forces s_1=s_2, then r_1=r_2, then r_3+s_3=1. Hence r,s are 0 and 4 in either order. This is precisely the transported T4 graph. All other two-leaf configurations satisfy (3).
* **A two-edge tail**, attached at r in {0,1,2,4}, with first edge t in {3,7}. The polarization is `3 wedge 4+r wedge t+(r+t) wedge (t+4)=r wedge 4`. It vanishes exactly when r is 0 or 4. Branch-vertex interchange normalizes the attachment to U, but the first tail frequency t must still be retained. These give N3 and N7 separately. Attachment at I or J satisfies (3).

For the opposite-leaf graph, vanishing balanced parity is equivalent to literal T4 sharpness by the allowed W1R2 catalogue criterion. In any event it has a template graph and is excluded by Theorem LS-W3-1's hypothesis. Thus only the two tail forms remain.

## 6. Exact scores and all orientations of the two tail forms

For N3, class potentials in label order are `(0,1,2,3,4,4)`. The balanced selections, omitting class 0, are

`(0,x,y,x+y,z,z)`.

The endpoint-parity polynomial is identically zero. In detail, edges 1,2,3 contribute x+y+(x+y)=0; edge 4 contributes z; edges 5,6 contribute z+xz and z+yz; edge 7 contributes z+xz+yz. All terms cancel.

For N7, the potentials are `(0,1,2,7,4,4)` and the selections are

`(0,x,y,x+y+z,z,z)`.

Using its actual ordered endpoints, the parity contributions are x, y, `z+z(x+y+z)`, z, `z+xz`, `z+yz`, and `x+y+z`. Their sum is again zero, using z squared=z. These checks include all seven balanced-four cuts and preserve b=0 and b=1.

The six five-cuts are specified by their omitted frequency pairs:

| Omitted pair | Extra frequency removed to obtain the balanced four-set | N3 retained-four parity | N7 retained-four parity |
|---|---:|---:|---:|
| {4,3} | 7 | 0 | 0 |
| {4,7} | 3 | 0 | 0 |
| {1,2} | 3 | 1 | 0 |
| {1,6} | 7 | 0 | 1 |
| {5,2} | 7 | 0 | 1 |
| {5,6} | 3 | 1 | 0 |

Here is an invariant check of the table. Deleting the last tail edge from a cut toggles only its leaf, reversing no retained crossing endpoint. Deleting the first tail edge toggles the two tail vertices, so among retained endpoints it reverses exactly the last tail frequency if that frequency is present. The resulting four-cut has parity zero by the preceding calculations. Thus for N3 a five-cut is odd exactly when its removed extra frequency is 3 and its retained set contains 7; for N7 exchange 3 and 7. This produces the table with exactly two odd parities in each column.

Both actual range sums are therefore `100-2=98`, and

`A3(N3)=A3(N7)=7/2+98/64=161/32`.                        (4)

Swapping endpoints at q changes a balanced-cut parity by

`sum_a q_a (a dot x) = (XOR_(a:q_a=1) a) dot x`.

Therefore balanced parity vanishes exactly when the swapped frequencies XOR to zero. There are sixteen such masks because the frequency map from F2^7 onto F2^3 has kernel dimension four. On those masks the five-cut table is unchanged: each retained balanced four-set has swap parity zero. Thus every claimed orientation still has (4).

For every other swap mask the balanced parity is a nonzero linear function of x, with four odd balanced cuts. Their penalty alone gives `A3<=81/16-8/64=79/16<5`. This proves both directions of the orientation statement without numerical sampling.

Each tail graph has six vertices and degree multiset `(4,3,2,2,2,1)`. The only six-class template is T4, whose multiset is `(4,4,2,2,1,1)`. Therefore both graphs lie outside every template orbit. They are mutually distinct as frequency-labelled graphs: the unique degree-four vertex has incident-frequency XOR 4 in N3 and zero in N7. Invertible linear transport cannot identify a zero XOR with a nonzero XOR. This completes Theorem LS-W3-1.

## 7. Complete labelled rank-two overlap data

For each of the seven frequency lines, the table records the six actual class names in token order `(a,0),(a,1),(b,0),(b,1),(c,0),(c,1)`, with a<b<c. Class names in different rows refer to the same displayed local partition, not separately normalized classes.

| Frequency line | N3 six-token class tuple | N7 six-token class tuple |
|---|---|---|
| {1,2,3} | (0,1,0,2,0,3) | (0,1,0,2,3,5) |
| {1,4,5} | (0,1,0,4,1,4) | (0,1,0,4,1,4) |
| {1,6,7} | (0,1,2,4,3,5) | (0,1,2,4,0,3) |
| {2,4,6} | (0,2,0,4,2,4) | (0,2,0,4,2,4) |
| {2,5,7} | (0,2,1,4,3,5) | (0,2,1,4,0,3) |
| {3,4,7} | (0,3,0,4,3,5) | (3,5,0,4,0,3) |
| {3,5,6} | (0,3,1,4,2,4) | (3,5,1,4,2,4) |

Every endpoint-swapped orientation is obtained by swapping the two corresponding columns in each incident row, using the same q globally within this local partition. A frequency transport applies the same linear map to every frequency label. Class renaming changes names only, preserving the equality relation on the actual six labelled tokens.

These operations preserve score: linear frequency transport permutes the eight rows, and class renaming permutes fair-bit assignments. Endpoint swaps are not assumed to preserve score in general; their exact score-preserving condition for these two bases was proved above. No score comparison is made after independently swapping tokens on different overlaps.

The allowed W1R2 gluing theorem then applies literally: a family of local partitions glues to a unique global partition exactly when all induced equivalence relations agree on their actual labelled rank-two overlaps. Once glued, equal local classes share one original global class bit. This deliverable does not infer independence of those bits across planes.

## 8. Exact obstruction to completion and decisive next test

The local graph filter is complete only for beta<=2 at the stated threshold. The unresolved global regime may contain restrictions with beta>=3, and may use local scores between 5 and 161/32. Neither category has been classified here. Nor has any assignment of the two displayed local families to all fifteen global hyperplanes been shown compatible.

This limitation is numerically material. Even a hypothetical profile with all fifteen local scores equal to 5 has deficit `D=15/32<21/32`. Its compatibility is not asserted, but the arithmetic shows that identifying only the exact 161/32 local maximizers cannot by itself settle the remaining global regime.

The most concrete next test is now an exact finite compatibility problem: on each of the fifteen named hyperplanes, allow all GL(3,2) transports of N3 and N7 with the sixteen XOR-zero swap masks, and impose the seven six-token overlap relations above. Before duplicate removal this is `2*168*16=5376` labelled choices per plane. Test whether all fifteen can agree on every shared rank-two subspace. A satisfying assignment would glue uniquely and have all local scores 161/32, hence D=0; its shared-bit mismatch expectation would then be the decisive next quantity. An unsatisfiability proof would exclude this specified maximal local profile only, not the full target or the beta>=3 alternatives. A future computation requires a complete source/runner/runtime/timeout/log/certificate plan and advance root registration; none was requested or run here.

A complementary proof obligation is to extend the cycle-space and parity analysis to beta>=3 while retaining the full six-token overlap relation, rather than collapsing to graph degree data. The exact orientation-free formula (1) is available for that extension, but its upper bound alone is not a complete orientation classification.

No global counterexample, global target proof, route closure, or smallest-obstruction claim is made. N3 and N7 are exact local witnesses with a proved conditional completeness theorem; their global realizability remains unestablished here.

## 9. Inputs, correction history, and status

Actual external mathematical inputs were S-0001, the allowed LOCAL_STRUCTURE W1R2 v2 and W2 v2 deliverables, and the allowed matured INCIDENCE W2 v2 deliverable. The first combined read truncated part of LOCAL_STRUCTURE W2's later obstruction/manifest text; its local range theorem and weighted global criterion were visible. The W3 brief and root's operational messages supplied scope. No other mathematical input was read. The INCIDENCE result was context for the deficit obstruction, not a premise of the new local classification.

The root later permitted the frozen SHARED_PROMOTED_P0003.md instead of mutable PROVED.md; that new source was not read or used. No PROVED, FAILED, current REGISTRY, CANDIDATES, AUDITS, historical source archive, other live route, public exact-problem source, or sibling conversation was inspected. No subagent or executable mathematical computation was used. File reads and artifact writes were the only tool operations.

The initial WORKING_W3_v2 overidentified the two possible tail-edge orders with N3. WORKING_W3_v3 explicitly retracts that proposed identification and preserves the two distinct labelled forms. No witness score or range bound was changed. This final proof uses the corrected two-form statement and its invariant distinction. Earlier frozen files were not edited.

Exact authored outputs are INPUT_MANIFEST_W3_v1.md, WORKING_W3_v1.md, WORKING_W3_v2.md, WORKING_W3_v3.md, INPUT_MANIFEST_W3_v2.md, and this frozen SEARCH_DELIVERABLE_W3_v1.md, all under ROUTES/LOCAL_STRUCTURE. No later mathematical edits to this deliverable are permitted without a new frozen version.

All new claims remain self-audited only, without independent reconstruction or cross-family review. The exact S-0001 target remains unresolved.
