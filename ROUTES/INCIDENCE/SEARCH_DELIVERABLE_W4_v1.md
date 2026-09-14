# INCIDENCE W4 — universal support probability and exact residual

Immutable version: SEARCH_DELIVERABLE_W4_v1.md. All new claims have status **self-audited only**. This matured same-family continuation earns no new independent-wave credit. Neither cross-family review nor proof-blind reconstruction has run. S-0001 remains unresolved.

## Outcome

For every all-separated original partition, with its actual fifteen labelled class-graph edges and original fair class bits, let p be the probability that its crossing-frequency support is contained in no affine eight-set Q_z. This wave proves

    p >= 3/16.                                                   (IW4-1)

If the class graph has parallel edges, the stronger bound p>=1/4 holds. If its binary cut rank q is at most three, p>=1/2 holds. A separate exact cycle-space formula gives stronger graph-rank bounds when q is large. None requires local nonsharpness or an orientation average.

Combining IW4-1 with the reconstructed paired-loss inequality gives E Delta>=3/32. Thus, under the admitted rank-three gap theorem, **every target partition with D>=9/16 satisfies A4<=171/16**. This replaces the previous bare-incidence sufficient strip D>=21/32 by a strictly larger strip. It does not cover all smaller D.

The suggested uniform p>=3/8 remains unproved and unrefuted. Even that assertion alone, with only the admitted local ceiling161/32 and the sharp one-unit paired bound, would require D>=15/32. No unsupported local ceiling5 is used anywhere here.

The supplied three-class paired-loss-one witness is reconstructed, including its actual global score A4=10, all local scores, and p=3/4. It decisively refutes a stronger statewise paired-loss-four assertion and lies far outside the unresolved deficit regime. The proposed enumeration of that assertion was never registered or run.

## Inputs and execution status

INPUT_MANIFEST_W4_v1.md records the first-read brief, exact allowlisted inputs, truncated batched reads, and root's explicit later extension to ROOT_PAIRED_LOSS_ONE_v1.md. No outside route, root record, candidate, audit, source archive, public source, or subagent supplied a premise. Every proof below is a paper derivation. The prior wave computations are not needed to establish any new numerical claim here.

A named C++ source, Python runner, and runtime plan were saved under EVIDENCE/INCIDENCE as paired_loss_w4_v1.cpp, run_paired_loss_w4_v1.py, and PLAN_paired_loss_w4_v1.md. They proposed exhaustive signed-support testing of a stronger paired bound. Root explicitly denied registration after supplying the analytic counterexample. They remain unexecuted artifacts, not evidence. No mathematical executable, inline program, compilation, or empirical search was run in W4.

## Original-state setup and paired support loss

The vertices of G are the C actual classes. Frequency a labels the edge joining the distinct classes c(a,0),c(a,1). Parallel edges and disconnected components are allowed; every frequency occurs once. Write kappa for the number of graph components and q=C-kappa for binary incidence rank. Every cut support has exactly2^kappa producing assignments, since a root bit can be chosen independently in each component and all other bits are forced along a spanning tree. Consequently the cut-state quotient W has dimension q and its2^q elements have equal probability2^-q under the original product law. No local class is split or merged.

For state e, write f_e(x) for its selected global score and f_(H,e)(x) for the restriction using the same original bits. Put

    Delta(e)=sum_H max_x f_(H,e)(x)-7 max_x f_e(x)>=0.

Every frequency belongs to seven H, so evaluating all local deficits at a global maximizing row proves the inequality. Every functional on H extends to the ambient space; therefore these maxima use all legitimate local rows.

Complementing every original class bit gives f_e+f_(1-e)=15 and f_(H,e)+f_(H,1-e)=7. If r_e and r_(H,e) are the respective ranges, then exactly

    Delta(e)+Delta(1-e)=sum_H r_(H,e)-7r_e.                       (1)

Let K=D_e be the crossing frequencies. Its nonconstant Fourier coefficients are nonzero and equal to plus or minus1/2, one for each a in K. If K is nonempty, character orthogonality makes f_e nonconstant. Choose maximum and minimum rows x+,x- and z=x++x-; then z is nonzero. Every local range dominates f_(H,e)(x+)-f_(H,e)(x-), whose sum over H is7r_e. On H_z this difference is zero. If K is contained in no Q_z, then K meets H_z, so the corresponding local Fourier polynomial is nonconstant. Its integer score has range at least one. Hence (1) is at least one on every non-affine-contained support and is nonnegative everywhere. Complementation preserves both the original product law and K, giving

    E Delta >= p/2.                                             (2)

