# FIRST_LEVEL W1 search deliverable — v1

Frozen deliverable for FIRST_LEVEL-W1-0001. Do not edit this version; corrections require a later version.

## Status, scope, and inputs

All mathematical claims here have status **self-audited** only. Cross-family review has not run. No claim promotion, independent-wave credit, family maturity, route closure, or resolution of S-0001 is claimed.

This search proves a four-cell first-level inequality for every class count, and gives an exact obstruction to a specified all-direction total-variation relaxation. That relaxation recovers the complete two-class projected convex hull, yet on an explicit four-class, all-separated, none-sharp partition it admits a value of 43/4, exceeding 171/16. The physical partition has exact score 81/8. Thus the obstruction concerns the relaxation, not the target.

Actual supplied inputs are exactly the seven files in INPUT_MANIFEST_W1_v1.md: S-0001, the W1 brief, the original route-filtered AC-0001/F-0001/P-0001 snapshots, the route's kill brief, and KILL_DELIVERABLE_v1.md. Only personally authored W1 artifacts were used in addition. No other route, current root record, source archive, external mathematical input, web search, subagent, or executable mathematical computation was used. All numerical tables below follow the displayed algebra by hand. No admitted source theorem is needed beyond the literal definitions and catalog in S-0001. The kill's notation and its already supplied elementary identities are restated where needed.

## FL-W1-1: row-cell moments and their contractions

Let C be any positive integer, let epsilon be uniform on {-1,1}^C, and let X=F_2^4. A randomized row output consists of numbers q_x(epsilon)>=0 with sum_x q_x(epsilon)=1. Deterministic maps correspond to q_x=1_(f=x). Define

    p_x = E q_x(epsilon),
    m_c(x) = E epsilon_c q_x(epsilon),
    beta_(a,c) = sum_x chi_a(x) m_c(x),
    chi_a(x)=(-1)^(a dot x).

Every deterministic map, and hence every physical maximizing row map of every partition, is included. Randomization does not change the maximum of any fixed linear objective: separately for each input epsilon, an objective linear in q is maximized at a row vertex. Equivalently these moment arrays are the convex hull of deterministic moment arrays.

The following constraints hold:

    p_x>=0,       sum_x p_x=1,
    sum_x m_c(x)=0,       |m_c(x)|<=p_x,                           (14)

    sum_x |sum_c t_c m_c(x)| <= E |sum_c t_c epsilon_c|
                 for every t in R^C.                           (15)

For (14), sum_x m_c(x)=E epsilon_c=0 and |epsilon_c|=1. For (15), apply the triangle inequality inside each expectation and then sum:

    sum_x |E [(sum_c t_c epsilon_c) q_x]|
       <= E [(|sum_c t_c epsilon_c|) sum_x q_x].

The inverse character transform is exact on these zero-sum column vectors:

    m_c(x)=(1/16) sum_(a!=0) beta_(a,c) chi_a(x).                 (16)

Indeed character orthogonality in the sum over all sixteen frequencies gives the usual inverse transform; the a=0 coefficient vanishes by (14). Thus (15) is a directly expressible joint constraint on all fifteen first-level character rows, rather than fifteen independent scalar conditions.

Define the specific relaxation R_C to consist of all real (p,m) satisfying (14)-(15), with beta defined as above. It contains every physical map. Consequently maximizing a fixed partition's centered endpoint objective over R_C is an upper bound, with the inequality direction fixed by this inclusion. Sufficiency is not asserted.

## FL-W1-2: exact two-class projected test

For C=2, the projection of R_2 onto m, and hence onto beta, is exactly the convex hull of the physical first-level arrays. This statement concerns the projection; it does not assert that an arbitrarily prescribed p satisfying (14) is realizable with those moments.

Put d_+=m_1+m_2 and d_-=m_1-m_2. Since the input signs are independent,

    E|t_1 epsilon_1+t_2 epsilon_2|
      = (|t_1+t_2|+|t_1-t_2|)/2 = max(|t_1|,|t_2|).

Taking t=(1,1) and t=(1,-1) in (15) gives

    sum_x d_+(x)=sum_x d_-(x)=0,
    ||d_+||_1<=1,       ||d_-||_1<=1.                            (17)

Conversely (17) implies (15), since t_1 m_1+t_2 m_2 equals

    ((t_1+t_2)/2)d_+ + ((t_1-t_2)/2)d_-.

For any zero-sum d with ||d||_1<=1, choose an arbitrary probability vector r on X and define

    u=2d^+ +(1-||d||_1)r,
    v=2d^- +(1-||d||_1)r.

