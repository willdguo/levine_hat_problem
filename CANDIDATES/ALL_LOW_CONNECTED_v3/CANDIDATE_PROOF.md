# Connected all-low-local bound — ALL-LOW-CONNECTED-001 v3

Status: **candidate**. This is a same-author assembly, not independent verification or promotion. The proof is self-contained below; route source files are provenance, not mathematical premises. No mathematical executable or finite enumeration is used.

## Reader map and logical spine

The proof has one quantitative interface.  Section 2 proves

    7 A4 <= 75-p/2,

where \(p\) is the probability that the cut support is contained in no affine eight-set `Q_z`.  Thus \(p\ge 3/8\) proves the theorem; in three explicitly identified borderline cases, integrality of \(2^C A_4\) lets a slightly weaker lower bound on `p` suffice.  Sections 3--9 are a finite **analytic** exhaustion by the number \(m\) of distinct unordered class edges and the connected graphic rank \(q=C-1\); they use no enumeration of partitions.

For reference, the exhaustion is:

| Structural case | Location | Output used |
| --- | --- | --- |
| \(m\le 13\) | Section 4 | \(p\ge 3/8\) |
| \(m\ge 14\), \(C\le 6\) | Section 3 | \(p\ge 3/8\) |
| \(m\ge 14\), \(C=7\) | Sections 6 and 7.2 | direct or rounded bound |
| \(m\ge 14\), \(C=8\) | Sections 6, 7.3, and 7.4 | direct or rounded bound |
| \(m\ge 14\), \(C=9\) | Sections 6 and 7.4--7.6 | rounded bound |
| \(m\ge 14\), \(C=10\) | Section 8 | \(p>3/8\) |
| \(m\ge 14\), \(11\le C\le 16\) | Section 9 | \(p>3/8\) |

Here \(m\ge 14\) means either a simple fifteen-edge graph or exactly one doubled unordered edge.  This follows because there are fifteen labelled edges.  Every graph in the contract appears in exactly one row of the table.  Section 10 checks this exhaustion again and invokes only outputs already proved in the named sections.

The central definitions used throughout are: \(q=C-1\), the binary incidence rank of the connected class graph; \(D_e\), the set of frequencies whose endpoint class bits differ; \(p=\Pr(D_e\text{ is bad})\); and \(r_H\), the incidence rank of the seven class edges whose frequency lies in `H`.  “Good” and “bad” always refer to affine containment of the **actual cut support** \(D_e\), never to the local-score hypothesis.

## 1. Statement and original objects

Let V=F2^4. Partition the thirty tokens (a,b), a in V minus {0}, b in F2, into C nonempty classes, where2<=C<=16, and assume that (a,0) and (a,1) lie in different classes for each a. Write c(a,b) for their class names. One independent fair bit e_c is assigned to each class. All additions in a dot x+b are binary, with its result interpreted as the integer zero or one. Define

    f_e(x)=sum_(a!=0,b in F2) e_(c(a,b)) (a dot x+b mod2),
    A4=E_e max_(x in V) f_e(x).

Every one of the sixteen rows x, including zero, is present. For nonzero z put H_z={a:a dot z=0}, and let f_(H,e) be the corresponding sum using the seven frequencies in H minus {0}. A local class is an intersection with an original class; empty intersections disappear and no surviving class is split or merged. Every functional on H extends to V, so maximizing f_(H,e) over ambient x gives exactly its rank-three local maximum. The surviving original bits are independent fair bits, so E max f_(H,e) is its actual local score A(H).

Assume A(H)<=5 for all fifteen H. Form the class graph G: original classes are vertices and frequency a labels the edge joining c(a,0),c(a,1). Edges are loopless and may be parallel; every frequency occurs exactly once. Let m be the number of distinct unordered edges. Assume G is connected. We prove

    A4<=171/16.                                               (1)

The graph retains the original endpoint orientations through c(a,b), although the support estimates below do not depend on them. No sharp-catalog assertion or external local-score theorem is used.

For some auxiliary graph estimates it is useful to allow kappa components and put q=C-kappa. The crossing form of an edge ij is e_i+e_j. Their binary span has dimension q: within each component, a spanning tree determines all bits once one root bit is chosen. Thus the quotient by component-constant assignments has2^q uniform cut states, each with exactly2^kappa original preimages. In the connected claim q=C-1. The cycle space of even-degree edge subsets has dimension15-q, by the incidence matrix kernel and rank-nullity. Isolated local vertices remain present when computing local graphic ranks.

Write D_e for the crossing-frequency support. For nonzero z set Q_z={a:a dot z=1}, an affine eight-set, and call a support bad if it is contained in no Q_z. Let p=Pr(D_e is bad). A frequency triangle is {a,b,a+b} for distinct nonzero a,b. Every all-crossing frequency triangle makes a support bad, because its three dot products cannot all be one.

