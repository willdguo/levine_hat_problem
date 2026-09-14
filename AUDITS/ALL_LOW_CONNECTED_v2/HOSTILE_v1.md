# Hostile audit — ALL-LOW-CONNECTED-001 v2

## Verdict and immutable scope

**PASS** for the exact restricted claim in the frozen v2 contract. The complete analytic review below found no false premise, omitted contract case, invalid probability or rank count, arithmetic error, circular step, or concrete refutation. Every mathematical check is resolved. No mathematical executable, compiler, numerical search, or external source was used.

This is a same-family hostile audit. It neither promotes the candidate nor asserts cross-family or external independent review. It does not establish the full S-0001 target, a matching lower bound, or the infinite-game conclusion. It certifies only the proof in the exact version listed below. An unseen reconstruction brief and other process artifacts are outside this audit's expressly restricted input scope.

The reviewed proof is `CANDIDATES/ALL_LOW_CONNECTED_v2/CANDIDATE_PROOF.md`, SHA256 `4a9b70648345085be76b7f06aa24d7ca2d5dfc8a1e3e21b6cc641d1d668c0d59`. The reviewed contract is `CANDIDATES/ALL_LOW_CONNECTED_v2/CLAIM_CONTRACT.md`, SHA256 `35ec42693af94e92d57e9aaf91cb5f151723d25d17bddc8c3170f5bab647ed2f`. All five actual input hashes were recorded before mathematical review in `HOSTILE_INPUT_MANIFEST_v1.md`, including S-0001, AC-0009, and the assignment. References to proof lines below are to this frozen 284-line proof.

## 1. Objects, law, ranks, and the quantitative loss

**Lines 7–29: checked.** The proof and contract use the same thirty labelled tokens, all sixteen rows, arbitrary original class equalities across distinct frequencies, complementary-token separation, connected loopless multigraph, and actual local scores at most 5. There is no orientation restriction. A local class is an intersection of an original class; missing local classes are deleted without altering the independent surviving bits. Every functional on a frequency hyperplane extends to the ambient four-dimensional space, so the local maximum over ambient rows equals the maximum over its eight distinct local rows.

The incidence rank is `q=C-kappa`: a spanning tree in each component has independent incidence columns and all its other edge columns lie in their span. Each cut word has `2^kappa` original assignments, making the `2^q` cut states uniform. Rank-nullity gives cycle dimension `15-q`. Keeping local isolated vertices makes the local rank convention consistent with this statement. In the connected domain, `q=C-1`; connectedness with fifteen edges also forces `C<=16`.

For a hyperplane H, the cut restrictions to its seven edge columns have rank `r_H`. Thus their vanishing kernel has dimension `q-r_H`, and its probability is `2^(-r_H)`. A support is contained in `Q_z` exactly when its cut vanishes on `H_z`; hence the good supports are precisely the union of these fifteen subspaces. Removing the common zero cut gives the bound `1+sum_H(2^(q-r_H)-1)`. The proof does not treat these subspaces, or local scores, as independent.

A frequency triangle cannot lie in a `Q_z`, because the three labels sum to zero whereas three claimed dot products equal to one have sum one. This obstruction is orientation independent and valid for every original bit state.

**Lines 33–55: checked state by state.** Every nonzero frequency lies in seven of the fifteen frequency hyperplanes, since its annihilator has seven nonzero normals. Evaluating all local maxima at a global maximizing row proves nonnegative Delta with the required inequality direction. Complementing all original bits gives global scores summing to 15 and local scores summing to 7. In particular,

`max f_e + max f_(1-e) = 15 + (max f_e-min f_e)`,

and the local identity has 7 in place of 15. The constants cancel in the paired-Delta equation because `15*7=7*15`.

The character coefficient is exactly `(e_(c(a,1))-e_(c(a,0)))/2`, as follows by expanding `L_(a,0)=(1-chi_a)/2` and `L_(a,1)=(1+chi_a)/2`. A crossing frequency therefore supplies a nonzero coefficient of a distinct character; no cancellation can make a nonempty support constant. This remains true on an actual local hyperplane.

If the support is bad, it is nonempty. A maximum and a minimum occur at distinct rows. Their difference z is nonzero, and the local score on `H_z` takes equal values at those two rows. Badness makes that local support nonempty, so its integer range is at least one. All other local ranges are at least their respective differences at the chosen rows, including when a difference is negative. Their differences sum to seven times the global range. This proves the claimed unit paired loss without any common-maximizer assumption. On good supports the paired loss is still nonnegative. Complementation preserves both the law and the support, so `E Delta >= p/2` follows.

The actual local hypothesis gives `7A4 <=75-p/2`. The exact threshold is correct:

`75-3/16=1197/16=7*(171/16)`.