Both are probability vectors and (u-v)/2=d. Apply this independently to d_+ and d_-. Use the resulting pair for q_(++),q_(--) and the other pair for q_(+-),q_(-+). The four input states then give exactly the prescribed m_1,m_2. Their induced p obeys (14). This proves sufficiency in the projected convex hull, including all zero vectors and boundary cases.

To compare literally with FL-K3, let v(x)=(chi_a(x))_(a!=0) and D={(v(u)-v(v))/2:u,v in X}. Under the invertible transform (16), a zero-sum vector of norm at most one corresponds precisely to conv(D). Thus (17) is exactly

    B_1+B_2 in conv(D),       B_1-B_2 in conv(D),                 (18)

independently, where B_c=(beta_(a,c))_a. In particular, for every real frequency vector s,

    max_(R_2) sum_a s_a(beta_(a,1)-beta_(a,2))
      = (1/2)[max_x sum_a s_a chi_a(x)
                    -min_x sum_a s_a chi_a(x)].                 (19)

The same equality holds for the sum direction, independently of the difference direction. This passes both exact support-function tests required in the kill. For all s_a=1, the value is eight.

## FL-W1-3: a new four-cell compatibility inequality

Choose any three distinct original class coordinates c_1,c_2,c_3 and any four disjoint subsets X_1,X_2,X_3,X_4 of the sixteen row labels. Empty subsets are permitted. Define

    v_1=(1,1,1),       v_2=(1,-1,-1),
    v_3=(-1,1,-1),     v_4=(-1,-1,1),
    m(X_i)=(sum_(x in X_i) m_(c_j)(x))_(j=1,2,3).

Every physical randomized or deterministic common-output map satisfies

    sum_(i=1)^4 v_i dot m(X_i) <= 2.                            (20)

Proof: write Q_i=sum_(x in X_i)q_x. Then Q_i>=0 and sum_i Q_i<=1. Pointwise, the contribution sum_i Q_i v_i dot epsilon_selected is at most max(0,max_i v_i dot epsilon_selected). The four v_i are exactly the sign triples with coordinate product +1. If epsilon_selected has product +1, this maximum is three. If its product is -1, one v_i is its negative and the other three have dot product one, so the maximum is one. Each parity occurs with probability one half, by independence of the three distinct class signs. Taking expectations gives two. Extra input coordinates and any dependencies of q on them have no effect on this argument.

This is an effective linear constraint involving four different output cells and three original class labels. Signed permutations of the three coordinates and permutations of the four sets give the corresponding valid inequalities. It has been proved for arbitrary C>=3; it is not an assertion of the sought 51/4 endpoint bound.

## FL-W1-4: obstruction to R_C, with every scalar first-level test passed

Take C=4. Choose the four row labels

    x_1=0,       x_2=e_1,       x_3=e_2,       x_4=e_3

in F_2^4, where e_j are the standard row-coordinate basis. Specify a candidate relaxed array completely by

    p_(x_i)=1/4,
    (m_1(x_i),m_2(x_i),m_3(x_i))=v_i/4,
    m_4(x_i)=0,

and p_x=m_c(x)=0 at all other rows. All column sums vanish because sum_i v_i=0. Conditions (14) hold.

For t=(t_1,t_2,t_3,t_4), the left side of (15) is

    (1/4) sum_i |(t_1,t_2,t_3) dot v_i|
      = E|t_1 epsilon_1+t_2 epsilon_2+t_3 epsilon_3|.              (21)

The equality holds because the eight sign triples are precisely the distinct vectors ±v_i, and absolute value identifies each opposite pair. Conditional Jensen, averaging epsilon_4, shows that (21) is at most E|sum_(c=1)^4 t_c epsilon_c|. Thus this array belongs to R_4 and passes every real direction t, not only directions in a finite test list. The same construction embeds into every C>=3 by zero extra columns.

It cannot be a physical common-output array: with X_i={x_i}, the left side of (20) is sum_i v_i dot(v_i/4)=3, exceeding two. One can also see the obstruction directly from (14): any realization must have mass at least 1/4 at each of the four rows, so exactly that mass. Equality |m_c(x_i)|=p_(x_i) would require all three input signs to equal v_i whenever that row is output. That sign triple occurs with probability only 1/8, less than the required 1/4.

Nevertheless every scalar sign-valued function of these four row cells has a separately realizable first-level coefficient vector on the input cube. If its signs are q_i in {-1,1}, that vector is

    (1/4) sum_i q_i v_i,