For a frequency hyperplane H let r_H be the incidence rank of its seven labelled edges. Its good-cut subspace U_H consists of cuts vanishing on those edges and has dimension q-r_H. A support is good exactly when the cut lies in at least one U_H. Therefore

    Pr(U_H)=2^(-r_H),
    number of good cuts <=1+sum_H (2^(q-r_H)-1).              (2)

The latter bound removes the fourteen repeated zero cuts. Further common nonzero cuts can also be subtracted when explicitly identified.

## 2. Original shared-bit paired loss

Each nonzero frequency lies in exactly seven hyperplanes: the nonzero normals annihilating it are the seven nonzero vectors of a three-dimensional space. Hence sum_H f_(H,e)(x)=7f_e(x). Define

    Delta(e)=sum_H max_x f_(H,e)(x)-7 max_x f_e(x).

Evaluating all local maxima at a global maximizing row proves Delta(e)>=0. Complement every original class bit to obtain 1-e. Since the two functions at any frequency add to one,

    f_e+f_(1-e)=15,             f_(H,e)+f_(H,1-e)=7.

If R_e and R_(H,e) are the respective maximum-minus-minimum ranges, it follows exactly that

    Delta(e)+Delta(1-e)=sum_H R_(H,e)-7R_e.                   (3)

For chi_a(x)=(-1)^(a dot x), the coefficient of chi_a in f_e is (e_(c(a,1))-e_(c(a,0)))/2. It is nonzero precisely when a belongs to D_e. Distinct characters are orthogonal, so a nonempty crossing support makes the score nonconstant; similarly for a nonempty local crossing support.

If D_e is bad, choose maximizing and minimizing rows x+,x- and put z=x++x-. Nonconstancy gives z!=0. Every local range is at least f_(H,e)(x+)-f_(H,e)(x-), and these differences sum to7R_e. On H_z the difference is zero, since every a in H_z has a dot z=0. Badness implies D_e meets H_z, so that local score is nonconstant. It is integer-valued, and its range is at least one. Consequently (3) is at least one on bad supports and is nonnegative everywhere. Complementation preserves the original state law and crossing support, yielding

    E Delta>=p/2.

The actual local-score hypothesis now gives

    7A4=sum_H A(H)-E Delta<=75-p/2.                           (4)

In particular p>=3/8 proves (1) directly, since75-3/16=7*(171/16). For later rounding, 2^C A4 is an integer: it sums the2^C integer maxima of the actual C-bit assignments. No denominator is inferred from q alone.

## 3. The cases with at most six classes

The multiplicity lemma proved in the next section handles every m<=13 by p>=3/8. If C<=5, the graph has at most binom(C,2)<=10 distinct unordered edges and is therefore included. For C6 the remaining possibilities are K6, or K6 with one unordered edge missing and another doubled. There are32 original cut states modulo global complementation.

### 3.1 Any frequency labeling of K6

The cuts consist of the empty cut, six singleton cuts, fifteen cuts represented by two vertices, and ten balanced three-versus-three cuts. Balanced cuts have nine edges and are bad; pair cuts have eight edges. The words S={(a dot z)_(a!=0):z in V} form a four-dimensional binary space whose fifteen nonzero words are exactly the eight-sets Q_z.

The even-cardinality vertex states, modulo complementation, give another four-dimensional cut-word space B. Its fifteen nonzero words are precisely the pair cuts. An eight-edge cut is good exactly when it is itself one of the Q_z. If dim(B intersect S)<=3, at most seven pair cuts are good, so at least eight pair cuts and all ten balanced cuts are bad, giving p>=18/32.

Otherwise B=S. Fix any vertex i and any z. The word Q_z comes from an even-cardinality state e, so the dot product with z of the sum of its five incident frequency labels is

    sum_(j!=i)(e_i+e_j)=4e_i+sum_j e_j=0.

This holds for all z, so the five incident labels sum to zero. A five-element zero-sum set cannot be affine-contained, since five dot products equal to one have odd sum. Thus all six singleton cuts and ten balanced cuts are bad, giving p>=16/32. Every K6 labeling therefore has p>=1/2.

### 3.2 One missing edge and one doubled edge on six vertices

Let u be the doubled edge and w the missing edge. A cut has its K6 cut size plus u(S)-w(S), interpreting these edge forms as zero or one.

First suppose u,w are disjoint and rename them12 and34. The four pair cuts {1,5},{1,6},{2,5},{2,6} have u=1,w=0, hence size nine and are bad. Among the ten balanced cuts, only two have u=0,w=1: fix vertices1,2 on the zero side, then exactly one of3,4 is on that side and vertices5,6 are both on the one side. All eight other balanced cuts have size at least nine. This gives twelve bad cuts and p>=3/8.

