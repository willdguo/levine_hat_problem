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