Equivalently, the uncorrected all-low bound exceeds the target by `3/112`, and `p/14` removes that excess when `p>=3/8`. The integral numerator is `2^C A4`, because all `2^C` original maxima are integers. No rounding step substitutes the cut-state denominator `2^q` for this denominator.

Zero, full, and singleton-token activation states cause no exception: the zero/full states have zero loss and good empty support; a singleton-token support is good, so the proof asserts no positive loss for it. The proof also covers arbitrary larger one-class activation states through the same statewise argument.

## 2. Multiplicity and at most six classes

**Lines 87–95: checked for every graphic rank.** Distinct nonzero binary linear forms u,v are independent, so `{u=v=1}` has probability 1/4. The only nonzero forms constantly one on that affine event are u and v: the constant forms belong to their two-dimensional span, and u+v is zero on the event. Thus equality of two such events determines the unordered pair of forms. Distinct nonempty events of codimension two have either empty intersection or joint rank at least three, giving intersection probability at most 1/8 and union probability at least 3/8.

A parallel pair whose frequency sum has the same edge form gives an all-crossing frequency triangle with probability 1/2. Under the contrary hypothesis `p<3/8`, every parallel pair must instead yield the same two distinct forms `{u,v}`. Consequently only u and v can repeat. If one occurred at three frequencies, all three distinct pairwise sums would have the other form; those sums themselves form a frequency triangle, again giving bad probability at least 1/2. If u and v were both doubled, their disjoint frequency pairs `{a,b}` and `{c,d}` would require `a+b` in the second pair and `c+d` in the first. Setting `c=a+b` forces `d=a` or `d=b`, a contradiction. Thus `p<3/8` permits at most one doubled edge. Its contrapositive proves the entire `m<=13` case, including arbitrary high multiplicity.

**Lines 59–71: checked.** For `C<=5`, at most ten distinct unordered edges exist, so the preceding lemma applies. On six vertices, the only remaining types are K6 and K6 with one edge missing and a different edge doubled. K6 has 32 cuts modulo complementation: 1 empty, 6 singleton, 15 pair, and 10 balanced cuts. Balanced cuts have nine frequencies and are bad. The even vertex-state space has dimension five; quotienting its all-one vector leaves the four-dimensional pair-cut word space B. The frequency word space S is four dimensional and all its nonzero words have weight eight. If `dim(B intersect S)<=3`, at most seven pair cuts are good, leaving at least `8+10=18` bad cuts. If B=S, the parity calculation at each vertex makes its five incident labels sum to zero; such an odd-cardinality zero-sum support cannot be affine-contained. The six singleton and ten balanced cuts are then bad. Both branches prove at least 16 of 32 cuts bad.

**Lines 75–81: checked, including the extra-cut argument.** In the one-missing/one-doubled modification, cut sizes are the K6 sizes plus `u-w`.

- For disjoint forms 12 and 34, the four listed pair cuts have `(u,w)=(1,0)`. Exactly two balanced cuts have `(u,w)=(0,1)`: after fixing 1 and 2 on the zero side, one of 3 and 4 completes that side. The other eight balanced cuts have size at least nine. These twelve cuts are distinct.
- For meeting forms 12 and 13, the four listed pair cuts have size nine. Fixing `e1=e2=0,e3=1` gives exactly three balanced cuts with `(u,w)=(0,1)`, by choosing two of 4,5,6 on the one side. The other seven balanced cuts give eleven bad cuts so far. The six additional states listed in the proof all have u=1 and lie outside those eleven. Their vectors span the entire six-dimensional vertex-state space: the singleton vectors at 1 and 2 are present, and adding them to the four indicated pairs recovers singleton vectors at 3,4,5,6. The nonzero form at frequency `a+b` therefore takes value one on at least one of them. That state supplies the twelfth bad cut. This argument does not assume any favorable frequency labeling.

Thus all `C<=6` cases have `p>=3/8`, without denominator rounding.

## 3. Punctured additivity and the duplicate cases

**Lines 101–103: checked for all sums.** The three nonzero cosets of P in V/P allow comparison of `A_x=f(x)+f(x+a)` across any two outside-P points. For different cosets the two displayed triangle equations have the same sum; for the same coset a point in another coset provides the comparison. The triangle through c gives translation by c, and composing translation by a and c gives translation by b. The assigned values on P are additive. Sums involving P now follow from these translation identities. Sums from two different nonzero cosets are original permitted triangles; sums from the same coset reduce to translation by a point of P, including the equal-point sum zero. This proves a linear extension on all of V and does not assume additivity at missing frequencies.

**Lines 107–121: checked, including affine-cover geometry.** An inconsistent all-one system on three nonzero forms has an odd dependence. A one-form dependence is impossible, leaving precisely the sum of all three forms equal to zero. Conversely that dependence makes the all-one system inconsistent. Thus, if all events were empty, the form-valued function would satisfy punctured additivity and have span at most four. For `r>=5`, at least one event exists; its codimension is at most three, giving 1/8.

