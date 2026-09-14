# INCIDENCE W4 v2 — the remaining probability configurations

Immutable supplementary version; SEARCH_DELIVERABLE_W4_v1.md is preserved. This is the same matured-family assignment, with no new independent-wave credit. All new claims are **self-audited only**. No computation, cross-family audit, proof-blind reconstruction, or claim promotion has occurred. The exact target S-0001 remains unresolved.

## Result and precise remaining family

Let m be the number of distinct unordered class edges among the fifteen labelled frequency edges, q the binary graphic cut rank, and p the probability that the actual original class cut is contained in no affine eight-set Q_z. This supplement proves

    p>=3/8 whenever m<=13, or q<=5, or q>=10.                    (IW4-4)

The remaining configurations for this auxiliary probability threshold are therefore exactly confined to

    m in {14,15}, q in {6,7,8,9}.                              (9)

No assertion that a violating configuration exists in (9) is made. With m=15 the graph is simple. With m=14 it has exactly one doubled edge and every other edge is simple. All fifteen frequency labels and all original class identities are retained throughout.

Two stronger subsidiary results are proved: every simple K6 labeling has p>=1/2; and m>=14 with q>=10 has p>=25/64. Under the admitted local rank-three gap theorem, IW4-4 proves the target whenever D>=15/32 in its stated structural family. The exact target still requires smaller-deficit control, even if the remaining probability cases are ultimately resolved.

## Input and execution manifest

The supplementary input amendment is ROOT_PARALLEL_PROBABILITY_v1.md, expressly authorized by root and read first in this continuation. INPUT_MANIFEST_W4_SUPPLEMENT_v1.md and WORKING_PROOF_W4_SUPPLEMENT_v1.md were saved immediately, with substantive proof extensions before this freeze. The prior W4 exact allowlist, including root's explicitly authorized paired-loss-one note and personally created W4 artifacts, remains unchanged otherwise. No other route, root record, candidate, audit, archive, public source, or child agent was read or used.

The new root lemma has been reconstructed below and sharpened by an additional argument. Its same-family status is preserved. No mathematical executable, inline program, compile, empirical search, or verification run occurred in this continuation. The previously denied paired-loss-four test remains unexecuted; this supplement creates no new execution request.

## Normalization and target coupling

For each actual class edge u={i,j}, write u(e)=e_i+e_j in F2 for its crossing functional. Distinct unordered edges give distinct nonzero linear forms. Component-constant assignments form the common kernel, so the quotient state space has dimension q=C-kappa and is uniform. Each of its cut states has probability2^-q; no independent local-state law is introduced.

Any all-crossing frequency triangle {a,b,a+b} is bad: three dot products equal to one cannot have xor zero. More generally, affine containment is equivalent to consistency of a dot z=1 for all active frequencies. Inconsistency is equivalent to an odd zero-xor subset, but only explicit frequency triangles and odd zero-xor stars are needed below.

The previous version reconstructed, from the actual shared original bits,

    E Delta>=p/2.

For completeness, complementing all class bits changes global scores to15 minus themselves and local scores to7 minus themselves, so the paired loss is sum of local ranges minus seven global ranges. If active support is non-affine, maximum/minimum global rows have nonzero difference z and the active support meets H_z. Its local endpoint difference is zero, but its nonconstant integer score has range at least one. All other local ranges dominate their endpoint differences, whose sum is seven global ranges. The paired loss is therefore at least one, and complement averaging gives the displayed inequality. Root's exact paired-loss-one example prohibits increasing that coefficient uniformly.

For none-sharp partitions, explicitly use the admitted external rank-three theorem A3<=161/32 and set D=sum_H(161/32-A3). Sevenfold incidence yields

    D+E Delta=2415/32-7A4.

Accordingly p>=3/8 is sufficient with D>=15/32. No local ceiling5 is assumed or inferred.

## IW4-5: at most thirteen distinct class edges

The first part reconstructs ROOT_PARALLEL_PROBABILITY_v1.md. Suppose frequencies a,b label the same edge form u, and let v be the edge form at a+b. If v=u, the triangle is all crossing whenever u=1 and p>=1/2. Otherwise u,v are independent linear forms and

    E_(u,v)={e:u(e)=v(e)=1}

has probability1/4 and is a bad event.

Two such affine codimension-two events are equal only when their unordered form-pairs agree. The only nonzero linear forms identically one on E_(u,v) are u and v: a constant form on that affine space must lie in span{u,v}, and the third nonzero element u+v is zero there. Distinct events have intersection probability at most1/8, or zero, and hence union probability at least3/8.

Assume p<3/8. Every parallel pair must consequently yield the same unordered pair {u,v} of distinct edge forms. Only u or v can then be repeated. Neither can occur at three distinct frequencies: if a,b,c all label u, their three distinct pairwise sums a+b,a+c,b+c all label v and themselves form an all-v frequency triangle, giving p>=1/2. Thus each repeated edge has multiplicity exactly two.

