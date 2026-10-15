# Levine’s two-player hat problem: multiscale universal upper bound UB003

Version: UB003 v1 proof packet. Assembled 7 October 2026 UTC.

Result: V_2 <= 265/744 - 3/100352.

Status: promoted at 21:56 UTC on 7 October 2026, recorded as P0025. This covers every deterministic measurable strategy pair on infinite independent fair-sign stacks, with no finite-prefix restriction, bounded-output assumption, or attainment requirement. The complete finite-dimensional decrement formula is in the unchanged theorem contract below.

The exact target V_2 = 7/20 remains unresolved. This packet supplies no lower-bound witness, equality classification, optimality claim, proof, or refutation of that target.

No different-model-family or human audit has run. The highest recorded status is promoted, not independently audited. Leakage review, hostile audit, proof-blind reconstruction, and comparison passed at the precise versions identified in the promotion record. This assembly is administrative: no new mathematics, mathematical execution, source replay, or fresh audit is claimed.

## How to read this packet

The sole imported mathematical premises of UB003 are WRA001 (P0023), SDA001 (P0024), FEO001 (P0019), and UB002 (P0020). Their exact interfaces, the full WRA001/SDA001/FEO001 proofs, and the complete antecedent UB002 delivery packet are included unchanged. The antecedent appendix retains the E4 source interface and its transitive provenance boundary; it is not a fresh reconstruction of the underlying historical computation.

All reproduced source bodies retain their original bytes, headings, dates, and status language. Historical phrases such as “candidate,” “no promotion,” “comparison pending,” or “no mathematical search has begun” describe the source document’s creation stage. They do not supersede the current UB003 promotion record or turn historical baseline text into the present campaign status. Likewise, prior UB002 conclusions remain antecedent results rather than the latest bound. Assembly headings and source-identification wrappers are separate from the reproduced bodies.

The comparison accepts equivalent player-exchange/token-reversal couplings and the identical all-rank recurrence. Its ancillary rational terminal estimate differs from the author’s series estimate; no identity between those two numerical certificates is claimed.

## Inherited E4 limitations

Historical computational correctness and isolated reconstructions are inherited, not rerun here. Some older selected-plane separate archival manifests are unavailable; embedded hashes and full reports are retained. The older nonseparated mechanism-comparison limitation is excluded by the narrowed dependency closure. The missing balanced-transfer brief/author manifest does not affect the admitted E4 interface. Historical human attestations are provenance, not a current outside-family audit. These remain transitive limitations of UB003. A substantive defect in an inherited premise requires retraction and dependent-version review.

## External referee priorities, in risk order

1. Inherited E4 source and UB002 finite-base provenance
2. Weighted common-extremizer range theorem
3. Correlated cut/subspace deletion incidence
4. Arbitrary measurable infinite coupling and partition domination
5. Normalizations and rational tail estimate

## Cadence and provenance boundary

The full promotion, hostile audit, reconstruction, and comparison records are reproduced below. The promotion also gives precise hashes for the leakage record, gate input manifests, author-input manifest, and checklist. Those additional hashes are reported historical bindings, not newly opened or freshly verified artifacts in this assembly. The companion UB003_PACKET_MANIFEST_v1.md records the exact directly read input hashes, packet hash, and byte ranges of every unchanged source body. Its own hash is reported separately to avoid a circular self-hash.



---

## 1. Exact UB003 proof (unchanged)

Source: `CANDIDATES/MULTISCALE_UNIVERSAL_BOUND_v1/PROOF_v1.md`

SHA256: `154e9275bb824c97884a617ea424f462271942bc3bf02ec93ebc66a79a8c0c8d`

<!-- BEGIN UNCHANGED SOURCE -->

# Modular multiscale universal bound: complete proof v1

Date: 2026-10-07 UTC. New candidate, frozen initial author version. No audit, independent reconstruction, promotion, or exact-target completion is claimed.

## 1. Scope and the four imported interfaces

Only the four supplied mathematical interfaces WRA001 (P0023), SDA001 (P0024), FEO001 (P0019), and UB002 (P0020) are imported. Their exact source texts are copied without modification into the four accompanying STATEMENT files. Historical status language inside those copies is preserved; the production brief designates the statements as the premises for this proof. In particular, UB002 supplies its stated universal rank-five finite inequality. Its underlying dependencies are not independently imported or read. None of the stronger claims in the allowlisted W2 search document is a premise. All other substantive bridges and numerical estimates needed here are proved below.

For d>=1 write V=F_2^d, V*=V minus {0}, q=2^d-1, and J_d=V* times F_2. A complete partition pi is any partition of all 2q tokens (a,b) into nonempty actual classes. It may identify any tokens, including (a,0) with (a,1). Put an independent fair bit E_C on every distinct actual class C; all occurrences of C use that same bit. Define

T_pi(x,E)=sum_{a in V*} E_[a,a dot x],
A_d(pi)=E[max_{x in V} T_pi(x,E)],
B_d=sup_pi A_d(pi)/(2q).

The bracket denotes the actual class in pi, not a distinct bit for each occurrence. The maximum includes every row x, including zero. These quantities are finite since 0<=T<=q. Call a partition separated when [a,0] and [a,1] are distinct for every a. Identifications between different labels remain completely unrestricted.

We prove, for every d>=5,

B_d <= 265/744 - sum_{j=6}^d 1/[224(2^(j-1)-1)^(3/2)],

where the sum is empty at d=5. For independent infinite fair-sign sequences X,Y and every deterministic measurable f,g:{-1,1}^N -> N with discrete target, put p(f,g)=P[X_{f(Y)}=Y_{g(X)}=1]. We prove

p(f,g) <= V_2 := sup_{f',g'} p(f',g') <= 265/744 - 3/100352.

## 2. Complete-partition domination

Suppose [a,0]=[a,1]=C for some a. Remove just these two tokens from C and make each a fresh singleton class. Keep all other identifications. Sample all original class bits, including E_C as an unused auxiliary if its class becomes empty. Let S(x) be the score of all labels other than a using those old bits. The old maximum is E_C+max_x S(x). For the new classes sample independent fair bits U_0,U_1 independent of the old bits. Conditional on the old bits, for every fixed row x,

E_U max_z[S(z)+U_{a dot z}] >= S(x)+1/2.

Taking the maximum of the right side over x gives E_U max_z[S(z)+U_{a dot z}]>=max_x S(x)+1/2. After averaging over old bits this is the old expected maximum, since E E_C=1/2. No independence of E_C from S is used. Thus the operation does not decrease A_d. It removes this same-label identification and creates none at any other label. Repeating at most q times gives a separated partition dominating the original one.

Let M_d be the supremum of A_d over separated partitions. Since that family is included among all partitions, and every partition is dominated by a member of that family, B_d=M_d/(2q). This is domination of expectations; pointwise domination is not asserted.

## 3. The rank-five starting value and the token convention

UB002 uses L_(a,b)(x)=(a dot x+b mod 2), whereas our score selects b=a dot x. We account explicitly for this reversal. Define the bijection sigma:J_5->J_5 by sigma(a,b)=(a,b+1). For any partition pi used here, define a partition pi' for UB002 whose class at (a,b) corresponds to the pi-class at sigma(a,b). This is a bijection of actual classes, so give corresponding classes the same independent fair bits. For each a and x, L_(a,b)(x) is one precisely at b=1+a dot x. Hence

sum_{(a,b) in J_5} L_(a,b)(x) E_{[sigma(a,b)]_pi}
= sum_{a in V*} E_[a,a dot x]_pi.

The scores and their full-row maxima agree for every bit assignment. Swapping both b-token labels for every a is permitted for every complete partition, whether separated or not. UB002's finite conclusion therefore gives A_5(pi)<=265/12 for every pi in our convention, and B_5<=265/(12*62)=265/744. No previously stated infinite numerical conclusion is needed.

## 4. An actual-cut estimate derived from FEO001

Fix d>=3 and a separated partition. Regard the actual classes as vertices and the label a as the undirected edge occurrence with endpoints [a,0],[a,1]. These endpoints are distinct. Parallel occurrences and disconnected components are allowed. Define the random active set

A={a in V*: E_[a,0] != E_[a,1]}.

For any three-dimensional linear subspace U of V, choose a linear isomorphism F_2^3 -> U. Its seven nonzero labels and their edges meet FEO001's hypotheses. Consequently there are distinct nonzero u,v in U for which the three edge occurrences labelled u,v,u+v form a bipartite multigraph. The labels are distinct since u,v are distinct nonzero vectors in characteristic two. This choice depends only on the fixed partition and U, not on the random bits.

Let W be the set of vertices used by these three occurrences, and let c be their number of connected components. A connected bipartite graph with at least one edge has exactly two assignments of bits to its vertices that give opposite bits across every edge: choose the bit at a root and then each vertex's bit is forced by the parity of a connecting path; bipartiteness makes this consistent. The choices in distinct components are independent. Thus exactly 2^c of the 2^|W| equally likely actual-vertex bit assignments cut all three occurrences, and the probability is 2^{-(|W|-c)}. Each connected component with m edge occurrences has at most m+1 vertices: starting from one vertex, a sequence of edges reaching every vertex must introduce at least one edge for every new vertex. Summing over components gives |W|-c<=3, even with parallel occurrences. The cut probability is therefore at least 1/8. Bits at unused vertices do not affect this probability.

On that event {u,v,u+v} is an odd-cardinality subset of A intersect U with vector sum zero. Thus every U satisfies SDA001's hypothesis with r=3 and p=1/8. The random set A is measurable, being defined by finitely many bit comparisons. Applying SDA001 yields

E tau(A) >= (1/8)q/7 = q/56,
where tau(A)=min_{t in V*}|A intersect t-perp|.

This argument uses independence only for actual classes. It never treats edge activations as independent.

## 5. Weighted ranges and the uniform defect

For this fixed separated partition put

C(E)=sum_{a in V*}(E_[a,0]+E_[a,1])/2,
c_a=(E_[a,0]-E_[a,1])/2,
F(x)=sum_{a in V*} c_a(-1)^(a dot x).

Checking the cases a dot x=0 and 1 shows T_pi(x,E)=C(E)+F(x). Each nonzero c_a has absolute value 1/2 and its support is exactly A. For each linear frequency hyperplane H in V let F_H retain the terms with a in H. Let k=2^(d-1)-1 and define

R(E)=sum_H range(F_H)-k range(F),
range(G)=max_{x in V}G(x)-min_{x in V}G(x).

All ranges are over the full ambient row set V. Apply WRA001 for each bit assignment, using A and its coefficients. It gives

R(E) >= 2 sqrt(min_{t!=0} sum_{a in A intersect t-perp} c_a^2)=sqrt(tau(A)).

This includes A empty and identically zero F. Every t-perp has k nonzero vectors, so 0<=tau(A)<=k. Since k>0, the inequality sqrt(tau)>=tau/sqrt(k) follows by squaring when tau>0 (it reduces to tau<=k), and is equality at tau=0. Section 4 now yields the uniform estimate

E R >= E tau/sqrt(k) >= q/[56 sqrt(k)], d>=3.

## 6. Hyperplane restrictions, expected ranges, and the recurrence

There are exactly q distinct hyperplanes of V. To see this, each nonzero vector t defines the kernel of the nonzero functional a->a dot t; every hyperplane is such a kernel by extending a basis, and two nonzero functionals with the same kernel are equal over F_2. Thus the kernels are indexed without multiplicity by V*. For any fixed nonzero a, the condition a dot t=0 has 2^(d-1) solutions t, exactly one zero, so a lies in exactly k hyperplanes. Each H has k nonzero labels.

Restrict pi to the tokens (H minus {0}) times F_2, intersecting its classes with this token set and discarding empty intersections. This is an actual complete partition of the restricted tokens. A single old class has only one intersection, so no old bit is artificially split. Different retained classes keep independent fair bits. The partition remains separated. Choose a basis h_1,...,h_(d-1) of H. Each frequency a=sum_i alpha_i h_i corresponds to alpha in F_2^(d-1), and

a dot x = sum_i alpha_i(h_i dot x).

The row map x->(h_1 dot x,...,h_(d-1) dot x) is onto F_2^(d-1): the independent h_i give independent linear functionals under the nondegenerate dot product, hence this map has rank d-1. Alternatively extend the h_i to a basis and prescribe the values of a linear functional on that basis, then represent that functional by the dot product with x. Therefore the ambient rows repeat but do not omit any restricted row. The maximum score of this restriction over V is exactly its full (d-1)-dimensional maximum. Denote its expected maximum by A_H; it satisfies A_H<=M_(d-1).

Complement all actual class bits simultaneously. This bijection preserves their independent fair law, sends every c_a to -c_a, and sends F and every F_H to their negatives. Thus E min F=-E max F, since min(-F)=-max F. All functions are bounded, so subtraction of expectations is legitimate. It follows that E range(F)=2 E max F. Each class bit has mean 1/2 irrespective of reuse, giving E C=q/2. Hence

A_d(pi)=q/2+(E range(F))/2.

The identical complement argument on a restriction gives

A_H=k/2+(E range(F_H))/2.

There are q hyperplanes. Subtracting k times the first identity from the sum of the second identities cancels the constants qk/2 and yields

sum_H A_H-k A_d(pi)=(E R)/2.

Using A_H<=M_(d-1) and the uniform defect bound from Section 5, we obtain, for every separated pi and d>=3,

k A_d(pi) <= q M_(d-1)-q/[112 sqrt(k)].

Taking a supremum over separated pi, then dividing by 2qk, gives

B_d <= M_(d-1)/(2k)-1/[224 k^(3/2)]
     = B_(d-1)-1/[224(2^(d-1)-1)^(3/2)].

The equality uses 2k=2(2^(d-1)-1), exactly the denominator defining B_(d-1). Section 2 supplies the statement for all partitions. No common optimizer for different restrictions or attainment of any supremum is required. Starting with Section 3 and applying this recurrence for j=6,...,d proves the claimed finite-dimensional bound, with no recurrence needed at d=5 itself.

## 7. Exact transfer to all measurable infinite strategies

Fix an arbitrary measurable pair f,g and an arbitrary d>=1. On an auxiliary product space let (Z_i)_(i in N) be independent uniform V-valued vectors, and independently let Y be a sequence of independent fair signs. For every token (a,b) define the entire infinite sequence

X_i^(a,b)=(-1)^(a dot Z_i+b), i in N,
and J_(a,b)=g(X^(a,b)).

For a!=0 the linear form a dot Z_i is fair: choose a coordinate where a is one, and toggling that coordinate pairs its zero and one values. Independence of the Z_i gives independence across all i for this fixed token. Thus every finite collection of coordinates of X^(a,b) has the fair product law, which identifies its law on the product sigma-algebra generated by cylinder sets. Consequently each X^(a,b) individually has the required infinite fair-sign law and is independent of Y. No joint independence between different token sequences is asserted or needed.

For fixed Z, equality of the finitely many indices J_(a,b) defines a complete partition pi(Z) of J_d. These indices are finite natural numbers, but need not have any deterministic common bound. Conditional on this fixed Z, the bits (1+Y_j)/2 at distinct used indices are independent fair bits. The score law is therefore exactly the finite partition model, with every identification preserved.

For each realization Z,Y take i=f(Y) and x=Z_i. Then X_i^(a,b)=1 if and only if b=a dot x. It follows pointwise that

sum_{a!=0, b in F_2} 1{X_{f(Y)}^(a,b)=1} 1{Y_{J_(a,b)}=1}
= sum_{a!=0}(1+Y_{J_(a,a dot x)})/2
<= max_{z in V} sum_{a!=0}(1+Y_{J_(a,a dot z)})/2.

The selected row can depend on Y; a pointwise maximum bounds it nevertheless. For fixed Z the expected right side over Y is A_d(pi(Z))<=2q B_d. Integrate over Z. Each of the 2q terms on the left has expectation p(f,g), from the individual marginal laws and independence just proved. Hence 2q p(f,g)<=2q B_d, or p(f,g)<=B_d.

For completeness, coordinatewise measurability makes each token sequence a measurable map into the countable product space, and composition with g makes J_(a,b) measurable. Equality tests among finitely many such indices make pi(Z) measurable with finite state space. Random-index evaluation is measurable because its inverse events are countable unions of the measurable events where the index equals i and the ith coordinate satisfies the condition. The full-row maximum is a maximum of finitely many measurable functions. All integrands above are bounded, so product integration is legitimate. The proof requires neither finite-prefix dependence nor finite-range outputs nor approximation of f or g. It applies to every measurable pair exactly. Taking their supremum shows V_2<=B_d for every d, without an interchange of a strategy supremum with a limit.

## 8. Limiting bound and the rational decrement

Write n=j-1, so n>=5. The positive series of decrements converges: 2^n-1>=2^(n-1) and sqrt(2^n-1)>=1, hence

1/[224(2^n-1)^(3/2)] <= 2^(1-n)/224,

and the right side has a convergent geometric sum. Let S be the sum of these decrements over n>=5. For every finite d Section 7 and the finite bound give V_2<=265/744 minus the corresponding partial sum. Passing to the increasing limit of the partial sums gives V_2<=265/744-S. Explicitly, if this inequality failed by a positive amount, convergence would give a partial sum within half that amount of S and contradict the corresponding finite inequality.

To bound S below, observe that 2^n-1<=2^n and sqrt(2^n-1)<=2^ceil(n/2). Therefore

