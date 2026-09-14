# CODING W1R2: exact circuit probabilities and a six-class obstruction

Frozen output: **SEARCH_DELIVERABLE_W1R2_v1.md**, designation **CD-W1R2-001**.

Assignment: IW1-CODING-0001, resumed under `RESTART_W1_v2.md`; fixed statement S-0001. This is one bounded continuation of W1, with no inherited mathematical claim or independent-wave credit from an interrupted agent.

**Status of every new mathematical result below: candidate.** Complete paper derivations are supplied, but no verifier, hostile audit, independent reconstruction, promotion, or cross-family review has run. This deliverable neither proves nor refutes S-0001.

## Results and exact attempted claim

The new results are an exact formula for the probability that a frequency circuit is active with odd desired syndrome, retaining all shared class bits; a weighted circuit-packing lower bound for aggregate decoding error; and an exact six-class none-sharp obstruction to obtaining the target solely from deterministic circuit weights.

The precise auxiliary claim tested is:

> For every all-separated, none-sharp dimension-four partition, there exist deterministic nonnegative weights on minimal frequency circuits, with total load at most one at each frequency, whose expected weighted count of active odd-syndrome circuits is at least 9/16.

This auxiliary claim is false for the explicit partition in Section 5: every such certificate is at most 15/32. The full orientation-sensitive decoding mechanism remains viable; the obstruction concerns this particular static packing relaxation. The target itself remains unresolved.

## 1. Definitions and decoding correspondence

For an arbitrary all-separated partition in dimension d, write u_a and v_a for the distinct classes containing (a,0) and (a,1), respectively. The class bits e_c are independent and fair before any conditioning. Set

    D(e) = {a != 0 : e_(u_a) != e_(v_a)},
    r_a(e) = e_(u_a) for a in D(e),
    delta(e) = min_(x in F_2^d) #{a in D(e) : a dot x != r_a(e)}.

A frequency circuit Q is an inclusion-minimal nonempty set of distinct nonzero frequencies with sum_(a in Q) a=0. No circuit has size one or two. Every circuit has size at most d+1: deleting any one of its elements leaves an independent set, whose size is at most d. In dimension four the circuit sizes are therefore 3, 4, and 5.

Call Q **bad at e** when Q is contained in D(e) and sum_(a in Q) r_a(e)=1 modulo two. This definition retains both the activated locations and their orientations.

For completeness, the connection with S-0001 does not rely on treating the candidate KD-0001 derivation as a promoted premise. At a frequency with equal endpoint bits, its score contribution is zero when both are zero and one when both are one. At a frequency with unequal endpoint bits, the score contribution is one precisely when a dot x=e_(u_a). If B(e) counts frequencies whose endpoint bits are both one, it follows directly that

    max_x S_e(x) = B(e)+|D(e)|-delta(e).

At each individual frequency the two endpoint classes are distinct, so their two bits are independent and fair, giving E B=(2^d-1)/4 and E|D|=(2^d-1)/2. These marginal equalities use no independence between frequencies. Consequently

    A_d(pi) = 3(2^d-1)/4-E delta.

For d=4, S-0001 requires E delta>=9/16.

## 2. Exact bad-circuit probability with shared bits

Fix Q and form its class multigraph G_Q. Its vertices are precisely the classes incident to tokens at the frequencies in Q. The frequency a gives the edge with endpoints u_a and v_a, retaining u_a as its distinguished endpoint. Parallel edges are allowed. There are no loops because the partition is all separated. Write v(Q) for the number of incident vertices, k(Q) for the number of connected components, and m_j for the edge count of component j. Let p_Q be the probability that Q is bad.

**Probability formula.** If G_Q is not bipartite, then p_Q=0. If G_Q is bipartite, choose a coloring h_v in F_2 in each component satisfying h_u+h_v=1 on every edge, and put

    eta_Q = sum_(a in Q) h_(u_a) modulo two.

Then

    p_Q = 2^(k(Q)-v(Q)-1),
        if at least one component has odd edge count;

    p_Q = eta_Q * 2^(k(Q)-v(Q)),
        if every component has even edge count.

In the second case eta_Q is independent of all choices of component colorings. In particular, every odd-size frequency circuit obeys

    p_Q = 0 if G_Q is not bipartite,
    p_Q = 2^(k(Q)-v(Q)-1) otherwise.

