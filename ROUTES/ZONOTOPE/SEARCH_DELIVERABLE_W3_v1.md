# ZONOTOPE third-wave bounded deliverable — Z-W3-0001-v1

Status: **self-audited** for the two lemmas and boundary theorem proved below. This immutable same-family continuation earns no new independent credit by default. It is not verifier-backed, independently audited, or promoted. No mathematical computation was executed. The full S-0001 target remains unresolved.

## Exact result and scope

**Theorem Z5-B. Every all-separated rank-four partition into five nonempty classes whose singleton half-ranges sum to30 satisfies**

    sum_(i<j) r_ij <=71,
    A_4 <=341/32 <171/16.

In the five-cycle tournament case specified below the pair sum is at most70. This proves the full singleton-saturated five-class boundary, without a local nonsharpness assumption. It also proves, rather than assumes, the supplied candidate classification of the tournament-compatible pair graph. A second lemma classifies the singleton maximizing-difference geometries that can occur when the singleton sum is29.

These are bounded geometric results. They do not prove the complete C5 inequality. Singleton sums23,...,29 remain untreated numerically; sums at most22 follow immediately from the individual pair bound8. The full original C>=6 gap remains. The promoted component-averaging result reduces a later universal bound to connected leaves with C<=16, but may create sharp restrictions, and does not furnish any numerical bound.

## 1. Original bits, rows, and exact cut averaging

For every class i and nonzero frequency a in F_2^4 define

    B_(i,a)=1_{(a,0) in i}-1_{(a,1) in i},
    q_i(x)=sum_(a!=0) B_(i,a)(-1)^(a dot x),
    Q_S=sum_(i in S)q_i,  r(S)=(max Q_S-min Q_S)/2.

Each frequency is an oriented edge between distinct classes. Its B entries are exactly +1,-1 at its b=0,b=1 endpoints; all other entries are zero. Thus sum_i q_i=0. With the five original independent fair signs epsilon_i=2e_i-1, direct substitution of the token definition gives

    A_4=15/2+(1/4) E max_x sum_i epsilon_i q_i(x).

For signs +1 on S and -1 outside S the process is2Q_S. The complementary sign assignment gives -2Q_S, and their two maxima sum to4r(S). Every sign assignment has probability1/32. The nonempty complementary pairs are represented exactly by the five singletons and ten pairs, so

    A_4=15/2+[sum_i r_i+sum_(i<j)r_ij]/32.       (1)

For a nonzero row difference z,

    [Q_S(x)-Q_S(x+z)]/2
       =sum_(a dot z=1) B_(S,a)(-1)^(a dot x).  (2)

The sum has eight possible frequencies and coefficients in{-1,0,1}. It follows that every r(S) is an integer at most8. Its degree bound for singleton cuts gives sum_i r_i<=30. All maxima use the complete sixteen-row set. No cut or restriction is declared independent of another; only the five original class bits are independent.

## 2. Exact geometry at singleton sum30

Choose positive maximizing row pairs x_i,x_i+z_i for the singleton ranges. Each z_i is nonzero because every class is nonempty and q_i is a nonconstant character sum with support its incident frequencies. Put

    h_i(a)=1_{a dot z_i=1}(-1)^(a dot x_i),
    p(a)=(a dot z_1,...,a dot z_5).

An oriented edge from i to j contributes h_i(a)-h_j(a) to sum r_i and contributes at most2. Equality30 means all fifteen contributions equal2. The map p has rank four, since a nonzero kernel frequency would contribute zero. Its four-dimensional image has no weight-one word, since such a frequency could contribute at most1. A hyperplane of F_2^5 has no weight-one word precisely when its defining equation uses all five coordinates. Thus p identifies the original frequency space with

    E={p in F_2^5:sum_i p_i=0},

and the dual row space is V=F_2^5/<11111>. The singleton differences become [e_i]. The fifteen nonzero frequencies are the ten e_i+e_j and five p_k=11111+e_k.

At e_i+e_j, equality2 forces the actual endpoints to be i,j, with both individual singleton contributions +1. Choose the unique representative c_i of row x_i in V with c_ii=0. Then

    B_(i,e_i+e_j)=(-1)^c_ij,  c_ij+c_ji=1.      (3)

At p_k the two endpoints lie outside k and their singleton signs (-1)^(p_k dot c_i) are opposite. Thus c is a tournament orientation specifying all ten low-frequency endpoint orientations.