This reconstructs ROOT_SUPPORT_SLACK_v1.md. Its status remains self-audited; the argument does not average over freely chosen endpoint orientations.

## IW4-1: universal p>=3/16

A frequency triangle means T={a,b,a+b} for distinct nonzero a,b. Such a triangle cannot lie in any Q_z: its three dot products would all be one, although their xor must be zero. Thus the event that all three labelled graph edges cross is included in the event defining p.

First suppose G has two parallel edges at distinct frequencies a,b. Their crossing indicators are the same nonzero linear functional ell on the original state space. The third edge at a+b has another nonzero linear functional m. If m=ell, all three cross with probability1/2. Otherwise ell,m are independent over F2, and all three cross with probability1/4. This proves p>=1/4 for every graph with a parallel pair, including arbitrary other edges and components.

It remains to handle simple G. For every frequency a let b_a be its incidence vector in F2^C, with ones at the two endpoint vertices. Set b_0=0 and define the additive defect

    d(a,b)=b_a+b_b+b_(a+b).

A frequency triangle has d=0 precisely when its three distinct simple edges form a graph triangle. Any other three-edge simple subgraph is a forest. It has incidence rank three, is bipartite, and has probability1/8 that all three edges cross.

There must be at least one nonzero defect. Otherwise a -> b_a is additive on F2^4. It is injective because every b_a for a!=0 is a nonzero edge vector, so its kernel is zero. All fifteen nonzero vectors in this four-dimensional image would therefore have Hamming weight two. This is impossible: two distinct weight-two vectors whose sum has weight two correspond to edges meeting at one vertex, and their sum supplies the third edge of that graph triangle. A fourth distinct edge cannot meet all three edges of this triangle; yet it would have to do so for its sums with all three to have weight two. Choose a third independent frequency to obtain exactly such a forbidden fourth edge. This contradiction uses actual incidence vectors, not a count of abstract class names.

There must in fact be at least two nonzero-defect frequency triangles. Given d(a,b)!=0, choose c outside span{a,b}. Direct cancellation in F2^C gives

    d(a,b)=d(a,c)+d(b,a+c)+d(a+b,c).                             (3)

All three triangles on the right differ from {a,b,a+b}, and all their frequencies are valid nonzero labels. At least one right-hand defect is nonzero. Let T,T' be two resulting distinct frequency triangles, each corresponding to a three-edge forest.

Their all-crossing events E_T,E_T' are distinct affine subspaces of codimension three. Here is the needed equality exclusion. If these nonempty events were equal, their homogeneous direction spaces would be equal, so the spans of their incidence vectors would be equal. The span of a forest's incidence vectors consists exactly of the even-parity vertex vectors within each of its components. Accordingly every edge of T' would join two vertices in one component of T. Equality of the affine events also forces those endpoints to have opposite colors in the unique bipartition of that tree component.

A forest with three edges has at most four available opposite-color pairs within its components. For a three-edge component the only cases are a four-vertex star (three pairs) and a four-vertex path (four pairs). A two-edge component has two such pairs, and an isolated edge has one; distributing the three edges among components never increases the total past four. Since G is simple, T union T' would thus have at most four actual edges. But two distinct frequency triangles intersect in at most one frequency: sharing two fixes the third as their xor. Their union has at least five edges. This contradiction proves that the two affine events differ.