Here is the strengthening beyond the root note. Both u and v cannot be doubled. If their disjoint frequency pairs are {a,b} and {c,d}, the common-event requirement forces

    a+b in {c,d}, and c+d in {a,b}.

Rename c,d so that c=a+b. If c+d=a, then d=b; if c+d=b, then d=a. Either contradicts the disjointness of the two frequency pairs. Therefore p<3/8 permits at most one doubled edge, and requires at least fourteen distinct class edges.

Taking the contrapositive proves

    m<=13 implies p>=3/8.                                     (10)

The same argument shows that three copies of any edge or two distinct repeated edges already force p>=3/8. Arbitrary disconnected components and all other frequencies are allowed.

## IW4-6: every graph of cut rank at most five

For a component of cut rank r, the number of distinct edges is at most r(r+1)/2. Summing over components gives m<=q(q+1)/2. Thus q<=4 implies m<=10 and is covered by (10).

If q=5 and m>=14, there can be only one component: a split into positive component ranks has at most4*5/2+1=11 distinct edges. Since every class is nonempty, there are no globally isolated vertices. The graph is therefore connected on six vertices. If m=15 it is K6; if m=14 it is K6 with one edge missing and another doubled. Cases m<=13 are already covered by (10).

### Arbitrary simple K6 frequency labeling

There are32 equiprobable cuts modulo complement: the empty cut, six singleton cuts, fifteen pair cuts, and ten balanced three-versus-three cuts. Every balanced cut has nine edges and is bad. Every pair cut has eight edges.

Represent cut supports as binary words on the actual fifteen frequency coordinates. The words

    S={ (a dot z)_(a!=0) : z in F2^4 }

form a four-dimensional linear space; its fifteen nonzero words have weight eight and are the Q_z. The even-cardinality vertex states of K6, modulo global complementation, give another four-dimensional subspace B. Its fifteen nonzero words are exactly the pair cuts. An eight-edge pair cut is affine-contained precisely when its word belongs to S. Thus its good members are exactly the nonzero vectors of B intersect S.

If B intersect S has dimension at most three, at most seven pair cuts are good. At least eight pair cuts and all ten balanced cuts are bad, giving p>=18/32>1/2.

Otherwise B=S. In this case the five frequency labels at every vertex sum to zero. To verify this, fix a vertex i and any z. The word Q_z comes from an even-cardinality vertex state e, so

    (sum_(j!=i) a_ij) dot z
        = sum_(j!=i)(e_i+e_j)
        = 4e_i+sum_j e_j=0 in F2.

Since this holds for all z, the frequency sum is zero. A five-element zero-xor set cannot be affine-contained: all five dot products would be one and would sum to one. Thus all six singleton cuts are bad, as are the ten balanced cuts. Hence p=16/32 in this case. We have proved

    G=K6, with any bijective frequency labeling, implies p>=1/2. (11)

This proof does not assume the special vertex-vector labeling of earlier waves. It covers every bijection of the fifteen frequencies onto K6's edges.

### One missing edge and one doubled edge

Let u be the doubled edge and w the missing edge. For a vertex cut S its size is the K6 cut size plus u(S)-w(S). Among the fifteen pair cuts, exactly four have u=1,w=0; these have size nine and are bad.

If u,w are disjoint, name them u=12,w=34. Among the ten balanced cuts, exactly two have u=0,w=1: taking vertices1,2 on the zero side, vertices3,4 must be opposite and vertices5,6 both on the one side. The two choices give exactly two cuts modulo complement. Every other balanced cut has size at least nine. Thus eight balanced cuts plus four pair cuts are bad, proving p>=12/32=3/8. The four pair cuts here are {1,5},{1,6},{2,5},{2,6}.

If u,w meet, name them u=12,w=13. Exactly three balanced cuts have u=0,w=1: fix e1=e2=0,e3=1, and choose two of vertices4,5,6 on the one side. The other seven balanced cuts are bad. The four bad pair cuts are {1,3},{2,4},{2,5},{2,6}. This gives eleven bad cuts so far.

Let a,b be the frequencies on u, and let t be the edge at frequency a+b. The event u=t=1 is bad. Consider the following six additional cuts:

    {1}, {2}, {1,4}, {1,5}, {1,6}, {2,3}.                     (12)

Every one has u=1, and none was counted among those eleven cuts. The first two are singleton cuts; the last four have u=w=1 and size eight. These six state vectors detect every nonzero edge form t. Indeed their span contains the single-vertex vectors e1,e2, then e4,e5,e6 by adding e1 to the next three, and e3 by adding e2 to the last. A nonzero edge form cannot vanish on their full span. At least one cut in (12) therefore has t=1 and is an additional bad cut. This gives the twelfth cut and proves p>=3/8.