1/[224(2^n-1)^(3/2)] >= 1/[224*2^(n+ceil(n/2))].

For n=5+2l and n=6+2l, l>=0, the exponents n+ceil(n/2) are 8+3l and 9+3l respectively. Pairing these two consecutive terms gives the reciprocal-power sum (1/256+1/512)8^(-l)=(3/512)8^(-l). The finite geometric identity sum_(l=0)^m 8^(-l)=(1-8^(-(m+1)))/(1-1/8), followed by its limit, yields

S >= (1/224)(3/512)(8/7)=3/(224*448)=3/100352.

All comparisons have been made in the lower-bound direction for the amount subtracted. Thus every measurable infinite strategy pair satisfies the requested universal upper bound

V_2 <= 265/744 - 3/100352.

This is a weaker, dependency-backed multiscale result. It gives no equality classification, lower-bound witness, optimality, proof, or refutation of V_2=7/20.

## 9. Production record

Only the seven explicitly allowlisted inputs were read. There were no audit, reconstruction, other-source, directory-listing, history, or team-material reads, no delegation, and no mathematical program, numerical evaluation, enumeration, or optimization. Shell operations were limited to exact file reads, creation/copying of these eight requested artifacts, and provenance hashing. All mathematical reasoning and arithmetic in this proof were analytic. The author-input manifest records exact initial source and artifact hashes. The manifest's own initial hash is reported separately to avoid a circular self-hash. All eight files are frozen at their initial versions; any later correction must use a new version.


<!-- END UNCHANGED SOURCE -->


---

## 2. Exact UB003 theorem contract (unchanged)

Source: `CANDIDATES/MULTISCALE_UNIVERSAL_BOUND_v1/CONTRACT_v1.md`

SHA256: `46813ce9395ee31a433d63604db175c101e8aa548d273a94b7b5902fee700a4b`

<!-- BEGIN UNCHANGED SOURCE -->

# Modular multiscale universal bound: theorem contract v1

Date: 2026-10-07 UTC. Frozen candidate; no promotion or exact-target completion is asserted.

## Definitions and hypotheses

For every integer d>=1 let V_d=F_2^d with its usual dot product, q_d=2^d-1, and J_d=(V_d minus {0}) times F_2. A complete partition pi of J_d partitions all its 2q_d labelled tokens into nonempty actual classes. Every partition is allowed, with arbitrary class sizes, arbitrary identifications between different labels, and arbitrary same-label identifications of (a,0) with (a,1). Assign one independent uniform bit E_C in {0,1} to each distinct actual class C. All occurrences in the same class share that bit. For x in V_d, including zero, set

T_pi(x,E)=sum_{a in V_d minus {0}} E_[a,a dot x],
A_d(pi)=E max_{x in V_d} T_pi(x,E),
B_d=sup_{complete partitions pi of J_d} A_d(pi)/(2q_d).

Here [a,b] is the actual class containing (a,b); a dot x is its F_2-valued second token index. All rows are included. There is no graph, orientation, separation, class-count, realizability, or strategy hypothesis on pi.

Let N={1,2,...}, and S={-1,1}^N with its product sigma-algebra and fair product probability measure. Let X,Y be independent with that measure. For every pair of deterministic measurable maps f,g:S->N, with N discrete, define

p(f,g)=P[X_{f(Y)}=Y_{g(X)}=1],
V_2=sup_{all such measurable pairs f,g} p(f,g).

Maps may depend on the entire infinite sequence and have unbounded ranges. Null-set modifications do not change the value, and no supremum is required to be attained.

## Conclusions

For every integer d>=5,

B_d <= 265/744 - sum_{j=6}^d 1/[224(2^(j-1)-1)^(3/2)].

The sum is zero for d=5. For every measurable infinite strategy pair defined above,

p(f,g) <= V_2 <= 265/744 - 3/100352.

No equality case, exact value V_2=7/20, refutation of that value, lower-bound witness, or optimality is asserted.

## Sole imported mathematical dependencies

1. WRA001 (P0023): the complete unchanged weighted range amplification theorem in WRA001_STATEMENT_v1.md.
2. SDA001 (P0024): the complete unchanged arbitrary-law subspace theorem in SDA001_STATEMENT_v1.md.
3. FEO001 (P0019): the complete unchanged finite labelled-edge obstruction statement in FEO001_STATEMENT_v1.md.
4. UB002 (P0020): the complete unchanged universal oriented-bound statement in UB002_STATEMENT_v1.md.

The copied interfaces retain all original quantifiers, conventions, scope limitations, and historical status wording. No other imported mathematical premise is authorized by this contract.


<!-- END UNCHANGED SOURCE -->


---

## 3. Exact accepted theorem brief (unchanged)

Source: `CANDIDATES/MULTISCALE_UNIVERSAL_BOUND_v1/BRIEF_v1.md`

SHA256: `f01c89dcc0341d7e86600e8e5174541524feb9acf72447beb7fb5750b20e8baf`

<!-- BEGIN UNCHANGED SOURCE -->

# Modular multiscale universal bound: zero-hint theorem brief v1

Date: 2026-10-07 UTC. Frozen candidate statement. No promotion or exact-target completion is asserted.

For d>=1 put V_d=F_2^d with its standard dot product and q_d=2^d-1. Partition every token in (V_d minus {0}) times F_2 into nonempty actual classes, without any restriction on identifications, including identification of the two tokens of the same label. Give each distinct actual class one independent fair {0,1} bit E_C, shared by every occurrence in that class. Write [a,b] for the class containing token (a,b), and define

A_d(pi)=E max_{x in V_d} sum_{a in V_d minus {0}} E_[a,a dot x],
B_d=sup_{all complete partitions pi} A_d(pi)/(2q_d).

The maximum includes all rows, including zero. The token index a dot x is computed in F_2. Every orientation, class count, class size, and cross-label or same-label identification is allowed; no realizability condition is imposed.

Let S={-1,1}^N with N={1,2,...}, its product sigma-algebra and fair product measure. For independent X,Y with that measure and arbitrary deterministic measurable f,g:S->N, with discrete target, put

p(f,g)=P[X_{f(Y)}=Y_{g(X)}=1],
V_2=sup_{all such f,g} p(f,g).

Maps may have unbounded ranges and may depend on the entire infinite input. Null-set modifications do not change values; attainment is not assumed.

The theorem's conclusions are, for every integer d>=5,

B_d <= 265/744 - sum_{j=6}^d 1/[224(2^(j-1)-1)^(3/2)],

with the sum empty at d=5, and, for every such infinite pair,

p(f,g) <= V_2 <= 265/744 - 3/100352.

The sole imported premises are the full unchanged statements in WRA001_STATEMENT_v1.md (WRA001, P0023), SDA001_STATEMENT_v1.md (SDA001, P0024), FEO001_STATEMENT_v1.md (FEO001, P0019), and UB002_STATEMENT_v1.md (UB002, P0020). Their full original scope and historical status wording are retained. No other imported premise is part of this theorem.

The theorem asserts no lower-bound witness, equality case, optimality, proof, or refutation of V_2=7/20.


<!-- END UNCHANGED SOURCE -->


---

## 4. Exact WRA001 premise statement (unchanged)

Source: `CANDIDATES/MULTISCALE_UNIVERSAL_BOUND_v1/WRA001_STATEMENT_v1.md`

SHA256: `f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc`

<!-- BEGIN UNCHANGED SOURCE -->

# Weighted range amplification theorem

For every integer d >= 2, let V = F_2^d with its usual dot product. Let A be any subset of V \ {0}, including A empty, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero coefficients. Define

F(x) = sum_{a in A} c_a (-1)^{a dot x},  x in V.

Let H range over all distinct linear hyperplanes of V and define

F_H(x) = sum_{a in A intersect H} c_a (-1)^{a dot x},  x in V.

For every real function G on V define range(G) = max_{x in V} G(x) - min_{x in V} G(x). All ranges, including range(F_H), are over V, and empty sums are zero. Then

sum_H range(F_H) - (2^{d-1} - 1) range(F)
    >= 2 sqrt(min_{t in V \ {0}} sum_{a in A, a dot t = 0} c_a^2).

The statement includes identically zero F. There are no graph or probability hypotheses.


<!-- END UNCHANGED SOURCE -->


---

## 5. Exact SDA001 premise statement (unchanged)

Source: `CANDIDATES/MULTISCALE_UNIVERSAL_BOUND_v1/SDA001_STATEMENT_v1.md`

SHA256: `69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83`

<!-- BEGIN UNCHANGED SOURCE -->

# Arbitrary-law subspace theorem

Let d and r be integers satisfying d >= r >= 2. Let V = F_2^d, let V* = V \ {0}, and let t · a = sum_i t_i a_i denote the standard pairing over F_2. For nonzero t in V, define t-perp = {a in V : t · a = 0}.

Let (Omega, F, P) be an arbitrary probability space, and let A assign a subset of V* to every omega in Omega. Assume that for each a in V* the event {omega : a in A(omega)} belongs to F. Let p in [0,1]. Suppose that for every r-dimensional linear subspace U of V,

    P(there exists B subset of A intersect U
      with |B| odd and sum_{b in B} b = 0 in V) >= p.

Define

    tau(A) = min_{t in V*} |A intersect t-perp|.

The conclusion is

    E[tau(A)] >= p (2^d - 1)/(2^r - 1).

The theorem concerns all such d, r, p, probability spaces, and random subsets A. No independence, uniform distribution, finite probability-space assumption, graph structure, coefficient-sign assumption, or common choice of the subset B across different subspaces is imposed. The conclusion is only this auxiliary inequality; it asserts no game value or consequence for a game.


<!-- END UNCHANGED SOURCE -->


---

## 6. Exact FEO001 premise statement (unchanged)

Source: `CANDIDATES/MULTISCALE_UNIVERSAL_BOUND_v1/FEO001_STATEMENT_v1.md`

SHA256: `30b840802324e7a4566e97b8712527685857fe18234b69e0b5d0d71d47bec8fd`

<!-- BEGIN UNCHANGED SOURCE -->

# FEO001 v1 exact contract
Status: candidate. Frozen2026-10-07. Promoted dependencies: none.

For every finite set U and every map E from F_2^3 minus {0} to the set of two-element subsets of U, there exist distinct nonzero a,b such that the three labelled edge occurrences E(a), E(b), E(a+b), regarded as an undirected multigraph on U, form a bipartite graph. The map E need not be injective: parallel occurrences are permitted, but loops are excluded by the two-element-subset codomain. Unused vertices and disconnected components are permitted. If no map exists for a particular U, the universal statement for that U is vacuous. Required output is a complete analytic proof of this exact claim. No rank-five score, probability law, strategy or game-value conclusion is part of the contract.


<!-- END UNCHANGED SOURCE -->


---

## 7. Exact UB002 premise statement (unchanged)

Source: `CANDIDATES/MULTISCALE_UNIVERSAL_BOUND_v1/UB002_STATEMENT_v1.md`

SHA256: `f9cef92f7237467c99f59194261365bf37f00e16d329e1c8271aaa3933190d3f`

<!-- BEGIN UNCHANGED SOURCE -->

# UB002 v1 — exact contract

2026-10-07 UTC. Candidate only. This completed version is frozen and must not be overwritten. No audit, independent reconstruction, promotion, search-wave credit, or exact-target completion is implied.

## Finite objects and quantifiers

Let G_d=F_2^d with its usual nondegenerate dot product. Put J_d=(G_d minus {0})×F_2. For every x in G_d, including zero, define the integer bit L_(a,b)(x)=(a·x+b mod 2).

For every complete partition pi of all labelled tokens J_5 into nonempty actual classes, put one independent uniform bit e_c on each actual class, shared by all occurrences of that class, and define

A_5(pi)=E_e max_{x in G_5} sum_{(a,b) in J_5} L_(a,b)(x)e_{c_pi(a,b)}.

All 62 tokens, all 32 rows, every class count from one to 62, all token identifications, all orientations, co-classed complementary token pairs, disconnected class graphs, loops, and repeated edges are included. No graph, class-size, or strategy-realizability hypothesis is imposed.

## Infinite objects and quantifiers

Let N={1,2,...}. Let S={-1,1}^N with its product sigma-algebra and fair product measure nu. Let X,Y be independent with law nu. For every deterministic measurable pair f,g:S→N, where N has its discrete sigma-algebra, define p(f,g)=P[X_(f(Y))=Y_(g(X))=1]. Define V_2=sup_{f,g}p(f,g). Choices may be unbounded and depend on the entire infinite input. Null modifications do not change values, and the supremum need not be attained.

## Sole promoted mathematical dependencies

The exact unchanged dependency texts are distributed with this contract; their full scopes and provenance limitations are retained.

1. E4-SOURCE v1, E4_SOURCE_v1.md, SHA256 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc. It supplies A_4(pi)≤171/16 for every complete all-separated partition of J_4, with all sixteen rows and independent actual class bits shared across occurrences. All class counts from two through thirty, endpoint orientations, repeated edges and disconnected graphs are included. It supplies no infinite-game transfer, nonseparated conclusion, equality classification, witness or new numerical improvement.

2. HRD001 v1, HRD001_STATEMENT_v1.md, SHA256 f4408de2f9865b52f4b6ae75f788f39d8f93787a4b4f9d5c93ad49a62788363d. For every integer d≥2, A⊆F_2^d minus {0} containing an odd-cardinality subset T with sum(T)=0, arbitrary nonzero real coefficients c_a, m=min_{a in A}|c_a| and k=2^(d-1)-1, let F(x)=sum_{a in A}c_a(-1)^(a·x). For all linear hyperplanes H put F_H(x)=sum_{a in A intersect H}c_a(-1)^(a·x), taking all ranges on the full F_2^d. Then sum_H range(F_H)-k range(F)≥2m. Empty restrictions are zero. No graph, probability, integrality or restriction on other relations is required.

No other imported lemma, previous numeric result, CD001 assertion, computation, audit verdict, equality case or lower-bound witness is a premise.

## Required outputs

Prove A_5(pi)≤265/12 for every finite partition above, and p(f,g)≤265/744 for every infinite pair above, hence V_2≤265/744. The finite and infinite conclusions must both have the complete stated scope. Their proof is relative only to the two exact promoted interfaces above, with all remaining arguments supplied internally.

The arithmetic comparisons are 57/160-265/744=1/14880>0 and 265/744-7/20=23/3720>0. Consequently the requested result is a strict upper-bound improvement and does not establish or refute V_2=7/20. No claim of exact optimality, attainment, or lower-bound construction is required or made.


<!-- END UNCHANGED SOURCE -->


---

## 8. Full WRA001 dependency proof (unchanged)

Source: `CANDIDATES/WEIGHTED_RANGE_AMPLIFICATION_v1/PROOF_v1.md`

SHA256: `6c313c27dd13b6706f8abba6d7ae0ae6d8d2064f39c4774de1600afa7e45ebee`

<!-- BEGIN UNCHANGED SOURCE -->

# Weighted range amplification — proof v1

Date: 2026-10-07 UTC. Frozen standalone auxiliary production. No independent verification, search credit, promotion, or game consequence is claimed.

## Theorem

Let d be any integer with d >= 2, let V = F_2^d with its usual dot product, and let A be any subset of V \ {0}, including the empty set. For every a in A choose an arbitrary real coefficient c_a, allowing zero coefficients. Define

F(x) = sum_{a in A} c_a (-1)^{a dot x},  x in V.

Let H range over all distinct linear hyperplanes of V, and define

F_H(x) = sum_{a in A intersect H} c_a (-1)^{a dot x},  x in V.

For any real function G on V, write range(G) = max_{x in V} G(x) - min_{x in V} G(x). Empty sums are zero. Then

sum_H range(F_H) - (2^{d-1} - 1) range(F)
    >= 2 sqrt(min_{t in V \ {0}} sum_{a in A, a dot t = 0} c_a^2).

All ranges are taken over V, including those of the restricted frequency sums. There are no graph or probability hypotheses.

## Proof

Write chi_a(x) = (-1)^{a dot x}, and for a function G on V define its arithmetic mean by

avg(G) = 2^{-d} sum_{x in V} G(x).

We first establish the elementary facts used in the argument.

### Character averages and orthogonality

For b != 0, choose a coordinate j with b_j = 1 and let e_j be the corresponding coordinate vector. The translation x -> x + e_j is a permutation of V, and chi_b(x + e_j) = -chi_b(x). Consequently the sum of chi_b over V is its own negative and is zero. For b = 0 the character is identically one, so its average is one. Since chi_a(x) chi_b(x) = chi_{a+b}(x), it follows that

avg(chi_a chi_b) = 1 if a = b, and 0 otherwise.

In particular, for every subset B of V \ {0} and every choice of real coefficients b_a, the function G = sum_{a in B} b_a chi_a satisfies

avg(G) = 0,
avg(G^2) = sum_{a in B} b_a^2.

These identities also hold for B empty and for zero coefficients, by the empty-sum convention and ordinary finite expansion of G^2.

### Counting the frequency hyperplanes

For every s != 0, the map a -> a dot s is a nonzero linear functional. Its zero set H_s has 2^{d-1} elements: choosing a coordinate j with s_j = 1, every assignment of the other d-1 coordinates determines exactly one value of a_j with a dot s = 0. Thus H_s is a linear hyperplane.