## 3. Necessary pair saturation and legal switching

If r_ij=8, every frequency active in a maximizing difference w must cross the cut{i,j}. Its four noncrossing weight-two frequencies are e_i+e_j and the three edges in the complementary triangle. They span dimension three: the triangle spans dimension two, and e_i+e_j adds one dimension on disjoint coordinates. Their annihilator therefore consists of zero and z_i+z_j. Consequently w=z_i+z_j.

The six active crossing weight-two frequencies give, at a maximizing row represented by d,

    d_i+d_k=c_ik,  d_j+d_k=c_jk  (k outside i,j).

Hence c_ik+c_jk is constant over the three exterior vertices. Let G be the graph of pairs satisfying this condition. Every pair range8 belongs to G.

Switching c'_ij=c_ij+t_i+t_j preserves this condition because all three compared values change by the same bit t_i+t_j. This is legal for the actual oriented partition: translate all polynomials by the same row [t], giving q'_i(u)=q_i(u+[t]). The coefficient at p is multiplied by (-1)^(p dot t), which swaps its two labelled endpoints precisely when p dot t=1. Every range and the independent-bit score are unchanged. The translated maximizing row is [c_i+t]; adding t_i times11111 selects its zero-diagonal representative, exactly c'. No class is split, merged, or assigned a new random bit.

## 4. Proved classification: G is one edge or a five-cycle

Normalize c'_i5=0 by taking t_5=0 and t_i=c_i5; then c'_5i=1. Let T be the tournament on1,2,3,4, with i pointing to j when c'_ij=1. For i,j in T the condition for ij in G is that they have identical orientations toward the other two vertices, called a twin pair here. For i in T the condition for i5 is that i is a source or sink of T.

If T has no directed triangle, its orientation is transitive: i->j and j->k imply i->k, or else they form a directed triangle. It is therefore a strict total order. Its twin pairs are exactly its three consecutive pairs, and only its two end vertices are sources/sinks. The three consecutive edges plus the two edges from the ends to5 form a five-cycle.

If T has a directed triangle a->b->c->a, let d be the remaining vertex. If d beats all three or loses to all three, there are no twin pairs: triangle vertices differ toward their remaining triangle vertex, and a triangle vertex has mixed orientations toward the two others while d has uniform orientations. The unique source/sink is d, so G consists of the edge d5.

Otherwise d beats one or two triangle vertices. Reversing all arrows preserves twins and sources/sinks. After doing so if necessary and cyclically relabelling a,b,c, assume d beats only a. The arrows are a->b, b->c, c->a, d->a, b->d, c->d. There is no source/sink. The only twin pair is c,d, both beating a and losing to b. Each other pair differs toward an exterior vertex, as the displayed arrows show. Thus G consists of one edge. These cases exhaust T and establish the candidate assertion analytically.

In the one-edge case at most one pair range is8. Integrality gives

    sum_(i<j)r_ij<=8+9*7=71.                    (4)

## 5. The canonical five-cycle coordinates

In the five-cycle case the normalized four-vertex tournament is transitive. It is therefore equivalent, by legal switching and class relabelling, to the cyclic tournament on indices i in Z/5Z,

    c_ij=1 iff j-i belongs to{1,2} modulo5.

For an explicit verification, normalize this cyclic tournament at vertex4 with t_0=t_1=t_4=0 and t_2=t_3=1. Its remaining four vertices have transitive order2->0->3->1. Every transitive four-vertex tournament is a relabelling of this order, proving sufficiency of the equivalence.

Each cyclic row c_i has even weight two, so p_k dot c_i=c_ik. At p_i the positive endpoint is one of i+1,i+2 and the negative endpoint is one of i-1,i-2. Define the actual choice bits

    a_i=1 for positive endpoint i+2, or0 for i+1;
    b_i=1 for negative endpoint i-2, or0 for i-1.

The positive endpoint holds token(p_i,0); the negative endpoint holds(p_i,1). Put K=sum_i(a_i+b_i). These ten bits completely specify the five remaining oriented edges. Direct substitution into the three comparisons shows that G consists of the five distance-two pairs{i,i+2}. The other five pairs are adjacent pairs{i,i+1}.

## 6. Exhaustive control of row-difference types