For `r>=6`, any nonempty event of codimension at most two immediately gives 1/4. Otherwise all nonempty events have codimension three. If all were the same event with normal space L1, every permitted triangle becomes additive modulo L1. The extended map on V vanishes on the two-dimensional frequency span of a triangle producing that event, so its image dimension is at most two. Since its image spans the quotient of the r-dimensional form span by L1, this would force `r-3<=2`, a contradiction.

Two distinct events therefore exist. Disjoint events give 1/4; joint normal rank at least five gives union probability at least `1/8+1/8-1/32=7/32`. The only remaining intersecting case has joint normal rank four and union probability `1/8+1/8-1/16=3/16`.

In that case, a third distinct codimension-three affine event covered by the two must meet each in a proper affine hyperplane, and those two hyperplanes must be complementary and parallel inside the third event. Their common direction has dimension `r-4`, equal to the dimension of the intersection of the first two event directions. Thus the third event direction contains that intersection, and its normal space lies in the rank-four joint normal space L. This conclusion also holds for the first two events. If every event were covered, the form map modulo L would again extend linearly. Its kernel would contain the spans of two distinct frequency triangles, whose combined frequency span has dimension at least three. The quotient image dimension would be at most one, forcing `r-4<=1`, another contradiction.

There is therefore an uncovered third event. Each of its proper intersections with the first two covers at most half of it. If either covers at most a quarter, their union covers at most three quarters. If both are hyperplanes, they either cover it entirely, which is excluded, or intersect in at least a quarter. At least a quarter of that event remains uncovered, of ambient measure at least 1/32. Adding this to 3/16 proves 7/32. All dimension, consistency, equality, and disjointness branches have been checked.

**Lines 125–130: checked against the original law.** For the unique duplicated form u, the frequency-sum form t differs from u. The event `{u=t=1}` has probability 1/4. On `u=0`, a nonzero original form restricts to zero exactly when it equals u; therefore exactly the two duplicate labels vanish. Restriction has dual kernel `span(u)`, so the remaining thirteen nonzero forms have span `q-1`. The conditional law is uniform on that dual quotient, with the original component multiplicities retained. All triangle events in this branch are bad original supports and are disjoint from `{u=t=1}`. Therefore the two bounds are precisely `5/16` for `q>=6` and `23/64` for `q>=7`.

**Lines 134–140: checked exact rounding.** A simple graph with component ranks r_i has at most `sum binom(r_i+1,2)<=binom(r+1,2)` edges, so a simple seven-edge local graph has rank at least four. The score bounds for the unique-duplicate cases are:

| C | p bound | Integral N | Upper bound for 7N | Target N | 7 times next N |
|---|---:|---|---:|---:|---:|
| 7 | `20/64=5/16` | `128 A4` | `9600-20=9580` | `1368`, with `7*1368=9576` | `9583` |
| 8 | `46/128=23/64` | `256 A4` | `19200-46=19154` | `2736`, with `7*2736=19152` | `19159` |
| 9 | `92/256=23/64` | `512 A4` | `38400-92=38308` | `5472`, with `7*5472=38304` | `38311` |

Each next numerator is strictly excluded. The quoted sufficient thresholds `p>41/128` for C8 and `p>89/256` for C9 are correct; equality would not exclude the next numerator. The target numerators are exactly `(2^C)(171/16)`.

## 4. Simple graphs on seven, eight, and nine vertices

**Lines 146–167: all preliminary graph bounds checked.** A simple seven-edge rank-four local graph is either connected on five active vertices or K4+K2. The component rank split 3+1 reaches seven edges only as K4+K2; all other nontrivial splits permit at most six. Consequently the numbers of isolated original vertices in these two forms are C-5 and C-6, proving `(C-5)n4-J<=I`. Six labels of a K4 cannot be in two different frequency hyperplanes, whose intersection has only three labels, so `J<=K`.

For a degree-d vertex, the all-one equations on incident labels have either no solution or `2^(4-s)` solutions, where s is their frequency rank. A consistent set contains at most `2^(s-1)` points. This gives phi bounds 8 at d=1, 4 at d=2, 2 at d=3 or 4, and 1 at d=5 through 8. All uses of phi are on simple graphs with at most nine vertices, so no degree outside the displayed domain is used.

The small clique bounds have been checked individually:

- Six vertices, thirteen edges: removing two edges from K6 eliminates six four-sets per missing edge; their overlap is three for meeting edges and one for disjoint edges, leaving at most six K4s.
- Six vertices, twelve edges: for three missing edges, inclusion-exclusion gives `15-18+3A+(3-A)-B=2A-B`. If all three pairs meet, the missing edges form a star or triangle, with B=1 or 3 and counts 5 or 3. Otherwise A<=2 gives at most four. Thus five is valid.
- Six vertices, ten edges: deletion of degree at most two loses no K4 and leaves at most five; degree three loses at most one and leaves seven edges on five vertices, which contain at most one K4 since two would have nine union edges. The bound five is valid.
- Six vertices, nine edges: degree at most two leaves at most two K4s on five vertices, by completion to K5 minus an edge; degree three loses at most one and leaves six edges, permitting at most one more.
- Seven vertices with thirteen or twelve edges have a vertex of degree at most three. The stated deletions reduce respectively to the six-vertex bounds 6 or `1+5`, and 5 or `1+2`. Seven vertices with ten or nine edges have a vertex of degree at most two and inherit bounds 5 and 2.
- Eight vertices with thirteen or twelve edges have a vertex of degree at most three. Degree at most two reduces to the preceding seven-vertex bound; degree three loses at most one and leaves ten or nine edges. Bounds 6 and 5 follow. Adding missing edges or isolated vertices is used only for clique upper bounds and preserves their direction.

A rank-four seven-edge simple local graph contains at most one global bridge: deleting two would leave five simple edges of rank two, above its maximum three. If it contains a fixed bridge, deleting that bridge leaves six rank-three edges and therefore K4. Two such local hyperplanes containing that same bridge would require their K4 edge sets to share exactly two edges. The edge-set intersection of two K4s has size `binom(t,2)` for their number t of shared vertices, never two. Thus each global bridge occurs in at most one rank-four plane.

**Lines 171–175: C7 checked.** With minimum degree at least three, summing `phi(d)<=(8-d)/2` gives I<=13. Minimum degree two leaves K6 minus two edges, so all other original degrees are at least three and I<=16. A leaf leaves K6 minus one edge; the two possible attachment types give the stated degree multisets and phi sums 15 and 16. The clique bounds give K<=9: a leaf leaves exactly nine K4s, degree two leaves at most six, and a minimum degree of three or four loses at most four and leaves at most five. Thus `2n4<=16+9=25`, so n4<=12. The good count is at most `1+3n4+(15-n4)=16+2n4<=40` of 64, giving p>=3/8.

**Lines 179–181: C8, minimum degree at least two, checked.** Deleting four degree-two vertices would remove at most eight edges and leave at least seven edges on four vertices, impossible, so t<=3. The degree sum gives `4h<=6+t`. Summing the displayed phi majorant gives `I<=17+t+h/2`. This is at most 20 except potentially t=3,h=2. In that case the other degrees are 3,3,4, whose exact phi contribution gives `I<=12+2+6=20`. A degree-two deletion leaves thirteen edges on seven vertices and loses no clique; otherwise a degree-three deletion leaves twelve and loses at most one. Thus K<=6 and `3n4<=26`, so n4<=8. The good count is `46+4n4<=78` of 128, giving `p>=50/128=25/64`.

**Lines 185–189: all bridge counts checked.** For C8, three bridges would leave twelve simple edges at rank four, exceeding ten, so there are at most two. With one bridge, at most eight rank-four planes avoid its label and at most one contains it, giving n4<=9. The eight bridge-avoiding subspaces, regardless of their local rank, share the same nonzero bridge cut. Their full nonzero union-bound counts therefore overcount that state by seven. The good bound is `46+4*9-7=75`. With two bridges, at most four planes avoid both labels, and at most one additional rank-four plane contains each bridge; hence n4<=6 and the good bound is 70.

For C9, four bridges would leave eleven edges of rank four, so there are at most three. Two bridges give n4<=6 and `106+8*6=154` good cuts of 256. Three bridge labels either are independent, giving two normals avoiding all three, or form a triangle, giving none. At most three additional rank-four planes contain a bridge, so n4<=5 and at most 146 cuts are good. The corresponding bad counts are 102 and 110, both above 96.

**Lines 193–199: C9, minimum degree at least two, checked for every t.** Values t=8 or 9 are impossible by the degree sum and degree bound eight. For the other cases:

| t | Verified I bound | Verified K bound | I+K |
|---:|---:|---:|---:|
| 7 | 30: the two other degrees are 8,8 | 0 | 30 |
| 6 | 28: at most one of the other three degrees is at most four | 0 | 28 |
| 5 | 27: one of the other four degrees is at least five | 1 | 28 |
| 4 | 25: one of the other five degrees is at least five | 5 | 30 |
| 3 | 24 | 5 | 29 |
| 2 | 22 | 5 | 27 |
| 1 | 20 | 6 | 26 |
| 0 | 18 | 6 | 24 |