Conversely, every linear hyperplane H is the kernel of a unique nonzero linear functional on V. To see this, choose a basis of H and a vector outside H to complete a basis of V. The functional taking value zero on the former basis and one on the latter vector has kernel H. Any nonzero functional with kernel H must have precisely these values, since the only nonzero scalar in F_2 is one. Every linear functional L has the form L(a) = a dot s, with s_j = L(e_j). Therefore the hyperplanes are indexed without repetition by s in V \ {0}.

For any fixed a != 0, the same coordinate count shows that exactly 2^{d-1} vectors s satisfy a dot s = 0. Removing s = 0 leaves exactly

k = 2^{d-1} - 1

hyperplanes containing a. Interchanging finite sums now gives, for every x in V,

sum_H F_H(x) = k F(x).

### Elementary variance bound

Let G be any real function on a nonempty finite set, averaged uniformly. Put l = min G, h = max G, and mu = avg(G). Pointwise,

(G - l)(h - G) >= 0.

Expansion and averaging yield

avg(G^2) <= (l + h) mu - l h.

Hence the variance, defined as avg((G - mu)^2) = avg(G^2) - mu^2, obeys

avg((G - mu)^2) <= (mu - l)(h - mu)
    = (h - l)^2/4 - (mu - (l + h)/2)^2
    <= (h - l)^2/4.

This includes constant G and makes no probabilistic assumption. Applying it to a frequency sum with zero mean, together with the character identities above, gives

range(sum_{a in B} b_a chi_a) >= 2 sqrt(sum_{a in B} b_a^2)

for every B subset V \ {0}, including B empty.

### Completing the range inequality

If F is identically zero, the character identities give

0 = avg(F^2) = sum_{a in A} c_a^2.

Since the coefficients are real, each c_a is zero. Every F_H is then zero, and both sides of the asserted inequality are zero. This covers A empty as well.

Suppose now that F is not identically zero. Its mean is zero, so it cannot be a nonzero constant. Since V is finite, choose u,v in V with

F(u) = M = max F,  F(v) = m = min F.

Then M > m, so u != v and t = u + v is nonzero. For each hyperplane H put

Delta_H = range(F_H) - (F_H(u) - F_H(v)).

The defining maximum and minimum of F_H imply Delta_H >= 0. Using the finite-sum identity already proved,

sum_H Delta_H
    = sum_H range(F_H) - sum_H F_H(u) + sum_H F_H(v)
    = sum_H range(F_H) - k(M - m)
    = sum_H range(F_H) - k range(F).

Consider the particular hyperplane H_t = {a in V : a dot t = 0}. If a is in H_t, then a dot(u + v) = 0, whence chi_a(u) = chi_a(v). Thus F_{H_t}(u) = F_{H_t}(v) and

Delta_{H_t} = range(F_{H_t}).

Because every Delta_H is nonnegative, the preceding identity and the proved elementary variance bound give

sum_H range(F_H) - k range(F)
    = sum_H Delta_H
    >= Delta_{H_t}
    = range(F_{H_t})
    >= 2 sqrt(sum_{a in A, a dot t = 0} c_a^2)
    >= 2 sqrt(min_{s in V \ {0}} sum_{a in A, a dot s = 0} c_a^2).

The minimum exists because V \ {0} is finite and nonempty, and its entries are nonnegative. Substituting k = 2^{d-1} - 1 proves the theorem in every stated case. QED.


<!-- END UNCHANGED SOURCE -->


---

## 9. Full SDA001 dependency proof (unchanged)

Source: `CANDIDATES/SUBSPACE_DELETION_AVERAGING_v1/PROOF_v1.md`

SHA256: `377adfd6c3d042bf1d4c54995b7667547c8839a064c64ea815b34b9be89ad2b5`

<!-- BEGIN UNCHANGED SOURCE -->

# Arbitrary-law subspace deletion averaging

Version: v1. Frozen auxiliary production. No campaign credit, promotion, independent verification, or game-theoretic consequence is asserted.

## Theorem

Let d and r be integers with d >= r >= 2. Write V = F_2^d, V* = V \ {0}, and use the standard bilinear pairing t · a = sum_i t_i a_i in F_2. For t in V*, set t-perp = {a in V : t · a = 0}.

Let (Omega, F, P) be any probability space. Let A(omega) be a subset of V* such that every membership indicator 1_{a in A} is measurable. For a linear subspace U of dimension r, let E_U be the event that there is a subset B of A intersect U with odd cardinality and sum_{b in B} b = 0 in V. Let p be a real number in [0,1], and suppose P(E_U) >= p for every such U. Define

    tau(A) = min_{t in V*} |A intersect t-perp|.

Then

    E[tau(A)] >= p (2^d - 1)/(2^r - 1).

No restriction on the law of A beyond the stated measurability is imposed.

## 1. Finite geometry and the incidence constant

Let G be the collection of all r-dimensional linear subspaces of V and let N = |G|. It is finite because V is finite. It is nonempty because the span of the first r coordinate vectors has dimension r. A vector space with a basis of s elements over F_2 has exactly 2^s elements: each vector has a unique expression as a sum of a subset of its basis. Thus |V*| = 2^d - 1 and |U \ {0}| = 2^r - 1 for every U in G.

For a in V*, let k_a be the number of U in G containing a. We establish that this number is independent of a. Given a,b in V*, extend the one-element independent lists (a) and (b) to bases (a,v_2,...,v_d) and (b,w_2,...,w_d) of V. For completeness, the extension can be performed by repeatedly adjoining a vector outside the current span whenever that span is not V. Such an adjunction preserves independence: any dependence with coefficient 1 on the newly adjoined vector would put it in the previous span. The resulting independent list cannot have more than d elements, since its distinct binary sums would otherwise give more than 2^d elements of V. The process therefore terminates in a spanning independent list, which has exactly d elements by the unique binary-sum count.

Define L by sending a to b and v_i to w_i and extending by linearity. Unique basis coordinates show that L is well-defined, linear, and invertible; its inverse sends the second basis to the first. For each U in G, the image L(U) is a linear subspace whose basis is the image of any basis of U, hence has dimension r. The map U -> L(U) is a bijection on G, with inverse induced by L^{-1}, and it takes subspaces containing a exactly to subspaces containing b. Consequently k_a = k_b. Denote this common nonnegative integer by k.

Count the finite set of pairs (a,U) with a in V*, U in G, and a in U. Counting first by a and then by U gives

    (2^d - 1) k = N (2^r - 1).

Since N > 0 and 2^r - 1 > 0, we have k > 0. This establishes the entire incidence relation needed below without any formula for N or any outside geometric premise.

## 2. A pointwise deletion implication

Fix an arbitrary deterministic subset S of V*. The finite nonempty set V* contains a minimizer t of |S intersect t-perp|. Put D = S intersect t-perp, so |D| = tau(S).

Every a in S \ D satisfies t · a = 1, because the only elements of F_2 are 0 and 1. If B is an odd-cardinality subset of S \ D, distributivity of the coordinate pairing gives

    t · (sum_{b in B} b) = sum_{b in B} (t · b) = |B| mod 2 = 1.

Therefore such a B cannot sum to 0. In particular, whenever S intersect U contains an odd-cardinality zero-sum subset B, that subset must meet D. Hence D intersect U is nonempty. This implication holds simultaneously for every U in G for this fixed S and this one minimizing D; it makes no assumption about witnesses being the same in different subspaces.

Let q_U(S) equal 1 when S intersect U contains an odd-cardinality zero-sum subset and equal 0 otherwise. The implication yields, for each U,

    q_U(S) <= |D intersect U|.

Summing over U and counting membership of each point of D gives

    sum_{U in G} q_U(S)
      <= sum_{U in G} |D intersect U|
       = sum_{a in D} |{U in G : a in U}|
       = k |D|
       = k tau(S).

This is a deterministic inequality for every S subset of V*. The minimizing t and D need not be chosen as random variables: the conclusion contains neither, and holds for each S separately.

## 3. Arbitrary probability spaces

For each t in V*, the function |A intersect t-perp| is a finite sum of the measurable membership indicators. Its minimum over the finite nonempty set V* is measurable, so tau(A) is measurable and bounded between 0 and 2^d - 1.

For each U in G, there are only finitely many subsets B of U \ {0}. Restrict to those B having odd cardinality and zero sum. For each such B the event B subset of A is a finite intersection of measurable membership events. The event E_U is the union of these finitely many events, and is therefore measurable; if there are no such B the union is the empty event. Thus q_U(A) = 1_{E_U} is measurable.

Apply the pointwise inequality from Section 2 to S = A(omega). Taking expectations and using linearity for a finite sum of bounded random variables gives

    k E[tau(A)] >= sum_{U in G} E[q_U(A)]
                       = sum_{U in G} P(E_U)
                      >= N p.

Divide by k > 0 and substitute N/k = (2^d - 1)/(2^r - 1) from Section 1 to obtain the claimed inequality.

All arguments apply without independence, without a uniform distribution on subsets, without a finite underlying probability space, and without graph structure or coefficient-sign assumptions. The cases p = 0, p = 1, and r = d are included without modification. This proves exactly the stated auxiliary theorem and makes no assertion about the Levine game value.


<!-- END UNCHANGED SOURCE -->


---

## 10. Full FEO001 dependency proof (unchanged)

Source: `CANDIDATES/FANO_EDGE_OBSTRUCTION_v1/PROOF_v1.md`

SHA256: `d82caad645f90afac84586f8d77b483d35719f38e4ecbcf9b43fa3629ad198b6`

<!-- BEGIN UNCHANGED SOURCE -->

# FEO001 v1 proof
Status: candidate. No imported premises or computation.

A loopless multigraph having exactly three edge occurrences is nonbipartite only when those occurrences form a triangle on three distinct vertices. To justify this fact, a graph without odd cycles is bipartite by coloring each connected component according to path-length parity from a chosen root; contradictory parities would produce an odd closed walk, from which deleting repeated-vertex subwalks extracts an odd simple cycle. With at most three edges and no loops, the only possible odd simple cycle is a triangle. Conversely a triangle is nonbipartite. Parallel occurrences cause no exception.

Suppose for contradiction that for every distinct nonzero s,t, the three labelled edges E(s),E(t),E(s+t) form a triangle. Choose a basis a,b,c of F_2^3. The three edges E(a),E(b),E(c) are distinct as unordered endpoint pairs and pairwise intersect: for each pair its corresponding frequency line is assumed to be a triangle. Write E(a)={u,v} and E(b)={u,w}, with u,v,w distinct. An edge distinct from these two and meeting both is either {v,w} or {u,z} with z outside {u,v,w}. Thus the three basis edges either form a triangle or form a three-edge star with three distinct leaves.

In the triangle case, E(c)={v,w}. The assumed triangle on a,b,a+b forces E(a+b)={v,w}=E(c). Since a+b and c are distinct nonzero vectors, the three occurrences on a+b,c,a+b+c must also form a triangle under the assumption. Two of them are parallel, a contradiction.

In the star case, E(c)={u,z}, with z different from u,v,w. The assumed triangle on a,b,a+b again forces E(a+b)={v,w}, which is disjoint from E(c). Those two edges cannot both be edges of a triangle. The same line a+b,c,a+b+c contradicts the assumption.

Both cases are impossible. Some frequency line therefore fails to give a triangle. Its three nonloop edge occurrences form a bipartite multigraph by the first paragraph. This proves the exact contract for every U and every allowed E. No injectivity, connectivity or additional vertex hypothesis was used. QED.


<!-- END UNCHANGED SOURCE -->


---

## 11. Current UB003 promotion and complete recorded cadence

Source: `AUDITS/MULTISCALE_UNIVERSAL_BOUND_v1/PROMOTION_v1.md`

SHA256: `a5e57ce7ad542e8f1f9c2fe0cb8f0384d7b91fc187eb746936ee49f895158628`

<!-- BEGIN UNCHANGED SOURCE -->

# UB003 v1 promotion record

2026-10-07 21:56 UTC. Status: promoted. Exact target remains unresolved; campaign running.

Exact candidate MULTISCALE_UNIVERSAL_BOUND_v1: PROOF_v1.md SHA256 154e9275bb824c97884a617ea424f462271942bc3bf02ec93ebc66a79a8c0c8d; CONTRACT_v1.md 46813ce9395ee31a433d63604db175c101e8aa548d273a94b7b5902fee700a4b; accepted BRIEF_v1.md f01c89dcc0341d7e86600e8e5174541524feb9acf72447beb7fb5750b20e8baf. All definitions, hypotheses and conclusions of that contract are promoted unchanged.

The sole imported mathematical premises are WRA001 P0023, SDA001 P0024, FEO001 P0019 and UB002 P0020. Their copied statements respectively hash f91000d33889ad5b994961a81e721be25bb5493ad0261335ebf7ac46fc1c94fc, 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83, 30b840802324e7a4566e97b8712527685857fe18234b69e0b5d0d71d47bec8fd, f9cef92f7237467c99f59194261365bf37f00e16d329e1c8271aaa3933190d3f. UB002's inherited E4 archival limitations remain transitive limitations; no fresh historical-source replay is claimed.

## Exact complete cadence

- Leakage PASS: LEAKAGE_v1.md 68ea9c37c398cdb4cea322c5b4ba8c2ed1a7f47124c00a8011c683e014967302.
- Hostile PASS: HOSTILE_v1.md efaa8bdb621701ad0d2ce5c43e60abc435d5711eacd1beae0d9927099a142ce5; manifest 243e832e71d7f152a05cf12af8d7431d3749308789e5691614ad350dff4dfca5.
- Complete proof-blind reconstruction: RECONSTRUCTION_v1.md 9bfc7a3df8832be761d791959e1457a5bb6c69fd219060a98d602b72dc66b40e; manifest 2140d5894fe11aac67c39acfd22d845f248ab83c43950b24bb4e79e438909b2a.
- Comparison PASS: COMPARISON_v1.md 9ef7a60daba9ef0e1802b89e2d21b2b8d575d97831d5d8be29883dcc22d0e8f8; manifest 8a566244557454b4f68167aaad98cb2129461bce57440f9363b5671aa7caa334.
- Author input manifest 28d132110d8557963847fcd39b8d99d6b3131d88235be08798fd215a87bec199.

Root fully read the candidate, contract, brief, every gate and manifest; repeated hostile/comparison reading and all hashes after state recovery. Current checklist r6 is unchanged at 4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd, exactly the hostile revision, so no supplemental items exist. Comparison explicitly validates player-exchange/token-reversal equivalence, same-label separation, full measurable infinite coupling, and the identical all-rank recurrence. Its different ancillary rational terminal estimate is accepted under the user's recorded equivalence amendment, not misrepresented as an identical series identity.

The exact version became verifier-backed after all gates passed and is now recorded in PROVED.md as P0025. It proves V2 <= 265/744 - 3/100352, and the contract's complete finite-dimensional decrement formula. No computation is used, no attainment or finite-prefix restriction is imposed, and this is not a proof or refutation of V2=7/20.

No different-family model or human audit has run. Highest status is promoted, not independently audited. Outside referee priorities: (1) inherited E4 source and UB002 finite base provenance, (2) weighted common-extremizer range theorem, (3) correlated cut/subspace deletion incidence, (4) arbitrary measurable infinite coupling and partition domination, (5) normalizations and rational tail estimate.


<!-- END UNCHANGED SOURCE -->


---

## 12. Full hostile audit record (unchanged)

Source: `AUDITS/MULTISCALE_UNIVERSAL_BOUND_v1/HOSTILE_v1.md`

SHA256: `efaa8bdb621701ad0d2ce5c43e60abc435d5711eacd1beae0d9927099a142ce5`

<!-- BEGIN UNCHANGED SOURCE -->

# Hostile audit: MULTISCALE_UNIVERSAL_BOUND_v1

Date: 2026-10-07 UTC. Frozen initial audit version.

## Verdict and exact scope

**PASS as a conditional derivation from the four designated premises. No blocking mathematical defect found.** This is an audit verdict, not promotion. It neither proves nor refutes the frozen exact target V_2 = 7/20, supplies a lower-bound witness, nor completes that target.

The audited conclusions are precisely the CONTRACT_v1.md finite inequality for every integer d >= 5 and the universal measurable infinite-strategy bound V_2 <= 265/744 - 3/100352. The proof and contract agree on those conclusions and on all partition, bit, row, and strategy conventions.

Exactly WRA001, SDA001, FEO001, and UB002 were treated as promoted mathematical premises, as instructed by the parent. This audit does not establish those premises independently or attest to their underlying provenance. Historical “candidate” wording and underlying dependency descriptions inside their copied interfaces do not alter that designated premise boundary. In particular, the rank-five finite conclusion in UB002 is available here; its dependency proofs and its infinite numerical conclusion are not needed in the derivation. No unverified background bound from STATEMENT.md is used.

## Input and isolation evidence

Read exactly the eight input files enumerated in HOSTILE_INPUT_MANIFEST_v1.md. The received AUDIT_CHECKLIST.md hash matches the specified r6 hash 4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd. No author file, production brief, other audit, reconstruction, earlier version, source, registry, directory listing, team material, or history was read. No mathematical program, numerical evaluation, enumeration, optimization, browser, or external retrieval was used. File reads, hashing, directory creation, and writing the two requested outputs are the only shell operations used. All mathematical checks below were analytic.

The author's Section 9 assertions about that author's earlier production process cannot be independently verified from this allowlist. They are not mathematical premises and are not certified by this audit. This fresh auditor is not represented as a different-model-family reviewer.

