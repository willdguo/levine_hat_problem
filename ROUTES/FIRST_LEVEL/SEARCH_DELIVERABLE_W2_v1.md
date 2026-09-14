# FIRST_LEVEL W2 search deliverable — v1

Frozen deliverable for FIRST_LEVEL-W2-0001. Do not edit this version; corrections require a later version.

## Status and exact result

All mathematical claims in this deliverable have status **self-audited**. Cross-family review has not run. No promotion, independent-wave credit, family maturity, route closure, or resolution of S-0001 is claimed.

This work proves that the four-cell inequalities supplied by W1 add no strength to the full affine total-variation contractions with prescribed output masses. It then constructs a seven-cell, seven-class array satisfying every one of those affine contractions, and consequently every four-cell inequality, but lying outside the convex hull of common-output moment arrays. The construction is certified analytically in every real direction, including the constant coordinate that records each prescribed mass. Its obstruction is a new sparse cycle inequality valid for arbitrary class counts. The exact relaxed-versus-physical support gap is 1/32.

For a literal embedding into the sixteen row labels of S-0001, this witness has unrestricted endpoint range sum 60/7, below the required centered threshold 51/4. Thus it does not show that the strengthened relaxation fails the target endpoint bound. It is a complete obstruction to sufficiency of that relaxation and proves an additional effective constraint; it is not a target-admissible partition or target counterexample.

## Actual inputs and computation record

The supplied mathematical inputs are exactly STATEMENT.md (S-0001), SEARCH_BRIEF_W2_v1.md, the route-local BASELINE_AUDIT_AC0001.md, BASELINE_FAILED_F0001.md, BASELINE_PROVED_P0001.md, KILL_BRIEF_v1.md, KILL_DELIVERABLE_v1.md, and SEARCH_DELIVERABLE_W1_v1.md. They were read only within the allowed bundle; their SHA-256 hashes and the repaired first-read truncation are recorded in INPUT_MANIFEST_W2_v1.md. Personally authored W2 files were also used. No sibling or current root records, CANDIDATES, AUDITS, source archive, external mathematics, web search, or subagents were accessed. No admitted source theorem beyond the fixed definitions is needed for the mathematical claims below.

One candidate-generation source was saved and registered with root before execution: EVIDENCE/FIRST_LEVEL_W2/search_three_cells_v1.py. Its saved runner imposed a 60-second subprocess timeout and directed stdout/stderr to search_three_cells_v1.log. The registered run ended in about 0.45 seconds with ModuleNotFoundError for scipy and exit code 1; no optimization completed and no witness JSON was produced. The source, runner, and failure log are preserved unchanged. No rerun occurred. The construction and numerical fractions below were derived and checked by the displayed algebra, not executable mathematical computation. Root's procedural registration/runtime messages supplied no additional mathematical inputs.

## Definitions of the compared feasible sets

Let epsilon be uniform on {-1,1}^C and X=F_2^4. A physical randomized common-output channel has q_x(epsilon)>=0 and sum_x q_x(epsilon)=1 at every input. Its cell mass and first moments are

    p_x=E q_x,              m_c(x)=E epsilon_c q_x.

The set of such moment arrays is exactly the convex hull of deterministic common-output arrays. Indeed every deterministic map is a channel; conversely the finite collection of simplices for q at each input is the convex hull of its deterministic vertices. This convexification preserves every linear support optimum, including any fixed endpoint objective.

Define R_aff to consist of the real arrays satisfying

    p_x>=0,       sum_x p_x=1,
    sum_x m_c(x)=0,       |m_c(x)|<=p_x,

    sum_x |alpha p_x + sum_c t_c m_c(x)|
        <= E |alpha+sum_c t_c epsilon_c|       for every (alpha,t) in R^(C+1).    (1)

Define R_aff,4 by additionally imposing every W1 four-cell inequality, for every three distinct original class coordinates, every signed coordinate permutation, and every four disjoint output subsets. Both relaxations contain every physical channel: the coordinate constraints follow by averaging, and (1) follows from

    |E [(alpha+t.epsilon)q_x]| <= E [|alpha+t.epsilon|q_x]

and summation over x. Thus maximizing a fixed physical endpoint objective over either is an upper relaxation, with this inclusion fixing the inequality direction.

## FL-W2-1: exact binary-coarsening characterization of all affine contractions

Write z_e=(1,e_1,...,e_C) and y_x=(p_x,m_1(x),...,m_C(x)). Introduce the event-moment zonotope

    Z_C={E theta(epsilon) z_epsilon : 0<=theta(epsilon)<=1}.                    (2)

For a normalized array sum_x y_x=(1,0,...,0), all the contractions (1) hold if and only if

    y_S := sum_(x in S)y_x belongs to Z_C for every subset S of X.              (3)