All cliques avoid degree-two vertices. For t=3, deletion leaves `9+e_LL` edges on six vertices; `e_LL=3` would be an isolated degree-two triangle, contrary to connectedness, so at most eleven edges remain. For t=2 at most twelve remain on seven vertices; for t=1 thirteen remain on eight. For t=0 a degree-three vertex exists and its deletion loses at most one K4 and leaves twelve edges on eight vertices. The prior clique bounds apply in each case. Thus `4n4<=30`, n4<=7, and the good count is at most 162 of 256, giving p>=94/256.

**Lines 203–207: C9, sole bridge and a leaf, checked.** Deleting the leaf leaves a connected bridgeless eight-vertex core with fourteen simple edges and minimum degree at least two. There is a missing core edge available for completion. Reassigning the removed frequency to that new edge supplies a simple eight-vertex graph in the purely graphical domain of Section 7.3. On planes avoiding the frequency the local ranks are unchanged. On planes containing it, deleting the bridge subtracts one from original rank, while the new edge adds at most one; any original rank-four plane becomes rank at most four. It also remains a simple seven-edge graph and therefore has rank at least four. Thus each original rank-four plane is counted among the completion's at most eight. No local-score hypothesis is transferred to the completion.

The original eight bridge-avoiding subspaces share their nonzero bridge cut, so there are at most `106+8*8-7=163` good cuts and p>=93/256. The C9 simple cases exhaust all graphs: no leaf implies minimum degree at least two, two or more bridges were handled separately, and the only remaining leaf case has a sole bridge. The weakest bound 93/256 yields `7N<=38400-93=38307<38311=7*5473`, so N<=5472 as required.

## 5. Rank-nine near-simple graphs, including the exceptional plane

**Lines 215–223: every structural possibility checked.** Rank below three permits at most three distinct edges and one duplicate, fewer than seven labels. Rank three with seven labels must have six distinct edges and a duplicate, and equality in the simple rank-three edge bound forces K4. Two exceptional K4-plus-duplicate hyperplanes would share the duplicate's two endpoints. Their labelled intersections would have sizes 2, 4, or 7 for respectively 2, 3, or 4 shared vertices; none equals the three-label intersection of distinct frequency hyperplanes. Thus n3<=1.

Two local cycle spaces intersect exactly in the cycle space supported on their common three frequency labels. In the near-simple setting that intersection has dimension at most one: three edges can contain at most one simple triangle or the unique parallel pair, and cannot contain two independent cycles. A rank-four plane has cycle dimension three. If two such local spaces are disjoint, they span the global six-dimensional cycle space, so all four edges outside their eleven-label union occur in no cycle and are bridges. The proof's equivalence between bridges and absence from every even-edge cycle vector holds for multigraphs as well as simple graphs.

Three rank-four frequency hyperplanes through the same frequency line have disjoint four-label parts off that line. Any vector common to one local cycle space and the sum of the other two must therefore be supported on the common line. That intersection has dimension at most one. The first two spaces span dimension at least five and the third adds at least two, impossible in global cycle dimension six.

The cyclic-line bound is valid in both local types. A simple rank-four seven-edge graph is K4+K2, with four triangles, or a connected five-vertex graph. In the latter a degree-one deletion leaves at most four triangles on four vertices; a degree-two deletion leaves five edges with at most two triangles and adds at most one triangle at the deleted vertex. With a duplicate, the underlying graph has six edges and rank four. The only possible disconnected rank splits are 3+1 or 2+2, each giving at most two underlying triangles; all other splits have at most five distinct edges. A connected five-vertex six-edge graph also has at most two triangles by deletion of degree at most two. Each underlying triangle contributes at most one zero-xor labelled frequency triangle: switching the duplicate frequency changes its xor. The parallel pair belongs to at most one frequency line. Thus the duplicate case has at most three cyclic lines and the uniform bound four is valid.

**Lines 227–243: n3=0, all bridge counts checked.** With at most three bridges, each pair of rank-four hyperplanes must intersect in a cyclic frequency line. The no-three-through-one-line result and the bound of four cyclic lines on a fixed plane give n4<=5. At rank q=9 this gives `1+31*5+15*10=306` good cuts of 512, or p>=103/256.

Six bridges would leave rank three and at least eight distinct edges, exceeding six, so b<=5. A rank-four local graph contains at most one global bridge, because two would leave five labels of rank at most two, while that rank permits at most three distinct edges and the one duplicate, only four labels.

For b=4, four distinct bridge labels have frequency rank three or four. At rank four, patterns of weight three or four give exactly five possible hyperplanes containing at most one bridge. At rank three, the unique relation has length three or four. A length-three relation admits exactly three weight-at-least-three patterns, each with two ambient preimages, giving six planes; a length-four relation admits only the all-one pattern, giving two. Hence n4<=6. Equality requires frequency rank three. The nonzero normal annihilating that rank-three bridge span then supplies a plane containing all four bridges. Its other three labels have graphic rank at least two, since there is at most one duplicate. Bridges add four independent incidence directions, so the local rank is at least six. Its nonzero good-state count is at most seven, saving eight against the rank-at-least-five allowance of fifteen. Therefore at most `1+31*6+15*9-8=314` cuts are good, giving p>=99/256.