Every nonzero class in V has a unique representative e_T with1<=|T|<=2, using complement when a set has size at least3. Fix a pair I of classes and its three-class complement J. Its six weight-two crossing frequencies form K_(2,3). If a=|T intersect I| and b=|T intersect J|, the number active under row difference[e_T] is

    a(3-b)+(2-a)b.

For singleton T this is3 if its vertex lies in I and2 otherwise. For pair T it is6 if T=I,3 if it meets I once, and4 if T lies in J. Singleton T activates the four p_k with k outside T. Pair T activates only the two p_k with k in T. By the absolute-support bound in(2), all directions are therefore at most6 except possibly T=I and the two singleton directions within I. This accounts for all fifteen nonzero row differences, including directions not used by a singleton maximizer.

## 7. Exact distance-two ranges

Take I={0,2}; rotation supplies every other case. For T=I the six crossing low-frequency signs align at row d=e_1+e_2: for k in{1,3,4}, d_0+d_k=c_0k and d_2+d_k=c_2k. The active high frequency p_0 crosses exactly when it uses2, that is a_0=1, and p_2 crosses exactly when it uses0, that is b_2=1. Their signs also align: p_0 dot d=0=c_20 and p_2 dot d=1=c_02. Thus this difference attains6+a_0+b_2.

The same number bounds this direction by support size. When a_0+b_2>=1 the other exceptional singleton directions have bound7, no larger than6+a_0+b_2. When both bits vanish, singleton T={0} cannot attain7 because one of its four active high frequencies is p_2, which cannot cross without using0. Similarly T={2} cannot attain7 because p_0 lacks2. The other directions are at most6 by Section6. Hence exactly

    r_{i,i+2}=6+a_i+b_(i+2),
    sum_(distance-two pairs)r_ij=30+K.           (5)

## 8. Adjacent ranges and a shared deficit count

Take I={0,1}. In direction T=I the six crossing low-frequency signs cannot all align. Their equations would give d_0+d_1=c_0k+c_1k for k=2,3,4, but the right sides are0,1,0. A sum of six signed terms is even; failure of full alignment makes it at most4. With the two active high terms the entire direction is at most6.

By Section6, range7 can occur only for singleton T={0} or T={1}. It requires all three low terms and all four active high terms to be+1.

For T={0}, choose d_0=0. Low alignment forces d_2=1, d_3=d_4=0; write d_1=t. At p_2 every possible edge crosses I and the cut coefficient is -1: its possible endpoint in I is0 or1 and c_02=c_12=1. Since p_2 dot d=t, alignment forces t=1. Now p_1 must use0 to cross, and p_3 dot d=0 forces p_3 to cross through positive endpoint0 rather than negative endpoint1. In particular b_1=0 and a_3=1 are necessary.

For T={1}, choose d_1=0. Low alignment forces d_2=d_3=1,d_4=0; write d_0=t. Again p_2 has cut coefficient -1, while p_2 dot d=t+1, forcing t=0. The frequency p_0 must use1 to cross. Now p_3 dot d=1 forces p_3 to cross through negative endpoint1. In particular a_0=0 and b_3=1 are necessary.

Define the bit h_i by the logical OR

    h_i=[(b_(i+1)=0 and a_(i+3)=1)
          or (a_i=0 and b_(i+3)=1)].

The preceding necessary conditions give r_{i,i+1}<=6+h_i. They need not be sufficient. Every h_i=1 requires a zero among b_(i+1),a_i. Each of the ten variables occurs in this last test for exactly one i. Consequently

    sum_i h_i<=sum_i[(1-b_(i+1))+(1-a_i)]=10-K.

Together with(5), this proves

    sum_(i<j)r_ij<=30+K+30+(10-K)=70            (6)

in the five-cycle case. Combining(4),(6) with(1) and singleton sum30 proves Theorem Z5-B.

## 9. A proved classification of the first singleton-deficit case

**Lemma Z5-D1. If sum_i r_i=29, the maximizing-difference map p has rank four. After relabelling, exactly one of the following two alternatives holds:**

1. Its image is the even five-bit space, and exactly one frequency loses one unit from its possible contribution2 to the singleton sum. Every other frequency contributes2.
2. Its image is the hyperplane p_1+p_2+p_3+p_4=0. Every frequency attains its pattern contribution bound min(2,weight(p)); in particular the unique weight-one pattern e_5 contributes1 and every other nonzero pattern contributes2.