To prove this, let h=(alpha,t). Independent maximization of each scalar theta(e) in (2) gives the exact support function

    max_(y in Z_C) h.y = E (h.z_epsilon)_+,       u_+=max(u,0).                  (4)

A vector y lies in Z_C if and only if it is bounded by (4) in every real direction. For completeness, Z_C is compact and convex because it is the linear image of a finite cube. If y is outside it, choose a closest point z_0 in Z_C. Minimality of the squared distance along the segment from z_0 to any z in Z_C gives (y-z_0).(z-z_0)<=0. Therefore h=y-z_0 strictly separates y from Z_C, proving the reverse implication without an unproved polytope characterization.

Since both E(h.z_epsilon) and sum_x h.y_x equal alpha, the identity |u|=2u_+-u converts (1) exactly into

    sum_x(h.y_x)_+ <= E(h.z_epsilon)_+.

The left side is max_S h.y_S, by including precisely the positive summands. Equations (3)-(4) follow in both directions. This proves the assertion for every real alpha and t; no sampled or implicitly finite direction list is substituted.

Also Z_C is invariant under y -> (1,0,...,0)-y, by replacing theta with 1-theta. Thus complementary output subsets need not be checked twice. In particular, if exactly three cells have nonzero mass, three explicit singleton scalar channels suffice to prove every affine contraction.

This characterization retains the prescribed means of scalar Boolean coarsenings. For any output signs sigma_x in {-1,1}, put S={x:sigma_x=+1}. A witness theta for (3) gives g(e)=2theta(e)-1 in [-1,1] with

    E g=2p(S)-1,       E epsilon_c g=2m_c(S).                                  (5)

These are exactly the prescribed scalar mean and first coefficients. Such g belongs to the convex hull of Boolean functions on the original finite cube. No assertion that each g is itself deterministic is needed or made; the feasible set being compared is the exact convexified common-output set, as appropriate for linear optimization.

## FL-W2-2: the four-cell family is redundant in R_aff

Choose any three distinct class coordinates, any signs v=(v_1,v_2,v_3) in {-1,1}^3 on them, and any output subset S. From FL-W2-1 and (4), in the particular affine direction h=(-1,v),

    v.m_selected(S)-p(S) <= E(v.epsilon_selected-1)_+ = 1/4.                  (6)

Only the selected sign triple epsilon_selected=v makes the positive part nonzero; it then equals two and has probability 1/8. Extra class coordinates are irrelevant to this calculation.

Now take the four signed tetrahedron vertices used in W1 and four disjoint subsets S_i. Sum (6) for the corresponding four pairs. Disjointness gives sum_i p(S_i)<=1, and hence

    sum_(i=1)^4 v_i.m_selected(S_i) <= sum_i p(S_i)+1 <=2.                     (7)

This is exactly W1's four-cell inequality. The proof in fact permits any four sign vectors, and therefore covers every signed/permuted tetrahedron, every permutation of the sets, empty sets, and arbitrary C>=3. Consequently

    R_aff,4 = R_aff.                                                          (8)

This redundancy is not an assertion that R_aff is sufficient. The next construction disproves that assertion.

## FL-W2-3: complete seven-cycle feasible obstruction

Take C=7 and choose seven distinct row labels x_1,...,x_7 in X. Indices on these seven cells and seven original class coordinates are cyclic modulo seven. Let e_i now denote the i-th coordinate unit vector in R^7, only within the following moment formula. Set

    p_(x_i)=1/7,       m(x_i)=(e_i-e_(i+1))/7,        i=1,...,7,               (9)

and set all masses and moments to zero on the other nine row labels. This specifies the entire array. The masses sum to one; each moment column sums to zero by cancellation around the cycle; and |m_c(x)|<=p_x holds coordinate by coordinate.

It remains to prove every affine contraction, not just the coordinate constraints or scalar coefficients. We give an explicit scalar-channel witness for every subset of the seven supported cells, so FL-W2-1 applies.

For a subset S of cyclic cell indices, let s=|S|. Empty and full subsets use the channels zero and one. By complement symmetry it suffices to consider 1<=s<=3. Write S as r nonempty cyclic runs of consecutive chosen indices. Then 1<=r<=s, and

    m(S)=(1/7)sum_(i in S)(e_i-e_(i+1))                                    (10)

has one +1/7 at the start of each run and one -1/7 just after its end, with zero elsewhere. These 2r boundary coordinates are distinct: a coordinate cannot be both an entrance and an exit of the same nonempty proper subset, and distinct runs are separated by unchosen indices.

