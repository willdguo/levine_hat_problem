# ZONOTOPE first-wave bounded deliverable — Z-W1R2-0001-v2

Status: **self-audited** for the explicit results and proofs in this version and v1; no verifier-backed, promoted, or independent-audit claim. The full S-0001 target remains unresolved. This version supplements the immutable `SEARCH_DELIVERABLE_W1R2_v1.md`; it does not alter it. Both versions belong to the same resumed IW1-ZONOTOPE-0001 assignment.

## Exact new results

Every all-separated rank-four partition into exactly four classes whose class graph is bipartite satisfies

    A_4 <= 85/8 = 170/16 < 171/16.                 (B4)

Here the class graph has one vertex per nonempty partition class and one edge for each of the fifteen nonzero frequencies, joining the two endpoint classes. It is a multigraph: parallel edges are retained, and disconnected graphs are permitted. Endpoint orientations are arbitrary.

A separate degree-and-cut certificate below proves the target for further four-class graphs. The exact C=2 and C=3 maxima, including equality constructions valid in all dimensions, were proved in v1. These are bounded special-class results, not a resolution of S-0001.

## 1. Definitions and dependence on v1

Use the original independent class signs epsilon_c, q_c=sum_a B_(c,a)chi_a, F=sum_c epsilon_c q_c, and Q_S=sum_(c in S)q_c. The elementary normalization proved directly from the token definition in v1 is

    A_d=(2^d-1)/2 + (1/4) E max F.                 (1)

The Fourier coefficients beta_(S,a) of Q_S lie in {-1,0,1}. They are nonzero exactly on graph edges crossing the class cut S|S^c. Define

    r(S) = (1/2) range(Q_S),
    A_z = {a !=0: a dot z=1} for z !=0.

If U_S is the support of these coefficients, the row-difference identity from v1 gives

    Q_S(x)-Q_S(y)
       =2 sum_(a in A_(x+y)) beta_(S,a) chi_a(x)

for x !=y. Hence, including the possibility of a zero range,

    r(S) <= max_(z !=0) |U_S intersect A_z|
         <= min(|U_S|,2^(d-1)).                    (2)

This bound uses absolute values of coefficients and so does not constrain endpoint orientations. Also Q_(S^c)=-Q_S, so r(S^c)=r(S).

## 2. Exact cut-range average under the full product law

For any subset S of classes, the sign assignment +1 on S and -1 on S^c gives F=2Q_S because sum_c q_c=0. Its complement gives F=-2Q_S. The sum of their two maxima is

    max(2Q_S)+max(-2Q_S)=2 range(Q_S)=4r(S).

Every one of the 2^C original independent-sign assignments has probability 2^(-C). Let R contain exactly one representative of each complementary pair {S,S^c}; the pair of empty/full subsets has r=0. Therefore

    E max F = 2^(2-C) sum_(S in R) r(S).           (3)

This identity has no independence assertion about graph edges, cut indicators, or different restrictions. It is just an exact pairing of the independent class-sign outcomes. It applies to every class count.

At C=4 choose the four singleton cuts and the three balanced cuts as representatives. Let their half-ranges be r_1,...,r_4 and r_12,r_13,r_14, where the latter stand for the cuts 12|34, 13|24, and 14|23. Then

    E max F = (r_1+r_2+r_3+r_4+r_12+r_13+r_14)/4.  (4)

## 3. A general four-class sufficient certificate

At d=4 write d_c for the degree of class c, including all parallel edges, and k_12,k_13,k_14 for the sizes of the three balanced cuts. Applying (2) to (4) gives

    E max F <= (1/4)[sum_c min(d_c,8)
                          + sum_j min(k_j,8)].    (5)

All fifteen frequency edges have two distinct endpoints, so sum_c d_c=30. Put

    E_deg = sum_c max(d_c-8,0),
    L_bal = sum_j max(8-k_j,0).

The bracket in (5) is exactly

    (30-E_deg)+(24-L_bal)=54-E_deg-L_bal.