All probabilities here are counts of the actual32 equiprobable cut states of the connected six-class graph. Endpoint orientations never enter. Combining these cases proves

    q<=5 implies p>=3/8.                                     (13)

The earlier p>=1/2 for q<=3 is retained as a stronger bound in that smaller range.

## IW4-7: cut rank at least ten

If m<=13, (10) already applies. Suppose m>=14. Every edge then has multiplicity at most two. Put beta=15-q for the graphic cycle-space dimension. Let N2 and N3 count nonempty graphic even-edge subsets whose actual frequency spans have dimensions two and three.

For each H the local graph has exactly seven edges and cycle dimension7-r_H. Double-counting its even-edge subsets gives the exact identity proved in v1,

    sum_H 2^-r_H=(15+3N2+N3)/128.                             (14)

A rank-two nonempty even-edge subset has frequencies within a three-point projective line. It must be either a parallel pair, or a graph triangle whose three frequencies xor to zero. There are no single-edge even subsets because there are no loops.

These N2 cycle vectors form a sum-free subset of the binary cycle space: the sum of two distinct members is never another member. For two parallel pairs, multiplicity at most two makes their frequency supports disjoint, leaving four edges in their symmetric difference. For two zero-xor frequency triangles, distinct frequency triangles share at most one frequency, leaving at least four edges. Neither result can have frequency rank two. For a parallel pair and a triangle, they cannot share both pair frequencies because a graph triangle cannot contain a parallel pair. With no intersection their sum has five edges. With one intersection it has three frequencies whose xor equals the nonzero xor of the parallel pair, so its frequency rank is three, not two. This exhausts all cases.

A sum-free subset A of a binary vector space of dimension beta has size at most2^(beta-1): for any a in A the translates A and a+A are disjoint and have equal size. If A is empty the same bound is immediate; beta=0 is handled separately. Consequently, for beta>=1,

    N2<=2^(beta-1), and N2+N3<=2^beta-1,
    3N2+N3 <=2^(beta+1)-1.

When q>=10, beta<=5, so 3N2+N3<=63. If beta=0, both counts are zero and the same final bound holds. Equation(14) gives sum_H2^-r_H<=78/128=39/64. Each event D_e subset Q_z has probability2^-r_Hz, because the original state must be constant on every component of that seven-edge subgraph. The union bound therefore gives

    m>=14 and q>=10 imply p>=25/64>3/8.                      (15)

The shared-zero-cut correction from v1 can strengthen this numerical bound but is unnecessary. Combining (15) with (10) proves p>=3/8 for all q>=10, without a hidden condition on class count, connectedness, or parallel edges.

## Target coverage and limitations

The new sufficient conditions, using the exact paired bound p/2, are:

| Graph hypothesis | Proved p bound | Sufficient D for A4<=171/16 |
|---|---:|---:|
| m<=13, or q<=5, or q>=10 | 3/8 | 15/32 |
| Simple K6 | 1/2 | 13/32 |
| m>=14 and q>=10 | 25/64 | 59/128 |

Earlier v1 bounds remain valid and can be maximized with these. They are not added, because the underlying bad events can overlap. In particular, the universal v1 bound p>=3/16 still covers D>=9/16 even in the unhandled structural family(9).

Two different gaps must remain explicit. First, the auxiliary p>=3/8 assertion is unproved in(9). Second, even if that assertion were universal, the target would still require a further justified contribution when D<15/32. The exact residual after a proved probability lower bound p_lower is max(0,21/32-D-p_lower/2). Merely asserting that residual vanishes would restate the missing argument. No local score ceiling5 or structural classification of small-D partitions is supplied here.

The K6 probability theorem concerns every labeling, but it does not silently confer nonsharpness on every orientation or labeling. The graph-only probability bound needs no such hypothesis. Whenever it is coupled to D and the target, nonsharpness must be established separately as required by S-0001. This avoids importing the earlier special K6 family's catalog proof into an enlarged family.

## Decisive next test and status

A new probability investigation can now be restricted exactly to fourteen or fifteen distinct edges, graphic cut ranks six through nine, with fifteen distinct nonzero F2^4 frequency labels. This is a finite, much narrower structural family. An exact counterexample to p>=3/8 must still display every labelled endpoint pair and count the good original cut states; success on samples does not prove universal coverage. A proof may instead exploit additional incidence between the forest-triangle events or sharpen the cycle-space count in this remaining rank range.

For the original target, a more decisive continuation would combine such support information with an independently proved local-deficit lower bound in D<15/32. The present paper results neither produce a target counterexample nor rule out that regime.

This frozen supplement records substantive analytic progress only. No smallest probability counterexample is known, no obstruction to the target is established, no executable run is authorized, and no claim is promoted. Cross-family review remains outstanding.