If u,w meet, rename them12 and13. The four pair cuts {1,3},{2,4},{2,5},{2,6} have size nine. Exactly three balanced cuts have u=0,w=1: fix e1=e2=0,e3=1, and choose two of4,5,6 on the one side. Thus seven balanced cuts are bad, giving eleven so far. Let a,b be the two frequency labels on u and t the edge form at a+b. The all-crossing frequency triangle is bad whenever u=t=1.

Consider the six additional cuts {1},{2},{1,4},{1,5},{1,6},{2,3}. All have u=1, and none was among the eleven counted: the first two are singleton cuts and the other four have u=w=1 and size eight. Their vertex-state vectors span F2^6, because the first two are singleton vectors and adding them to the displayed pairs recovers each of the other four singleton vectors. The nonzero edge form t cannot vanish on all six. At least one is an additional bad cut, giving twelve and p>=3/8.

Together with the multiplicity lemma this proves p>=3/8 for every C<=6 case, so (1) follows directly from (4). No small-C score rounding is needed.

## 4. At most thirteen distinct unordered edges

Let m be the number of distinct unordered edges. We prove m<=13 implies p>=3/8, in every rank.

Any parallel pair with common form u and frequency sum having form v gives p>=1/2 if v=u. Otherwise it gives a bad affine event E_(u,v)={u=v=1} of probability1/4. Two such events are equal only when their unordered form-pairs agree: the only nonzero linear forms constantly one on E_(u,v) are u and v, because its constant forms lie in span(u,v), and u+v equals zero there. Distinct such events have intersection probability at most1/8, or zero, so their union has probability at least3/8.

Assume p<3/8. Every parallel pair therefore yields the same unordered pair {u,v} of distinct forms. Only u or v can be repeated. Neither occurs at three distinct frequencies: if a,b,c all have form u, their three distinct pairwise sums all have form v and themselves form an all-v frequency triangle, giving p>=1/2. Thus repeated forms have multiplicity two.

Both u and v cannot be doubled. If their disjoint frequency pairs are {a,b} and {c,d}, the common-event condition forces a+b in {c,d} and c+d in {a,b}. Rename c,d so c=a+b. Then c+d=a forces d=b, and c+d=b forces d=a, both contradicting disjointness. Hence p<3/8 permits at most one doubled edge and m>=14. The contrapositive proves the assertion.

Consequently all m<=13 cases satisfy (1) by (4), regardless of C. The remaining graph types are simple, m=15, or exactly one doubled edge, m=14.

## 5. Conditional triangle estimates for a unique duplicate

### 5.1 Punctured additivity

Let a,b be distinct nonzero frequencies, c=a+b, P=span(a,b), and X=V minus {0,a,b}. Suppose f:X->Z, for a binary vector space Z, satisfies f(x)+f(y)=f(x+y) whenever x,y,x+y all lie in X. Then f extends linearly to V.

Put C0=f(c). For x outside P, let A_x=f(x)+f(x+a). If x,y lie in different nonzero P-cosets, the triangle identities for (x,y) and (x+a,y+a), with common sum x+y outside P, give A_x=A_y. If they lie in the same coset, compare both through a different nonzero coset; V/P has three such cosets. Write A0 for the common value. The triangle (x,x+c,c) gives f(x+c)=f(x)+C0. Define g(0)=0, g(a)=A0, g(b)=A0+C0, g(c)=C0 and g=f outside P. These identities verify all sums with P. Sums from different nonzero cosets obey the given identities, while for the same coset write y=x+p. This proves additivity on all V.

### 5.2 The triangle-union lemma

Let the thirteen f(x), x in X, be nonzero linear forms spanning dimension r, evaluated on the uniform r-dimensional dual state space. For a frequency triangle T wholly in X, let E_T be the all-one event.

If E_T is inconsistent, its three forms sum to zero: inconsistency is an odd dependence among the three equations, and nonvanishing excludes a one-form dependence. Conversely this sum-zero relation is inconsistent with three ones. A consistent event has codimension at most three. If r>=5 some event is nonempty, because otherwise punctured additivity would force the form span to have dimension at most four. Thus r>=5 gives

    Pr(union_T E_T)>=1/8.                                   (5)

For r>=6, the stronger bound is7/32. If any nonempty event has codimension at most two, its probability at least1/4 suffices. Assume all have codimension three. They cannot all equal a single event with three-dimensional normal space L1: modulo L1 the map is additive on every permitted triangle, and its linear extension has in its kernel the two-dimensional frequency triangle giving that event. Its image dimension is at most two, whereas it surjects onto span(f)/L1. This would force r<=3+2=5.

Take distinct events E1,E2, with normal spaces L1,L2. If disjoint, their union has probability1/4. If their joint normal space has dimension at least five, the intersection has probability at most1/32 and their union has probability at least7/32. The remaining case is a nonempty intersection and L=L1+L2 of dimension four, giving union probability3/16. Dimension three with a nonempty intersection would make the events equal.