**Proof.** All edges of Q are active exactly when their endpoint bits satisfy e_u+e_v=1. A solution is a two-coloring of G_Q; hence no solution exists if G_Q is not bipartite. When it is bipartite, every solution on component j is uniquely of the form

    e_v = t_j+h_v,

where t_j is one arbitrary bit. Indeed the displayed assignment satisfies every edge equation; conversely, subtracting h from any solution yields equal values at adjacent vertices and therefore a constant value on each connected component. There are exactly 2^k(Q) solutions among the 2^v(Q) equally likely assignments on the incident classes, so the activation probability is 2^(k(Q)-v(Q)). Bits of all other classes are unrestricted, and integrating them out changes no factor. Conditional on activation, the t_j are independent fair bits because every one of their 2^k(Q) assignments has the same unconditional probability.

On an active assignment the desired syndrome is

    sum_(a in Q) e_(u_a)
      = eta_Q + sum_j (m_j modulo two) t_j.

If at least one coefficient is one, exactly half of the assignments of t give syndrome one: fixing all other t's determines that t uniquely. Otherwise the syndrome is the constant eta_Q. Flipping the chosen coloring on component j changes eta_Q by m_j modulo two, which is zero in the constant-syndrome case. This proves all formulas, including independence from the coloring choices where required. If |Q| is odd, at least one m_j is odd, establishing the last assertion. No independence between different circuits has been used. QED.

## 3. Circuit packing and exact transversal formulation

**Packing theorem.** Let w_Q be deterministic nonnegative real weights on any collection of frequency circuits, satisfying

    sum_(Q containing a) w_Q <= 1 for every nonzero frequency a.

Then for every class-bit assignment e,

    delta(e) >= sum_Q w_Q 1_(Q bad at e),

and therefore

    E delta >= sum_Q w_Q p_Q.                         (CP)

The p_Q in Section 2 make this an exact, orientation-sensitive and shared-bit-safe aggregate lower bound.

**Proof.** Fix a row x and let E_x be its error set in D(e). For a bad circuit Q,

    sum_(a in Q) 1_(a in E_x)
      = sum_(a in Q) (a dot x+r_a(e))
      = 1 modulo two.

Thus Q contains at least one element of E_x. Multiplying this inequality by w_Q and summing over bad Q gives

    sum_(Q bad) w_Q
      <= sum_(a in E_x) sum_(Q bad, Q containing a) w_Q
      <= |E_x|.

Minimize the right side over all rows, including zero, to obtain the pointwise inequality. Take expectation and use finite linearity of expectation to obtain (CP). Shared class bits may make the bad-circuit indicators arbitrarily dependent; no step factors their probabilities. QED.

**Exact transversal identity.** For each fixed e, let tau(e) be the smallest size of a subset T of D(e) meeting every bad circuit. Then delta(e)=tau(e).

**Proof.** The preceding parity calculation shows that every row's error set meets every bad circuit, so tau<=delta. Conversely, fix a hitting set T and put R=D(e)\T. We claim the equations a dot x=r_a(e), for a in R, are simultaneously solvable.

First every zero-sum subset W of R has even desired syndrome. To see this, if W is nonempty choose an inclusion-minimal nonempty zero-sum subset Q of W. This is a circuit. It is not bad because it is disjoint from T, so its desired syndrome is zero. Remove Q from W; the remaining set is again zero-sum and its desired syndrome is unchanged. Repeating this finite process decomposes W into disjoint circuits of zero syndrome, and hence W itself has zero syndrome.

Define a map f on the span of R by f(sum_(a in U)a)=sum_(a in U)r_a(e), for subsets U of R. If two subsets have the same vector sum, their symmetric difference is a zero-sum subset and has zero syndrome by the preceding paragraph. Thus f is well-defined. Symmetric difference also proves additivity, so f is a linear functional. Choose a basis of span(R), extend it to a basis of F_2^d, and assign arbitrary values, for example zero, on the added basis vectors to extend f linearly. Every linear functional on F_2^d equals dot product with some x: take x_i to be its value on standard basis vector i. This x matches all frequencies in R and has at most |T| errors on D(e). Thus delta<=tau. The argument covers empty R and empty collections of bad circuits. QED.

The identity shows why state-dependent packing or stronger hitting-set inequalities may improve (CP). It does not assert that the fractional packing relaxation is integral, or that expectation can be moved through its maximum as an equality.

