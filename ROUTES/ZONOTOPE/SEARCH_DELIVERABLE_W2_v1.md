# ZONOTOPE second-wave bounded deliverable — Z-W2-0001-v1

Assignment: ZONOTOPE-W2-0001. Fixed statement: S-0001. Status: **self-audited** for the new lemmas and explicit construction below. No verifier-backed, promoted, or independent-audit status is claimed. This is an immutable bounded deliverable; later edits require a new version.

## Exact result and remaining campaign gap

**Theorem Z4. Every all-separated rank-four partition into exactly four nonempty classes satisfies A_4 <= 171/16.** No local nonsharpness hypothesis is needed.

The proof supplies a simultaneous singleton-range bound of 28, then rules out the sole remaining equality configuration by incompatible endpoint orientations across the three balanced cuts. Together with W1, this handles every class count C<=4. It does not resolve S-0001 for C>=5, establish a matching target-score partition, or prove the infinite-game conclusion.

A fully specified five-class construction below has singleton half-ranges summing to 30. Thus simply extending the new singleton bound 28 fails at the smallest class count beyond the theorem. A separate proved structural lemma gives concrete pair-cut constraints at this five-class boundary, providing a next mechanism instead of assuming the target-equivalent average bound.

## 1. Definitions and exact averaging

For each class i, let

    B_(i,a) = 1_{(a,0) in i} - 1_{(a,1) in i},
    q_i(x) = sum_(a != 0) B_(i,a) chi_a(x),
    chi_a(x) = (-1)^(a dot x),
    Q_S = sum_(i in S) q_i,
    r(S) = [max Q_S - min Q_S]/2.

Every frequency is one oriented class edge with distinct endpoints. Its two nonzero B entries are +1 and -1. All fifteen labelled frequency edges, including parallel class edges, are retained. The sum of all q_i is zero.

The W1 normalization and complementary-sign pairing, whose full derivations appear in the allowed W1 deliverables, give

    A_4 = 15/2 + (1/4) E max_x sum_i epsilon_i q_i(x),
    E max_x sum_i epsilon_i q_i(x)
        = 2^(2-C) sum_(S in R) r(S),                 (1)

where the epsilon_i are the original independent fair class signs and R contains one representative of every complementary subset pair. This is exact product-law averaging, with all sixteen rows present; it makes no independence assertion about cuts or restrictions.

For any nonzero row difference z,

    [Q_S(x)-Q_S(x+z)]/2
        = sum_(a dot z=1) B_(S,a) chi_a(x),          (2)

where B_(S,a) is 0 or +/-1. The set A_z={a:a dot z=1} has eight elements, so r(S)<=8. Formula (2) also shows that every half-range is an integer.

For C=4 choose the four singleton and three balanced cuts. With r_i=r({i}),

    A_4 = 15/2 + [sum_i r_i + r_12+r_13+r_14]/16.  (3)

The required seven-cut sum is therefore at most 51.

## 2. New simultaneous singleton lemma

**Lemma Z4-S. For every such four-class partition, sum_i r_i <=28. If equality holds, maximizing singleton row differences z_1,...,z_4 have rank three and their only nonzero linear relation is z_1+z_2+z_3+z_4=0.**

Choose rows x_i and x_i+z_i attaining the positive range of q_i, in this order. Each q_i is nonconstant: its class is nonempty, its nonzero Fourier support consists exactly of its incident edges, and its coefficients there are +/-1. Thus z_i is nonzero. Put

    h_i(a)=1_{a dot z_i=1} chi_a(x_i).

The contribution of an edge with ordered endpoints i,j to sum_i r_i is h_i(a)-h_j(a), or its negative if the orientation is reversed. Let t(a) count the ones in

    p(a)=(a dot z_1,...,a dot z_4).

An edge contribution is at most min(2,t(a)). This uses only its two distinct endpoints and the common orientation of the two contributions. Consequently

    sum_i r_i <= sum_(a != 0) min(2,t(a)).          (4)

Let the linear image D={p(a):a in F_2^4} have dimension rho, and let n_1 be the number of weight-one words in D. Every word has 2^(4-rho) preimages. The zero word contributes zero, weight-one words contribute one, and all other words contribute two. The zero frequency may be included in this count because its contribution is zero. Thus the right side of (4) equals

    32 - 2^(5-rho) - 2^(4-rho) n_1.               (5)