Not every event E_T can be contained in that union. If a distinct codimension-three affine event E is covered by E1 union E2, its two proper intersections with them must be complementary parallel hyperplanes of E. Their common direction has dimension r-4 and lies in the directions D1,D2 of E1,E2. Since D1 intersect D2 has exactly that dimension, the direction of E contains D1 intersect D2, and its normal space lies in L. The same normal containment is trivial for E1,E2 themselves. Thus coverage of all events would make f modulo L additive on every permitted triangle. Its extension would have in its kernel the two distinct frequency triangles for E1,E2, whose span has dimension at least three. Its image dimension would be at most one, forcing r<=4+1=5, a contradiction.

A third event E3 not covered by the first two contributes probability at least1/32 outside their union. Each proper intersection covers at most half of E3. If either covers at most a quarter, their union covers at most three quarters; if both cover half, they are affine hyperplanes and either complement each other, contrary to noncoverage, or meet in at least a quarter. Thus a quarter of E3 remains, with ambient probability1/32. Adding this to3/16 proves

    r>=6 implies Pr(union_T E_T)>=7/32.                      (6)

### 5.3 Apply the exact original conditional law

Let a,b label the unique doubled edge form u, and t be the form at a+b. The form t is distinct from u, so {u=t=1} is a bad event of probability1/4. Conditional on u=0, exactly a,b become zero edge forms; no other edge has those same endpoints. The other thirteen forms remain nonzero and span dimension r=q-1: restriction to ker(u) has dual kernel exactly span(u). The conditional quotient is uniform. Every event in (5) or (6) is a bad original support, and lies in the branch u=0, disjoint from {u=t=1}. Hence

    q>=6 implies p>=1/4+(1/2)(1/8)=5/16;
    q>=7 implies p>=1/4+(1/2)(7/32)=23/64.                   (7)

This is the original conditional state law, including equal component multiplicities. It introduces no independent local bits or freely chosen orientations.

## 6. The seven-class cases and the eight/nine-class duplicate cases

For a simple graph of total rank r with component ranks r_i, the edge count is at most sum_i binom(r_i+1,2)<=binom(r+1,2). Consequently every simple seven-edge local graph has rank at least four, since rank three permits only six edges.

For connected C7 with one duplicate, (7) gives p>=20/64. With N=128A4 integral, (4) gives7N<=9600-20=9580. Since7*1368=9576 and7*1369=9583, N<=1368 and (1) follows. The simple C7 case is proved directly by p>=3/8 in the next section.

For connected C8 with one duplicate, (7) gives p>=23/64=46/128. With N=256A4 integral,7N<=19200-46=19154, while7*2736=19152 and7*2737=19159. Thus N<=2736. For connected C9 with one duplicate, p>=23/64=92/256 and N=512A4 gives7N<=38400-92=38308, while7*5472=38304 and7*5473=38311. Thus N<=5472. Both cases give (1).

These rounding inequalities are strict at the excluded next numerator. More generally C8 needs p>41/128 and C9 needs p>89/256; equality at either threshold is not asserted sufficient.

## 7. Simple graphs on seven, eight and nine vertices

### 7.1 Elementary graph and frequency counts

A simple seven-edge graph of rank four either is connected on five active vertices or has nontrivial components K4 and K2. Indeed component ranks sum to four; the split3+1 has maximum6+1=7 and forces that second form, while every other nontrivial split permits at most six edges. On C global vertices these two forms have C-5 and C-6 isolated vertices.

Let n4 count rank-four frequency hyperplanes, I count all vertex/hyperplane isolations, and J count rank-four planes of type K4+K2. Then

    (C-5)n4-J<=I.                                            (8)

Write K for the number of global K4 subgraphs. Each can occur in at most one frequency hyperplane: six distinct labels cannot fit in the three-label intersection of two different hyperplanes. Hence J<=K.

For a vertex of degree d, isolation in H requires all its incident labels to have dot product one with the normal. If those labels span s dimensions, there are either zero or2^(4-s) normals. A consistent set lies in an affine half of its s-dimensional span and has d<=2^(s-1). Therefore its number of isolating planes is at most

    phi(1)=8, phi(2)=4, phi(3)=phi(4)=2,
    phi(d)=1 for5<=d<=8.                                    (9)

The following small clique bounds will be used, each for graphs with at most the displayed edge count. On six vertices with thirteen edges there are at most six K4s: complete to K6 minus two edges; of the fifteen four-sets, each missing edge removes six, and their overlap is three if they meet or one if disjoint, leaving six or four. On six vertices with twelve edges there are at most five K4s: complete to K6 minus three edges, let A count intersecting pairs of missing edges and B count four-sets containing all three. Inclusion-exclusion leaves2A-B. If A<=2 this is at most four. If A=3, the three missing edges form a star or triangle, with B=1 or3 respectively, giving five or three.