## Substantive attacks and findings

### 1. Quantifiers and complete-partition domination

The starting model allows every partition of every one of the 2q labelled tokens, including a single class, co-classed complementary tokens, arbitrary reuse across labels, and any class sizes. One independent fair bit is assigned to each distinct actual class, not each token or edge. Every row, including zero, remains in every asserted full maximum.

Section 2 correctly removes only the two tokens of a same-label collision, leaving all other token identifications unchanged. If their old class disappears, its old bit can still be sampled as an auxiliary. Conditional on all old bits, S is fixed, so E_U max_z(S(z)+U_{a dot z}) >= max_x S(x)+1/2. The old maximum is E_C+max_x S(x); linearity, rather than independence of E_C and S, gives its expectation. Thus correlated reuse of C by other labels does not invalidate the comparison. Newly created singleton bits are independent of every retained class bit. The replacement removes one bad label and creates none, so at most q replacements suffice. This proves supremum equality between all partitions and separated partitions without assuming a pointwise comparison, a special graph class, or existence of an optimizer.

### 2. Starting constant and absence of circular numerical input

Section 3's sigma(a,b)=(a,b+1) maps complete partitions bijectively, preserves distinct actual classes and their bit law, and preserves arbitrary identifications. UB002's L_(a,b)(x)=1 exactly at b=1+a dot x; after sigma the selected original token has second coordinate a dot x. The full score identity is pointwise, including at x=0. Hence the supplied finite rank-five bound gives A_5 <= 265/12 and B_5 <= 265/(12*62)=265/744 with the required scope.

Dependency chain: UB002 finite conclusion supplies the base; FEO001 plus SDA001 supplies a cut defect; WRA001 converts it to a range defect; an internally proved recurrence supplies finite higher ranks; an internally proved measurable transfer and series comparison supply the infinite bound. Nothing assumes the final improved bound, an exact value, the background 57/160 bound, or UB002's infinite transfer. The historical dependencies described inside UB002 are not additional separately imported premises. This is not a premise-free numerical proof, but it is not circular at the authorized four-interface boundary.

### 3. FEO001 and SDA001: probability and universal subspaces

For d >= 3 and each fixed three-dimensional subspace, its seven nonzero frequencies correspond under a linear isomorphism to the FEO001 labels. Separation gives genuine two-element endpoint sets. Parallel occurrences, repeated endpoint pairs, disconnected graphs, and unused class vertices satisfy the interface. Distinct nonzero u,v imply that u,v,u+v are three distinct nonzero labels.

FEO001 supplies one bipartite triple for each fixed subspace and partition before the random bits are sampled. There is no need to choose a common triple for all subspaces or to assert independence between subspace events. For the vertices incident to that triple, exactly 2^c assignments cut all edges. No isolated unused vertices are counted in this W. With three edge occurrences, |W|-c <= 3, including parallel occurrences; therefore the probability is at least 1/8. Shared vertices are handled by their actual common bits. Correlations with unused bits or other edge activations are irrelevant.

On this event the three-label set is an odd zero-sum subset of A intersect U. Thus the probability hypothesis holds separately for every U. SDA001 applies with r=3, p=1/8, arbitrary correlated random A, and d >= 3. Its result is E tau(A) >= q/56. Measurability is immediate in the finite bit space. No edge-independence or simultaneous all-subspaces event is introduced.

### 4. Weighted range defect and constants

Section 5's decomposition is correct separately for a dot x=0 and a dot x=1. Active coefficients have magnitude 1/2 and inactive coefficients are zero. WRA001 is applied pointwise with precisely the active support A, including A empty, with all restricted and unrestricted ranges over ambient V. Its square-root term is 2 sqrt(tau/4)=sqrt(tau), so there is no missing factor two.

For k=2^(d-1)-1, every nonzero orthogonal hyperplane has k nonzero labels; hence 0 <= tau <= k. The scalar bound sqrt(tau) >= tau/sqrt(k) has the stated direction, including at zero. It yields E R >= q/(56 sqrt(k)). It does not use the invalid lower-Jensen shortcut E sqrt(tau) >= sqrt(E tau). WRA001's dimensional hypothesis d >= 2 is satisfied wherever this defect is used.

### 5. Hyperplane restriction, row surjectivity, and recurrence

Over F_2 there are exactly q distinct hyperplanes, with no multiplicity from different nonzero scalar functionals. Each nonzero frequency belongs to exactly k of them. Restricting a partition takes one intersection per old class and discards empty intersections: it neither clones a bit within a restriction nor merges formerly distinct bits. The retained bits remain mutually independent. They need not be independent of bits in a different restriction; only sums of expectations are used. Separation survives restriction.

For a basis h_i of H, the map x -> (h_i dot x)_i has rank d-1 because the ambient pairing is nondegenerate. It is onto even when the pairing restricted to H is degenerate or H contains its own orthogonal direction. This is the important distinction that makes the ambient-row restriction legitimate. All lower-dimensional rows occur; repeats do not change the maximum. Thus A_H <= M_(d-1) applies to an actual permissible lower-rank partition.

Simultaneously complementing every actual bit preserves the whole joint law and sends F, and each F_H, to its negative. It proves E range(F)=2 E max(F), not a pointwise max-range identity. E C=q/2 holds despite bit reuse. Consequently A_d=q/2+E range(F)/2 and A_H=k/2+E range(F_H)/2. The constant terms cancel exactly in sum_H A_H-k A_d=E R/2.

Then k A_d <= q M_(d-1)-q/(112 sqrt(k)). Taking the supremum over separated pi and dividing by 2qk yields B_d <= B_(d-1)-1/(224 k^(3/2)). All q, k, and 2 factors match. The proof does not request simultaneous optimality of hyperplane restrictions. This recurrence is established for d >= 3, and its stated application uses only d >= 6 and the supplied d=5 base. No low-dimensional extension is silently needed.

### 6. Exact infinite measurable transfer

For each nonzero a and each b, the auxiliary sequence X^(a,b) has the infinite fair product law: its coordinates are functions of independent uniform Z_i and each nonzero linear form is fair. The countable product sigma-algebra is determined by its cylinders. This whole sequence is independent of Y. Joint independence of different token sequences is neither true in general nor required.

For every fixed entire Z, all finitely many J_(a,b)=g(X^(a,b)) are well-defined natural numbers. Their equality classes define an arbitrary complete token partition. Although their values have no uniform deterministic bound, at that Z only finitely many distinct indices are used, and the corresponding Y bits are independent fair bits. No stopping-time or selected-coordinate freshness assertion is involved.

The row x=Z_(f(Y)) is a possibly Y-dependent row. The summation identity follows from the sign convention and is pointwise; a full-row maximum bounds this row regardless of its dependence. For fixed Z the expected maximum over Y is exactly A_d(pi(Z)), using the actual index equalities. After integration each left-hand summand is exactly p(f,g), since its own (X^(a,b),Y) has the required joint law. The factor 2q cancels. This proves p(f,g) <= B_d for every measurable pair and every finite d.

Coordinatewise maps into the countable product are measurable; composition with g, finite equality-pattern partitions, countable random-index evaluations, and finite maxima are measurable. All integrands are bounded, so product integration is justified. In particular, “fixed Z” is a direct product-section calculation, not an assumption about an exceptional conditional law. No finite-prefix approximation, bounded output range, optimizer, or exchange of a strategy supremum and limit is used. Taking the supremum over pairs is therefore valid. Changes to f or g on input null sets cannot change p because their respective input sequences retain the stated marginal law.

### 7. Convergence and rational decrement

The series index j=6,...,d becomes n=5,...,d-1; the infinite tail starts at n=5. For n >= 5 the displayed geometric upper majorant proves convergence. Increasing partial sums together with the separately valid finite-d bounds imply V_2 <= 265/744-S; no asserted convergence of B_d is needed.

For the lower bound on the quantity subtracted, (2^n-1)^(3/2) <= 2^(n+ceil(n/2)) has the correct direction. Pairing n=5+2l with n=6+2l covers exactly all integers n >= 5, with exponents 8+3l and 9+3l. Their sum is (3/512)8^(-l). The geometric sum is 8/7, producing (1/224)(3/512)(8/7)=3/100352. Consequently subtraction gives the claimed upper bound. This remains strictly above 7/20: the supplied base difference 23/3720 exceeds 3/100352, since 23*100352 > 3*3720. Thus there is no accidental exact-target solution or refutation hidden in the improvement.

## Explicit checklist ledger

- AC-001: PASS for internal alignment with S0001's frozen conventions. Authoritative external source was deliberately not accessed; independent source verification is not certified.
- AC-002: PASS for retaining the frozen exact target. No baseline edit or target substitution occurred.
- AC-003: NOT CERTIFIED. Other baseline/protocol materials are outside this audit's read scope; their freeze is not inferred.
- AC-004: NOT COMPLETE. The audited upper bound does not settle V_2=7/20 and supplies no lower-bound witness.
- AC-005: PASS for scope honesty. A weaker universal bound is explicitly distinguished from exact-target completion; the infinite assertion is genuinely proved, not replaced by finite tests.
- AC-006: PASS for this audit's restricted-input integrity only. No campaign-wide or author-process leakage clearance is asserted.
- AC-007: PERFORMED by this report; conditional mathematical verdict PASS.
- AC-008: NOT PERFORMED. This hostile audit is not an independent reconstruction artifact and read no such artifact.
- AC-009: PASS for proof/contract/S0001 scope comparison. Comparison against an independent reconstruction remains pending and is not certified here.
- AC-010: NO PROMOTION DECISION. This report supplies audit evidence only.
- AC-011: Fresh restricted-input reviewer; no different-model-family review is claimed.
- AC-012: PASS. No historical-source ledger was read or used; former finite targets and their statuses were not substituted for S0001.
- AC-013: PASS. The candidate and this audit remain separate from promotion and exact-target completion. No status of an underlying premise is independently inferred from historical copied language.
- AC-014: PASS. Every token uses its actual coordinate J_(a,b); all equalities are preserved, with arbitrarily many distinct output coordinates permitted. Hyperplane rows are proved onto their actual common restricted row space.
- AC-015: NOT APPLICABLE to a coefficient-matrix objective: none is used. All finite sums are finite; the infinite integration and series passage are separately justified, so no transpose or rearrangement substitution appears.
- AC-016: PASS. Arbitrary measurable f,g are defined on all inputs as stipulated; no constructed partial selector or fallback is required, and no stopping-time or freshness claim is made. Opposite-sequence independence is proved where used.
- AC-017: NOT APPLICABLE. No antipodal collision-energy/stability inequality or discarded higher-odd energy term is introduced.
- AC-018: PASS. The dimension-uniform assertion follows from general stated premises and analytic arguments, not finite testing. No heuristic optimizer or witness evaluation is used.
- AC-019: PASS. No auxiliary obstruction is described as a game-value counterexample; the actual game probability is connected by the explicit transfer, and only the stated weaker upper bound is claimed.
- AC-020: PASS. Token reversal is a pointwise score correspondence with class identities preserved; class-bit complementation preserves the full joint law, not just marginal bits.
- AC-021: PASS for this formulation. There is no coordinate-score best-response truncation requiring insertion of a zero score. Every natural output coordinate remains eligible in the transfer; the bounding maximum contains every row and therefore the selected row.
- AC-022: PASS. Class identification is obtained from actual index equality for fixed Z, without conditioning random colors to agree. The remaining distinct Y indices supply a verified independent coloring law. Splitting is a separate explicitly constructed partition comparison.
- AC-023: PASS. No positive-mass unused output is identified with a zero label. Token splitting preserves every other actual moment implicitly through the unchanged old-bit score S; no support-changing perturbation argument omits coordinates.
- AC-024: PASS. The transfer uses actual deterministic f,g and one selected row per realization. Maximization is only an upper envelope; no relaxed multi-action field is asserted to be a realizable improving policy.
- AC-025: PASS. The two symmetries are verified for their exact quantities and laws; the restriction is an actual partition with a proved full-row correspondence. No quotient computation is present.
- AC-026: PASS for relevant safeguards. No centroid-matrix transfer or Gaussian regularity claim occurs. Range factors, dimensions, countable outputs, and nonattainment are explicitly handled; scalar expected-maximum identities are not used to infer matrix facts.
- AC-027: PASS. No coarse affine-root centering or zero-sum root identity is used. Expected range-to-maximum conversion is derived from whole-law bit complementation and retains the random constant C until its expected contribution cancels.

## Disposition

No correction is required for the audited derivation at the designated four-premise boundary. Independent reconstruction, any broader leakage clearance, comparison with that reconstruction, premise provenance checks outside this scope, and any promotion decision remain separate obligations. Preserve this report and its manifest unchanged; any later revision must use a new versioned filename.


<!-- END UNCHANGED SOURCE -->


---

## 13. Full proof-blind reconstruction (unchanged)

Source: `AUDITS/MULTISCALE_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md`

SHA256: `9bfc7a3df8832be761d791959e1457a5bb6c69fd219060a98d602b72dc66b40e`

<!-- BEGIN UNCHANGED SOURCE -->

# Proof-blind reconstruction v1

Date: 2026-10-07 UTC.

This argument reconstructs the conclusions of CONTRACT_v1.md using exactly the four supplied promoted statements WRA001, SDA001, FEO001, and UB002. Only the seven inputs recorded in the accompanying manifest were read. No candidate proof or other mathematical source was consulted; no mathematical execution or delegation was performed. This document assesses no unseen proof and makes no promotion decision.

## 1. Notation and the endpoint convention

Write V=F_2^d, q=2^d-1, and k=2^(d-1)-1. Every partition is a partition of the complete token set (V\{0})×F_2. All expectations over class bits use one independent fair bit per distinct actual class.

The contract score is T(x)=sum_{a≠0} E_[a,a·x]. The alternative score in UB002 is sum_{a≠0,b} (a·x+b mod 2) E_[a,b], which equals sum_{a≠0} E_[a,1+a·x]. Swapping the two tokens of every label is a bijection on complete partitions, and converts the alternative score to the contract score. Therefore UB002's finite conclusion gives, for every contract partition in dimension five,

A_5(pi) ≤ 265/12,

and hence B_5 ≤ (265/12)/62 = 265/744. This uses UB002 as a promoted statement; none of the dependencies described inside its historical interface is separately imported or read. Its infinite conclusion is unnecessary below.

## 2. Removing co-classed complementary pairs

For any partition having (a,0) and (a,1) in the same class C, delete those two occurrences from C, retain C if it is still nonempty, and make each deleted occurrence a fresh singleton class. Leave all other classes unchanged. This operation does not decrease A_d.

Indeed, let R_x denote the contribution of all labels other than a. Before the change T(x)=E_C+R_x, so E max_x T(x)=1/2+E max_x R_x. This equality does not require E_C to be independent of R. After the change let U_0,U_1 be independent fair bits, also independent of all retained class bits. The score becomes R_x+U_(a·x). Conditional on the retained bits, for every row x its added bit has expectation 1/2. Thus

E_{U_0,U_1} max_x (R_x+U_(a·x)) ≥ max_x E_{U_0,U_1}(R_x+U_(a·x)) = max_x R_x+1/2.

The law of R is unchanged, including when C disappears. Taking expectations proves the claim. The operation creates no new co-classed complementary pair of any label. Iterating over the finitely many offending labels therefore produces an all-separated partition pi' with A_d(pi)≤A_d(pi'). Consequently it suffices to prove every asserted upper bound for all-separated partitions. No independence between different label occurrences has been assumed.

## 3. Fourier range expression and hyperplane restriction

Fix an all-separated partition in dimension d, with random class-bit vector E. Define

c_a=(E_[a,0]-E_[a,1])/2,
F(x)=sum_{a≠0} c_a (-1)^(a·x),
C(E)=sum_{a≠0} (E_[a,0]+E_[a,1])/2.

Then T(x)=C(E)+F(x), and E C(E)=q/2. Complementing every class bit preserves their joint law and sends F to -F. Hence E max F=-E min F, and

A_d(pi)=q/2+(1/2)E range(F).                                      (1)

For a linear hyperplane H⊂V, restrict pi to the tokens whose labels lie in H\{0}, retaining the actual class intersections that are nonempty. This remains a complete partition, and its bits have exactly the requisite independent actual-class law. Let A_H be its expected maximum, taken over the full V. Choosing any basis of H identifies its labels with F_2^(d-1). The map x↦(a↦a·x)|_H is surjective onto H*: any functional on H extends to V by extending a basis, and the nondegenerate dot product represents every functional on V. Thus taking all rows of V is precisely taking all dual rows on H, with repetitions, and

A_H ≤ 2k B_(d-1).

The same complement argument gives A_H=k/2+(1/2)E range(F_H).

There are q distinct hyperplanes, each t-perp for a unique nonzero t: over F_2 distinct nonzero linear functionals cannot have the same kernel. Each nonzero label a belongs to exactly k hyperplanes, since a-perp has 2^(d-1) elements and its zero normal is excluded. Consequently the constant terms cancel to give

sum_H A_H-k A_d(pi)
 = (1/2)E[sum_H range(F_H)-k range(F)].                          (2)

## 4. A uniform odd-relation probability on every three-space