If rho<=2 this is at most24. If rho=4, D is all four-bit words, n_1=4, and (5) is26. If rho=3, D is the hyperplane v dot p=0 for a unique nonzero v. It has n_1=4-weight(v), so (5) is28-2n_1<=28. Equality in the bound28 requires v=1111, proving the stated rank and relation. In particular every three of the four z_i are independent, and the z_i are distinct.

## 3. Equality forces a specific support and orientation pattern

Assume sum_i r_i=28. By Lemma Z4-S, p maps onto the even-weight four-bit code D with a one-dimensional kernel {0,a_0}. Let Z=span(z_1,...,z_4), so Z is the row-space hyperplane a_0^perp.

Every nonzero even pattern has weight two or four and hence contributes the upper bound2 in (4). There are fourteen such nonzero frequencies, two over each of the seven nonzero patterns. Equality means every one of these fourteen edge contributions attains2. The frequency a_0 contributes zero.

For a weight-two pattern e_i+e_j, only h_i and h_j are nonzero. Both frequencies above this pattern must therefore have edge endpoints exactly i,j. The individual singleton contributions must both be +1, giving

    B_(i,a) chi_a(x_i)=1,
    B_(j,a) chi_a(x_j)=1,
    a dot(x_i+x_j)=1.                             (6)

The two frequencies differ by a_0. Subtracting their last equations shows a_0 dot(x_i+x_j)=0 for every class pair. Define x'_i=x_i+x_1. All x'_i then belong to Z. Since the kernel of p is orthogonal to Z, the formula

    f_i(p(a))=a dot x'_i                           (7)

defines a linear functional f_i on D. Equation (6) becomes

    f_i(e_i+e_j)+f_j(e_i+e_j)=1                    (8)

for every distinct i,j. Define the four orientation invariants s_i=f_i(1111).

This definition does not change any original class or bit. The common x_1 is used only to define well-defined linear coordinates on D.

## 4. Balanced saturation is incompatible across all three cuts

**Lemma Z4-O. If sum_i r_i=28 and r({i,j})=8, with complementary pair {k,l}, then s_i+s_j=s_k+s_l=1.**

Choose a maximizing row pair u,u+w for Q_{i,j}. Equality r({i,j})=8 in (2) requires every a in A_w to have a crossing edge and to contribute+1.

The four frequencies lying over e_i+e_j and e_k+e_l have noncrossing endpoints by Section3. Thus all four must lie in w^perp. They span a three-dimensional frequency subspace: their span contains a_0 and maps onto the two-dimensional span of the two distinct patterns. Its annihilator has a single nonzero row vector. That vector is z_i+z_j, because it evaluates on p(a) as p_i+p_j and vanishes on both forbidden patterns. Therefore

    w=z_i+z_j.                                   (9)

The eight frequencies in A_w are exactly those over the four cross patterns e_i+e_k, e_i+e_l, e_j+e_k, e_j+e_l. For a cross pattern incident to i, the cut coefficient is B_(i,a). Its singleton and balanced saturation equations imply

    a dot(u+x_i)=0.                               (10)

Both preimages of this pattern satisfy (10), so a_0 dot(u+x_i)=0. Since x'_i lies in Z, u'=u+x_1 also lies in Z. Hence g(p(a))=a dot u' is a well-defined linear functional on D. Equation (10) says g=f_i on the two cross patterns incident to i, and g=f_j on those incident to j.

The four cross patterns sum to zero. Applying the linear g and substituting these four values gives

    0=f_i(e_i+e_k)+f_i(e_i+e_l)
        +f_j(e_j+e_k)+f_j(e_j+e_l)
     =f_i(e_k+e_l)+f_j(e_k+e_l).                  (11)

Adding (8) for i,j gives

    s_i+s_j=1.                                   (12)

For the complementary pair k,l, use the maximizing pair u+w,u for Q_{k,l}=-Q_{i,j}. The identical argument gives s_k+s_l=1, proving the lemma.

To finish Theorem Z4, (3), Lemma Z4-S, and r<=8 bound the seven-cut sum by52. If it were52, the singleton sum would be28 and all three balanced cuts would have half-range8. Lemma Z4-O would then imply s_i+s_j=1 for every class pair. Already the three equations for pairs12,13,23 contradict one another: their sum in F_2 has left side0 and right side1. Thus equality52 is impossible. The cut sum is an integer, so it is at most51. Equation (3) proves A_4<=171/16.

## 5. Exact smallest-class obstruction to extending the singleton bound

The assertion sum_i r_i<=28 fails for five classes even though it holds for four. Here is a complete construction requiring no computation.

Use frequency space

    E={p in F_2^5: sum_i p_i=0}