with fourth coordinate zero. Constant q gives zero. A two-versus-two split gives a signed coordinate basis vector, realized by a dictator. A one-versus-three split gives ±v_i/2. For any sign vector w, the majority function sign(w_1 epsilon_1+w_2 epsilon_2+w_3 epsilon_3) has coefficients w_j/2, as follows by conditioning on the other two signs: the coefficient is one exactly when they disagree, an event of probability one half. Signed majorities realize all the remaining vectors. The fourth coefficient vanishes by independence.

Thus in particular every one of the fifteen character rows beta_(a,.) passes separate Boolean first-level feasibility. This claim does not include a prescribed Boolean mean. The proposed common marginal p can impose incompatible means; that distinction is part of the loss in R_C, addressed below.

## FL-W1-5: explicit none-sharp endpoint assignment exceeding the relaxed threshold

Retain the original four class labels 1,2,3,4. Write a=(a_1,a_2,a_3,a_4), r=(a_1,a_2,a_3), and exclude only a=0. Define the ordered endpoint classes p_0(a),p_1(a) and the relaxed first-level rows by this complete table:

| r | beta_(a,1), beta_(a,2), beta_(a,3), beta_(a,4) | (p_0(a),p_1(a)) | chosen difference |
|---|---|---|---:|
| 000 | (0,0,0,0) | (1,2) | 0 |
| 100 | (-1/2,1/2,1/2,0) | (1,2) | 1 |
| 010 | (1/2,-1/2,1/2,0) | (2,1) | 1 |
| 001 | (1/2,1/2,-1/2,0) | (3,1) | 1 |
| 110 | (0,0,1,0) | (1,3) | 1 |
| 101 | (0,1,0,0) | (1,2) | 1 |
| 011 | (1,0,0,0) | (2,1) | 1 |
| 111 | (1/2,1/2,1/2,0) | (4,1) | 1/2 |

The beta table follows by multiplying the four v_i/4 by the character values (1,(-1)^(a_1),(-1)^(a_2),(-1)^(a_3)). This specifies all thirty tokens: token (a,b) belongs to class p_b(a). All four classes are nonempty, with class sizes 15,9,4,2. Every endpoint pair is separated.

The undirected class graph has only the three edges {1,2},{1,3},{1,4}, with arbitrary parallel copies. Every restriction intersects existing classes and deletes empty ones, so its graph remains a subgraph of this star and has no triangle. Every literal sharp template in S-0001 contains a triangle: T0 has 0-1-2-0, T1 has 0-1-3-0, and T2,T3,T4 each have 0-1-4-0. Frequency permutations, endpoint swaps, and class renaming preserve the existence of a triangle. Therefore none of the fifteen restrictions belongs to the sharp catalog. This verifies all target hypotheses directly from the fixed definition; it needs no local gap theorem and makes no independence assumption about restrictions.

Each nonzero r occurs at exactly two frequencies, for a_4=0,1; r=000 occurs only at a=e_4. The table attains the endpoint range at every frequency and gives

    sum_(a!=0) [beta_(a,p_1(a))-beta_(a,p_0(a))]
      = 2(1+1+1+1+1+1+1/2)=13.                                 (22)

For completeness, expanding L_(a,b)=(1-(-1)^b chi_a)/2 and e_c=(1+epsilon_c)/2 gives, with n_c the original class sizes,

    sum_(a!=0,b) e_(p_b(a)) L_(a,b)(x)
       = 15/2+(1/4)sum_c n_c epsilon_c
           +(1/4)sum_(a!=0)(epsilon_(p_1(a))-epsilon_(p_0(a)))chi_a(x).

The middle term has expectation zero and is independent of x. Choosing a maximizing row at each input therefore gives exactly

    A_4(pi)=15/2+(1/4)max_(physical m)
                    sum_a [beta_(a,p_1(a))-beta_(a,p_0(a))].      (23)

Since R_4 contains every physical m but also admits (22), its upper-relaxation optimum for this fixed admissible partition is at least

    15/2+13/4=43/4=171/16+1/16.                                (24)

No adjustment of endpoint selection or addition of the none-sharp hypothesis can repair R_C alone: (24) already uses fixed original endpoint labels satisfying all fifteen nonsharp conditions. The unmodified relaxed objective cannot establish the desired bound even for this specific partition.

## FL-W1-6: exact physical score of the obstructing partition

Here is an independent direct evaluation of (23) for the same partition, showing explicitly that it is not a target counterexample. Set

    U=epsilon_2-epsilon_1,
    V=epsilon_3-epsilon_1,
    W=epsilon_4-epsilon_1.