Let D(E)={a≠0:E_[a,0]≠E_[a,1]} be the active label set. This is a measurable random subset of V\{0} on the finite class-bit probability space. For every three-dimensional subspace U of V, regard each a∈U\{0} as the edge consisting of the two distinct endpoint classes [a,0] and [a,1]. Distinctness is exactly where all-separation is used. The vertex set is the finite set of actual classes, allowing unused vertices, and different labels may give parallel edges.

After a linear identification U≅F_2^3, FEO001 supplies distinct nonzero a,b in U for which the three edge occurrences labelled a,b,a+b form a bipartite multigraph. These are three distinct labels, with sum zero. Its nonisolated vertices number v and its connected components number c. Bipartiteness implies precisely 2^c assignments of fair endpoint bits make every edge cross between unlike bits: choose one bit at a vertex of each component, then the bipartition determines every other bit. Thus the probability that all three labels are active is 2^(c-v). Each component has a spanning tree, and the resulting forest uses v-c edges, at most the three edge occurrences; hence v-c≤3 and this probability is at least 1/8. Bits on other classes do not affect this event. Repeated edges and disconnected components cause no exception.

It follows for every three-space U that

P(there exists an odd-cardinality B⊂D(E)∩U with sum B=0) ≥ 1/8,   (3)

since B={a,b,a+b} works on the event just described. The choice of a,b may depend on U and the fixed partition; no common choice across U is needed.

## 5. Quantitative range loss

For d≥3 apply SDA001 with r=3, p=1/8, and random subset D(E). Its dimensional conditions hold, all membership events are measurable, and (3) verifies its premise for every r-space. No independence among membership events is asserted or needed. With

tau(D)=min_{t≠0}|D∩t-perp|,

its conclusion is

E tau(D) ≥ q/56.                                               (4)

Since every hyperplane has k nonzero labels, 0≤tau(D)≤k. The pointwise inequality sqrt(z)≥z/sqrt(k) for 0≤z≤k and (4) yield

E sqrt(tau(D)) ≥ q/(56 sqrt(k)).                               (5)

For each fixed outcome E, apply WRA001 in dimension d to the deterministic coefficients c_a on all nonzero labels; zero coefficients are explicitly permitted by that theorem. Its hypotheses hold even if F is zero. Every nonzero c_a has square 1/4 and support D, so its conclusion is

sum_H range(F_H)-k range(F) ≥ sqrt(tau(D)).

Combining this with (2) and (5) gives

sum_H A_H-k A_d(pi) ≥ q/(112 sqrt(k)).                          (6)

On the other hand sum_H A_H≤q·2k B_(d-1). Since q,k>0, (6) implies

A_d(pi)/(2q) ≤ B_(d-1)-1/(224 k^(3/2)).                         (7)

Section 2 extends (7) to every complete partition, since its right side depends only on dimension. Taking the supremum over partitions proves, in particular for every d≥6,

B_d ≤ B_(d-1)-1/[224(2^(d-1)-1)^(3/2)].                        (8)

Starting from Section 1 and iterating (8) proves exactly, for all integers d≥5,

B_d ≤ 265/744 - sum_{j=6}^d 1/[224(2^(j-1)-1)^(3/2)],

where the sum is empty at d=5. Every partition scope and every row, including zero, has been retained.

## 6. Direct transfer to all measurable infinite strategies

Fix any d≥1 and arbitrary deterministic measurable f,g:S→N from the contract. On an auxiliary product probability space take independent uniform V-valued random variables Z_i, i∈N, and an independent fair sign sequence X. For every token (a,b), a≠0, define the entire sign sequence

Y^(a,b)_i = 2(a·Z_i+b mod 2)-1.

For each fixed token, nonzero a makes its coordinates independent fair signs, because the Z_i are independent uniform vectors. Thus Y^(a,b) has exactly the fair product law on S and is independent of X. The sequences for different tokens need not be independent.

Put h_(a,b)=f(Y^(a,b)). These are measurable N-valued random variables: the maps from Z to each sequence are coordinatewise measurable into the product sigma-algebra, and f is measurable. For each Z outcome the equality relation among the finitely many h_(a,b) defines a complete partition pi_Z of all tokens. This partition is measurable, since all the finitely many equality events are measurable. Conditional on a fixed Z, the variables X_h, indexed by its distinct chosen indices h, are independent fair signs. Therefore E_[a,b]=(X_(h_(a,b))+1)/2 has precisely the independent actual-class-bit law of pi_Z, with every equality between selected indices correctly preserved.

For each token the win indicator for the pair (X,Y^(a,b)) is

1_{X_(h_(a,b))=1} · (a·Z_(g(X))+b mod 2).

Its expectation is p(f,g), by the identical marginal joint law established above. Summing the 2q indicators and using the row x=Z_(g(X)) gives the pointwise bound

sum_{a≠0,b} 1_{X_(h_(a,b))=1}(a·Z_(g(X))+b mod 2)
 ≤ max_{x∈V} sum_{a≠0,b} E_[a,b](a·x+b mod 2).

For fixed Z, the expected right side over X is the alternative-convention A_d(pi_Z), bounded by 2q B_d through the endpoint swap from Section 1. Integrating this bounded inequality over Z gives

2q p(f,g) ≤ 2q B_d,

so p(f,g)≤B_d for every d. All functions and indicators used here are measurable; evaluation at the countable-valued g(X) is measurable by a countable union over its possible values. The integration can be justified directly by the product measure and Fubini for bounded measurable functions. No bounded range, finite-prefix dependence, almost-sure continuity, finite approximation, or attainment assumption has entered. Taking the supremum over all permitted f,g proves V_2≤B_d for every d.

## 7. Requested numerical infinite consequence

Use d=7 in the proved finite bound and transfer:

V_2 ≤ 265/744 -(1/224)(31^(-3/2)+63^(-3/2)).

Since sqrt(31)<6 and 31<32, we have 31^(3/2)<192. Since sqrt(63)<8 and 63<64, we have 63^(3/2)<512. Consequently

31^(-3/2)+63^(-3/2) > 1/192+1/512 = 11/1536 > 3/448,

where the last difference is 5/10752>0. As 224·448=100352, this gives (indeed strictly)

V_2 ≤ 265/744 - 3/100352.

For every allowed pair, p(f,g)≤V_2 holds by the definition of the supremum. This proves the complete infinite conclusion.

## 8. Dependency accounting and scope

- UB002: only its universal dimension-five finite conclusion, transported by the endpoint swap.
- FEO001: only its bipartite triple guarantee for an arbitrary loop-free labelled graph on each three-space, with parallel occurrences allowed.
- SDA001: precisely d≥3, r=3, p=1/8 on the finite product probability space of actual-class bits.
- WRA001: precisely the all-label real coefficient family c_a=(E_[a,0]-E_[a,1])/2, allowing zeros, with all ranges on V.

All reductions, probability estimates, normalization, induction, and infinite transfer are supplied above. The full contract conclusions follow relative to those four promoted statements; no mathematical gap in this reconstruction remains. The baseline's exact conjecture V_2=7/20 is neither proved nor refuted here, and no lower-bound witness is claimed. No opinion about an unseen proof or promotion status is offered.


<!-- END UNCHANGED SOURCE -->


---

## 14. Full comparison record (unchanged)

Source: `AUDITS/MULTISCALE_UNIVERSAL_BOUND_v1/COMPARISON_v1.md`

SHA256: `9ef7a60daba9ef0e1802b89e2d21b2b8d575d97831d5d8be29883dcc22d0e8f8`

<!-- BEGIN UNCHANGED SOURCE -->

# MULTISCALE_UNIVERSAL_BOUND_v1: fresh comparison v1

Date: 2026-10-07 UTC.

## Verdict and authority

PASS under PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md, relative to exactly the four supplied promoted mathematical premises WRA001, SDA001, FEO001, and UB002. The author proof and proof-blind reconstruction are mathematically complete for the candidate contract, have the same central multiscale mechanism, and preserve its entire finite and measurable-infinite scope. This conclusion follows from checking the arguments below, not from agreement of final inequalities. No promotion, exact-target completion, or verdict on any excluded gate is made.

Evidence references P§n below denote PROOF_v1.md sections; R§n denote RECONSTRUCTION_v1.md sections. Exact input bytes are recorded in COMPARISON_INPUT_MANIFEST_v1.md. Historical candidate wording inside two supplied interfaces is retained and does not override this comparison's explicit premise authorization. Their source proofs and transitive dependencies are not independently admitted or audited.

## 1. Specifications, objects, quantifiers, and outputs

CONTRACT_v1.md and BRIEF_v1.md specify the same theorem. P§1 and R§1–8 retain these objects and quantifiers:

- Every integer d>=1 defines V=F_2^d, q=2^d-1, all 2q labelled tokens (a,b) with a nonzero, and every complete partition into nonempty actual classes. No restriction on class sizes/counts, orientation, cross-label identification, same-label identification, realizability, graph connectedness, or repeated edges is introduced into the final scope.
- One independent fair bit belongs to each distinct actual class. Every occurrence shares its class bit. T(x)=sum_{a!=0}E_[a,a dot x], A_d=E max_{x in V}T(x), and B_d=sup_pi A_d/(2q) retain their definitions. Every maximum includes zero and every other row. Finite bounds exist since 0<=T<=q. Neither proof requires an optimizing partition.
- Separation is an intermediate restriction only, discharged by domination (P§2, R§2). Thus loops/co-classed complementary tokens are included in the output despite their exclusion from the intermediate FEO graph.
- The finite conclusion is for every integer d>=5, with exactly the decrement sum over j=6,...,d and an empty sum at d=5. P§6 and R§5 prove it with the same summands.
- Infinite inputs are independent fair product sign sequences on {-1,1}^N with the product sigma-algebra, N={1,2,...}. The quantifier is every deterministic measurable pair f,g to discrete N, allowing unbounded ranges and dependence on all coordinates. The win event remains X_{f(Y)}=Y_{g(X)}=1. No finite-prefix, finite-range, continuity, approximation, or attainment hypothesis replaces this scope.
- The required infinite output is p(f,g)<=V_2<=265/744-3/100352 for every such pair. Both prove the stronger intermediate V_2<=B_d for every d>=1. The first inequality is the definition of supremum. Changing either strategy on a product-null set changes no winning probability, since its input has the fair product law; the constructed token sequences have that law too.
- The frozen baseline supplies the game conventions. Its user-stated numerical bounds are not premises. The candidate requests no equality, lower-bound witness, optimality, or conclusion resolving the frozen exact target. The comparison does not turn its universal upper bound into such a conclusion.

## 2. Premise ledger and complete hypothesis checks

WRA001 (P0023), copied WRA001_STATEMENT_v1.md: for every d>=2, arbitrary support subset including empty, arbitrary real coefficients including zero, all ambient rows, all distinct linear hyperplanes, with empty restrictions zero. P§5 uses the active support; R§5 uses all nonzero labels with inactive coefficients zero. These define literally the same F, restrictions, and weighted hyperplane sums. Both apply only for d>=3, so the dimensional condition is satisfied. Zero F and empty active sets are covered. No graph or probabilistic hypothesis is added to or extracted from WRA001.

SDA001 (P0024), copied SDA001_STATEMENT_v1.md: arbitrary measurable random subset and probability space, d>=r>=2, p in [0,1], and an odd zero-sum subset event of probability >=p in every r-space. Both specialize to d>=3, r=3, p=1/8, with the finite product law of actual-class bits. Membership events are finite bit comparisons. The per-three-space hypothesis is verified by the actual cut argument below. There is no assumed independence of membership events and no requirement to choose one common triple across three-spaces. Its sole imported conclusion is E tau>=q/56.

FEO001 (P0019), copied FEO001_STATEMENT_v1.md: every finite vertex set and map of the seven nonzero F_2^3 labels into two-element vertex subsets, including parallel occurrences, unused vertices, and disconnected components. Both use the actual class set as finite vertices and separated label endpoints as two-element subsets, after a linear identification of the chosen three-space. Thus there are no loops in this application. Distinct nonzero a,b imply a,b,a+b are three distinct nonzero labels. The theorem supplies precisely their bipartiteness; the probability estimate is proved internally rather than imported.

UB002 (P0020), copied UB002_STATEMENT_v1.md: universal rank-five complete-partition inequality with all 62 tokens and all 32 rows, in its L_(a,b)(x)=(a dot x+b mod 2) convention. Both use only A_5<=265/12. All partitions, including co-classed complementary tokens, are within that premise. Its infinite conclusion is not used. E4-SOURCE and HRD001 mentioned inside its historical interface are not additional imported premises. No proof obligation to re-prove an explicitly admitted interface is silently inserted or waived for an unlisted lemma.

All other substantive reductions and estimates used by either argument are checked below. Author-input references to other production/search materials provide provenance only; those materials were neither opened nor treated as mathematical premises here. Exact copied-premise hashes agree with both supplied manifests. Agreement verifies recorded bytes, not unseen provenance or promotion history.

## 3. Complete-partition domination and rank-five convention

P§2 and R§2 perform the identical operation: detach both tokens of a co-classed label into distinct fresh singleton classes; retain every other identification. For the remaining score S_x, the old maximum is E_C+max S_x. Linearity gives old expectation 1/2+E max S_x without any independence between E_C and S. Conditional on old retained bits, each fixed-row new contribution U_(a dot x) has expectation 1/2, so E_U max(S_x+U_(a dot x))>=max S_x+1/2. The remaining score law is unchanged even if C vanishes. The new bits are independent fair singleton-class bits. No other same-label identification is created, so finitely many operations finish. This proves expectation domination, not a false pointwise domination. P's M_d/(2q)=B_d is consequently justified; R instead applies the same domination to a dimension-only bound.

P§3 and R§1 swap (a,b) with (a,b+1). This permutation bijects complete partitions and actual classes, preserving all bit-sharing and independence. L is one at b=1+a dot x, so the swap converts its score exactly to E_[a,a dot x]. This is pointwise for each row and corresponding bit assignment, hence preserves maxima including zero. In dimension five, 2q=62 and (265/12)/62=265/744. R§6 reuses this dimension-independent token identity at arbitrary d; its algebra and partition bijection do not depend on five.

## 4. Actual-cut law and weighted uniform defect

P§4 and R§4 choose, for each fixed partition and three-space, a deterministic bipartite triple from FEO001. Its v used vertices and c nonisolated components have exactly 2^c proper two-colorings, among 2^v independent fair vertex assignments. The probability all three label occurrences are active is therefore 2^(c-v). A spanning forest uses v-c edges, no more than the three edge occurrences. Thus v-c<=3 and the probability is at least 1/8, even with parallel edges or disconnected components. Other class bits are irrelevant. The three active labels form an odd subset of sum zero, verifying SDA001 on every three-space; the choices may differ with the three-space. No edge-activation independence is used.

Write D for R's active set and A for P's; they are the same random subset. SDA001 gives E tau>=(1/8)q/(2^3-1)=q/56. With k=2^(d-1)-1, every normal's hyperplane has k nonzero labels, so 0<=tau<=k. Both proofs correctly use sqrt(tau)>=tau/sqrt(k), including tau=0; they do not misuse Jensen in the opposite direction.

Both define c_a=(E_[a,0]-E_[a,1])/2 and T=C+F. Direct substitution at dot products 0 and 1 verifies the decomposition. Nonzero coefficients are +/-1/2. WRA001 gives R_defect>=2 sqrt(min_t sum_{a in D intersect t-perp}(1/4))=sqrt(tau). The factor 2 cancels the coefficient magnitude 1/2. Consequently E R_defect>=q/(56 sqrt(k)). The support-vs-zero-coefficient presentation difference has no mathematical effect.

## 5. Restrictions, coupling, and recurrence factors

P§6 and R§3 preserve one bit for each nonempty actual-class intersection with H tokens. Restriction never splits one old class into multiple retained classes; different retained classes remain independent. The partition is complete on those tokens and remains separated. A basis of H identifies frequencies with F_2^(d-1). The row map x to the restriction of a dot x on H is onto H*: extend a functional from H to V and use the nondegenerate ambient dot product. This avoids any false assumption that the dot product restricted to H is nondegenerate. All restricted rows occur, with repetitions only. Therefore A_H<=M_(d-1)=2k B_(d-1) in P, while R uses the same bound directly from B_(d-1).

There are q hyperplanes indexed by unique nonzero normals over F_2; each nonzero frequency belongs to k hyperplanes. Every restricted hyperplane has k nonzero labels. Complementing all actual class bits at once preserves the joint distribution and sends F and each F_H to their negatives. Reuse of bits does not break this symmetry. Thus E max F=-E min F and E range(F)=2E max F. Since E C=q/2, A_d=q/2+(1/2)E range(F), and A_H=k/2+(1/2)E range(F_H). Summing over q hyperplanes cancels qk/2 against kq/2:

sum_H A_H-k A_d=(1/2)E R_defect>=q/(112 sqrt(k)).

All restrictions are coupled to the same original class-bit outcome for the pointwise range inequality. No independence across restrictions is needed, since only expectations are summed. Bounding each A_H separately does not presume simultaneous optimizers.

Using sum_H A_H<=q(2k B_(d-1)) and dividing by 2qk yields A_d/(2q)<=B_(d-1)-1/(224 k^(3/2)). The factors are 56 from the cut/subspace estimate, 112 from expectation-to-range, and 224 from normalization by 2q. Taking suprema and using domination is valid because the right side is uniform in the partition. The recurrence is established for d>=3; applying it only at d=6,... gives exactly the requested finite statement from the d=5 base. No change in sum index or normalization occurs.

