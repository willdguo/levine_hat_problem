# Independent reconstruction B — ALL-LOW-CONNECTED-001 v2

Status: **candidate partial reconstruction**. This document supplies a complete argument for the class-count ranges 2 through 6 and 12 through 16. It does **not** establish the contract for 7 through 11 classes. The exact remaining gap is stated below. This is not an assessment of the unseen candidate argument and confers no audit or promotion status.

## Inputs and provenance

Only the following external mathematical inputs were read:

| Input | Verified SHA-256 |
| --- | --- |
| `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/ALL_LOW_CONNECTED_v2/CLAIM_CONTRACT.md` | `35ec42693af94e92d57e9aaf91cb5f151723d25d17bddc8c3170f5bab647ed2f` |
| `CANDIDATES/ALL_LOW_CONNECTED_v2/RECONSTRUCTION_BRIEF.md` | `53e8108fb54e46e998b54a5842ac4ac6071b95d4b56276c4a81e41019b446932` |

The input manifest was saved before mathematical reconstruction. Earlier immutable work is in WORK_v1.md, WORK_v2.md, and WORK_v3.md in this directory. No references were followed, no candidate proof or other audit/reconstruction was read, no child or outside mathematical help was used, and no mathematical execution or compilation was performed. Administrative execution only read, hashed, and wrote the permitted inputs and personally created records.

Promoted dependencies: none. All arguments used here are given below.

## Exact objects and hypotheses

Let V=F2^4. Let pi partition the thirty labelled tokens (a,b), where a ranges over V minus {0} and b over F2, into C nonempty original classes, with 2<=C<=16. For each a, assume that (a,0) and (a,1) are in different classes. The loopless multigraph G has these original classes as vertices and a distinctly labelled edge a joining the two classes at frequency a. Assume G is connected. Repeated unordered edges are permitted.

Give each original class c an independent uniform bit e_c. Define

    f_e(x)=sum_(a!=0,b in F2) e_(c_pi(a,b)) (a dot x+b mod 2)
    A4(pi)=E[max_(x in V) f_e(x)].

The mod-two expression is evaluated as the integer zero or one; all sixteen x are included. For every nonzero z, let H_z={a:a dot z=0}. The local partition is obtained by intersecting the original classes with (H_z minus {0}) x F2 and deleting empty intersections, without splitting or merging surviving classes. Assume its actual local score A(H_z), over all eight local rows and independent fair bits on its surviving classes, is at most 5. The desired conclusion is A4(pi)<=171/16.

The proof below preserves all these definitions and hypotheses. Its restriction is solely that the argument is presently complete only for C<=6 or C>=12.

## 1. Original class bits and row ranges

For a class-bit assignment e put

    h_a=e_(c_pi(a,1))-e_(c_pi(a,0)),
    t_e(x)=sum_(a!=0) h_a (-1)^(a dot x).

Thus h_a is in {-1,0,1}; it is nonzero exactly when edge a crosses the cut given by the class bits. Direct expansion gives

    f_e(x)=(1/2) sum_(a!=0) [e_(c_pi(a,0))+e_(c_pi(a,1))]
            +(1/2)t_e(x).

The expectation of the row-independent term is 15/2, because it contains thirty fair bits counted with their token multiplicities. Define

    T(e)=max_x t_e(x),
    R(e)=(max_x t_e(x)-min_x t_e(x))/2.

Complementing every original class bit replaces h and t by their negatives and preserves the probability law. It follows that E[R]=E[T], and hence

    A4(pi)=15/2+(1/2)E[R].                         (1)

For H=H_z define t_(H,e)(x)=sum_(a in H minus {0}) h_a(-1)^(a dot x), and let R_H be half its range. This function is constant on each coset of the annihilator <z>. Consequently taking its range on V gives exactly the range over all eight linear functionals on H. Integrating out bits of classes absent from H leaves independent fair bits on the surviving original classes. Thus the use of all original bits reproduces the specified local probability law, and

    A(H)=7/2+(1/2)E[R_H],
    E[R_H]<=3.                                    (2)

No independence between different local restrictions is asserted or used.