Let n=2r. At each boundary coordinate multiply its input sign by the prescribed sign in (10), giving n independent uniform signs delta_1,...,delta_n. Put W_n=sum_j delta_j and p=s/7. Let T_(n,p) be the rule that selects the largest W_n values, fractionally on the threshold layer if needed, so that E T_(n,p)=p. Define

    F_n(p)=E[W_n T_(n,p)].                                                    (11)

Because T depends only on W_n, symmetry gives

    E[delta_j T_(n,p)]=F_n(p)/n              for every j.                     (12)

The following table lists every possible (s,r), with exact values derived below:

| s | r | n=2r | p=s/7 | F_n(p) | required n/7 |
|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 2 | 1/7 | 2/7 | 2/7 |
| 2 | 1 | 2 | 2/7 | 1/2 | 2/7 |
| 2 | 2 | 4 | 2/7 | 39/56 | 4/7 |
| 3 | 1 | 2 | 3/7 | 1/2 | 2/7 |
| 3 | 2 | 4 | 3/7 | 3/4 | 4/7 |
| 3 | 3 | 6 | 3/7 | 15/16 | 6/7 |

For n=2, W_2=2 has probability 1/4 and W_2=0 has probability 1/2. Hence F_2(p)=2p for p<=1/4, and F_2(p)=1/2 for the two displayed masses above 1/4. For n=4, the positive values four and two have probabilities 1/16 and 4/16. At p=2/7 the threshold lies at two, giving

    F_4(2/7)=4/16+2(2/7-1/16)=39/56.

At p=3/7 the threshold lies at zero, giving F_4(3/7)=(4+8)/16=3/4. For n=6, positive values six, four, two have probabilities 1/64, 6/64, 15/64. Their total mass is 22/64=11/32<3/7, while the zero layer takes the cumulative mass past 3/7. Thus

    F_6(3/7)=(6+24+30)/64=15/16.

Every F_n(p) in the table is at least n/7. Therefore the following rule lies between zero and one:

    lambda = n/[7 F_n(p)],
    theta_S(epsilon)=(1-lambda)p + lambda T_(n,p)(epsilon).                  (13)

Its mass is p=s/7, and (12) gives each signed boundary moment exactly

    E[delta_j theta_S]=lambda F_n(p)/n=1/7.

All other class moments vanish by independence, because theta_S depends only on the boundary coordinates. Undoing the boundary sign changes gives exactly (10). This constructs y_S in Z_7. For subsets larger than three, use theta_S=1-theta_(S complement). The remaining nine output cells have zero data and do not affect any subset sum.

Thus every subset, including every prescribed mass, has a scalar-channel witness. FL-W2-1 proves all real affine contractions, and FL-W2-2 proves every signed/permuted four-cell inequality. In particular (9) is a fully feasible point of the precise strengthened relaxation R_aff,4.

Nevertheless it cannot be a physical common-output array. If q_i were such a realization, then p_i=m_i(x_i)=1/7 would imply

    E[(1-epsilon_i)q_i]=0,

so q_i vanishes whenever epsilon_i=-1. Similarly m_(i+1)(x_i)=-p_i forces q_i to vanish whenever epsilon_(i+1)=+1. Each is an exact consequence of nonnegativity on the finite input cube. Thus output i would be possible only on a + to - transition along the cycle. On the all-plus and all-minus inputs no output cell is possible. The other nine rows have zero mass and hence identically zero q. This contradicts sum_x q_x=1 on those two positive-probability inputs.

The obstruction is therefore to the convexified common-output set itself, not merely to determinism or to a missing dyadic marginal restriction. Formula (13) simultaneously documents all prescribed scalar means and scalar first-level coefficients, while its witnesses for different subsets need not be compatible with one common output.

## FL-W2-4: a new effective cycle constraint, with exact support gap

Let k>=2, choose k distinct original class coordinates c_1,...,c_k, and choose k disjoint output subsets X_1,...,X_k. Empty output subsets and additional unassigned outputs are permitted. Every physical channel satisfies

    sum_(i=1)^k [m_(c_i)(X_i)-m_(c_(i+1))(X_i)]
        <= 2(1-2^(1-k)),                c_(k+1)=c_1.                         (14)

Indeed Q_i=sum_(x in X_i)q_x is nonnegative with sum_i Q_i<=1. Pointwise,

    sum_i Q_i(epsilon_(c_i)-epsilon_(c_(i+1)))
       <= max(0, max_i(epsilon_(c_i)-epsilon_(c_(i+1)))).                     (15)

A nonconstant cyclic sign sequence has a + to - transition, so the right side is two. It is zero on the two constant sign sequences. Independence of the k distinct class signs gives exactly the expectation in (14). The argument is unaffected by any extra class signs, class degrees, parallel token endpoints, disconnected class graphs, or output dependencies.