## 6. Infinite couplings: full check and explicit comparison

P§7 uses independent uniform Z_i in V and an independent fair Y; sets X_i^(a,b)=(-1)^(a dot Z_i+b), J_(a,b)=g(X^(a,b)); partitions tokens by equality of these finitely many N-valued indices; assigns class bits (1+Y_J)/2; selects row Z_{f(Y)}. Each generated token sequence is fair product because a!=0 and Z_i are independent; it is independent of Y. Conditional on fixed Z, distinct chosen indices select independent fair Y bits, with exact sharing when indices coincide. The row is allowed to depend on those bits: a full-row maximum bounds it pointwise. Summing the 2q winning indicators gives expectation 2q p(f,g), and the expected maximum is <=2q B_d.

R§6 uses independent uniform Z_i and an independent fair X; sets Y_i^(a,b)=2(a dot Z_i+b mod 2)-1, h_(a,b)=f(Y^(a,b)); partitions by equality of h; assigns bits (1+X_h)/2; selects row Z_{g(X)}. Again each generated token sequence is fair product, independent of X, without independence across tokens. Its winning bit is L_(a,b) of the chosen row. Conditional on Z, the maximum has the alternative token convention, bounded by 2q B_d via the same endpoint swap. Each left summand has expectation p(f,g). All factors and the inequality direction are correct.

The exact correspondence is exchange of the player roles (f,g,X,Y) followed by the token permutation b->b+1, since 2s-1=(-1)^(s+1). Player exchange preserves p: after exchanging the two independent identically distributed sequences, the conjunction of the two winning events is unchanged. Token permutation is a bijection of all tokens and their equality classes. Thus these are the same index-partition/max-row coupling, not incompatible constructions or a changed game. The proof does not assume the two players use identical strategies.

Both arguments handle infinite measurability correctly: coordinate maps into the product sigma-algebra are measurable; composition with the arbitrary given strategies is measurable; finitely many countable-valued equality tests define a measurable finite-state partition; random-index evaluations are countable unions over index values; row maxima and token sums are finite; all integrands are bounded. Fixed-Z product integration justifies the conditional class law without conditioning on a null singleton event. No bound on all selected indices uniform in Z is required. Thus p(f,g)<=B_d and taking the strategy supremum gives V_2<=B_d for each fixed d. There is no interchange of a supremum with a limit.

## 7. Numerical terminal estimates and amendment interpretation

P§8 establishes convergence of the decrement series using (2^n-1)^(3/2)>=2^(n-1) for n>=5. A geometric majorant suffices. Each finite inequality bounds the fixed number V_2, so passage to the limit of increasing partial sums is valid; P supplies the direct contradiction argument. For its lower bound on S, (2^n-1)^(3/2)<=2^(n+ceil(n/2)). Pairing n=5+2l and 6+2l gives exponents 8+3l and 9+3l. The resulting sum is (1/224)(3/512)(8/7)=3/(224*448)=3/100352. All inequalities point in the direction required for an amount subtracted.

R§7 does not need this limiting estimate: d=7 supplies decrements at k=31 and k=63. It proves 31^(3/2)<192 and 63^(3/2)<512, hence their reciprocal sum >1/192+1/512=11/1536. On denominator 10752 the comparison with 3/448 is 77>72, difference 5/10752. Finally 224*448=100352. This proves the same required rational bound, even strictly. The arithmetic is analytic; no numerical execution was used.

These terminal estimates are different sufficient numerical certificates. They are not claimed to be identical series identities. They do not change the central claim or novel mechanism: both establish the identical uniform weighted hyperplane defect, identical dimension recurrence, identical universal finite scope, and equivalent exact infinite coupling. In fact R's finite theorem and transfer also entail the same limit inequality once P's elementary limit argument is applied. Under the amendment, this ancillary choice does not cause FAIL. Neither presentation is a second candidate needing a cross-candidate merge; this audit compares an author proof and reconstruction of one candidate. No external equivalence group or unseen candidate claim is asserted. Shared WRA/SDA/FEO/UB statements are cited as exact dependencies rather than counted as newly proved novelty.

## 8. Boundary and final assessment

Every substantive reconstruction step has been checked against its own hypotheses, and its mapping to the author argument has been given. There is no missing compatibility premise, actual-class resampling error, hidden separation restriction, finite-only substitution for the infinite game, missing zero row, numeric factor discrepancy, or different central mechanism. No mathematical failure was cured by the amendment. PASS is a relative mathematical comparison verdict for these exact bytes only.

The supplied manifests' shared file hashes match the present files. Their historical statements about production isolation are records, not independently verified by reading excluded material. No leakage, hostile-audit, promotion, or exact-target decision is supplied here. This immutable v1 comparison must not be overwritten; corrections require a new version.


<!-- END UNCHANGED SOURCE -->


---

## Appendix A. Frozen problem statement and historical baseline

Source: `STATEMENT.md`

SHA256: `f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5`

<!-- BEGIN UNCHANGED SOURCE -->

# Statement baseline — frozen S0001

Created: 2026-10-07 UTC
Revision: S0001
Status: frozen for the conventions below, following source clarification supplied by the parent.

## Exact target

> Conjecture. V_2 = 7/20

The setting is the two-player Levine hat problem with the infinite conventions below. This is the exact target supplied by the user; no alternative target has been adopted. The repository's older A4 task is not this campaign's goal.

## User-stated bounds

- Lower bound: 7/20.
- Upper bound: 57/160.

These are unverified user-supplied background statements, not promoted dependencies or findings of this campaign. In particular, the upper bound 57/160 is not needed to define the target.

## Source and frozen conventions

Source: https://github.com/willdguo/levine_hat_problem/blob/main/STATEMENT.md

Source blob: 7e1744a9f28bd98b8c2fb797a09a3963d7838062.

The parent supplied the source clarification and conventions. This scaffolding worker has not independently retrieved or audited the source.

- Let N = {1, 2, 3, ...}.
- Let X = (X_i) and Y = (Y_i) be independent sequences of independent uniform signs in {-1, 1}, on the corresponding product probability space with its product sigma-algebra.
- Player 1 chooses an index f(Y) in N; player 2 chooses an index g(X) in N.
- A strategy pair consists of deterministic measurable maps f and g from {-1, 1}^N to N, with N given its discrete sigma-algebra.
- The winning event is X_{f(Y)} = Y_{g(X)} = 1.
- V_2 is the supremum of the probability of this winning event over all such measurable strategy pairs.
- All strategies on countably infinite sequences are in scope. There is no finite-prefix restriction.
- Modifying strategies on null sets does not affect the value.
- The supremum need not be attained.

The target requires both a universal upper bound of 7/20 for these strategies and an explicit lower-bound witness with proof giving at least 7/20. Prior background bounds do not replace either proof obligation.

## Baseline and search gate

The original draft search gate prohibited mathematical work pending source and convention clarification. That clarification has now been supplied, and this statement is frozen as S0001. This scaffolding worker has performed no mathematical search, route proposal, computation, or verification.

The parent will supply the full campaign protocol and direct subsequent work. Any later change of target or conventions requires an explicit new baseline revision; it must not be introduced silently.

## Success and promotion gate

Success requires a complete proof or a complete refutation of the exact frozen target. Before promotion, the result must pass a leakage check, hostile audit, independent reconstruction, and comparison against the frozen statement and the reconstructed result.

Finite verification, treatment of special classes, and theorem-strength reductions are insufficient by themselves. No weaker or altered target counts as completion.

The user-supplied status labels are: candidate, self-audited, verifier-backed, promoted, independently audited, retracted. Their presence here does not assign any result one of those statuses.

## Current mathematical status

No mathematical search has begun. No proof, refutation, candidate, mathematical finding, or promoted result exists in this scaffold.


<!-- END UNCHANGED SOURCE -->


---

## Appendix B. Complete antecedent UB002 delivery packet (unchanged)

Source: `EVIDENCE/DELIVERY/Levine_upper_bound_265_over_744_UB002_v1.md`

SHA256: `d97c76857fa91fddf579d4e91fd668b9ad199231200ee6d88566d3fbd03e6d26`

<!-- BEGIN UNCHANGED SOURCE -->

# Levine’s two-player hat problem: universal upper bound 265/744

Result: V₂ ≤ 265/744 = 57/160 − 1/14880.

Status: promoted on 7 October 2026. This covers every deterministic measurable strategy pair on infinite independent fair-sign stacks. It remains 23/3720 above 7/20, so the conjecture is unresolved.

No cross-family or human audit has run. The inherited rank-four computational theorem is used at its recorded interface; its historical certificate has not been rerun in this campaign.

The exact proof below passed leakage review, hostile audit, proof-blind reconstruction and comparison under the user’s clarified equivalent-presentation/shared-lemma rule. Historical candidate wording and earlier comparison records are preserved; no mathematical proof bytes were silently edited. Shared lemmas are linked for bookkeeping and are proved within the argument.

Outside-referee priorities: the inherited rank-four certificate; graph-selected cut event and its actual-bit probability; coefficient/range normalization; separation and full measurable transfer.

## Exact upper-bound proof (unchanged)

# UB002: oriented universal bound — proof v1

2026-10-07 UTC. Status: candidate, frozen. The sole imported mathematical premises are the exact promoted E4-SOURCE v1 and HRD001 v1 interfaces copied unchanged in this package. Their status and limitations do not confer a verdict on this proof. No independent reconstruction, audit, search-wave credit, promotion, or exact-target completion is claimed.

## 1. Objects and theorem

Write G_d=F_2^d, with its usual nondegenerate dot product, and J_d=(G_d minus {0}) × F_2. Every x in G_d, including zero, is a row. For j=(a,b), let L_j(x) be the integer bit (a·x+b mod 2). Thus L_(a,0)(x)+L_(a,1)(x)=1.

A complete partition pi of J_d consists of nonempty actual classes covering every labelled token exactly once. Give each actual class c one independent uniform bit e_c, shared by all tokens in c. Define

S_pi(x,e)=sum_{(a,b) in J_d} L_(a,b)(x)e_{c_pi(a,b)},
A_d(pi)=E_e max_{x in G_d} S_pi(x,e).

All class counts and identifications are allowed. The partition is all-separated when the two tokens of every frequency a belong to different classes. For d=5 there are 62 labelled tokens and 32 rows.

Let S={-1,1}^N, N={1,2,...}, have its product sigma-algebra and fair product probability measure nu. For independent X,Y of law nu and arbitrary deterministic measurable maps f,g:S→N, define success by X_{f(Y)}=Y_{g(X)}=1. Let V_2 be the supremum of its probability over all such pairs.

**Theorem.** Every complete rank-five partition satisfies A_5(pi)≤265/12. Every measurable strategy pair just specified has success probability at most 265/744, so V_2≤265/744.

The two dependency interfaces, whose full exact texts are copied in E4_SOURCE_v1.md and HRD001_STATEMENT_v1.md, are:

- E4-SOURCE v1: every complete all-separated rank-four partition with all sixteen rows and its independent actual class bits satisfies A_4≤171/16. All orientations, disconnected class graphs, repeated edges and class counts are included. Its inherited source limitations are retained unchanged.
- HRD001 v1: for d≥2, A⊆G_d minus {0} containing an odd-cardinality subset with vector sum zero, arbitrary nonzero real c_a, m=min_a |c_a|, and k=2^(d-1)-1, put F(x)=sum_{a in A} c_a(-1)^(a·x) and F_H(x)=sum_{a in A intersect H} c_a(-1)^(a·x). With H ranging over all linear hyperplanes and every range taken over the full G_d, sum_H range(F_H)-k range(F)≥2m. Empty restrictions are zero.

All arguments other than these two invocations are given below. In particular no component reduction, lattice rounding, previous numeric theorem, or source transfer theorem is a premise.

## 2. Selecting three frequency labels in the actual graph

Fix an all-separated rank-five partition. Its graph has one vertex per actual class and, for each nonzero a, one edge joining c(a,0) to c(a,1). The graph is loopless, has exactly 31 distinctly labelled edges, and has no isolated vertices. Parallel edges and disconnected components are permitted. Write v for its number of vertices.

We prove that some frequency triangle T={a,b,a+b} has a bipartite three-edge graph.

If v≥4, the degree sum is 62, so a vertex w has degree at most floor(62/v)≤15. It has positive degree. Choose an incident label a. The 30 nonzero labels different from a fall into 15 disjoint pairs {b,a+b}; each gives one frequency triangle through a. Each other edge incident to w has one label in exactly one of those pairs, so excludes at most one triangle. There are at most 14 such edges. Some triangle through a therefore has no other edge incident to w. Its selected three-edge graph has degree one at w.

A loopless multigraph with only three edges can have an odd cycle only if those three edges form a three-cycle: every odd cycle has at least three edges, and a shortest odd cycle is a simple cycle (a closed walk with a repeated vertex can be split until an odd simple cycle remains). The degree-one edge cannot lie in a three-cycle. The selected graph has no odd cycle and is bipartite: in each connected component, assign a vertex its distance parity from a root; an edge violating opposite parity would create an odd closed walk and hence an odd cycle.

If v≤3, looplessness implies v≥2. There are at most three unordered endpoint pairs and 31 edges, so two different labels a,b have parallel edges. Their third frequency a+b is nonzero and different from a,b. The three selected edges cannot form a three-cycle because two are parallel. The same no-odd-cycle argument makes their graph bipartite.

Thus in all cases a fixed triangle T as required exists. The proof does not require connectedness, distinct endpoint pairs, any endpoint orientation, or an upper bound on the total number of classes.

## 3. Hyperplane restrictions and actual-bit identities

Let H range over the linear frequency hyperplanes of G_5. Every such hyperplane is the kernel of a nonzero linear functional. Over F_2 distinct nonzero functionals have distinct kernels: the quotient by the kernel has dimension one, with exactly one nonzero functional. There are therefore 31 hyperplanes. A fixed nonzero frequency a belongs to 15 of them, because its annihilator in the dual space has dimension four and contains 15 nonzero functionals.

For each H and the same actual assignment e, let S_H(x,e) be S_pi restricted to the tokens with nonzero frequency in H. Then, for every row and assignment,

sum_H S_H(x,e)=15 S_pi(x,e).

Define

D(e)=(1/15)sum_H max_x S_H(x,e)-max_x S_pi(x,e).

The preceding identity and the inequality maximum of a sum ≤ sum of maxima give D(e)≥0 pointwise.

Complement every actual class bit, denoting the assignment by ebar. Every row selects exactly one token per frequency, so

S_pi(x,ebar)=31-S_pi(x,e),
S_H(x,ebar)=15-S_H(x,e).

Thus, writing range(Q)=max_x Q(x)-min_x Q(x) on the full row space,

D(e)+D(ebar)=(1/15)sum_H range(S_H(.,e))-range(S_pi(.,e)).  (3.1)

These are identities for the original shared bits, not independent bits introduced per edge or per hyperplane.

Call a frequency active if its endpoint bits differ, and let A(e) be the active set. For active a set t_a=e_{c(a,0)}. Its contribution is 1_{a·x=t_a}: when t_a=1 the term is L_(a,0), and when t_a=0 it is L_(a,1). An inactive frequency contributes the common endpoint bit, a row constant. Consequently

S_pi(x,e)=B_e+|A(e)|/2+F_e(x),
F_e(x)=sum_{a in A(e)} [(-1)^t_a/2](-1)^(a·x),

where B_e is the sum of the common bits of inactive frequencies. The same decomposition restricted to H expresses S_H as a constant plus (F_e)_H. Ranges are unchanged by these constants.

If A(e) contains an odd vector relation, HRD001 applies with d=5, A=A(e), coefficients c_a=(-1)^t_a/2, m=1/2, k=15 and the full 32-row domain. All coefficients are nonzero, all extra active labels and relations are permitted, and empty restrictions have zero range. Its conclusion, divided by 15 and combined with (3.1), is

D(e)+D(ebar)≥1/15.  (3.2)

This is a direct application of the exact promoted theorem. Its range-defect mechanism is not reproved here.

## 4. Probability on actual bits and expected defect

Fix the bipartite frequency triangle T from Section 2. Let E_T be the event that all three selected graph edges are active. Its equations on the v actual independent bits are e_u+e_w=1 over F_2 for every selected edge uw. Bipartiteness makes the equations consistent: assign bits by a two-coloring on each component of the selected graph, extending arbitrarily to unused vertices.

Let r be the rank over F_2 of this three-equation system on the v actual vertex variables. Then r≤3. A consistent rank-r system has 2^(v-r) solutions: row reduction leaves v-r freely assignable variables and determines the r pivot variables uniquely. Each complete actual assignment has probability 2^-v. It follows that

P(E_T)=2^-r≥1/8.

This counts the real shared-bit law, including parallel edges and all vertices. The active states of the three edges are not assumed independent. The other 28 edges are unrestricted.

Global bit complementation is a fixed-point-free involution of the 2^v actual assignments, preserving their uniform measure and E_T. On E_T the active set contains the odd zero-sum relation T, irrespective of all additional active edges. Apply (3.2) to each complementary pair in E_T. Each pair has combined slack at least 1/15 and probability weight 2^-v per assignment. Hence

E[D 1_{E_T}]≥P(E_T)/(2·15)≥1/240.