All values of t_e have the same parity, since every term h_a(-1)^(a dot x) has the same parity as h_a. Therefore R is a nonnegative integer, and similarly each R_H is a nonnegative integer. Moreover, R(e)=R(1-e), so

    E[R] belongs to 2^(-(C-1)) Z.                 (3)

This uses the actual C original bits; no locally present class count is substituted.

## 2. An incidence inequality with a cut obstruction

Put

    Delta(e)=sum_H R_H(e)-7R(e),

where the sum is over all fifteen hyperplanes. We prove both Delta>=0 and the stronger pointwise bound

    Delta(e)>=1

whenever the active frequency set S(e)={a:h_a!=0} is not contained in any affine frequency hyperplane {a:a dot w=1}, w!=0.

If t_e is constant, character orthogonality gives h_a=0 for every a, so all ranges vanish and Delta=0. Otherwise choose p and q achieving its maximum and minimum and put w=p+q, which is nonzero. For each H,

    R_H >= [t_(H,e)(p)-t_(H,e)(q)]/2.

The expression on the right is sum_(a in H, a dot w=1) h_a(-1)^(a dot p). Each nonzero a lies in exactly seven H, and no a with a dot w=1 lies in H_w. Also

    R=sum_(a dot w=1) h_a(-1)^(a dot p).

Summing the preceding local inequalities over H other than H_w therefore gives

    sum_(H!=H_w) R_H >= 7R,
    Delta >= R_(H_w) >= 0.                        (4)

If S(e) is not contained in an affine frequency hyperplane, it has a nonempty intersection with H_w. The corresponding local character polynomial is nonzero and has no constant coefficient. Character orthogonality makes it nonconstant. Since its range is a positive even integer, R_(H_w)>=1. This proves the stronger bound.

Write B for the event that S(e) is not contained in any such affine hyperplane. From (2) and (4),

    7E[R] = sum_H E[R_H]-E[Delta]
          <=45-E[Delta]
          <=45-P(B).                              (5)

In particular E[R]<=45/7, which is equivalent through (1) to A4<=75/7.

## 3. A universal lower bound P(B)>=3/16

A frequency line is a triple {a,b,a+b} with distinct nonzero a,b. There are seven frequency lines through each nonzero a. If all three edges of a frequency line are active, their support cannot be contained in {u:u dot w=1}: summing the three required equations would give 0=1 in F2. Thus any all-active frequency-line event is contained in B.

Suppose first that G has parallel edges with distinct frequency labels a,b. The graph formed by edges a,b,a+b is bipartite and has graph rank at most two: the first two edges have the same endpoints, and adding the third nonloop edge introduces at most one further independent equality constraint. It admits a coloring making all three edges active, and a random class coloring does so with probability 2^(-r), where r<=2 is this graph rank. To justify this count, each connected bipartite component has exactly two proper colorings, and isolated vertices are unconstrained. Therefore P(B)>=1/4 in this case.

Now suppose G is simple. There must be at least two frequency lines whose three graph edges do not form a graph triangle. If there were at most one such line, each edge would belong to at least six distinct graph triangles. Every endpoint of every edge would then have degree at least seven. Since the original classes are nonempty, every vertex is incident to an edge; a simple graph with minimum degree at least seven has at least eight vertices and at least twenty-eight edges. This contradicts the stipulated fifteen edges.

Choose two such frequency lines. Each forms a three-edge forest, because the only cycle possible in a three-edge simple graph is a triangle. The event that all its edges are active is a nonempty affine subspace of the class-bit space of codimension three and probability 1/8.

These two affine events are distinct. Indeed, equality of their affine solution sets would first identify their homogeneous direction spaces, which consist precisely of vectors constant on the forest components. This identifies the component partitions. A particular solution then identifies, on each component, the bipartition up to simultaneous reversal. Every edge from either forest would therefore lie between opposite sides of that same component bipartition. A collection of bipartite components whose total forest rank is three has at most four distinct possible simple edges: for a component on four vertices the maximum is the four edges of K2,2, and the decompositions into components of sizes 3+2 or 2+2+2 allow at most three edges. However, two distinct frequency lines have at most one frequency in common, so their union has at least five distinct edges. This is a contradiction.