For k=7 and singleton output sets {x_i}, the array (9) has left side

    sum_i(1/7-(-1/7))=2,

whereas every physical common output has left side at most

    2(1-2/128)=63/32.                                                       (16)

The gap is exactly 1/32. The support bound (16) is attained when the seven output cells are available: on every nonconstant input select any + to - transition, and on the two constant inputs select any cell. All resulting pointwise objectives attain (15). It can also be attained with the same uniform prescribed masses p_i=1/7: choose uniformly among all available transitions, and uniformly among all seven cells on constant inputs. Cyclic symmetry of the input law makes every cell mass equal. Thus the gap is not caused by comparing different allowed marginal masses.

Equation (14) is a fixed, sparse, explicitly evaluated inequality family for arbitrary class counts. It is not a replacement of the relaxation by all arbitrary multi-cell support inequalities. The feasible obstruction proves, concretely, that its k=7 member is not implied by the entire affine and four-cell family.

Within this particular uniform saturated-cycle construction, seven cells are the first possible size between two and seven that passes all affine contractions. For k=2 or 3, a singleton requires probability 1/k on an event fixing two signs, exceeding that event's probability 1/4. For k=4, take two alternating cells: their required four signed moments sum to one at mass 1/2, whereas F_4(1/2)=3/4. For k=5, take two nonadjacent cells: the required four signed moments sum to 4/5 at mass 2/5, whereas F_4(2/5)=3/4. For k=6, take three alternating cells: the required six signed moments sum to one at mass 1/2, whereas F_6(1/2)=15/16. These exclude only those smaller members of the stated construction, not arbitrary smaller obstructions.

## FL-W2-5: exact endpoint test in the sixteen row labels

To distinguish the new support obstruction from the target objective, make the row labels in (9) literal. With e_1,...,e_4 now the standard row-coordinate basis of F_2^4, choose

    x_1=0, x_2=e_1, x_3=e_2, x_4=e_3, x_5=e_4,
    x_6=e_1+e_2, x_7=e_3+e_4.                                             (17)

These seven rows are distinct; all sixteen rows still belong to the common-output space. For every nonzero frequency a and every class c, the first character coefficient of (9) is exactly

    beta_(a,c)=sum_x chi_a(x)m_c(x)
              =[chi_a(x_c)-chi_a(x_(c-1))]/7.                              (18)

Every nonzero character has value +1 at zero and value -1 at at least one row-coordinate basis vector. Therefore its seven values on (17) are nonconstant. A nonconstant cyclic sequence of signs has a transition in each direction. Consequently (18) attains both +2/7 and -2/7 among its seven class coordinates, and

    max_c beta_(a,c)-min_c beta_(a,c)=4/7                                  (19)

at each of the fifteen nonzero frequencies.

Even allowing completely unrestricted separated endpoint choices independently at each frequency, the centered endpoint objective for this particular relaxed array is exactly

    sum_(a!=0) [max_c beta_(a,c)-min_c beta_(a,c)] = 60/7.                    (20)

The extrema in each row are attained at different class labels, so the separation requirement does not decrease (20). Removing unused endpoint labels, if any, can only restrict which columns are available and cannot increase it.

By the normalization established directly from S-0001 in the allowed kill/W1 bundle, a centered objective B corresponds to 15/2+B/4, and the target centered threshold is 51/4. Here

    60/7 < 51/4,
    15/2+(60/7)/4=135/14=171/16-117/112.                                   (21)

Thus no endpoint assignment for this witness can give an upper-relaxation value above the target. No literal partition is being called target-admissible, no nonsharp condition is asserted without a partition, and no physical partition score is claimed. The physical support score 63/32 in FL-W2-4 belongs to the explicitly different cycle functional, not to A_4 of an unstated partition.

## Decisive next test and remaining gap

The exact obstruction disproves sufficiency of normalization, coordinate bounds, every mass-aware affine contraction, and all supplied four-cell inequalities for common-output moment feasibility. The sparse cycle inequality (14) repairs this particular obstruction and is valid for every class count admitting the selected distinct coordinates. Its validity does not establish any endpoint bound of 51/4.

A concrete next test is to add the explicit cycle inequalities (14), initially for k=7 and all signed coordinate variants, to the mass-aware affine relaxation and retain the literal endpoint labels. Any proposed sufficient characterization or endpoint dual must then pass both the seven-cycle array separation proved here and the previously supplied two-class tests. To bear on S-0001, a future feasible obstruction must also exceed 51/4 for actual separated endpoint labels and verify all fifteen nonsharp restrictions; a future upper bound must prove that threshold for the full stated target class. Neither has been accomplished in this deliverable. Root alone determines subsequent credit, synthesis, and audit cadence.