On six vertices with ten edges there are at most five K4s. Delete a vertex of degree at most three. Degree at most two loses no K4 and leaves at most the five K4s of K5. Degree three loses at most one and leaves five vertices with at most seven edges, which permit at most one K4: two distinct K4s on five vertices have nine union edges. On six vertices with nine edges the bound is two: degree at most two leaves five vertices with at most nine edges, which have at most two K4s by completing to K5 minus an edge; degree three loses at most one and leaves at most six edges, permitting at most one more.

Deleting a vertex of degree at most three now gives at most six K4s on seven vertices with thirteen edges and at most five with twelve edges. For thirteen edges, degree at most two reduces to the six-vertex thirteen-edge bound; degree three loses at most one and leaves ten edges, at most five more. For twelve edges, degree at most two reduces to the twelve-edge bound; degree three leaves nine edges and loses at most one, giving at most three. Seven vertices with at most ten or nine edges have a vertex of degree at most two, and hence inherit the six-vertex bounds five and two respectively.

On eight vertices with thirteen edges there are at most six K4s: degree at most two leaves the seven-vertex thirteen-edge case, while degree three loses at most one and leaves ten edges on seven vertices. On eight vertices with twelve edges there are at most five: degree at most two leaves the seven-vertex twelve-edge case, while degree three loses at most one and leaves nine edges on seven vertices. A vertex of the stated degree exists in each use by the average degree. Adding isolated vertices handles smaller vertex counts; adding missing edges to reach a stated bound can only increase clique counts.

For later bridge counting, a rank-four simple seven-edge graph contains at most one global bridge. Two such edges would leave five simple edges of rank at most two, although that rank permits at most three. Also a fixed global bridge belongs to at most one rank-four plane: the other six edges must be K4, and two such planes sharing that bridge would require two K4 edge sets to intersect in two edges. Their intersection has binom(t,2) edges for t shared vertices, never two. These conclusions do not depend on where a bridge attaches.

### 7.2 Connected simple C7

Here I<=16. If the minimum degree is at least three, (9) satisfies phi(d)<=(8-d)/2 for3<=d<=6; the degree sum30 gives I<=13. If the minimum degree is two, deleting such a vertex leaves K6 minus two edges, so every other original degree is at least three and I<=4+6*2=16. If the minimum degree is one, deletion leaves K6 minus one edge. Attaching the leaf at an endpoint of that missing edge gives degree multiset {1,4,5,5,5,5,5} and phi sum15; attaching elsewhere gives {1,4,4,5,5,5,6} and phi sum16.

Also K<=9. A degree-one deletion leaves K6 minus one edge, with15-6=9 K4s. A degree-two deletion leaves at most six K4s by the thirteen-edge bound and loses none. Otherwise the minimum degree is three or four, since the average is30/7; delete such a vertex, losing at most binom(4,3)=4 K4s, and leaving at most twelve edges on six vertices, hence at most five more.

Equation (8) gives2n4<=I+J<=16+9=25, so n4<=12. Since q=6, rank-four good subspaces have three nonzero cuts and the other ranks at most one. The good count is at most1+3n4+(15-n4)=16+2n4<=40 among64. Thus p>=24/64=3/8 and (1) follows directly.

### 7.3 Connected simple C8 with minimum degree at least two

Let t be the number of degree-two vertices and h the number of degree-seven vertices. Four degree-two vertices would, when deleted, remove at most eight edges and leave at least seven edges on four vertices, impossible. Thus t<=3. The degree sum gives30>=2t+7h+3(8-t-h)=24-t+4h. For2<=d<=7, (9) is bounded by (8-d)/2 plus one when d=2 and plus one half when d=7. Therefore I<=17+t+h/2. This is at most20 except potentially t=3,h=2; then the remaining three degrees are3,3,4 and the exact phi sum is12+2+6=20. Hence I<=20.

There are at most six K4s. If a degree-two vertex exists, deletion loses none and leaves thirteen edges on seven vertices. Otherwise some degree is three, since the average is30/8; deletion loses at most one K4 and leaves twelve edges on seven vertices, at most five more. Equation (8) gives3n4<=I+J<=26, so n4<=8. The good count is at most1+7n4+3(15-n4)=46+4n4<=78 among128. Thus p>=50/128=25/64>3/8.

### 7.4 Bridges in simple C8 and C9

Deleting b bridges reduces the rank and the number of simple edges by b. For C8, deleting any three bridges would leave twelve edges at rank four, exceeding the simple-graph maximum ten. Hence b<=2. With one bridge, at most eight rank-four planes avoid its label and at most one contains it, so n4<=9. The eight avoiding good subspaces contain the same nonzero bridge cut, which separates the two components after deleting the bridge. Their nonzero counts overcount it at least seven times. Thus the good count is at most46+4*9-7=75 and p>=53/128.