For b=5 at frequency rank four, the unique relation has length 3, 4, or 5. For an odd relation length L the all-one pattern fails and exactly the L weight-four patterns with their zero in the relation succeed. For length four only the all-one pattern and the weight-four pattern with its zero outside the relation succeed. There are at most five allowable normals. At frequency rank three, the five labels omit two points of the seven-point span. An eligible nonzero restricted functional must put all four of its affine-side points among the five labels; its kernel must contain both omitted points, which determine a unique two-dimensional kernel. There is at most one such functional and two ambient extensions. Therefore n4<=5, giving the previous good bound 306. This resolves every n3=0 case.

**Lines 247–253: n3=1, every exceptional case checked.** The exceptional plane H* is K4 plus a duplicate; all of its edges lie on cycles, so it avoids every bridge. Its four-dimensional cycle space meets a rank-four plane's three-dimensional cycle space in at least one dimension and at most one, within the global six-dimensional space. Their sum is therefore the entire cycle space, so all four edges outside their union are bridges. A rank-four plane is impossible if there are fewer than four bridges.

With exactly four bridges, every rank-four plane avoids all four. Their four distinct frequency labels have span at least three, so there are at most two all-one normals. H* supplies one of those normals, leaving at most one rank-four plane.

With five bridges, their labels lie in the affine eight-set outside H*. They have frequency rank four, because an affine-contained subset of a rank-three linear space has at most four points. Thus H* is the unique plane avoiding all five. The other three points of that affine eight-set are nonbridge labels. In a three-dimensional affine space over F2, three distinct points determine a unique affine plane, since an affine line has only two points. Any rank-four plane contains at most one bridge, so its four-point intersection with that affine eight-set must contain these three nonbridge points. There is at most one such intersection plane. Two ambient hyperplanes with the same zero set there would have identical binary functional values throughout the affine eight-set, which spans V, and therefore would be equal. Consequently n4<=1.

The good count is at most `1+63+31+13*15=290`, giving p>=111/256. The minimum across all rank-nine cases is 99/256, strictly greater than `3/8=96/256`. This covers both simple and one-duplicate connected C10 graphs.

## 6. All ranks at least ten and exhaustive assembly

**Lines 257–274: checked.** Here `0<=beta=15-q<=5`. No nonempty even-edge set has one edge, because loops are excluded. Distinct nonzero frequency labels make the frequency rank of every nonempty even-edge set at least two. A rank-two frequency span lies in three ambient hyperplanes, a rank-three span in one, and a rank-four span in none. Counting pairs of a hyperplane and an even-edge subset gives

`sum_H 2^(7-r_H)=15+3N2+N3`,

and division by 128 proves equation (10). Empty subsets account for exactly the fifteen, without any independence assumption.

A rank-two nonempty even-edge subset has at most three labels. It is either the sole possible parallel pair or a graph triangle with zero frequency xor. Two distinct zero-xor frequency triangles have at most one common label, so their symmetric difference has at least four labels and cannot have frequency rank two. A parallel pair and a graph triangle cannot share both duplicate labels. If they share none their sum has five labels; if they share one it has three distinct labels with nonzero xor, which have frequency rank three. Thus the N2 cycle vectors are sum-free.

For a nonempty sum-free set A and any a in A, the sets A and a+A are disjoint, proving `|A|<=2^(beta-1)`; the empty set is immediate. Also `N2+N3<=2^beta-1`. Therefore `3N2+N3<=2^(beta+1)-1<=63` for beta>=1. At beta=0 both counts vanish. Equation (10) and the union bound give good probability at most `78/128=39/64`, hence `p>=25/64>3/8`. This argument includes arbitrary frequency placement, component structure in its auxiliary formulation, and the single duplicate.

**Lines 278–284: exhaustive coverage checked.** The following partition of the contract domain has no omitted class count or multiplicity:

| Domain | Verified proof case | Bound used |
|---|---|---|
| Any C, m<=13 | Section 4 | p>=3/8 |
| C<=5 | Necessarily m<=13 | p>=3/8 |
| C6, m=14 or 15 | Section 3.1 or 3.2 | p>=3/8 |
| C7, one duplicate | Sections 5 and 6 | p>=5/16 plus exact C-bit rounding |
| C7, simple | Section 7.2 | p>=3/8 |
| C8, one duplicate | Sections 5 and 6 | p>=23/64 plus exact C-bit rounding |
| C8, simple, minimum degree>=2 | Section 7.3 | p>=25/64 |
| C8, simple, with a leaf | Section 7.4, one or two bridges | p>=53/128 or 58/128 |
| C9, one duplicate | Sections 5 and 6 | p>=23/64 plus exact C-bit rounding |
| C9, simple, minimum degree>=2 | Section 7.5 | p>=94/256 plus exact C-bit rounding |
| C9, simple, two or three bridges | Section 7.4 | p>=102/256 or 110/256 |
| C9, simple, a leaf and one bridge | Section 7.6 | p>=93/256 plus exact C-bit rounding |
| C10, m=14 or 15 | Section 8 | p>=99/256 |
| C11 through C16, m=14 or 15 | Section 9 | p>=25/64 |

For every row of this table, either the bad-support threshold directly proves the target or the explicitly checked actual-score numerator excludes the next possible value. All original orientations remain arbitrary. The proof uses no sharpness catalog, score transfer under graph completion, local independence, partition coarsening, or assumption equivalent to the claimed inequality.

## 7. AC-0009 checklist: all 38 items individually resolved

“N/A” below means the indicated mechanism or conclusion is not used in the exact supplied contract/proof. It does not certify an excluded object or an unread process artifact.