Two distinct codimension-three affine subspaces either have empty intersection or an intersection of codimension at least four. Therefore

    Pr(E_T union E_T') >= 1/8+1/8-1/16=3/16.

Both events imply non-affine support, proving IW4-1. The proof covers all class counts and all disconnected simple graphs. Together with the preceding parallel-edge case it covers every all-separated partition.

## IW4-2: small cut rank

For z!=0 let U_z be the subspace of W consisting of states with D_e subset Q_z. It is a subspace because it requires all edges in H_z to have equal endpoint bits. Suppose q<=3 and the union of the U_z spans W. Select a basis e_1,...,e_q from this union, and for each basis element choose a normal z_i witnessing affine containment.

There is a nonzero frequency a orthogonal to all q normals, since at most three homogeneous equations are imposed in F2^4. Containment forces the edge at a not to cross in each state e_i. Its crossing functional therefore vanishes on a basis of W and is identically zero. This contradicts the fact that the edge joins two different original classes. Hence the good-state union lies in a proper subspace of W and has probability at most1/2. Thus

    q<=3 implies p>=1/2.                                       (4)

This bound is sharp within that range: the two-class partition c(a,b)=b has only the empty and full crossing supports, each of probability1/2. The full support is non-affine and the empty support is affine-contained. It is an actual target partition: in rank r its four state maxima are0,2^(r-1),2^r-1,2^r-1. Thus A4=19/2 and every A3=9/2<81/16. This also refutes any proposed universal probability bound strictly exceeding1/2. It does not refute3/8.

For reference, q<=4 forces a parallel pair with fifteen edges. Indeed a component with rank q_i has q_i+1 vertices and at most q_i(q_i+1)/2 distinct simple edges; summing is at most q(q+1)/2<=10. Consequently q=4 always has at least the bound p>=1/4 above.

## IW4-3: cycle-space probability criterion

Let r_H be the incidence rank of the seven actual edges in H, with all global vertices retained, including locally isolated ones. The affine-good event U_z requires e to be constant on every component of G[H_z], so

    Pr(U_z)=2^-r_Hz.                                          (5)

Let beta=15-q be the total graphic cycle-space dimension. A graphic even-edge set Z is a subset having even degree at every vertex, including unions of cycles and parallel two-edge cycles. Let r_F(Z) be the binary rank of its actual distinct nonzero frequency vectors. The cycle dimension of G[H] is beta_H=7-r_H. Counting its2^beta_H even-edge subsets, and then double-counting all global even-edge subsets according to the hyperplanes containing their frequencies, gives the exact identity

    sum_H 2^-r_H
      = [15 + sum_(nonempty graphic even-edge sets Z)
                    (2^(4-r_F(Z))-1)] /128.                   (6)

Every nonempty even-edge set has at least two edges because there are no loops. Their frequency labels are distinct and nonzero, so r_F(Z)>=2. There are2^beta-1 nonempty even-edge sets. Therefore

    sum_H 2^-r_H <= (12+3*2^beta)/128.                         (7)

The common zero cut belongs to all fifteen U_z and has probability2^-q. In the union bound its contribution is counted fifteen times instead of once. Subtracting this guaranteed overcount is valid even if further intersections occur. Thus a slightly sharper explicit result is

    p >= max(0, 1-(12+3*2^(15-q))/128 +14*2^-q).               (8)

One may also retain the exact right side of (6) instead of its rank-only bound. All counts concern original graph edges and the actual shared-state quotient. There is no independence claim between planes.

For a simpler conservative instance, q>=11 implies beta<=4 and sum_H2^-r_H<=15/32. Thus p>=17/32 and E Delta>=17/64. The positive zero-cut correction in (8) is not needed for this instance.

## Exact target implications and unclosed gap

For every none-sharp target partition, explicitly invoke the admitted external rank-three gap theorem A3<=161/32 from BASELINE_PROVED_P0001.md, and define

    D=sum_H(161/32-A3(pi|H))>=0.

The shared-state incidence identity is

    D+E Delta=2415/32-7A4.

Hence each of the following is a proved sufficient condition for A4<=171/16, using only the indicated paper support bound:

| Structural hypothesis | Lower bound for E Delta | Sufficient deficit |
|---|---:|---:|
| Every all-separated graph | 3/32 | D>=9/16 |
| A parallel edge pair | 1/8 | D>=17/32 |
| q<=3 | 1/4 | D>=13/32 |
| q>=11 | 17/64 | D>=25/64 |

The stronger exact graph criterion is obtained by taking p at least the maximum of IW4-1, the applicable parallel/small-rank bounds, and (8) or its exact cycle-space version, then requiring D+p_lower/2>=21/32. These alternative probability bounds are maximized, not added. The same support events may overlap, so adding them would be unjustified.

The unresolved global region after the universal certificate is D<9/16; additional graph criteria cover some of it but do not exclude all of it. The precise residual for a chosen proved lower bound p_lower is

    max(0,21/32-D-p_lower/2).

No theorem here forces this residual to vanish. In particular, the auxiliary uniform p>=3/8 is still open, and its proof alone would leave all D<15/32 requiring further input. No inference that every local score is at most5 has been made. The exact fixed statement's target is neither proved nor refuted.

## Supplied paired-loss-one obstruction: complete direct reconstruction

This section verifies root's same-family ROOT_PAIRED_LOSS_ONE_v1.md and adds its exact averaged scores; it is not an independent-wave result. Let Q={8,...,15}, K=Q union{1}, and E={2,3,4,5,6,7}. Use three classes0,1,2, with ordered endpoints(0,2) on K and(0,1) on E. All fifteen pairs are separated. Each local partition has at most three classes, whereas each literal sharp template has at least four, so all restrictions are nonsharp.

For e=(0,0,1), the nonconstant character sum is

    W(x)=8(-1)^x4 1_(x1=x2=x3=0)+(-1)^x1.

Its extrema are9 and-7. On H8 the character range is2. On any other H, Q intersect H is an affine four-set u+L, where L=H intersect H8 has dimension two. Its character sum is4 chi_u on L-perp and0 elsewhere, with both signs attained. If1 belongs to H, it belongs to L and chi1 is identically one on L-perp; the extrema after adding chi1 are5,-3. Otherwise the extrema are4,-4. Every such local character range is8. Selected-score ranges are half the character ranges, so

    Delta(e)+Delta(1-e)=1+14*4-7*8=1.

The support K has nine frequencies and is non-affine-contained. Directly, Delta(e)=0 and Delta(1-e)=1, as in the root note. This proves the one-unit paired coefficient is sharp at an admissible complementary pair. It does not bound its full expectation sharply.

For full score reconstruction, order states by mask e0+2e1+4e2. All global and local maxima are:

| State mask | Global | H8 | Other H containing1 (six planes) | H not containing1 (eight planes) |
|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 |
| 1 | 8 | 4 | 4 | 4 |
| 2 | 6 | 6 | 2 | 3 |
| 3 | 14 | 7 | 6 | 7 |
| 4 | 9 | 1 | 5 | 4 |
| 5 | 13 | 5 | 7 | 6 |
| 6 | 15 | 7 | 7 | 7 |
| 7 | 15 | 7 | 7 | 7 |

Here masks1 and6 choose all b=0 or all b=1 terms, with maxima8 and15 globally and4 and7 locally. Masks2 and4 choose only the b=1 terms in E or K. Their complementary masks5 and3 are obtained by subtracting the corresponding minima from15 globally or7 locally. For E globally, its character sum is8*1_(x1=x2=x3=0)-1-chi1, with extrema6,-2; its selected-score extrema are6,2. For K the selected extrema are9,1. In H8, E has selected extrema6,2 and K has1,0. In the six other planes containing1, E consists of two independent frequencies with extrema2,0, while K has extrema5,1. In the eight remaining planes, E is the three nonzero elements of L with extrema3,1 and K is an affine four-set with extrema4,0. These formulas derive every table entry using all rows; no executable calculation is used.

The column sums are80,37,38,38. Consequently

    A4=10, A3(H8)=37/8, A3(H)=19/4 for H!=H8,
    D=139/32, E Delta=9/8.

Its four equiprobable cut supports are empty,K,E,and all fifteen frequencies. The last three are non-affine: K has nine elements, E contains triangle{2,4,6}, and the full support has fifteen. Thus p=3/4. This literal partition is well below the target score and far above the critical deficit range. It refutes only the stronger statewise paired assertion, not a probability threshold or S-0001. No minimality claim is made.

## Decisive next test

The new quantitative mechanism is the proved universal event lower bound3/16, with stronger parallel-edge and rank refinements. Its limitation is exact: to continue toward the full target, prove additional loss or stronger local deficit control in D<9/16, especially where none of the graph refinements reaches21/32 jointly with D.

One bounded falsifiable next question is whether every actual fifteen-frequency class graph has p>=3/8. A counterexample must specify all fifteen endpoint pairs and count the affine-good original cut states exactly; it would refute that auxiliary assertion only. A proof must use more than the two forest-triangle events above. Even a successful proof would then need a further argument for D<15/32, or sharper paired loss on a suitably quantified class of states. The root obstruction rules out replacing the one-unit bound by four uniformly.

No additional computation is authorized by this deliverable. Any proposed executable continuation must again have a saved named source, runtime plan, timeout, logs, output/certificate paths, and root preregistration before execution. The present frozen outcome is substantive partial progress, not campaign completion or claim promotion.
