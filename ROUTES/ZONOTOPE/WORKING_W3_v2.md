# ZONOTOPE W3 singleton-saturated boundary proof v2

Status: self-audited for the boundary theorem below. This is a new immutable version, supplementing the candidate early v1. No computation, enumeration, solver, independent audit, or promotion is claimed.

## Boundary theorem

For every all-separated rank-four partition into five nonempty classes with singleton half-range sum30,

    sum_(i<j) r_ij <=71,
    A_4 <=15/2 +101/32 =341/32 <171/16.

In the five-cycle tournament case identified below the pair sum is at most70. No local sharpness assumption is used. Singleton sums23,...,29 and the original C>=6 target remain open in this version; singleton sum<=22 is covered by r_ij<=8.

### 1. Coordinates and legal switching

The W2 saturation lemma gives frequency space E={p in F_2^5:sum p_i=0}, row space V=F_2^5/<11111>, singleton maximizing differences [e_i], and row representatives c_i with c_ii=0. Its ten weight-two frequencies have endpoints i,j, their coefficients satisfy

    B_(i,e_i+e_j)=(-1)^c_ij,   c_ij+c_ji=1.

The five other frequencies are p_k=11111+e_k. Their endpoints lie outside k and have opposite signs (-1)^(p_k dot c_i). All these are exact consequences of total singleton contribution30 over fifteen edges.

Define G on the five classes by joining i,j when c_ik+c_jk is independent of k outside i,j. W2 proves that r_ij=8 requires ij in G.

Switching c'_ij=c_ij+t_i+t_j preserves the condition because all three compared values change by t_i+t_j. This switching is legal for the range analysis: translate every polynomial by the same row [t], obtaining q'_i(u)=q_i(u+[t]). At frequency p this multiplies every B_(i,p) by (-1)^(p dot t), which swaps its two labelled token endpoints precisely when p dot t=1. All ranges are unchanged, as is the exact independent-bit score. The translated singleton maximizing rows are [c_i+t]; adding t_i times11111 chooses the representative with zero diagonal, yielding exactly c'. No class is split, merged, or given an additional random bit.

### 2. Complete proof that G is one edge or a five-cycle

Choose t_5=0 and t_i=c_i5 to obtain c'_i5=0 and c'_5i=1. Write T for the tournament on vertices1,2,3,4, orienting i toward j when c'_ij=1. For i,j in T the condition for ij in G says they have identical orientations toward the other two vertices (a twin pair). For i in T the condition for i5 says i is a source or sink of T.

If T has no directed triangle, its orientation is transitive: whenever i points to j and j to k, k pointing to i would give a directed triangle; hence the orientation is a strict total order. Its twin pairs are exactly the three consecutive pairs in that order. Only its two end vertices are sources/sinks. These three edges together with the two edges from the ends to5 form a five-cycle.

If T has a directed triangle a->b->c->a, let d be the fourth vertex. If d beats all three, or loses to all three, no triangle pair is a twin, and d cannot be a twin with a triangle vertex because that vertex has one win and one loss against the other two. The only source/sink is d, so G consists of d5.

Otherwise d beats either one or two triangle vertices. Reversing all tournament arrows preserves both twins and sources/sinks; cyclic relabelling of a,b,c permits us to assume d beats only a. The six arrows are then a->b, b->c, c->a, d->a, b->d, c->d. There is no source or sink. The only twin pair is c,d: both beat a and lose to b. Every other pair differs on at least one exterior vertex, as the six displayed arrows verify directly. Thus G consists of one edge. These cases exhaust T and prove the classification without enumeration.

If G consists of one edge, at most one pair range can equal8. Since all ranges are integers at most8, their sum is at most8+9*7=71. This already proves the boundary theorem in this case.

### 3. Canonical five-cycle case

When G is a five-cycle, the normalized four-vertex tournament is transitive. Consequently it is equivalent under switching and class permutation to the cyclic tournament on indices i in Z/5Z,

    c_ij=1 iff j-i is1 or2 modulo5; c_ii=0.

For an explicit check, normalize this cyclic tournament at vertex4 by t_0=t_1=t_4=0, t_2=t_3=1. The remaining vertices form the transitive order2->0->3->1. Every transitive four-vertex tournament is obtained by relabelling this order, which establishes the claimed equivalence, not just a necessary condition.

In cyclic coordinates each row c_i has even weight two. Hence p_k dot c_i=c_ik. At p_i the two endpoints must therefore be one of i+1,i+2, where the singleton sign is +1, and one of i-1,i-2, where it is -1. Introduce the actual endpoint-choice bits

    a_i=1 if the positive endpoint is i+2, and0 if it is i+1;
    b_i=1 if the negative endpoint is i-2, and0 if it is i-1.

The b=0 endpoint is the positive one and the b=1 endpoint is the negative one. Put K=sum_i(a_i+b_i). These ten bits specify the remaining five oriented frequency edges completely.