| Item | Disposition | Check and evidence |
|---|---|---|
| AC-001 | PASS | A4 is the score of one arbitrary contracted partition, never the optimum. The conclusion is explicitly restricted to connected all-low-local partitions. No target refutation is asserted. |
| AC-002 | PASS | Lines 7–12 retain thirty labelled tokens and all sixteen rows. Sections 3–10 cover every C=2 through 16 in the contract; connected fifteen-edge graphs cannot have larger C. |
| AC-003 | PASS | Original shared class bits are used throughout Delta and its expectation. Good-subspace unions do not assume independent restrictions; conditional duplicate arguments retain the exact original conditional law. |
| AC-004 | PASS | All fifteen normals occur in the incidence sum and union bounds. Local classes are intersections without splitting/merging; absent ones disappear as required. |
| AC-005 | N/A | The claim assumes actual local scores <=5 and does not use catalog membership or a sharpness transport. Since 5<81/16, it lies within the nonsharp subcase of S-0001, but does not assert that all nonsharp locals have score <=5. |
| AC-006 | PASS | Complementary-token separation is explicit and supplies looplessness. Arbitrary equalities between tokens at different frequencies are preserved, including parallel class edges. |
| AC-007 | PASS within scope | All multiplicities are handled by Section 4 or the near-simple cases; singleton classes, high degrees, and local vanished classes are included. Disconnected global graphs are expressly outside the contract, not silently omitted. Auxiliary component-rank statements are valid. |
| AC-008 | PASS | Delta uses sum of maxima >= maximum of sum. Local range bounds have the same correct direction; expectations preserve inequalities. All graph completions are used for upper clique/rank-count bounds only. |
| AC-009 | PASS | The multiplicity is exactly seven. The proof uses 15*5=75 and the quantitatively verified loss p/2. It does not incorrectly combine the 161/32 local threshold with the target; that weaker threshold alone gives 345/32. |
| AC-010 | PASS | No orbit enumeration or score-changing frequency symmetry is used. Renaming vertices for meeting/disjoint edge cases merely renames original class coordinates. The local functional extension is exact and does not alter endpoint constants. |
| AC-011 | PASS | The sufficient bad-support bounds are proved from independent graph and frequency arguments. No compatibility assertion or equivalent target is inserted as a premise. The only score input is the explicit <=5 hypothesis. |
| AC-012 | PASS | All estimates are exact rational counts or analytic inequalities. The full finite class-count and graph-type coverage is exhibited above; no sampled or floating-point evidence is used. |
| AC-013 | N/A | No counterexample to the candidate or to S-0001 is claimed. The hostile search for a refutation found none; this verdict does not substitute an auxiliary failure for a target refutation. |
| AC-014 | N/A | The candidate asserts neither optimum equality nor a game bound. No matching partition or factor-1/30 assembly is required for this exact restricted upper-bound contract. |
| AC-015 | PASS | The proof declares no promoted dependencies and supplies its mathematical arguments. Exact statement, contract, proof, checklist, and assignment hashes are recorded. Candidate status is not inflated by this same-family audit. |
| AC-016 | N/A to this bundle | The assignment forbids reading the reconstruction brief; none was read. The contract/proof do not assert a brief's compliance. This hostile proof verdict makes no claim about the length or hints of an unseen brief. |
| AC-017 | PASS | Positive loss is asserted only on bad supports, not uniformly. Zero/full and singleton-token states have good supports and do not contradict the argument. The paired proof handles every original state. |
| AC-018 | PASS | The quantitative mechanism is the extra integer local range on the hyperplane annihilating a chosen maximum/minimum row difference, plus independently proved bad-support probabilities. It is stronger evidence than an identity restating the desired target. |
| AC-019 | PASS | Frequency placement is retained in every affine-containment, frequency triangle, rank, and cycle-subset count. No ordinary unlabelled weight enumerator is treated as an exact score. |
| AC-020 | N/A | No polynomial or minimum-exponent averaging is used. Delta is defined statewise using actual maxima before expectation is taken. |
| AC-021 | PASS | The exact c(a,b) orientation is retained in score and Fourier formulas. The graph estimates bound supports uniformly over every orientation and do not infer sharpness from unordered edges. |
| AC-022 | PASS within scope | Dense low-class multigraphs are handled by the multiplicity lemma. The thirty-singleton partition is disconnected with C=30 and is explicitly outside this connected C<=16 claim; no broader structural theorem about it is asserted. |
| AC-023 | PASS | The full independent uniform original class-bit law is used. Quotient and conditional laws are derived by constant fiber sizes and linear restriction; pairwise independence alone is never substituted. |
| AC-024 | N/A | No original classes are merged. Conditioning on u=0 is an exact event of the original law, not a monotonicity claim for a new partition's score. Graph completion transfers no local-score assumption. |
| AC-025 | PASS | The bit Fourier coefficient is checked as endpoint-bit difference divided by two. With endpoint signs this becomes sign difference divided by four, consistent with the checklist normalization. No unverified width rescaling appears. |
| AC-026 | PASS | The loss proof chooses actual global maximum/minimum rows and compares local ranges. It never infers a common maximizer from pairwise compatibility of local maximizing sets. |
| AC-027 | N/A | No circuit-packing optimization, static packing weights, or integral transversal bound is invoked. Frequency triangle events are counted as actual affine subsets of the original state space. |
| AC-028 | N/A | No separately constructed local partitions are glued. One original partition supplies all inherited local token equalities throughout. |
| AC-029 | N/A | No quadratic endpoint-parity function is tested only on a basis. All displayed edge forms are genuinely linear, and all affine event equations are checked as full systems. |
| AC-030 | N/A | No component-averaging reduction or sharp-leaf argument is used. Disconnected partitions are excluded by the exact contract, and the auxiliary q=C-kappa statements do not transfer sharpness. |
| AC-031 | PASS | No saturated range-equality inference is used. The proof needs only a one-unit strict paired range deficit on bad supports. All graphic ranks, quotient image dimensions, and actual-C numerator counts have been checked explicitly. |
| AC-032 | N/A | No uniqueness claim for an affine eight-set plus up to three extra points appears. Weight-eight good cuts equal their containing eight-set by cardinality; larger-than-eight cuts are bad. The affine-plane counts in Section 8 are proved separately. |
| AC-033 | N/A | No sharp template is used, and the proof makes no claim that all catalog graphs are connected. Connectedness is an explicit hypothesis on the global graph under review. |
| AC-034 | PASS | The proof does not merge labelled frequency orbits from unlabelled graph isomorphism. Vertex relabelings preserve actual frequency assignments, and all frequency-xor, rank, and incidence conditions remain explicit. |
| AC-035 | N/A | No first-level coefficient feasibility, prescribed output means, total-variation contraction, or common-output realization is used. |
| AC-036 | PASS | Actual A(H)<=5 for every hyperplane is assumed in the contract and used literally. The proof never substitutes a classification at another threshold or asserts coverage of the intermediate range above 5. |
| AC-037 | PASS | Vanished classes are explicitly deleted in the local score definition. Local rank counts retain isolated original vertices when needed, and Section 7 explicitly counts their varying number; no constant local class count is assumed. |
| AC-038 | PASS for the contract | The frozen contract states only objects, distribution, connectedness, class-count and local-score hypotheses, the final A4 inequality, and scope/dependency status. It includes no paired-loss route, bridge argument, rounding condition, internal classifier count, or proof-case hint. The proof is correctly treated as proof-aware material. |

## 8. Objections, execution, and disposition

No mathematical objection remains. In particular, the hostile checks did not uncover a failure in the affine-event coverage argument, the nonzero common bridge-cut corrections, the sole-bridge graph completion, the exceptional rank-three hyperplane, or the strict numerator thresholds. Those were reviewed as possible refutation points rather than accepted as unexplained compatibility claims.

There was no need for a mathematical run. No source/runner packet was created, no unregistered computation was attempted, and no result depends on execution. All operations were reads, administrative hashes, and creation of this agent's two audit artifacts.

The final disposition is **PASS of ALL-LOW-CONNECTED-001 v2 at the exact contract and proof hashes above**, with all 38 checklist items addressed and every mathematical check resolved. This is not a promotion, full-target resolution, or external-audit assertion. Preserve this file as `HOSTILE_v1.md`; any future changed proof requires a new version-bound audit.