Proof. For arbitrary singleton maximizing rows, put t(a)=weight(p(a)). An edge contribution h_i(a)-h_j(a) is at most min(2,t(a)). If the image D has rank rho and n_1 weight-one words, each pattern has2^(4-rho) preimages. The zero pattern contributes0 and every nonzero non-unit pattern contributes at most2. Thus

    sum_i r_i
      <=32-2^(5-rho)-2^(4-rho)n_1.              (7)

Rank at most3 bounds this by28. Rank four gives a hyperplane v dot p=0, with n_1=5-weight(v), and(7) is25+weight(v). To reach29, weight(v) must be4 or5. Weight5 gives the even space and capacity30; the fifteen individual losses are nonnegative integers summing to1, proving alternative1. Weight4 gives capacity29 and thus zero loss at every frequency. After relabelling the unused coordinate is5, and e_5 is the only weight-one pattern, proving alternative2. The map is an isomorphism in either case, so each displayed pattern denotes an actual unique frequency. This proof does not assert that the alternatives necessarily occur; it exhausts the possibilities if the singleton sum is29.

## 10. Exact obstruction and decisive next test

For singleton deficit D=30-sum_i r_i, the full five-class target needs

    80-sum_(i<j)r_ij>=8-D.

Theorem Z5-B handles D=0 with at least nine units of pair deficit. The individual pair bound handles D>=8. This leaves D=1,...,7, without any assertion that the boundary estimate persists under a defect.

The precise first unresolved test is to prove sum r_ij<=73 for the two D=1 geometries in Lemma Z5-D1, or exhibit exact row ranges and oriented endpoints violating that auxiliary bound. In alternative1, the unique defective frequency may be weight two, destroying one of the exact tournament relations or the forced low-frequency endpoints. In alternative2, the singleton maximizing directions have a four-term relation rather than the five-term relation used above. Therefore the tournament classification and cyclic ten-bit parametrization proved here do not directly apply to these cases. This is the exact present obstruction to extending the proof, rather than an assumed universal inequality.

Even a solution of D=1 leaves D=2,...,7. Even complete C5 would leave the original all-separated none-sharp target for C>=6. No actual S-0001 counterexample, full proof, matching lower-bound partition, or infinite-game conclusion is claimed.

## 11. Input manifest, evidence, and status

Actual external mathematical files read in W3 were exactly:

1. `ROUTES/ZONOTOPE/SEARCH_BRIEF_W3_v1.md`.
2. `STATEMENT.md`.
3. `PROVED.md` revision P-0002, including the promoted COMPONENT-AVERAGING-001 v1 statement; no linked audit was opened.
4. `CANDIDATES/COMPONENT_AVERAGING_v1/CANDIDATE_PROOF_v1.md`.
5. `CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md`.
6. `ROUTES/ZONOTOPE/SEARCH_DELIVERABLE_W1R2_v1.md`, partly truncated in the combined display.
7. `ROUTES/ZONOTOPE/SEARCH_DELIVERABLE_W1R2_v2.md`, reread completely.
8. `ROUTES/ZONOTOPE/SEARCH_DELIVERABLE_W2_v1.md`, reread completely.
9. `ROUTES/ZONOTOPE/HIGHER_CLASS_WORKING_W2_v1.md`.

The root later supplied an operational allowlist amendment replacing future mutable PROVED.md reads by `ROUTES/SHARED_PROMOTED_P0003.md`; that snapshot was not read. No future PROVED.md read occurred. The message reported promotion of the four-class theorem; this is not a mathematical premise of the new boundary proof. The optional ROOT_DUAL_WIDTH candidate was not read.

Own W3 artifacts: `INPUT_MANIFEST_W3_v1.md`, `WORKING_W3_v1.md`, `WORKING_W3_v2.md`, and this final deliverable. All were created as new versions; no earlier version was edited. Their content was not reread through a tool before this final version was frozen. The displayed proofs repeat the needed W1/W2 reasoning, and the promoted component statement is used only to state its scope limitation.

No other candidate, audit, registry, sibling route, source archive, public source, old input merely mentioned inside a permitted deliverable, or other agent conversation was read. No subagents were used. No mathematical enumeration, executable experiment, solver, hash calculation, or numerical test ran; tool operations were allowed document reads/writes and messages to root. Thus there is no unregistered computation or unperformed run represented as evidence. All verification here is the worker's own analytic check; no independent or cross-family audit has run.
