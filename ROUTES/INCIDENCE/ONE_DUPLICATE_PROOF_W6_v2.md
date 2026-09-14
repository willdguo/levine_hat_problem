# One duplicate at cut rank at least seven — W6 v2

Immutable version: ONE_DUPLICATE_PROOF_W6_v2.md. Status: self-audited only. New paper proof; no mathematical execution, outside-route input, independent-wave credit, promotion or closure.

Artifact reconciliation: root reported that the separately promised v1 proof file was absent. This worker confirmed that observation by a direct read and a route-filtered filename listing. The cause is not established. The frozen SEARCH_DELIVERABLE_W6_v1.md already contains the argument, but is not edited. This new immutable file preserves the full promised proof and the exact score corollaries, replacing the absent component for reconstruction purposes. No mathematical assertion is changed.

**Theorem.** If the fifteen labelled class edges have exactly fourteen distinct unordered pairs and graphic cut rank q>=7, then p>=23/64. In particular, every connected such graph with C=8 or9 and with all fifteen actual local scores at most5 satisfies A4<=171/16 by its actual score denominator.

The support bound is uniform over every actual assignment of the fifteen distinct frequency labels and every endpoint orientation. Components are allowed for the probability theorem. The score corollaries below explicitly assume connectedness to identify q=C-1 and use the actual C-bit denominator.

## Punctured additivity lemma

Let V=F2^4, let a,b be distinct nonzero vectors, put c=a+b and P=span(a,b), and let X=V minus {0,a,b}. If f:X->Z, for any binary vector space Z, satisfies f(x)+f(y)=f(x+y) whenever x,y,x+y all belong to X, then f extends to a linear map g:V->Z.

Put C0=f(c). For x outside P define A_x=f(x)+f(x+a). If x,y lie in different nonzero cosets of P, then x+y is outside P, and the identities for (x,y) and (x+a,y+a) give A_x=A_y. If x,y are in the same nonzero coset, choose z in a different nonzero coset (V/P has three of them), giving A_x=A_z=A_y. Write A0 for the common value. Also the triangle (x,x+c,c) gives f(x+c)=f(x)+C0.

Define g(0)=0, g(a)=A0, g(b)=A0+C0, g(c)=C0, and g=f outside P. This is linear on P. The two preceding identities verify g(x+p)=g(x)+g(p) for every p in P and x outside P. Two vectors outside P in different cosets add correctly by the given triangle identity; in the same coset write y=x+p and use that displayed relation. This covers every pair in V and proves linearity. No nonvanishing or graph hypothesis was used in this extension lemma.

## Affine triangle-union lemma

Let f(x), x in X, be nonzero linear forms spanning a binary space of dimension r>=6. Evaluate them on the uniform dual state space W of dimension r. For every frequency triangle T={x,y,x+y} wholly contained in X, let E_T be the event that its three forms all equal one. Then

    Pr(union_T E_T) >=7/32.                                  (1)

If E_T is inconsistent, its three nonzero forms sum to zero. Indeed inconsistency means an odd linear dependence among the three equations; a one-form dependence is excluded by nonvanishing, so the only possibility is the dependence using all three forms. Conversely that dependence makes the all-one assignment inconsistent. Every consistent event is an affine subspace whose codimension is the rank of its three forms.

If any consistent event has codimension at most two, its probability is at least1/4 and (1) holds. Hence assume all nonempty events have codimension three. There is at least one: otherwise every triangle is additive, so the punctured lemma would extend f to a map from a four-dimensional space, contradicting span dimension r>=6.

There must be two distinct nonempty events. Suppose all are the same E1, and let L1 be its three-dimensional normal space. Every form belonging to any consistent triangle lies in L1, since equality of affine subspaces implies equality of their normal spaces. On each inconsistent triangle the three forms sum to zero. Thus f modulo L1 is additive on all permitted triangles and extends to a linear map g:V->span(f)/L1. Its kernel contains all three frequencies of a triangle yielding E1, hence a two-dimensional subspace. Consequently its image dimension is at most two. As its image contains the images of every f(x), it surjects onto span(f)/L1, giving r<=3+2=5, a contradiction.

Choose distinct E1,E2 with three-dimensional normal spaces L1,L2. If they are disjoint, their union has probability1/4. If their joint normal space L=L1+L2 has dimension at least five, their intersection has probability at most1/32, giving union probability at least1/8+1/8-1/32=7/32. The only remaining case is a nonempty intersection with dim L=4. Dimension three would make their normals equal and nonempty intersection would then make their events equal. In the remaining case Pr(E1 union E2)=3/16.