Since D≥0 outside E_T as well, E D≥1/240. No assumption about the number of realizations of an exact cut, the component count, or overlaps among multiple triangle events is used.

## 5. All-separated rank-five score

For every H restrict the original partition to J_H=(H minus {0})×F_2, retaining precisely the nonempty intersections with original classes. Distinct surviving classes are still distinct, and the two tokens of each surviving frequency remain in different classes. Their bits are a subcollection of the original independent fair bits; a class occurring several times keeps its single bit. Thus each restriction has exactly the class-bit law of an all-separated rank-four partition. Restrictions for different H need not be independent.

To check its rows, choose an isomorphism i:F_2^4→H. Every linear functional on H extends to G_5 by extending a basis. The nondegenerate dot product identifies extensions with global rows x. Therefore as x ranges over G_5, its restrictions to H give every functional on H. The restriction map has a one-dimensional kernel, so each of the sixteen local rows occurs twice. Under i, the affine columns and their b labels are exactly the rank-four columns. A repeated row does not change a maximum. This argument does not assume that the dot product restricted to H is nondegenerate.

E4-SOURCE v1 consequently gives E max_x S_H(x,e)≤171/16 for each H. By the defining identity for D and Section 4,

A_5(pi)=(1/15)sum_H E max_x S_H(x,e)-E D
≤(31/15)(171/16)-1/240
=5301/240-1/240
=265/12.  (5.1)

Every orientation, class count, repeated edge and disconnected graph is covered.

## 6. Domination of nonseparated partitions

Let pi now be any complete rank-five partition. Suppose the two tokens of frequency a share a class c. Delete just those two tokens temporarily, retaining the induced nonempty classes on all remaining tokens. Let R(x,z) be their score under the inherited independent fair bits z.

The deleted pair contributes the row-constant bit e_c because its two columns sum to one. This remains true if class c also controls tokens in R. Pointwise max_x S_pi(x,e)=max_x R(x,z)+e_c, so by linearity of expectation

A_5(pi)=E_z max_x R(x,z)+1/2.  (6.1)

No independence between e_c and R is needed. If c becomes empty on deletion, its discarded bit simply has mean 1/2; the displayed formula still holds.

Restore the two tokens as two distinct fresh singleton classes with independent fair bits u,v, independent also of z, leaving every other class relation unchanged. Call the resulting complete partition pi'. For each fixed z, the expectation of the row maximum is at least the maximum of the expectations, whence

E_{u,v} max_x [R(x,z)+uL_(a,0)(x)+vL_(a,1)(x)]
≥max_x [R(x,z)+(L_(a,0)(x)+L_(a,1)(x))/2]
=max_x R(x,z)+1/2.