For u=(x_1,x_2,x_3), put alpha=(-1)^(x_1), beta=(-1)^(x_2), gamma=(-1)^(x_3), and define

    H(u)=U(alpha-beta)(1+gamma)
            +V(alpha beta-gamma)-W alpha beta gamma.

The duplicated frequency coefficients in the endpoint table show that the full centered row polynomial is

    T(x)=(1+(-1)^(x_4))H(u)+U(-1)^(x_4).

When gamma=-1, H takes the values 2V+W and -W, according to alpha beta=1 or -1. When gamma=1 and alpha beta=1 it is -W; when gamma=1 and alpha beta=-1 its maximum over the two possibilities is 4|U|-2V+W. These cases cover all eight u, so

    M=max_u H(u)=max(2V+W,-W,4|U|-2V+W),
    max_(all sixteen x) T(x)=max(-U,U+2M).                       (25)

Let i,j,k indicate, respectively, whether epsilon_2,epsilon_3,epsilon_4 differ from epsilon_1. Conditional on epsilon_1=+1, (U,V,W)=(-2i,-2j,-2k); conditional on epsilon_1=-1 they are (2i,2j,2k). Substitution into (25) yields the complete exact table:

| (i,j,k) | centered maximum when epsilon_1=+1 | centered maximum when epsilon_1=-1 |
|---|---:|---:|
| 000 | 0 | 0 |
| 001 | 4 | 4 |
| 010 | 8 | 8 |
| 011 | 4 | 12 |
| 100 | 14 | 18 |
| 101 | 10 | 22 |
| 110 | 22 | 10 |
| 111 | 18 | 14 |
| sum | 80 | 88 |

All sixteen class-sign inputs are equally likely. Thus E max_x T(x)=168/16=21/2 and

    A_4(pi)=15/2+(1/4)(21/2)=81/8=171/16-9/16.                 (26)

The zero row and every other row are included by (25); no maximization is omitted.

## FL-W1-7: retaining marginal masses gives a strictly stronger necessary test

Every common-output map also satisfies the affine contractions

    sum_x |alpha p_x+sum_c t_c m_c(x)|
       <= E |alpha+sum_c t_c epsilon_c|
       for every alpha in R and t in R^C.                      (27)

The proof repeats that of (15), now with alpha+sum_c t_c epsilon_c inside the expectation. Thus this refinement retains the output marginal masses explicitly. It includes all physical partitions with the correct inequality direction. Its projection for C=2 still passes both exact tests (19): physical arrays are contained, while the unshifted subfamily already bounds the projection by the exact hull.

The tetrahedral witness fails (27): take alpha=-1 and t=(1,1,1,0). Its left side is

    (|{-1}+3|+3|{-1}-1|)/4=2,

whereas the right side is E|-1+epsilon_1+epsilon_2+epsilon_3|=3/2. The values of the sign sum are 3,1,-1,-3 with multiplicities 1,3,3,1 out of eight. This identifies a precise missing constraint, rather than suggesting that (15) merely needs a different numerical constant.

No sufficiency for C>=3, width bound of 51/4, or resolution of the target is claimed for (20), (27), or their combination. Retaining marginal p and all affine contractions still does not, without proof, replace the full common-output conditional distribution q_x(epsilon). General disjoint-cell support inequalities are valid by the same argument as (20), but allowing arbitrary coefficient vectors at all sixteen cells simply returns the exact common-output support problem; it is not a reduction in difficulty.

## Decisive next test and route consequence

The exact obstruction is to the assertion that all unshifted signed-total-variation constraints, normalizations, marginal coordinate bounds, and separate Boolean first-level feasibility suffice to control the endpoint objective. They do not, even after the complete two-class test and the none-sharp endpoint restrictions are imposed.

A materially stronger next test is the projection defined by (14), all affine contractions (27), and the explicit four-cell inequalities (20), with the original endpoint labels retained. It must first exclude the entire signed/permuted tetrahedral family proved here, and then either yield a quantified endpoint bound or encounter a new explicit feasible obstruction. Passing only the two-class support tests or only the present witness is insufficient. No executable search has been run or silently proposed as proof; any later computation requires the named-source registration and evidence workflow in the brief.

FIRST_LEVEL remains unresolved. This deliverable supplies a new universally valid common-output constraint and a decisive, target-admissible obstruction to a precise relaxation. Root alone determines any independent-wave credit and subsequent audit cadence.