The pairs in G are exactly the five distance-two pairs {i,i+2}; the other five pairs are the adjacent pairs {i,i+1}. This follows directly by inserting the cyclic c values into the three comparisons.

### 4. Only three row-difference types can exceed6 for a fixed pair

Every nonzero row class in V has a unique representative e_T with1<=|T|<=2, by replacing a subset of size at least3 by its complement. Fix a pair I of classes and let J be its three-class complement. Its six weight-two crossing frequencies form K_(2,3). A row difference [e_T] activates an edge iff exactly one endpoint belongs to T. If a=|T intersect I| and b=|T intersect J|, the number of active crossing weight-two edges is

    a(3-b)+(2-a)b.

For singleton T this is3 when T is in I and2 otherwise. For pair T it is6 when T=I,3 when it meets I once, and4 when T is contained in J. A singleton T activates the four p_k with k outside T; a pair T activates only the two p_k with k in T. Thus every row-difference contribution is at most6 except possibly T=I and the two singleton T contained in I. Every estimate is an absolute-support estimate on the actual signed row-difference formula; no frequency sign has been optimized independently in the original object.

### 5. Distance-two pairs

Take I={0,2}; rotation gives every other case. For T=I, all six low-frequency crossing signs are aligned at row d=e_1+e_2. Indeed d_0+d_k=c_0k and d_2+d_k=c_2k for k in{1,3,4}. The only active high frequencies are p_0,p_2. The former crosses iff its positive endpoint is2, namely a_0=1, and the latter crosses iff its negative endpoint is0, namely b_2=1. At d they have the correct signs, since p_0 dot d=0=c_20 and p_2 dot d=1=c_02. This row difference attains6+a_0+b_2.

It is also an upper bound for T=I by the support count. If a_0+b_2>=1, the other possibly exceptional singleton directions have upper bound7, which is no larger than6+a_0+b_2. If both bits vanish, singleton T={0} can reach7 only if all four active high frequencies cross, including p_2, but p_2 cannot cross unless it uses0. This is excluded by b_2=0. Singleton T={2} similarly cannot reach7 because p_0 lacks2. Every other direction is at most6 by Section4. Therefore

    r_{i,i+2}=6+a_i+b_(i+2),
    sum_(distance-two pairs) r_ij=30+K.

### 6. Adjacent pairs

Take I={0,1}. For T=I the six low-frequency crossing signs cannot all align. For k=2,3,4 the required equations would give d_0+d_1=c_0k+c_1k, whose right sides are respectively0,1,0. The sum of six signed terms has even parity, so failure of full alignment bounds it by4; adding the two active high frequencies gives at most6.

By Section4, range7 is possible only in directions T={0} or T={1}, and requires all three active low and all four active high terms to be +1.

For T={0}, use the unique representative of a proposed maximizing row with d_0=0. Low alignment forces d_2=1,d_3=d_4=0; write d_1=t. The active high frequency p_2 crosses every possible choice of its edge, and its pair-cut sign is -1, since both possible endpoints0,1 have c_02=c_12=1. Because p_2 dot d=t, alignment forces t=1. The frequency p_1 crosses only if it uses0. With t=1, p_3 dot d=0, so p_3 must cross through the positive-sign endpoint0 (not negative-sign endpoint1). These are necessary conditions p_1 uses0 and p_3 uses0, which are b_1=0 and a_3=1. The other two high frequencies introduce no additional condition needed for our upper bound.

For T={1}, choose d_1=0. Low alignment gives d_2=d_3=1,d_4=0; write d_0=t. Again p_2 has pair-cut sign -1, and p_2 dot d=t+1, forcing t=0. The frequency p_0 must use1 to cross. Now p_3 dot d=1, so p_3 must cross through its negative-sign endpoint1. These necessary conditions are a_0=0 and b_3=1.

Thus, defining the bit h_i by the logical OR

    h_i = [(b_(i+1)=0 and a_(i+3)=1)
           or (a_i=0 and b_(i+3)=1)],

we have r_{i,i+1}<=6+h_i. In particular h_i=1 requires that at least one of b_(i+1),a_i is zero. Each of the ten variables occurs in this last test for exactly one i. Therefore

    sum_i h_i <=sum_i[(1-b_(i+1))+(1-a_i)]=10-K.

Combining Sections5 and6 gives total pair sum<=30+K+30+(10-K)=70 in the five-cycle case. Together with the one-edge case this completes the boundary theorem.

## Status and remaining test

All arithmetic above is exact paper reasoning. Original token orientations are either displayed or transformed by a specified row translation with the corresponding endpoint swap. All ranges are over all sixteen rows, and the score identity uses the five original independent bits. The theorem is a bounded self-audited result, not the full C5 inequality and not S-0001.

The next task is to quantify singleton deficits D=30-sum_i r_i in1,...,7. The target asks for pair deficit80-sum r_ij>=8-D. The boundary proof exploits exact tournament relations on all ten weight-two frequencies; these need not survive a singleton deficit. No robustness assertion has been assumed.