With two bridges, at most four planes avoid both labels, because two distinct labels give independent dot-product equations. A rank-four plane contains at most one bridge and each fixed bridge occurs in at most one such plane. Thus n4<=4+2=6. For C8 this gives at most70 good cuts and p>=58/128. Consequently all simple C8 cases, including those with leaves, satisfy p>=3/8.

For C9, at most three bridges are possible: four would leave eleven edges at rank four, again impossible, with stronger contradictions for further bridges. Exactly two bridges give the same n4<=6, now at most106+8*6=154 good cuts among256 and p>=102/256. For three bridges, at most two hyperplanes avoid all three labels: if their labels are independent the three equations give two normals, while if dependent they form a frequency triangle and the all-one system is inconsistent. At most one additional rank-four plane contains each bridge, and none contains two. Hence n4<=2+3=5, at most146 good cuts, and p>=110/256. These C9 bridge cases all have p>3/8.

### 7.5 Simple C9 with minimum degree at least two

Let t count degree-two vertices. Every other vertex contributes at most two to I, and at most one if its degree is at least five. All K4s lie on the other9-t vertices. There cannot be eight degree-two vertices, because the degree sum30 would force the ninth degree to be14. The following bounds exhaust t.

For t=7, the other two degrees are8,8, so I<=30 and K=0. For t=6, the other degrees sum18 and at most one can be at most four, since4+4+8<18. Thus I<=24+4=28 and K=0. For t=5 the other four degrees sum20, so at least one is at least five, giving I<=20+7=27 and K<=1. For t=4 the other five degrees sum22, so at least one is at least five, giving I<=16+9=25 and K<=5.

For t=3, I<=24. Deleting the three degree-two vertices leaves six vertices and9+e_LL edges, where e_LL counts their mutual edges. Connectedness excludes e_LL=3, which would be a separate degree-two triangle. At most eleven edges remain, so K<=5. For t=2, I<=22 and deletion leaves seven vertices with at most twelve edges, so K<=5. For t=1, I<=20 and deletion leaves eight vertices with thirteen edges, so K<=6. For t=0, I<=18; delete a degree-three vertex, losing at most one K4 and leaving eight vertices with twelve edges, at most five more, so K<=6.

In every case I+K<=30. Equation (8) gives4n4<=30 and n4<=7. Rank-four good subspaces have fifteen nonzero states and all other local ranks have at most seven, so the good count is at most1+15n4+7(15-n4)=106+8n4<=162. Thus p>=94/256.

### 7.6 Simple C9 with exactly one bridge and a leaf

Delete the leaf and bridge. The core is connected on eight vertices with fourteen simple edges and has no bridges, hence has minimum degree at least two. Add any missing unordered edge on the core and assign it the removed bridge frequency. The resulting simple eight-vertex graph has minimum degree at least two, so Section7.3 gives at most eight rank-four planes.

On planes avoiding that frequency, the original and completed local ranks are equal. On planes containing it, the original bridge adds one to core rank, while the added edge increases rank by at most one. Since every seven-edge simple local rank is at least four, any original rank-four plane stays rank four in the completion. Thus the original n4<=8. The eight bridge-avoiding good subspaces share a nonzero bridge cut, so the original good count is at most106+8*8-7=163. Hence p>=93/256.

These cases cover every simple C9 graph: no leaf means minimum degree at least two; two leaves imply at least two bridges; a sole-bridge leaf is the case just handled. The weakest bound is93/256. With N=512A4 integral, (4) yields7N<=38400-93=38307, whereas the next numerator5473 would require38311. Therefore N<=5472 and A4<=171/16 for all simple C9 graphs.

## 8. The rank-nine near-simple graphs

Assume q=9 and m in {14,15}; for the connected claim this is exactly C10. The global cycle space has dimension six. We prove p>=99/256>3/8, covering both simple graphs and the unique-duplicate case.

### 8.1 Low local ranks and their cyclic intersections

Every local rank is at least three. Rank three with seven labels can occur only as K4 plus the unique duplicate: rank three allows at most six distinct edges, and equality in the component edge bound forces K4. At most one hyperplane has this exceptional form. Indeed two such K4s both contain the doubled edge's endpoints; if they share t=2,3,4 vertices, their labelled intersections have binom(t,2)+1=2,4,7 labels, never the required three. Write n3 in {0,1} for this count and n4 for the rank-four count.

The cycle space of a rank-four hyperplane has dimension three. Two such cycle spaces intersect exactly in the cycle space of their three common frequency labels. Every three-edge subgraph in this near-simple setting has cycle dimension at most one: there is at most one parallel pair, and otherwise three distinct simple edges have at most one cycle. If two local cycle spaces have zero intersection, their sum has dimension six and is the entire global cycle space. Every edge outside the eleven-label union of those hyperplanes then belongs to no cycle, so each of the four outside edges is a bridge. Here an edge belongs to no even-edge cycle vector exactly when it is a bridge: a non-bridge has an alternate endpoint path yielding a cycle, and a bridge cannot be in any even-edge set because its cut would have odd intersection one.

