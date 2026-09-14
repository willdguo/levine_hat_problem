# SUPPORT-LOSS-001 proof v1

Status: candidate. This proves the exact universal expectation bound in the contract. No promoted auxiliary result or computation is used. All graph edges below retain their actual nonzero frequency labels.

Let G have one vertex for each original nonempty class and, at frequency a, the edge joining c(a,0) to c(a,1). Separation makes every edge loopless; parallel edges and disconnected components are permitted. Under the original independent fair class bits, let K_e be the set of crossing frequencies. Write Q_z={a!=0:a dot z=1} for z!=0. Call a crossing support bad when it is contained in no Q_z, and write p for its probability. We first prove E Delta>=p/2, then p>=3/16.

## Complementary assignments and ranges

Each nonzero frequency lies in exactly seven H: its annihilator in the four-dimensional normal space has eight elements, one zero. Therefore f_e=sum_H f_(H,e)/7 pointwise. At a global maximizing row, every local maximum dominates its local value, proving Delta(e)>=0. A local functional on H extends to the ambient space by extending a basis, so maxima over the sixteen ambient rows equal the required local maxima. No class is changed or resampled for this observation.

Complementing all original bits gives f_e+f_(1-e)=15 and f_(H,e)+f_(H,1-e)=7 at every row, since each complete complementary pair contributes one to the sum. With r_e=max f_e-min f_e and r_(H,e)=max f_(H,e)-min f_(H,e), it follows exactly that

    Delta(e)+Delta(1-e)=sum_H r_(H,e)-7r_e.             (1)

For each frequency the row-dependent coefficient of its character chi_a(x)=(-1)^(a dot x) in f_e is [e_c(a,1)-e_c(a,0)]/2. It is nonzero exactly for a in K_e. Distinct characters on F2^4 are orthogonal: the sum of chi_a chi_b over all rows is16 when a=b and0 otherwise, by toggling a coordinate where a+b is nonzero. Thus a nonempty K_e implies f_e is nonconstant.

If K_e is bad, it is nonempty (the empty set is contained in every Q_z). Choose a maximizing row x+ and a minimizing row x-, and put z=x++x-. Nonconstancy makes z nonzero. For every H, the local range is at least f_(H,e)(x+)-f_(H,e)(x-). The sum of these differences is7r_e. For H_z, every character has the same value at x+ and x-, so that difference is zero. Badness means K_e meets H_z; otherwise K_e would be contained in Q_z. Its local score has a nonzero Fourier coefficient and is nonconstant by the same orthogonality argument. Since selected token scores are integers, its range is at least one. Consequently (1) is at least one for a bad support. It is nonnegative for every other support, also following from Delta's statewise nonnegativity.

Global bit complementation preserves the original probability law and preserves K_e. Averaging (1) therefore gives

    E Delta>=p/2.                                      (2)

## Crossing frequency triangles

A frequency triangle is {a,b,a+b} with distinct nonzero a,b. It cannot lie in any Q_z: three dot products equal to one would have xor one, while the xor of its three frequencies is zero. Hence the event that its three labelled graph edges all cross is contained in the bad-support event.

Suppose first that G has a parallel pair at frequencies a,b. Its common crossing indicator is a nonzero linear form u(e) in the original bits. The crossing indicator v(e) of frequency a+b is another nonzero linear form. If v=u, the whole triangle crosses with probability1/2. Otherwise u and v are independent linear forms over F2, so their four joint values have equal probability and the whole triangle crosses with probability1/4. Thus p>=1/4, which is stronger than needed. This covers every graph with a parallel pair.

Now suppose G is simple. Write B_a in F2^C for the incidence vector with ones at the two endpoints of frequency a, and B_0=0. The vectors B_a are distinct, nonzero and have weight two. Define

    d(a,b)=B_a+B_b+B_(a+b)

for a frequency triangle. Its defect is zero precisely when those three simple edges form a graph triangle. Indeed an even-degree simple graph of three distinct edges must be a triangle. Every other three-edge simple graph is a forest. In the forest case the three incidence forms are independent (remove a leaf edge in any putative dependence), so the event that all three edges cross is a nonempty affine subspace of the class-bit space of codimension three, of probability1/8.

At least one frequency triangle has nonzero defect. Otherwise a->B_a would be additive: the equality is assumed for distinct nonzero a,b, and the cases involving zero or a=b follow from B_0=0. It would also be injective, because every nonzero a has B_a!=0. Choose independent frequencies a,b. Their two distinct edges must meet, since their sum B_(a+b) has weight two. These three edges form a graph triangle. Choose c outside their frequency span. The distinct edge B_c must meet all three edges of that graph triangle, because its sum with each is another nonzero weight-two edge vector. But no edge distinct from the three sides of a triangle can meet all three sides: an edge with one endpoint outside the triangle misses the side opposite its other endpoint, and an edge with both endpoints on the triangle is already a side. This contradiction proves the claim.

There are at least two distinct nonzero-defect frequency triangles. Given d(a,b)!=0, choose c outside span{a,b}, and cancel terms to obtain

    d(a,b)=d(a,c)+d(b,a+c)+d(a+b,c).                    (3)

Each right-hand triangle is valid and differs from {a,b,a+b}. At least one right-hand defect is nonzero. Thus choose two different frequency triangles T,T' whose graph edges each form a three-edge forest.

## The two forest events are distinct

Let E_T and E_T' be their all-crossing events. Each has probability1/8 and is an affine subspace of codimension three. We show they cannot be the same affine subspace.

If they were equal, their homogeneous direction subspaces would be equal. Taking annihilators shows that the spans of their incidence vectors are equal. For a forest, the span of its edge-incidence vectors consists exactly of vectors having even vertex parity within each tree component, and zero coordinates outside its vertex set. One inclusion follows from each edge; the reverse follows by removing leaves, or equivalently by joining pairs of odd vertices along unique tree paths. In particular, a weight-two vector in this span joins two vertices of one component.

It follows that every edge of T' has its endpoints in a common component of T. The event E_T fixes a bipartition of each tree component, up to reversing both colors. For an edge to cross in every assignment in E_T, its two endpoints must have opposite colors in that bipartition. This imposes a count on all possible edges in T union T'.

A forest with three edges admits at most four such opposite-color pairs inside its components. If all three edges form one tree, it is either a four-vertex star (three opposite pairs) or a four-vertex path (four opposite pairs). A two-edge component and a one-edge component give two plus one pairs. Three separate edges give three pairs. Isolated vertices add no pair. Thus G being simple implies T union T' has at most four distinct edges.

On the other hand, two distinct frequency triangles share at most one frequency, since two shared frequencies determine their xor third. Their union therefore has at least five distinct frequencies and hence at least five distinct simple graph edges. This is a contradiction. The all-crossing events are distinct.

Two distinct codimension-three affine subspaces have either empty intersection or an affine intersection of codimension at least four: a codimension-three intersection would equal each original subspace. Therefore their intersection has probability at most1/16, and

    p>=Pr(E_T union E_T')>=1/8+1/8-1/16=3/16.         (4)

This argument works in the complete original C-bit cube, regardless of graph components or unused local vertices. Together with the parallel case it proves (4) for every all-separated partition.

Finally (2) and (4) give E Delta>=3/32, exactly the contract. All bounds precede expectation under the original law; every restriction and row is retained. No local score ceiling, sharp-catalog classification, symmetry quotient, unproved compatibility assertion, or assumption of independent restrictions is used. The proof makes no claim that this mean-loss bound alone resolves S-0001.