## 4. Exact obstruction partition

Let the six classes be indexed 0,1,2,3,4,5. Associate the vectors

    p_0=0, p_1=e_1, p_2=e_2, p_3=e_3, p_4=e_4,
    p_5=e_1+e_2+e_3+e_4

to these indices. For each 0<=i<j<=5, define a_(ij)=p_i+p_j and assign

    (a_(ij),0) to class i,
    (a_(ij),1) to class j.                            (K6)

This specifies each of the thirty labelled tokens exactly once. Indeed the edges 0i for 1<=i<=4 give the four weight-one vectors; edges ij with 1<=i<j<=4 give the six weight-two vectors; edges i5 for 1<=i<=4 give the four weight-three vectors; and edge 05 gives the unique weight-four vector. These are disjoint sets exhausting the fifteen nonzero vectors. Each class contains five tokens and is nonempty. Complementary tokens always lie in different classes.

**Every hyperplane restriction is nonsharp.** Fix any nonzero z, and write w for its number of nonzero coordinates. The number of labels p_i satisfying p_i dot z=1 is

    w+(w modulo two).

This is 2 for w=1 or 2 and 4 for w=3 or 4. The edge frequency a_(ij) lies in H_z exactly when p_i dot z=p_j dot z. Consequently the surviving class graph is K_4 disjoint union K_2 for every one of the fifteen z. All six classes survive, and there are exactly six plus one edges as required for a rank-three restriction.

The only six-class sharp template in S-0001 is T4. Its edges are 01,02,03,04,14,24,45, which form a connected graph. The other templates have four or five classes. Frequency permutations, endpoint swaps, and class renamings preserve the number of incident classes and connectivity of the underlying class graph. Therefore a six-class graph K_4 disjoint union K_2 cannot belong to any of the labelled sharp templates under any allowed transformation. By S-0001's admitted catalog identity, all restrictions are nonsharp. This reasoning covers every nonzero z without an orbit-coverage assumption.

Thus (K6) belongs to the exact target domain. We do not claim that its A_4 violates the target; no exact score is asserted here.

## 5. Every static circuit certificate for (K6) is too small

Fix any frequency circuit Q for the partition (K6). Its class graph is a simple subgraph of K_6, since the fifteen frequencies label distinct edges. If it contains a simple cycle Z, the frequency sum around that cycle is zero: each p_i on the cycle appears exactly twice in the sum of its edge labels. Since Q is an inclusion-minimal zero-sum frequency set and Z is a nonempty subset of Q, this forces Z=Q. Consequently the class graph of Q is either a forest or exactly one simple cycle.

The circuit size m belongs to {3,4,5}. A cycle of odd size cannot have all edges active, since summing e_u+e_v=1 around that cycle would give 0=1. Its bad probability is zero. If the graph is a four-cycle, it has v=4 and k=1. Thus its activation probability is 2^(1-4)=1/8, and p_Q<=1/8 regardless of the orientations. The orientation may make the syndrome constantly zero, but an upper bound does not require deciding that case.

If the graph is a forest with m edges, then v-k=m. For completeness, in each finite connected acyclic component with at least one edge, a longest simple path has a leaf endpoint; removing that leaf and its incident edge preserves connectedness and acyclicity, so induction gives edges=vertices-1. Summing this equality over components gives v-k=m. The probability formula in Section 2 then yields the following exact bounds:

* m=3: at least one component has odd edge count, so p_Q=2^(-4)=1/16.
* m=4: activation probability is 2^(-4)=1/16, so p_Q<=1/16.
* m=5: at least one component has odd edge count, so p_Q=2^(-6)=1/64.

In every case, including the cycles, we therefore have

    p_Q <= |Q|/32.

Now take any deterministic weights allowed by the packing theorem. Their certificate value is bounded above by

    sum_Q w_Q p_Q
      <= (1/32) sum_Q w_Q |Q|
      = (1/32) sum_(a != 0) sum_(Q containing a) w_Q
      <= 15/32.

The target threshold is 9/16=18/32, strictly greater than 15/32. Hence no deterministic weighted packing of minimal frequency circuits proves the required threshold for this admissible partition. This proves the stated auxiliary obstruction without numerical enumeration or optimization.

## 6. Gap, smallest known obstruction, and next decisive test