Three rank-four hyperplanes cannot share a frequency line. Their three four-label parts outside the line are disjoint. The intersection of any one local cycle space with the sum of the other two is therefore exactly the cycle space on the common line, of dimension at most one. The first two spaces have a sum of dimension at least five, and adding the third increases dimension by at least two, giving at least seven, contrary to global dimension six.

A rank-four local graph has at most four cyclic frequency lines, where cyclic means that its three labelled edges have nonzero cycle space. If it is simple, it is either K4+K2, with four triangles, or connected on five vertices with seven edges. The connected case has a vertex of degree at most two. Degree one leaves at most K4, with four triangles; degree two leaves at most five edges on four vertices, with at most two triangles, plus at most one triangle through the deleted vertex. Thus there are at most four graph triangles and at most four cyclic frequency lines.

If both duplicate labels occur locally at rank four, the underlying simple graph has six edges and rank four, and at most two graph triangles. For component ranks3+1, the rank-three component has at most five edges on four vertices and at most two triangles. For ranks2+2 there are at most two triangles. Every other disconnected rank split allows at most five distinct edges and is impossible. In the connected five-vertex case delete a vertex of degree at most two: degree one leaves five edges on four vertices, at most two triangles; degree two leaves four edges, at most one triangle, plus at most one through the deleted vertex. Each underlying triangle gives at most one zero-xor frequency triangle, since exchanging its duplicate label changes the xor. There is also at most one frequency line containing both duplicate labels. Thus in this case there are at most three cyclic lines, in particular at most four.

### 8.2 No rank-three hyperplane

First suppose n3=0 and the graph has at most three bridges. Any two rank-four hyperplanes must intersect in a cyclic frequency line, by the full-cycle-space bridge argument. For a fixed rank-four plane, its intersections with the others are all different lines, since three such planes cannot share a line. There are at most four cyclic lines, so n4<=5.

A rank-four good subspace has31 nonzero cuts; every other local rank, at least five, has at most15. Equation (2) therefore gives at most

    1+31n4+15(15-n4)<=306

good cuts among512, hence p>=103/256.

There are at most five bridges. Removing any six bridges would leave rank three and at least eight distinct edges, exceeding that rank's simple edge maximum six. A rank-four local graph contains at most one bridge: two would leave five labels at rank at most two, which permits only three distinct edges and at most one duplicate, hence at most four labels.

If b=4, the four distinct bridge labels have frequency rank three or four. If their rank is four, exactly five normals put at most one bridge in H, corresponding to dot-product patterns of weight three or four. If their rank is three, there is one relation of length three or four. For a length-three relation, exactly three allowed patterns have weight at least three, each with two ambient normal preimages, giving six possible H. For a length-four relation only the all-one pattern qualifies, giving two H. Therefore n4<=6. If n4=6, the bridge-label rank must be three, and the nonzero normal annihilating that span gives a plane containing all four bridges. Its other three labels have rank at least two, so that plane has rank at least six. Relative to the rank-at-least-five bound15 on its nonzero good cuts, it saves at least eight, giving a total at most

    1+31*6+15*9-8=314.

If n4<=5 the bound306 already applies. Thus b=4 gives p>=198/512=99/256.

If b=5, at most five hyperplanes contain at most one bridge. To check every frequency placement, first suppose the five bridge labels have rank four. Their unique relation has length L=3,4 or5. For odd L, exactly L dot-product patterns of weight four or five satisfy the relation: the all-one pattern fails, and a weight-four pattern must have its zero in the relation. For L=4, precisely the all-one pattern and the weight-four pattern whose zero lies outside the relation qualify. Thus there are at most five. If the five labels have rank three, their span has seven nonzero points and two omitted points. An allowed restricted functional must have its affine four-set entirely among the five labels. This is possible for at most one functional, because its kernel must contain both omitted points, which determine a unique two-dimensional kernel. It has two ambient normal extensions, giving at most two H. This proves n4<=5 and the good bound306. The entire n3=0 case therefore has p>=99/256.

### 8.3 The exceptional rank-three hyperplane

Suppose n3=1 and call the exceptional plane H*. Its cycle space has dimension four and all its edges lie on cycles, so it contains no bridges. If H is any rank-four plane, its three-dimensional cycle space intersects that of H* in dimension at least one, since the global cycle dimension is six. The three-label intersection permits at most one cycle dimension, so the intersection is exactly one and their sum is the full global cycle space. Hence all four edges outside H* union H are bridges. Thus n4>0 requires at least four bridges.