Consequently

    E_deg+L_bal >=3  implies  E max F<=51/4
                         and A_4<=171/16.          (6)

For example, any four-class partition with a class degree at least eleven satisfies this certificate. No local sharpness hypothesis is needed for (5) or (6). Failure of (6) does not imply failure of the target: (5) discards the compatibility of the seven maximizing row pairs.

## 4. Joint range lemma for disjoint frequency supports

Let d>=2. Let P(x)=sum_a p_a chi_a(x) and Q(x)=sum_a t_a chi_a(x), where every coefficient belongs to {-1,0,1}, and their nonzero supports U and V are disjoint. Then

    [range(P)+range(Q)]/2 <=3*2^(d-2).             (7)

Proof: if one range is zero, the other is at most 2^d by v1's range bound, so the left side is at most 2^(d-1)<=3*2^(d-2). Otherwise choose row pairs attaining both positive ranges and let their nonzero differences be z and w. The row-difference estimate gives

    range(P)/2 <= |U intersect A_z|,
    range(Q)/2 <= |V intersect A_w|.

Since U and V are disjoint, the sets counted on the right are disjoint subsets of A_z union A_w. If z=w, that union has size2^(d-1). If z!=w, they are linearly independent over F_2. The map a ->(a dot z,a dot w) is surjective onto F_2^2, each fiber has size2^(d-2), and the union A_z union A_w is the union of its three nonzero output fibers. Its size is therefore3*2^(d-2). In either case the sum of the two counts is at most3*2^(d-2), proving (7). The zero frequency belongs to neither A_z nor A_w, so its exclusion changes none of these counts.

The bound is a statement about two sums sharing the fixed Fourier geometry. It neither replaces the independent class-sign law nor introduces independence between supports.

## 5. Proof of the bipartite four-class theorem

Assume the four-vertex class graph is bipartite. Every vertex is incident to an edge because its class is nonempty and the partition is all separated. A bipartition uses both sides and has sizes either1+3 or2+2. Choose any such bipartition; this also covers disconnected graphs.

If the sides have sizes1 and3, every one of the fifteen edges joins the single center to one of the other three vertices. The center degree is15 and the other degrees sum15. Thus

    sum_c min(d_c,8) <=8+15=23.

Each of the three balanced cuts has half-range at most8 by (2). Equation (4) gives E max F <=(23+24)/4=47/4. This is at most25/2, the claimed uniform width bound.

If the sides have sizes2 and2, relabel the classes so the bipartition is {1,3}|{2,4}. Its balanced cut crosses all fifteen frequencies, so r_13<=8. Because there are no edges within either side, the only possible endpoint pairs are12,14,23,34. The support of Q_{1,2} consists of edge types14 and23; the support of Q_{1,4} consists of edge types12 and34. These supports are disjoint and together contain every frequency. Applying (7) in dimension four to these two sums gives

    r_12+r_14 <=12.

For singleton cuts, (2) gives r_c<=d_c; summing yields sum_c r_c<=30. Thus (4) gives

    E max F <=(30+8+12)/4=25/2.

Finally (1) gives A_4<=15/2+(25/2)/4=85/8. This proves (B4) with every original class-sign outcome, arbitrary multiplicities, arbitrary orientations, and every row retained.

Every induced rank-three graph of such a partition remains bipartite and has at most four classes. Among the fixed sharp templates only T0 and T1 have four classes; both are nonbipartite (T0 contains the triangle on classes0,1,2, and T1 contains the triangle on0,1,3). The other templates have at least five classes. Endpoint swaps do not change the underlying class graph, and frequency permutation and class renaming preserve bipartiteness. Hence none of the fifteen restrictions can be sharp. This observation uses the accepted catalog identity but is not needed for the inequality itself.

## 6. Exact gap, smallest obstruction, and next test

This assignment establishes the S-0001 inequality for C<=3, for bipartite C=4 graphs, and for any C=4 graph meeting (6). It does not handle arbitrary nonbipartite four-class graphs with E_deg+L_bal<=2, or arbitrary C>=5. It does not establish a universally monotone merge/split transformation. No full proof or counterexample to S-0001 is claimed.