**Exact remaining gap.** The desired universal bound is E delta>=9/16. The packing theorem is valid but cannot by itself attain that threshold using weights fixed before the class bits are seen: the partition (K6) caps every such certificate at 15/32. This is a deficiency of the certificate's lower bound, and supplies no upper bound on the actual E delta. The local rank-three incidence method's quoted 15/32 threshold is numerically the same, but no claim of equivalence between the two relaxations is made.

**Smallest known obstruction in this deliverable.** The fully specified witness (K6) has six classes and is in dimension four, the required target dimension. Minimality in class count is **unknown**: partitions with three, four, or five classes have not been exhaustively or theoretically excluded as smaller obstructions. No claim of a globally smallest obstruction is made. There is no known target counterexample here.

**Next decisive test.** For each of the 64 class-bit states of the specified (K6) partition, form its bad circuits and maximize fractional circuit packing with the same per-frequency loads, now permitting the maximizing weights to depend on the entire state. Compute the exact average of these 64 optimal values and compare it with 9/16. If it is below 9/16, state-dependent fractional packing also fails on this witness; if it is at least 9/16, that resolves this witness's obstruction but leaves the universally quantified none-sharp problem open. All states must retain the original six shared bits. The exact transversal identity supplies an independent definition of the integral decoder to compare against, without asserting equality with the fractional optimum.

No computation for this proposed test is authorized by this deliverable. Before execution, root must register a named, versioned source and a runtime estimate, timeout, log path, and output path. A full proof would still need a universal structural inequality relating the fifteen nonsharp exclusions to these statewise quantities. Merely averaging optimal decoders would re-express the target rather than prove it.

## 7. Dependency statuses, audit checks, and full manifest

S-0001 supplies the exact definitions and literal catalog. P-0001 records SRC-CATALOG as an admitted supplied-source proposition with inherited promoted status; this campaign has not rerun its audit. That catalog identity is used only to establish that (K6)'s local graphs are nonsharp. The external rank-three gap theorem is not used as a premise in any new proof here. Its numerical incidence threshold is mentioned only for comparison in Section 6. KD-0001 is candidate and motivated the decoding notation, but all identities needed for the new claims are derived in this deliverable. No stronger inherited status attaches to the new claims.

The probability proof explicitly permits parallel edges, disconnected class graphs, arbitrary degrees, singleton classes, and unused global classes. The obstruction itself has a simple connected global graph and disconnected induced local graphs, retaining all original class bits. Every row including zero is present in the decoder. Restrictions neither split nor merge classes. The only maximization-expectation passage used in a proof is a pointwise lower bound followed by linearity of expectation. No symmetry reduction, empirical completeness claim, or off-route theorem is used.

Actual external/assignment mathematical files read, exactly:

1. `STATEMENT.md` — S-0001.
2. `ROUTES/CODING/RESTART_W1_v2.md` — CODING-W1R2 amendment.
3. `ROUTES/CODING/SEARCH_BRIEF_W1_v1.md` — IW1-CODING-0001.
4. `ROUTES/CODING/BASELINE_AUDIT_AC0001.md` — AC-0001.
5. `ROUTES/CODING/BASELINE_FAILED_F0001.md` — F-0001.
6. `ROUTES/CODING/BASELINE_PROVED_P0001.md` — P-0001.
7. `ROUTES/CODING/KILL_BRIEF_v1.md` — KB-0001.
8. `ROUTES/CODING/KILL_DELIVERABLE_v1.md` — KD-0001, candidate.

Items 2 and 3 were reread after the environment interruption. The other inputs remained available from the same W1R2 context. The agent's own saved candidate notes were developed into this deliverable; they are not independent premises. No other route, current root registry, CANDIDATES, AUDITS, source archives, external web sources, or earlier agent conversations were read. No subagents or executable mathematical calculations were used. File-reading and file-writing tools were the only tool operations apart from messages to root.

Exact output versions:

* `ROUTES/CODING/INPUT_MANIFEST_W1R2_v1.md` — initial input manifest.
* `ROUTES/CODING/WORKING_W1R2_v1.md` — candidate, incomplete working notes with early saved proof pieces.
* `ROUTES/CODING/SEARCH_DELIVERABLE_W1R2_v1.md` — this immutable candidate deliverable, CD-W1R2-001.

Any mathematical correction to this finished deliverable must appear in v2 or later, without editing v1. Root determines any W1 credit after synthesis; this file awards none. The full S-0001 target remains candidate and unresolved.