and row space F_2^5/<11111>, with the natural dot-product pairing. These are dual four-dimensional spaces. For a literal identification with S-0001, map frequency a=(a_0,a_1,a_2,a_3) to p=(a_0,a_1,a_2,a_3,a_0+a_1+a_2+a_3). Class indices are i in Z/5Z. The fifteen nonzero frequencies consist of ten weight-two vectors e_i+e_j and five weight-four vectors p_k=11111+e_k.

For p=e_i+e_j, assign endpoints i,j and put (p,0) in class i exactly when j-i mod5 belongs to {3,4}; otherwise put (p,0) in class j. The other endpoint gets (p,1). This is independent of the unordered pair's presentation because reversing i,j exchanges {1,2} with {3,4}.

For p_k, assign the ordered endpoints

    class(p_k,0)=k+1,  class(p_k,1)=k-1.           (13)

All endpoints are distinct. Each class has degree six: four weight-two edges and two weight-four edges. Put

    z_i=[e_i],  x_i=[e_(i+1)+e_(i+2)].

For every incident weight-two frequency p, p dot z_i=1 and the definition of the b=0 endpoint gives B_(i,p)=chi_p(x_i). For a weight-four incident frequency there are two cases. If i=k+1 then k=i-1, p_k dot x_i=0, and B_(i,p_k)=+1. If i=k-1 then k=i+1, p_k dot x_i=1, and B_(i,p_k)=-1. Also p_k dot z_i=1 in both cases. Therefore

    [q_i(x_i)-q_i(x_i+z_i)]/2=6.

The degree bound gives r_i<=6, so r_i=6 for every i and sum_i r_i=30.

This is an exact obstruction to the proposed universal extension of Lemma Z4-S, not a refutation of S-0001. Its sharp-restriction status and full score are not claimed or needed. C=5 is minimal for this auxiliary obstruction among all-separated rank-four partitions: this deliverable proves the bound for C=4, and W1 proves each singleton half-range<=8 and therefore total<=24 for C<=3. No minimality in dimension, edge number, or among target counterexamples is asserted.

## 6. A proved mechanism for the next five-class boundary

At C=5, complementary-pair representatives are five singleton cuts and ten pair cuts, so (1) gives

    A_4=15/2 + [sum_i r_i + sum_(i<j) r_ij]/32.   (14)

The target requires the displayed numerator to be<=102. The separate bounds singleton sum<=30 and pair ranges<=8 give110. Extending Lemma Z4-S cannot supply the needed loss because Section5 saturates30.

The following structural result is a new proved constraint, although it does not yet supply the full deficit.

**Lemma Z5-P. Suppose a five-class partition has sum_i r_i=30. After identifying its maximizing-difference image with the even-weight five-bit code, every weight-two frequency e_i+e_j has endpoints i,j. If r_ij=8, its maximizing row difference is z_i+z_j; the edge at p_i=11111+e_i must be incident to j, and the edge at p_j must be incident to i. Consequently the graph of pairs ij with r_ij=8 has maximum degree two. In addition, its singleton orientations define coefficients c_ij with c_ii=0 and c_ij+c_ji=1, and every saturated pair satisfies that c_ik+c_jk is constant over k outside {i,j}.**

Proof. Apply the argument of (4) to five maximizing singleton differences. The maximum contribution remains two per nonzero frequency. Equality30 requires rank four, since a lower-rank map has a nonzero kernel frequency contributing zero. Its four-dimensional image in F_2^5 must have no weight-one word; otherwise that frequency contributes at most one. A codimension-one subspace has no weight-one word exactly when its defining equation uses all five coordinates. The image is thus the even-weight code, and the map is an isomorphism. Weight-two frequencies force their two endpoints as in Section3.

For pair cut ij, the forbidden weight-two frequencies are e_i+e_j and the three edges within the complementary three classes. They span dimension three: the latter triangle spans dimension two on disjoint coordinates, and e_i+e_j adds one dimension. If r_ij=8, its maximizing difference must annihilate these four frequencies, so its unique nonzero value is z_i+z_j. Its active frequency set consists exactly of six cross weight-two frequencies and p_i,p_j. Both weight-four frequencies must therefore cross the pair cut. Since p_i has zero singleton difference at class i, singleton equality prevents its edge from using i. To cross {i,j}, it must use j. This proves the incidence statements. For each fixed i, the edge at p_i has only two endpoints among the other four classes, so at most two pairs ij can saturate.