If there are exactly four bridges, every rank-four H avoids all four. Four distinct frequency labels can be affine-contained in at most two Q_z: their frequency span has dimension at least three, so the consistent all-one equations have at most two normals. One is the normal of H*, leaving at most one rank-four H. Thus n4<=1.

If there are five bridges, their labels lie in Q_(H*), and have frequency rank four: an affine-contained subset in a rank-three linear space has at most four elements. Thus H* is the unique hyperplane avoiding all five. View Q_(H*) as a three-dimensional affine space. Its three nonbridge, omitted points determine a unique affine plane, because a line over F2 has only two points. Every other ambient hyperplane meets Q_(H*) in an affine four-point plane. To contain at most one of the five bridge labels it must contain all three omitted points, so there is at most one possible intersection plane and hence at most one possible ambient hyperplane. The correspondence is unique: two distinct ambient linear functionals with the same zero set on Q_(H*) would agree there and hence on its linear span V. Again n4<=1.

With fewer than four bridges, n4=0. In every case there is one rank-three plane and at most one rank-four plane, so the good count is at most1+63+31+13*15=290 and p>=111/256. Together with the preceding cases, every q9 near-simple graph has p>=99/256>3/8, proving (1) for connected C10 by (4).

## 9. Near-simple graphs of rank at least ten

Assume m in {14,15} and q>=10. Let beta=15-q<=5 be the cycle dimension. For a nonempty even-edge subset Z, let r_F(Z) be the linear rank of its actual frequency labels. There are no one-edge even subsets because there are no loops, and distinct labels are distinct nonzero vectors, so r_F(Z)>=2. Let N2,N3 count nonempty even-edge subsets of frequency ranks two and three.

For each H, its cycle space has2^(7-r_H) elements. Count all pairs consisting of a hyperplane and an even-edge subset supported within it. The empty subset lies in all fifteen H. A frequency-rank-two subset lies in three H, rank three in one, and rank four in none. Hence exactly

    sum_H 2^(-r_H)=(15+3N2+N3)/128.                          (10)

A rank-two nonempty even-edge subset lies within the three nonzero points of a frequency line. It is therefore a parallel pair, or a graph triangle whose labels xor to zero. These N2 cycle vectors form a sum-free set in the binary cycle space: the sum of two distinct such vectors is never another such vector. Two zero-xor frequency triangles share at most one label, so their symmetric difference has at least four labels and cannot have frequency rank two. There is at most one parallel pair. A parallel pair and a graph triangle cannot share both pair labels. With no shared label their sum has five labels; with one it has three labels whose xor is the nonzero xor of the parallel pair, so its frequency rank is three rather than two. This exhausts all pairs.

A sum-free subset A in a beta-dimensional binary space has size at most2^(beta-1), for beta>=1: for any a in A, the translates A and a+A are disjoint and equal-sized; the empty set is immediate. Thus N2<=2^(beta-1), while N2+N3<=2^beta-1 counts all nonzero cycle vectors. Consequently

    3N2+N3<=2^(beta+1)-1<=63.

If beta=0, both counts are zero and the same final bound holds. Equation (10) and the union bound on the fifteen U_H give

    Pr(good)<=78/128=39/64,
    p>=25/64>3/8.                                           (11)

The zero-cut correction would strengthen this bound but is unnecessary. This proof retains all frequency assignments, components and the possible duplicate. For the connected claim it covers C>=11, through C16.

## 10. Exhaustive assembly and conclusion

Every graph under the claim has fifteen loopless labelled edges and is connected, so q=C-1. All its original classes and all local restrictions have been retained throughout.

If m<=13, Section4 gives p>=3/8 for every C. Otherwise m is fourteen or fifteen. For C<=6, Section3 covers K6 and its sole missing-edge/duplicate modification, while smaller C already have m<=13. For C7, the simple case is Section7.2 and the one-duplicate case is Section6. For C8, Section7.3-7.4 covers simple graphs and Section6 covers one duplicate. For C9, Section7.4-7.6 covers simple graphs and Section6 covers one duplicate. For C10, Section8 covers both near-simple types. For C11 through C16, Section9 covers both types. There is no remaining class count, multiplicity, bridge pattern, graph degree or local-rank exception in the stated connected domain.

In every case either p>=3/8 proves the conclusion directly through the actual shared-bit inequality (4), or the explicit integer bounds in Sections6 and7.6 exclude the next possible actual score numerator. Therefore every connected all-separated partition in the contract with all fifteen actual local scores at most5 satisfies A4<=171/16, proving (1).

No graph operation in the proof was applied to transfer a local-score hypothesis to a new partition. The completion in Section7.6 was used only to bound graph ranks, and the contraction in Section5 described an exact conditional original bit law. No sharpness classification, independent local-bit assumption, orientation average, component-averaging theorem, numerical search, or unproved route statement is a mathematical premise. The conclusion is limited to this connected all-low-local claim; its status remains candidate until the separate required review process succeeds.