Average in z and compare (6.1): A_5(pi')≥A_5(pi). Other complementary token pairs retain their former class relations, and the two new singleton classes contain no other tokens. Thus the operation removes the selected co-classed pair without introducing another one. After at most 31 operations the partition is all-separated, say sigma, with A_5(pi)≤A_5(sigma). Section 5 now proves A_5(pi)≤265/12 for every complete partition, including the one-class case. This domination is established internally and is not imported from a source theorem.

## 7. Transfer to every measurable infinite strategy

Fix any deterministic measurable f,g:S→N. On an explicit product probability space choose independent uniform rows R_1,R_2,... in G_5, an independent uniform token J in J_5, and an independent stack Y with law nu. For each token j define a stack Z^j by Z^j_k=2L_j(R_k)-1, and put X=Z^J.

Each column L_(a,b) is balanced. Indeed a≠0 admits a vector h with a·h=1; the fixed-point-free pairing x with x+h flips the column, so exactly sixteen rows have column value one. For fixed j the independent rows therefore make the coordinates of Z^j independent fair signs. Its finite-coordinate distributions, and hence its distribution on the product sigma-algebra, are nu. Conditional on any J=j, X has that same law; therefore X has law nu. Since X is a function of (R,J), it is independent of Y. Our constructed (X,Y) has exactly the game's stipulated joint distribution. Independence among the 62 different stacks Z^j is neither asserted nor needed.

For fixed R define k_j=g(Z^j) in N, and partition all 62 tokens by equality of these integers. Denote this complete partition by pi_R. For each actual class c let k_c be its common integer and e_c(Y)=1_{Y_(k_c)=1}. Distinct classes have distinct indices, so integrating in the independent product stack Y with R fixed gives exactly independent fair bits on the actual classes, shared across their occurrences. The partition may have any identifications, which is why Section 6 was needed.

For fixed R,Y, average the success indicator over uniform J. The result is

(1/62)sum_j 1_{Z^j_(f(Y))=1}1_{Y_(g(Z^j))=1}
=(1/62)sum_j L_j(R_(f(Y))) e_{c_pi_R(j)}(Y)
≤(1/62)max_{x in G_5} sum_j L_j(x)e_{c_pi_R(j)}(Y).  (7.1)

The inequality is pointwise since R_(f(Y)) is one of the allowed rows. It does not require bounded f, a finite-prefix strategy, or independence between f(Y) and the selected bits. Integrating first in Y yields a bound A_5(pi_R)/62≤265/(12·62)=265/744 for each fixed R. Integrating in R proves the same bound for this strategy pair. Taking the supremum over all pairs proves V_2≤265/744 without any attainment assumption.

For completeness, all integrations above are valid ordinary iterated product integrals. Each Z^j is a measurable map into the product sigma-algebra since each coordinate is measurable, and each k_j=g(Z^j) is measurable with countable discrete range. The equality event k_j=k_l is the countable union over q of {k_j=q,k_l=q}; thus each finite partition event is measurable. Selected-coordinate events satisfy

{Y_(k_j)=1}=union_{q≥1} ({k_j=q} intersect {Y_q=1}),
{R_(f(Y))=x}=union_{q≥1} ({f(Y)=q} intersect {R_q=x}).

Every sum and maximum in (7.1) is finite and bounded measurable. One can express every token bit directly as 1_{Y_(k_j)=1}, avoiding any measurable choice of names for variable classes. This justifies iterated integration even though an individual infinite row sequence has probability zero. The finitely many partition values also make R↦A_5(pi_R) measurable.

Changing f or g on a nu-null input set does not change the game's value. The construction respects this as well: Y and each Z^j have law nu, and only finitely many Z^j occur, so modifications affect at most a finite union of null events. All countably infinite measurable strategies in the frozen statement are included, without approximation or truncation.

## 8. Exact comparison and status

The numerical improvement over the stated background ceiling is exact:

57/160-265/744=(5301-5300)/14880=1/14880>0.

The candidate remains above the exact conjectured target:

265/744-7/20=(1325-1302)/3720=23/3720>0.

Thus it supplies a strict upper-bound improvement if established through its own required review, not a proof or refutation of V_2=7/20. No lower-bound witness is produced or assumed. The background lower and upper claims in STATEMENT.md are not mathematical dependencies of this proof; the comparison with the displayed number 57/160 is arithmetic only.

E4 and HRD001 are the sole imported theorem premises. The graph selection, actual-bit probability and complementation, all-separated score deduction, nonseparated domination and complete measurable transfer have been proved here. The authorized W3 v2 and UB001 proof supplied author exposure and technique context, not premises or inherited verdicts. The old CD001/lattice mechanism is not used. HRD001 is applied through its exact promoted interface rather than reproved. No mathematical execution, audit, outside-route read, independent-wave claim or promotion has been performed. This completed version is immutable; any substantive mathematical change requires a new version.

## Exact rank-four dependency

# E4-SOURCE v1 — exact admitted source interface

Status: promoted, inherited unchanged from FINAL-ASSEMBLY-001 v1, restricted here to its all-separated upper conclusion. This is an admission of an existing recorded promotion, not a new proof, fresh replay, fresh reconstruction or outside-family review.

Let J=(F_2^4 minus {0}) x F_2. For every partition pi of all thirty labelled tokens into nonempty classes, assume (a,0) and (a,1) lie in different classes for each nonzero a. Assign one independent uniform bit e_c to each actual class, shared by all occurrences of that class. Set L_(a,b)(x)=(a dot x+b mod2), interpreted as an integer bit. Then

A_4(pi) = E_e max_{x in F_2^4} sum_{(a,b) in J} L_(a,b)(x)e_{c_pi(a,b)} <= 171/16.

All sixteen rows, every class count from two through thirty, disconnected class graphs, repeated edges, all orientations and identifications are included. No equality classification, strategy realization, lower witness, game transfer or numerical improvement is part of this admitted interface.

Exact source proof: EVIDENCE/UPPER_BOUND_AUDIT/REPOSITORY/CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md, SHA256 beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f, Section7 first paragraph using Sections3–6.
Source contract SHA256 a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf.
Exact historical promotion: REPOSITORY/AUDITS/FINAL_ASSEMBLY_v1/PROMOTION_RECORD_v1.md beneath the same audit directory, SHA256 2dee15d5f93d9611e41e84f5d5bdc2fd424cf8d1a8ac0d9983b95dee9bb2d720.

Recorded effective full cadence: leakage7479a2e6cf4812aa6aa4fd91f9c777b15721504b133dc588524872779ac96fe5; hostile83db259a11e3f3a0fe91eec02b347596a04e3784faea92e3ccf67f289ff25c73; reconstruction14772e0f252f5db8a7e4622c3546376727f580d5d23bf3c02d01c5db3c0a4c7e; comparison9c515e371b3278076ed7d2b24ce0e981694f40647eab91774643e23d500d59f9. Exact full records and input manifests are under CADENCE_SOURCE/AUDITS/FINAL_ASSEMBLY_v1.

Admission review: SOURCE_ADMISSION_REVIEW_v1.md SHA256 4cca6e740bff238fb65ecb3d3d92b88b8cdcffe111fd69c33f36ff0d771499ab. It records the current r6 applicability review, full read/exposure manifest, all32 final bindings, all80 lower audit bindings and30 proof/contract hashes. Prior source retrieval and cadence evidence: SOURCE_AUDIT_v1.md and CADENCE_IMPORT_AUDIT_v1.md, with their exact manifests.

Dependencies inherited from the same source proof: D-CATALOG, D-SEEDS, D-LOW, D-COMP and D-SHARP, plus D-LOW's six graph premises. No D-NONSEP, D-ATTAIN or D-MATRIX is used for this interface. The exact effective source versions and historical promotions are recorded in the admission review and IMPORT_READINESS_v1.json.

Limitations retained: historical computational correctness and isolated reconstructions are inherited, not rerun here; some older selected-plane separate archival manifests are unavailable, with embedded hashes and full reports retained. The older nonseparated mechanism-comparison limitation is excluded by the narrowed dependency closure. Missing balanced-transfer brief/author manifest likewise does not affect this interface. Historical human attestations are provenance, not a new current outside-family audit. No source bytes are changed. Any substantive defect in this inherited premise requires retraction and dependent-version review; no new proof receives a status beyond its own completed cadence.

## Promoted range-defect dependency

# HRD001 v1 — exact promoted statement
Status: promoted. Full cadence and exact proof hash in AUDITS/HYPERPLANE_RANGE_DEFECT_v1/PROMOTION_v1.md. No outside-family/human audit. Dependencies: none.

For every integer d>=2, let V=F_2^d with its usual nondegenerate dot product. Let A be a subset of V minus zero containing a subset T of odd cardinality with sum(T)=0. For each a in A choose an arbitrary nonzero real coefficient c_a. Put m=min_{a in A}|c_a|, k=2^{d-1}-1, F(x)=sum_{a in A}c_a(-1)^{a dot x}. Let H range over all linear hyperplanes of V and put F_H(x)=sum_{a in A intersect H}c_a(-1)^{a dot x}, always with x ranging over all V. Write range(G)=max_xG(x)-min_xG(x). Then

sum_H range(F_H)-k range(F)>=2m.

No graph, probability, integer coefficient or restriction on additional relations is assumed. Empty restrictions are zero functions. The claim applies exactly on the full finite row domain above.

## Range-defect proof (unchanged)

# HRD001 v1 proof
Status: candidate. Frozen2026-10-07. No imported mathematical dependencies or computation.

Use the exact contract notation. A is nonempty since it contains an odd subset; m>0. Distinct binary characters chi_a(x)=(-1)^{a dot x} are orthogonal under uniform averaging over V. Indeed chi_a chi_b=chi_{a+b}; for a+b nonzero, translating x by a vector v with (a+b) dot v=1 reverses its sign and proves zero average. Each chi_a with a nonzero has mean zero. Thus E_x F(x)chi_a(x)=c_a for every a in A. In particular F is nonconstant, since a constant function would have zero such average.

Choose rows x_+ and x_- attaining the maximum and minimum of F, respectively. Since F is nonconstant, z=x_++x_- is nonzero. Its annihilator H_0={a:a dot z=0} is one of the linear hyperplanes. The odd relation T forces A intersect H_0 nonempty: otherwise every a in T would have a dot z=1, whence 0=(sum_T a) dot z=sum_T1=1 in F_2, a contradiction. Choose a_0 in A intersect H_0.

We show range(F_{H_0})>=2|c_{a_0}|>=2m. Write u=max F_{H_0}, l=min F_{H_0}, and b=(u+l)/2. Character orthogonality gives E F_{H_0}chi_{a_0}=c_{a_0} and E chi_{a_0}=0. Hence
|c_{a_0}|=|E (F_{H_0}-b)chi_{a_0}|<=E|F_{H_0}-b|<=(u-l)/2.
This proves the assertion for arbitrary real coefficients, without assuming integer-valued scores. It also shows the chosen restriction is nonconstant. Other restrictions may be empty and then have range zero.

For every H define
R_H=range(F_H)-[F_H(x_+)-F_H(x_-)].
Each R_H>=0 by the definition of maximum and minimum. For H_0, every a dot x_+ equals a dot x_-, so the bracketed difference is zero; consequently R_{H_0}=range(F_{H_0})>=2m.

Every nonzero a belongs to exactly k=2^{d-1}-1 hyperplanes: nonzero functionals vanishing on a are the nonzero elements of a (d-1)-dimensional annihilator space, and over F_2 distinct nonzero functionals have distinct kernels. Therefore sum_H F_H(x)=k F(x) for every row x. Subtracting the values at x_+ and x_- yields
sum_H R_H=sum_H range(F_H)-k range(F).
The left side is at least R_{H_0}>=2m, proving the contract. All sums and extrema are finite, so no rearrangement or limiting assumptions occur. d=2 has k=1 and the same proof; no claim for d=1 is needed. Extra linear relations or signs among coefficients are unrestricted. QED.

## Shared-lemma bookkeeping

# UB002 v1 shared-lemma bookkeeping addendum
Created after user amendment Sentinel_b330acae2c0081918a78b01dd2aed8b6. This is an immutable bookkeeping addendum, not an edit to the frozen mathematical proof, claim contract, original author exposure, or reconstruction input history.

Shared graph-selection statement: for any loopless multigraph with its31 labelled edge occurrences indexed by every nonzero vector of F2^5, there are distinct nonzero a,b such that the three occurrences a,b,a+b form a bipartite graph. Isolated vertices may be discarded for counting only; no actual probability law is changed.

Original internal occurrence: CANDIDATES/ORIENTED_UNIVERSAL_BOUND_v1/PROOF_v1.md section2, proofSHA6e3dbb6700ea4a1b50072e76980f13945c8700d615916322b96549ef95078cd8. Alternative internal occurrence: AUDITS/ORIENTED_UNIVERSAL_BOUND_v1/RECONSTRUCTION_v1.md section4, SHA1d231b01a4488db0dda20721b1a87bee24cb9c9e25dddc2f2284ac26b197b35a.

Shared-lemma candidate source for bookkeeping: G-FEO001v1 in CANDIDATES/FANO_EDGE_EQUIVALENCE_v1/GROUP_MANIFEST_v1.md, originating exactgraphlemma CANDIDATES/FANO_EDGE_OBSTRUCTION_v1/CONTRACT_v1.md SHA30b840802324e7a4566e97b8712527685857fe18234b69e0b5d0d71d47bec8fd. That seven-frequency assertion implies this rank-five selection statement by restricting anyrank-five edge labelling to an injective three-dimensional linear subspace; its nonzero labels retain their actual distinct occurrences/endpoints. The local set-family fact behind that source is G-TIO001v1. These are source/identity links, not newly assumed mathematical premises or an assertion that the original author read later files.

Both compared UB002 presentations supply complete internal graph-selection proofs. Their sole imported mathematical premises remain the exact promoted E4 and HRD001 statements. No unverified graph lemma is being used as an assumed premise, and its bookkeeping status confers no audit status. UB002 remains a distinct numerical/infinite-strategy contribution: its central objective is an actual expected hyperplane deficit and complete measurable transfer, not novelty of the shared graph-selection existence lemma. A fresh comparator under the user amendment must check these claims rather than assume that this addendum licenses a pass. Old comparisonFAIL remains immutable underitsoriginalinstruction.

## Shared graph lemma

# FEO001 v1 exact contract
Status: candidate. Frozen2026-10-07. Promoted dependencies: none.

For every finite set U and every map E from F_2^3 minus {0} to the set of two-element subsets of U, there exist distinct nonzero a,b such that the three labelled edge occurrences E(a), E(b), E(a+b), regarded as an undirected multigraph on U, form a bipartite graph. The map E need not be injective: parallel occurrences are permitted, but loops are excluded by the two-element-subset codomain. Unused vertices and disconnected components are permitted. If no map exists for a particular U, the universal statement for that U is vacuous. Required output is a complete analytic proof of this exact claim. No rank-five score, probability law, strategy or game-value conclusion is part of the contract.
# FEO001 v1 proof
Status: candidate. No imported premises or computation.

A loopless multigraph having exactly three edge occurrences is nonbipartite only when those occurrences form a triangle on three distinct vertices. To justify this fact, a graph without odd cycles is bipartite by coloring each connected component according to path-length parity from a chosen root; contradictory parities would produce an odd closed walk, from which deleting repeated-vertex subwalks extracts an odd simple cycle. With at most three edges and no loops, the only possible odd simple cycle is a triangle. Conversely a triangle is nonbipartite. Parallel occurrences cause no exception.

Suppose for contradiction that for every distinct nonzero s,t, the three labelled edges E(s),E(t),E(s+t) form a triangle. Choose a basis a,b,c of F_2^3. The three edges E(a),E(b),E(c) are distinct as unordered endpoint pairs and pairwise intersect: for each pair its corresponding frequency line is assumed to be a triangle. Write E(a)={u,v} and E(b)={u,w}, with u,v,w distinct. An edge distinct from these two and meeting both is either {v,w} or {u,z} with z outside {u,v,w}. Thus the three basis edges either form a triangle or form a three-edge star with three distinct leaves.

In the triangle case, E(c)={v,w}. The assumed triangle on a,b,a+b forces E(a+b)={v,w}=E(c). Since a+b and c are distinct nonzero vectors, the three occurrences on a+b,c,a+b+c must also form a triangle under the assumption. Two of them are parallel, a contradiction.

In the star case, E(c)={u,z}, with z different from u,v,w. The assumed triangle on a,b,a+b again forces E(a+b)={v,w}, which is disjoint from E(c). Those two edges cannot both be edges of a triangle. The same line a+b,c,a+b+c contradicts the assumption.

Both cases are impossible. Some frequency line therefore fails to give a triangle. Its three nonloop edge occurrences form a bipartite multigraph by the first paragraph. This proves the exact contract for every U and every allowed E. No injectivity, connectivity or additional vertex hypothesis was used. QED.

## Promotion record

# UB002 v1 promotion — universal 265/744 bound
Date2026-10-07 20:11UTC. Status: promoted. No outside-model-family or human audit has run or is available. ExactS0001remainsunresolved.

Exactresult: everycompletepartitionof62rank-fiveaffinetokens withall32rows/actualindependentclassbits hasA5<=265/12; everydeterministicmeasurableinfinitepair haswinprobability<=265/744, henceV2<=265/744. This improves57/160by1/14880, butremains23/3720above7/20. No finiteprefix/attainmentassumption.
Exactproof6e3dbb6700ea4a1b50072e76980f13945c8700d615916322b96549ef95078cd8; contractf9cef92f7237467c99f59194261365bf37f00e16d329e1c8271aaa3933190d3f; briefa19c876fa575e30c139df3d969864a6fa0b28c030539a7d7c7a1573d883ae88b; authormanifest8011ddfe8397cf56c20ce468bb535a9186aa7803e855175d941e406797e1977b.

Soleimportedmathematicalpremises areE4_SOURCE_v1.md SHA7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc andHRD001_STATEMENT_v1.md SHAf4408de2f9865b52f4b6ae75f788f39d8f93787a4b4f9d5c93ad49a62788363d. E4inheritedarchivallimitsremain; nofreshcomputationalreplay. Sharedgraphlemma isprovedinsidebothcheckedproofs andcitedforbookkeeping viaaddendum45794f78d885a00d557e9976bc2eef237ca63a60e90df0d733863eea573d1370 andG-FEO001/FEO001exactcontract; itisnotanadditionalassumedpremise. FEO/TIOnowseparatelypromotedP0019/P0018, buttheirpromotionisnotneededtoreplaceinternalproofs.

Rootfullyreadallcandidate/dependency/input/gaterecordsandrehashedexactbytes. Currentchecklistr6 SHA4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd matcheshostilewithnonewmathematicalitems; nosupplementrequired. Gates:
- LeakagePASSa668d56abdbc3022b07be61ee6007309f0f66c98d7365659d08f66b10cc82a6f
- HostilePASS0f4985ef74e114e8c5bcaa1f08e55d9267b2139571c4044ffb70fd2309c74aa0
- Completeproofblindreconstruction1d231b01a4488db0dda20721b1a87bee24cb9c9e25dddc2f2284ac26b197b35a; manifest4d4312322876d44b5f774531760b798f7d01a9e2cf1f13a12b7892429d213c24
- Newapplicableshared-lemmacomparisonPASS07b0b3b1649ddb6658dd23eedc5f33886d0f474e9ba25f5fea00cf86c0257820; manifest5079dae090b025550d8a19f76f6212de003b907acbb5de23f5fe951afc56ddd0

Exactuseramendmentbdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441 permitsdifferentfullyprovedlocalargumentsfortheidenticalincidentalgraphlemma, retainingthenumericalcandidateasdistinct. Freshcomparisonexplicitlychecks F_recon=2F_author,E D=E Delta/60,actualbitlaw,unboundedmeasurabletransfer andeveryquantifier. It findsnochangedcentralexpected-defectmechanismormissingmathematics. OldstrictFAIL880f09cfe709453c12b99c956ba410599075edcf54287f64a4c8ada55c157822 remainsimmutableunderitsoriginalinstruction; no mathematicalfailure orrecord erased. No proof/contract/brief edit; newverdictisboundtoexplicitlychangedusercriteria, notanunchangedretryunderoldcriteria.

Allcurrentrequiredgatespass; exactprimarycandidateverifier-backedandpromotedbythisrecord/PROVEDP0020. Reconstructionisvalidationartifact, notaseparatelypromotedalternativecandidate. Group/bookkeepingrecordsretainprovenancewithoutalteringauthorhistory. Laterstrongerprobabilitylemmasremaincandidateuntiltheirowncadence; nofutureboundinheritsmorethanweakestpremise.

Outside-referee priorities: inheritedE4finitecertificatechain/scope; actualgraphselectionandactivationrank; HRDcoefficient/rangeandcomplementfactors; nonseparateddominationandallmeasurabletransfer. A substantivefailure retractsthisexactversionandallcontractdependents. Cross-familyauditunavailable, notsimulated. This upperbounddoesNOTsettleV2=7/20; campaignmustremainrunning.

## Applicable comparison and dependency check

# UB002 v1 — fresh shared-lemma comparison v1

Frozen: 2026-10-07 UTC. Verdict: **PASS under PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md**, relative only to the supplied exact E4-SOURCE v1 and HRD001 v1 mathematical premises.

This verdict compares the exact frozen UB002 author proof against its exact independent reconstruction and contract under the user's new equivalence/shared-lemma directive. It is not promotion, a replacement of an old verdict, a new independent reconstruction, a source re-audit, an outside-family review, or completion of the frozen conjecture. No previous comparison was read or changed. The amendment's and bookkeeping addendum's assertions were not treated as evidence that the mathematics passes.

## 1. Exact claim, object, hypothesis and output correspondence

The author and reconstructed arguments prove both required outputs: A_5(pi) <= 265/12 for every complete partition of the 62 labelled tokens, and p(f,g) <= 265/744 for every deterministic measurable infinite strategy pair, hence V_2 <= 265/744. Both retain all 32 rows, including zero; one independent fair bit per actual class, shared across all its occurrences; all class counts; all endpoint orientations; parallel edges and disconnected graphs; and complementary tokens in the same class before the internal separation reduction. Neither assumes realizability of a partition by strategies.

The infinite scope is exactly the frozen product-sign space, with arbitrary measurable N-valued choices depending on the entire infinite input. Neither proof truncates indices, imposes a prefix restriction, assumes attainment, or relies on the background numerical bounds as theorems. The brief contains the exact contract after its proof-blind instruction. The two input manifests distinguish author exposure from reconstruction inputs; those declarations are preserved as declarations, not retrospectively expanded by this comparison.

## 2. Graph-selection lemma: both proofs are complete

The identical intermediate needed by both UB002 presentations is: in a loopless multigraph with one edge occurrence for every nonzero frequency in F_2^5, some frequency triple {a,b,a+b} has a bipartite three-edge graph. Isolated vertices, if present in this general formulation, can simply be ignored. Actual partition graphs have none.

Author section 2 proves this directly by degree counting. When v >= 4, the average degree is 62/v and there is a positive-degree vertex of degree at most 15. For one incident label a, the other 30 frequencies give exactly 15 disjoint pairs {b,a+b}. At most 14 other incident edges exclude at most 14 such pairs. A remaining triple has degree one at the chosen vertex. Three loopless edge occurrences with a degree-one edge cannot contain an odd cycle, whose only possible length here is three. When v <= 3, two of the 31 occurrences share an unordered endpoint pair; the frequency triple through these labels cannot be a three-cycle either. The supplied odd-cycle/parity argument establishes bipartiteness, including multigraphs and disconnected components. No class-count gap remains.

Reconstruction section 4 instead supposes every frequency triple is a three-cycle. For independent a,b,c, the three endpoint pairs E_a,E_b,E_c must be distinct and pairwise incident: each pair of distinct labels belongs to one of the assumed three-cycles, which excludes equal endpoint pairs. Three such pairs are either a triangle or a star with distinct leaves, as proved by the displayed endpoint classification. In the triangle case E_(a+b) has the same endpoint pair as E_c, contradicting the three-cycle required for the distinct labels a+b,c,a+b+c. In the star case E_(a+b) is disjoint from E_c, giving the same contradiction. Independence ensures all labels used in that final line are distinct and nonzero. Thus some triple is not a triangle; its simple graph has at most three edges and no triangle, so is a forest and therefore bipartite. This proof also handles repeated occurrences and disconnected graphs without an assumption on the ambient number of classes.

These are genuinely different local proofs of the same incidental existence statement. The verdict does not pretend degree counting and the incidence contradiction are literally the same proof. Under the new directive, their local difference is not a changed central numerical/infinite-strategy mechanism and does not force failure.

## 3. Actual-bit event and probability correspondence

Both proofs fix the graph-selected triple before randomizing actual class bits. The author counts solutions to its consistent three-equation cut system, giving probability 2^(-r) >= 1/8. The reconstruction collapses parallel occurrences, obtains a forest with q <= 3 distinct edges, and counts its proper two-colorings, giving probability 2^(-q) >= 1/8. These describe exactly the same event. For a forest, each new edge imposes one independent equation, so r=q; unused vertices add unconstrained bits in both counts. Neither proof assumes independence of edge-active indicators or restricts the other 28 edges. Global complementation preserves the actual-bit law and the event.

## 4. Normalization and central expected-defect correspondence

Let F_A be the author's character sum with coefficients (-1)^t/2 on active frequencies. Let F_R be the reconstruction's sum with coefficients e_(a,1)-e_(a,0). For every actual assignment, F_R=2F_A, including each hyperplane restriction. Both sums use the full row space, and row-constant inactive contributions disappear from ranges.

The reconstruction's Delta is sum_H range((F_R)_H) - 15 range(F_R). The author's exact paired identity consequently reads D(e)+D(ebar)=Delta(e)/30. Complement symmetry gives E[D]=E[Delta]/60. This explicitly verifies the factor of two from coefficient normalization, the factor of two from pairing, and the factor of fifteen from hyperplane incidence.

On the common event, HRD001 applies to the active support, which contains the odd zero-sum triple. All its coefficients are nonzero. The author uses m=1/2, k=15; the reconstruction uses m=1, k=15. Thus Delta >= 2, equivalently D(e)+D(ebar) >= 1/15. Off the event each relevant defect is nonnegative by maximum/range subadditivity. Probability >= 1/8 yields E[Delta] >= 1/4, equivalently E[D] >= 1/240. The expected hyperplane deficit is therefore the same mathematical mechanism with the same constant, not a compatibility assumption or numerical coincidence.

There are exactly 31 hyperplanes and each nonzero frequency belongs to 15. Both proofs preserve actual class identifications when restricting and use the induced independent fair class bits, without requiring independence across hyperplanes. Both justify that all sixteen rank-four rows occur among restrictions of the 32 global rows. The author's extension-of-functionals argument and the reconstruction's surjective four-coordinate map both avoid any invalid assumption that the dot product restricted to a hyperplane is nondegenerate.

E4 therefore supplies the required bound for every restriction. In the author's normalization, (31/15)(171/16)-1/240=265/12. In the reconstruction's normalization, E range(F_H) <= 51/4, then 15 E range(F_R) <= 31(51/4)-1/4=395, and A_5=31/2+E range(F_R)/4 <= 265/12. The last objective identity follows from complementation of every actual bit, not from separate edge-bit symmetry. These are exactly equivalent deductions.

## 5. Separation and all-partition coverage

Author section 6 and reconstruction section 1 prove the same monotone separation lemma internally. A co-classed complementary pair contributes its common bit as a row constant, even if that bit also occurs in the remaining score. Linearity, not independence, gives the old expected maximum as the remainder's expected maximum plus 1/2. Restoring the pair with two fresh independent singleton bits gives an expected maximum at least that value by maximum-of-expectations <= expectation-of-maximum. The remaining class-bit marginal law is unchanged, including when the old class disappears. No other complementary relation is altered or created, so finitely many steps reach an all-separated partition. This covers the one-class partition, all loops before separation, and all other identifications. No nonseparated source theorem is imported.

## 6. Full measurable transfer correspondence

The author samples countably many independent uniform rows, synthesizes 62 coupled stacks Z^j, partitions their g-values, and integrates over an independent Y. The reconstruction synthesizes Y^t instead, partitions their f-values, and integrates over an independent X. These constructions correspond by exchanging the roles of the two independent players and of f and g. The win event is symmetric under that exchange; since both strategies are arbitrary, the correspondence changes no hypothesis or output.

Every individual synthetic stack has the complete fair product law because a nonzero affine column is balanced and distinct coordinates use independent rows. The separate real stack is independent of all rows. At fixed rows, distinct partition classes are distinct selected integer coordinates of that real stack, so their bits have exactly the stipulated independent actual-class law. The pointwise score inequality uses the single selected row, despite its possibly dependent and unbounded index, and then bounds it by the maximum over all 32 rows. The author's extra uniform token averages the same 62 indicators that the reconstruction sums explicitly. Both yield 62p <= 265/12.

The proofs justify coordinatewise measurable synthetic stacks, measurable composition with f and g, countable selected-coordinate events, finitely determined random partitions, and bounded finite sums/maxima. Bounded product integration is valid without conditioning on a positive-probability infinite row realization or choosing measurable class names. Null modifications affect only finitely many synthetic-stack null events plus the real-stack null event. Thus the full measurable transfer is supplied, not merely asserted or inherited.

## 7. Dependency and bookkeeping disposition

PASS for bookkeeping adequacy with the following exact scope. E4_SOURCE_v1.md and HRD001_STATEMENT_v1.md remain the only imported mathematical premises, at hashes recorded in the input manifest. Their stated limitations are retained. No graph-source candidate or group verdict is promoted or presumed true here.

The addendum records the two internal rank-five occurrences and their exact proof hashes correctly. Its external bookkeeping identity is G-FEO001 v1, whose group manifest points to the exact FEO001 v1 contract, SHA256 30b840802324e7a4566e97b8712527685857fe18234b69e0b5d0d71d47bec8fd. That contract is a seven-frequency, rank-three statement; it is not literally the 31-frequency statement. The addendum correctly identifies the implication: restrict rank-five labels to the seven nonzero vectors of any injected three-dimensional subspace, apply the seven-frequency assertion there, and preserve all endpoint pairs and distinct labelled occurrences. This records an exact source/instance relationship rather than silently identifying different quantifiers.

Only the allowed group manifest and contract were inspected for that bookkeeping identity. No FEO proof, reconstruction, group audit, or referenced G-TIO001 file was read or independently certified. The group manifest's G-TIO001 link is transitive provenance only; no mathematical use of an unseen lemma is required. Both UB002 presentations supply their own complete graph-selection proofs, and the reconstruction explicitly proves its small incidence classification. The candidate status of the source group therefore causes no missing mathematical premise.

UB002 should remain distinct from the graph-selection candidate: its required numerical expected-defect bound and universal measurable-strategy conclusion are absent from FEO001's contract. The shared graph existence lemma is an intermediate tool, not the new central output for which UB002 seeks credit. The addendum also does not assert an anachronistic author read of later source files; its original author exposure record remains unchanged. No merge of UB002 into G-FEO001 is required by the new directive.

## 8. Final verdict and limits

**PASS**: exact claim, hypotheses, objects, dependencies, normalization, actual-bit probability, separation, central mechanism, and full finite/infinite outputs correspond and are mathematically complete relative to the two admitted interfaces. The graph-selection difference is a fully proved shared incidental lemma with adequate exact-source bookkeeping, not a changed central novel mechanism.

The arithmetic comparisons are 57/160-265/744=1/14880 and 265/744-7/20=23/3720. Hence this remains an upper-bound improvement above the target, not a proof or refutation of V_2=7/20; it supplies no lower witness. No mathematical computation, search, enumerator, optimizer, or verifier was run. Only exact-file reading, administrative hashing and exclusive creation of these two records occurred. Original files and historical verdicts are untouched. Promotion and other version-bound gates remain separate.


<!-- END UNCHANGED SOURCE -->