Two distinct affine subspaces of the same codimension three have intersection either empty or of codimension at least four. Their union consequently has probability at least

    1/8+1/8-1/16=3/16.

The union is contained in B, proving in all cases that

    P(B)>=3/16.                                   (6)

## 4. Completion when 2<=C<=6

For C<=5, (3) implies that E[R] is a multiple of 1/16. Equation (5) without its defect gives E[R]<=45/7<103/16. Thus

    E[R]<=102/16=51/8.

For C=6, equations (5) and (6) instead give

    E[R]<=(45-3/16)/7=717/112<205/32.

Equation (3) now says that E[R] is a multiple of 1/32, so E[R]<=204/32=51/8. In both cases equation (1) yields

    A4(pi)<=15/2+(1/2)(51/8)=171/16.

## 5. Completion when 12<=C<=16

Let r=15-C+1=16-C be the dimension of the binary cycle space of connected G. This dimension follows, for example, by choosing a spanning tree: each of its r omitted edges supplies one independent fundamental cycle, and these generate all edge subsets having even degree at every vertex.

For each H, keep all C original vertices, including vertices isolated in the seven-edge graph G_H. Write kappa_H for its number of components and r_H=C-kappa_H for its graph rank. Its cycle-space dimension is

    b_H=7-C+kappa_H=7-r_H.

The local active set is empty exactly when the original class bits are constant on each component of G_H. Hence

    P(S(e) intersect H is empty)=2^(-r_H).

The complement of B is the union of these fifteen events: S is contained in {a:a dot w=1} exactly when S intersect H_w is empty.

Every nonzero vector in the global cycle space has at least two distinct edge labels, because G has no loops. Distinct nonzero vectors of V are linearly independent as a pair, so the frequency span of such a support has dimension at least two. A frequency support of dimension d is contained in exactly 2^(4-d)-1 of the hyperplanes H, which is at most three. Double-counting pairs consisting of a nonzero cycle-space vector and a hyperplane containing its support gives

    sum_H (2^(b_H)-1)<=3(2^r-1).

Consequently,

    sum_H 2^(-r_H)
      = (1/128)sum_H 2^(b_H)
      <= (12+3*2^r)/128.

For C>=12, one has r<=4, so the last expression is at most 15/32. The union bound now gives

    P(B)>=17/32>3/8.

By (5), E[R]<=(45-17/32)/7<51/8, and (1) gives the required A4(pi)<=171/16. This argument covers all parallel edges, all class sizes, isolated local vertices, and all endpoint orientations allowed by the contract.

## 6. Precisely recorded remaining gap

The argument above does not establish the conclusion for connected partitions with 7<=C<=11. Define the nonnegative aggregate local deficiency

    L=sum_H (3-E[R_H])=2 sum_H (5-A(H)).

The exact identity is

    7E[R]=45-L-E[Delta].                           (7)

Thus the full desired bound is exactly the assertion

    L+E[Delta]>=3/8.                               (8)

No argument establishing (8) for every admissible partition with 7<=C<=11 has been obtained in this reconstruction. The proven uniform bound E[Delta]>=3/16 and the cycle-space union estimate are insufficient in that range. The local hypotheses provide L>=0 but do not, by the arguments supplied here, provide the additional amount needed.

For greater precision, dyadic rounding would complete a given remaining class count C if one established

    L+E[Delta] > 3/8 - 7/2^(C-1),                 (9)

because a failure of E[R]<=51/8 would, by (3), require E[R]>=51/8+2^(-(C-1)). The right side of (9) is respectively 17/64, 41/128, 89/256, 185/512, and 377/1024 for C=7,8,9,10,11. These sufficient strict inequalities are not proved here.

Accordingly the exact ALL-LOW-CONNECTED-001 v2 contract remains unproved by this reconstruction. There is no refutation and no claim concerning disconnected partitions, the full S-0001 target, equality of a global optimum, or the infinite game. No audit, promotion, or cross-family-review claim is made.