Not every E_T can be contained in E1 union E2. To prove this, assume coverage and consider a codimension-three event E=E_T distinct from E1,E2. Its intersections with E1 and E2 are proper affine subspaces covering E. Each has at most half of E's size, so both must be complementary parallel affine hyperplanes in E. Their common homogeneous direction D has dimension r-4 and lies in both homogeneous directions D1,D2 of E1,E2. Since dim(D1 intersect D2)=r-4, equality holds: D=D1 intersect D2. Therefore the direction of E contains D1 intersect D2 and its normal space is contained in L1+L2=L. Events equal to E1 or E2 have the same normal containment trivially.

It follows that f modulo L is additive on every permitted triangle: on consistent triangles each form is already in L, and inconsistent triangles have sum zero. Extend it linearly by the punctured lemma. The kernel contains the two distinct frequency triangles yielding E1 and E2. Distinct frequency triangles span at least three dimensions, so the extension image has dimension at most one. Its image spans span(f)/L, forcing r<=4+1=5, again a contradiction.

Choose E3 not contained in E1 union E2. It contributes probability at least1/32 outside that union. Here is the exact finite affine-space bound: each proper intersection E3 intersect Ei has at most half of E3. If either has at most one quarter, their union covers at most three quarters. If both have half, they are affine hyperplanes of E3. They cannot be complementary, since E3 is not covered; if they meet, their intersection has at least one quarter of E3, and again their union covers at most three quarters. Thus at least one quarter of E3 remains, of ambient probability (1/4)(1/8)=1/32. Adding this to3/16 proves (1).

This lemma uses no graph classification or free choice of frequency placement. It is an exact statement about the actual conditional linear forms; both the rank bound and all affine intersections are retained.

## Apply the lemma to the original class law

Let a,b label the sole doubled edge, and write u for its crossing form. Let t be the edge form at c=a+b. This is a distinct unordered edge, hence u,t are distinct nonzero binary linear forms and independent. The event

    E={u=1,t=1}

has probability1/4 and is bad: the frequency triangle {a,b,c} is all crossing. No frequency triangle can be contained in an affine eight-set Q_z, because three dot products equal to one cannot have xor zero.

Now condition the original state on u=0. This identifies the endpoints of the doubled edge for crossing purposes. Exactly the two labels a,b become zero forms: no other unordered edge joins those same endpoints. The other thirteen forms, indexed by X, are all nonzero, and their span has dimension r=q-1>=6. This last statement follows by restricting the original q-dimensional edge-form span to ker(u), whose dual kernel is exactly span(u). The conditional state law is uniform on the r-dimensional quotient; component-constant original states introduce only equal multiplicities.

Every all-crossing frequency triangle in X gives a bad original support. The affine triangle-union lemma therefore gives conditional bad probability at least7/32 on u=0, or unconditional probability at least7/64. This branch is disjoint from E. Thus

    p >=1/4+7/64=23/64.                                      (2)

No endpoint-orientation average, independent local bits, or altered class partition is used in this probability calculation. The contraction is solely a description of the exact original law conditioned on u=0.

## Actual C8 and C9 scores

Assume now all fifteen actual local scores are at most5. The original shared-bit incidence and paired-loss identities give7A4<=75-p/2. These identities are reconstructed in the allowed SEARCH_DELIVERABLE_W5_v1.md: Delta is the sum of the fifteen local maxima minus seven times the global maximum, and original bit complementation gives E Delta>=p/2.

For connected C8, N=256 A4 is an integer and (2) gives

    7N<=19200-128*(23/64)=19154.

Since7*2736=19152 and7*2737=19159, N<=2736 and A4<=171/16. Equivalently (2) gives46 bad cuts among128, strictly more than the threshold41 required to exclude the next possible score numerator. The threshold inequality p>41/128 is strict; equality is not claimed sufficient.

For connected C9, N=512 A4 is an integer and (2) gives

    7N<=38400-256*(23/64)=38308.

Since7*5472=38304 and7*5473=38311, N<=5472 and A4<=171/16. Here (2) gives92 bad cuts among256, strictly more than the threshold89; equality p=89/256 would not suffice by this rounding argument.

These are the actual global class counts, not the cut quotient ranks. The score hypothesis concerns the fifteen original local scores; the proof never infers their values from a graph-rank histogram or changes their inherited classes.

The theorem establishes these connected one-duplicate all-low-local score subfamilies at self-audited status. It neither proves nor refutes the stronger auxiliary p>=3/8 statement, which remains separate. It does not address the high-local-score branch and does not assert resolution of S-0001.