The smallest unresolved class count for this route is four. An exact obstruction to relying on the separate capacity certificate (5) alone is the four-cycle multigraph with edge multiplicities m_12=m_23=m_34=4 and m_41=3. It is realized by the explicit endpoint list: frequencies1 through4 have endpoints(1,2), 5 through8 have(2,3), 9 through12 have(3,4), and13 through15 have(4,1), using S-0001's low-bit-first labels. Its degrees are7,8,8,7 and its balanced-cut sizes are7,15,8. The bracket in (5) is therefore30+7+8+8=53, yielding only A_4<=173/16. Every local restriction is nonsharp by the bipartite argument above. This is an obstruction to that sufficient certificate, not an actual excessive score. The disjoint-support lemma repairs this exact obstruction and proves the stronger uniform bound170/16. No smallest actual counterexample to any attempted target-strength width assertion is known; none has been exhibited.

A decisive next paper test is to extend the disjoint-support range argument to the seven cuts of a nonbipartite four-class graph satisfying E_deg+L_bal<=2: derive a simultaneous half-range deficit of at least3-E_deg-L_bal beyond (5), using shared frequency supports and the fifteen local nonsharp conditions. The exact required sum of seven half-ranges is <=51. That sum inequality is equivalent to the four-class target through (4); it is not a proved intermediate premise. A valid next step must supply a separate combinatorial or convex-geometric reason for the deficit. For higher class counts, (3) is exact but no uniform capacity estimate at the required strength is proved.

## Dependencies, audit status, and exact final manifest

New proofs depend on S-0001 definitions, elementary linear algebra explicitly shown, and the self-audited normalization/range lemma in this agent's `SEARCH_DELIVERABLE_W1R2_v1.md`, which contains full proofs. The nonsharp classification uses S-0001's literal sharp catalog and SRC-CATALOG as recorded with inherited promoted status in P-0001. The external rank-three gap theorem is not used. Earlier kill observations are motivation only. No independent or cross-family audit has run; none is claimed. No symmetry orbit coverage or computation is asserted.

Actual external input reads, including the reread after interruption:

1. `STATEMENT.md` — S-0001.
2. `ROUTES/ZONOTOPE/BASELINE_AUDIT_AC0001.md` — AC-0001.
3. `ROUTES/ZONOTOPE/BASELINE_FAILED_F0001.md` — F-0001.
4. `ROUTES/ZONOTOPE/BASELINE_PROVED_P0001.md` — P-0001.
5. `ROUTES/ZONOTOPE/KILL_BRIEF_v1.md` — KB-0001.
6. `ROUTES/ZONOTOPE/KILL_DELIVERABLE_v1.md` — Z-KILL-0001-v1, self-audited.
7. `ROUTES/ZONOTOPE/SEARCH_BRIEF_W1_v1.md` — IW1-ZONOTOPE-0001.
8. `ROUTES/ZONOTOPE/RESTART_W1_v2.md` — operational amendment.

Exact own outputs, all within `ROUTES/ZONOTOPE/`:

* `INPUT_MANIFEST_W1R2_v1.md` — initial manifest.
* `WORKING_W1R2_v1.md` — candidate working record, updated with saved pieces.
* `SEARCH_DELIVERABLE_W1R2_v1.md` — immutable exact two/three-class theorems and constructions.
* `SEARCH_DELIVERABLE_W1R2_v2.md` — this immutable supplementary deliverable.

No own artifact has been read back through a tool at the time v2 is frozen; v1 is used from the proof authored in this assignment. No other route files, newly appearing artifacts by other workers, sibling routes, current root records, source archives, public sources, CANDIDATES, AUDITS, or earlier agent conversations were read. No subagents were spawned. No executable mathematical computation, enumeration, or solver was run; only allowed reads and document writes occurred. There is no computation awaiting registration.