Represent each row x_i by c_i in F_2^5/<11111>, choosing its unique representative with c_ii=0. At frequency e_i+e_j, singleton saturation gives c_ij+c_ji=1. Thus the off-diagonal entries describe a tournament orientation. Let a maximizing row for Q_{ij} have coefficient representative d. Saturation on every cross frequency e_i+e_k gives d_i+d_k=c_ik; saturation on e_j+e_k gives d_j+d_k=c_jk. Adding them gives c_ik+c_jk=d_i+d_j, independent of k. This proves all claims.

## 7. Exact gap and decisive next test

The nonbipartite four-class boundary requested in the W2 brief is completely handled by Theorem Z4. No assumption about merge monotonicity or a restriction's independent randomness is used.

The smallest unresolved class count is now five. The precise next bounded test is: for five-class partitions with singleton sum30, do the tournament equations, the five weight-four edge choices, and the pair-cut row differences force sum_(i<j) r_ij<=72? A proof would close this extremal singleton boundary. A fully specified admissible construction with pair sum>72 would refute that proposed strengthening; it would not automatically refute S-0001 without all fifteen nonsharp checks. The singleton-deficit cases and C>=6 would still remain even after a positive result.

This test has an explicit finite parametrization rather than an unproved reduction. There are 2^10 tournament orientations. At each p_i, singleton saturation requires opposite singleton signs at its two endpoints among four active classes; there are at most four unordered endpoint choices. Thus at most 2^10*4^5=1,048,576 parametrized configurations need be considered for the singleton-saturated boundary, with impossible tournaments discarded. Endpoint orientation is fixed by singleton saturation. This count is a mathematical upper bound, not an executed enumeration or a computational certificate. Any actual run must be separately planned and registered before execution.

No smallest actual target counterexample is known or exhibited. The exact obstruction in Section5 is only to extending the singleton lemma. The structural maximum-degree-two and tournament constraints alone have not yet been shown to deliver the required eight-unit loss from the naive pair sum80.

## 8. Dependencies, checks, and exact manifest

The new proofs use S-0001's definitions, the self-audited W1 normalization/range identities, and elementary character and binary-linear algebra fully displayed here. They use neither the external rank-three gap theorem nor SRC-CATALOG, SRC-SELECTED, or SRC-SLE14 as proof premises. Their statuses are not raised by the inherited source promotions. The five-class construction is specified under an explicit linear identification and preserves the constant label b.

Checks performed on paper: all sixteen rows and original class bits retained; arbitrary class-edge multiplicities and disconnected graphs allowed; all oriented contributions retain their common endpoint sign; zero frequency contributes zero in the linear-code counts and is excluded from the partition; complement cuts use reversed maximizing row pairs; the only contradiction assumption is equality in already-proved numerical bounds; integrality is proved from the row-difference formula; no orbit enumeration or unproved merge transformation appears.

Actual external mathematical inputs read:

1. STATEMENT.md — S-0001.
2. ROUTES/ZONOTOPE/SEARCH_BRIEF_W2_v1.md — ZONOTOPE-W2-0001.
3. ROUTES/ZONOTOPE/BASELINE_AUDIT_AC0001.md — AC-0001.
4. ROUTES/ZONOTOPE/BASELINE_FAILED_F0001.md — F-0001.
5. ROUTES/ZONOTOPE/BASELINE_PROVED_P0001.md — P-0001.
6. ROUTES/ZONOTOPE/KILL_BRIEF_v1.md — KB-0001.
7. ROUTES/ZONOTOPE/KILL_DELIVERABLE_v1.md — Z-KILL-0001-v1, self-audited; combined tool display partly truncated.
8. ROUTES/ZONOTOPE/SEARCH_DELIVERABLE_W1R2_v1.md — Z-W1R2-0001-v1, self-audited; combined tool display partly truncated.
9. ROUTES/ZONOTOPE/SEARCH_DELIVERABLE_W1R2_v2.md — Z-W1R2-0001-v2, self-audited.

Own outputs created in W2: INPUT_MANIFEST_W2_v1.md; WORKING_W2_v1.md (updated with early saved proofs); this SEARCH_DELIVERABLE_W2_v1.md. No own file was read back through a tool before this version was frozen.

No other mathematical files, newly appearing root-authored route artifacts, current registry/audit/proved/failed files, other agent conversations, source archives, public sources, or sibling routes were read. No subagents, executable mathematical computations, enumerations, numerical experiments, or solver runs were used. The only tools used read the exact allowlist, write these documents, and send progress messages to root. No computation is awaiting registration. No independent or cross-family audit has run.
