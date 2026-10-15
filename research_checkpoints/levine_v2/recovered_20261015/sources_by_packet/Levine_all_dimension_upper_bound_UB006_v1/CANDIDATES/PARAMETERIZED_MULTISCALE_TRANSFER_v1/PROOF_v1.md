# Parameterized multiscale transfer: complete proof v1

2026-10-07. Frozen candidate only. No promotion, audit credit, wave credit, numerical local-probability claim, or resolution of the exact game value is asserted.

## 1. Objects and theorem

For an integer d>=1, let V_d=F_2^d with its standard nondegenerate dot product, V_d*=V_d\{0}, q_d=2^d-1, and J_d=V_d* times F_2. A complete partition pi partitions every one of the 2q_d labelled tokens (a,b) into nonempty actual classes. Identifications, including between the two tokens of one label, are unrestricted. On each distinct actual class C put one independent uniform bit E_C in {0,1}. Repeated occurrences of C use the same bit. Write [a,b]_pi for the class of (a,b), and define

T_pi(x,E)=sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi)=E[max_{x in V_d} T_pi(x,E)],
B_d=sup_{complete partitions pi of J_d} A_d(pi)/(2q_d).

Every maximum includes every row x, including zero. A partition is separated if [a,0]_pi differs from [a,1]_pi for every a. This does not prohibit any identifications between different labels. All quantities are bounded: 0<=T_pi<=q_d, so 0<=B_d<=1/2. Although the set of partitions is finite, no attainment argument will be used.

Let S={-1,1}^N with its product sigma-algebra and fair product probability measure, where N={1,2,...}. Let X,Y be independent samples from this law. For deterministic measurable f,g:S->N, with N discrete, define

v(f,g)=P[X_{f(Y)}=Y_{g(X)}=1],
V_2=sup_{all such f,g} v(f,g).

No finite-prefix dependence, bounded output range, or attainment is assumed.

For an integer r>=2 and p in [0,1], define hypothesis L(r,p) as follows. For every finite undirected loopless multigraph whose 2^r-1 edge occurrences are bijectively labelled by F_2^r\{0}, put independent uniform bits on its actual vertices. Declare a label active exactly when the bits at its two endpoints differ. Then, with probability at least p, there exists an odd-cardinality subset of active labels whose vector sum is zero. Parallel edges, disconnected graphs, and isolated vertices are allowed. Edges are occurrences even when they have the same two endpoints. The hypothesis concerns actual vertex bits and does not assert independence of edge activations.

We prove these conclusions:

1. Every complete partition is dominated in A_d by a separated partition, for every d>=1. In particular the supremum defining B_d is unchanged on restricting to separated partitions.
2. V_2<=B_d for every d>=1.
3. Under L(r,p), for every integer d>=max(r,2),

B_d<=B_(d-1)-p/[4(2^r-1)(2^(d-1)-1)^(3/2)].

4. If additionally s>=r is an integer and B_s<=M for a real number M, then for every integer d>=s,

B_d<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2),
V_2<=M-p/[4(2^r-1)] sum_{n=s}^{infinity}(2^n-1)^(-3/2).

The finite sum is zero when d=s. The base inequality is a hypothesis, not a newly asserted numerical estimate. The infinite sum converges. These statements do not assert any specific positive p satisfies L(r,p).

The only imported mathematical interfaces are the weighted range inequality and the arbitrary-law subspace inequality, stated explicitly where used below and supplied separately as unchanged statements. Every other bridge is proved here.

## 2. Domination by separated partitions

Suppose the tokens (a,0),(a,1) have the same class C in a complete partition. Remove just these two tokens from C, discard C if it becomes empty, and give each token its own fresh singleton class. Every other identification is preserved. Sample all old class bits, keeping E_C as an auxiliary even if its class disappears. Let S_0(x) be the contribution of all labels other than a using those old bits. The old maximum is E_C+max_x S_0(x), even if E_C is also used by other labels in S_0.

Let U_0,U_1 be independent fair bits independent of all old bits, for the fresh singleton classes. For every fixed old-bit assignment and every row x,

E_U[max_z(S_0(z)+U_(a dot z))]>=S_0(x)+1/2.

Taking the maximum of the right side over x, and then expectation over the old bits, shows that the new expected maximum is at least E[max_x S_0(x)]+1/2. This is exactly the old expected maximum because E E_C=1/2. No independence between E_C and S_0 is required. The operation repairs this same-label identification and creates no others. Repeating for at most q_d labels proves the claimed domination. Since separated partitions are also complete partitions, both suprema agree.

## 3. Restriction and incidence facts

Fix d>=2. Write V=V_d, q=2^d-1 and k=2^(d-1)-1, so k>0. There are exactly q distinct linear hyperplanes H of V. Indeed every such H is the kernel of a nonzero functional by extending a basis of H; the nondegenerate dot product identifies functionals with vectors t. Over F_2 two nonzero functionals with the same kernel coincide: each is zero on that kernel and one on its complement. Thus H=t-perp is indexed once by t!=0. Each hyperplane has k nonzero vectors. A fixed a!=0 belongs to k hyperplanes because the equation a dot t=0 has 2^(d-1) solutions t, one of which is zero.

Restrict a partition pi to the tokens (H\{0}) times F_2 by intersecting its classes with this set and discarding empty intersections. Each old class has a single intersection, so no actual bit is split; distinct surviving classes inherit independent fair bits. If pi was separated, so is this restriction.

Choose a basis h_1,...,h_(d-1) for H and write a=sum_i alpha_i h_i. Then a dot x=sum_i alpha_i(h_i dot x). The map x -> (h_1 dot x,...,h_(d-1) dot x) from V to F_2^(d-1) is surjective. To prove this, prescribe arbitrary values on the h_i, extend them to a linear functional on a basis of V, and represent that functional by dot product with a vector x. Hence ambient rows repeat but omit none of the rows for a dimension-(d-1) partition after this relabelling. Denoting the expected maximum restricted score by A_H, we have

A_H<=2k B_(d-1).

This bound requires no common maximizing partition and no attainment of B_(d-1).

## 4. From the local graph hypothesis to a deletion expectation

Assume L(r,p), with d>=r>=2, and fix a separated partition pi. Regard its actual classes as vertices and its label a as an edge occurrence from [a,0]_pi to [a,1]_pi. This is a loopless graph, possibly with parallel edges. Let

A={a in V*: E_[a,0]_pi != E_[a,1]_pi},
tau(A)=min_{t in V*}|A intersect t-perp|.

This is a random subset on a finite bit probability space; all its membership events are measurable. For any r-dimensional subspace U of V, retain only the edge occurrences labelled by U\{0}, and any actual vertices they use. Bits at those retained actual vertices are still independent fair bits. A linear isomorphism F_2^r -> U bijectively transfers the labels, preserving cardinalities and zero sums. Applying L(r,p) gives

P(there exists B subset of A intersect U with |B| odd and sum_{b in B} b=0)>=p.

This holds separately for every U; no common choice of B or independence between subspaces is required.

The imported arbitrary-law subspace inequality states: for integers d>=r>=2, any measurable random subset A of F_2^d\{0} on any probability space, and p in [0,1], these probability inequalities for every r-dimensional U imply

E[min_{t!=0}|A intersect t-perp|]>=p(2^d-1)/(2^r-1).

All of its hypotheses have just been checked. Thus, with m=2^r-1,

E tau(A)>=p q/m.

Since a hyperplane has k nonzero labels, 0<=tau(A)<=k for every outcome. This elementary upper bound will also be used.

## 5. Weighted ranges, expected maxima, and the coefficient

For this separated partition set

C(E)=sum_{a in V*}(E_[a,0]+E_[a,1])/2,
c_a=(E_[a,0]-E_[a,1])/2,
F(x)=sum_{a in V*} c_a(-1)^(a dot x).

Checking the two values of a dot x proves the pointwise identity T_pi(x,E)=C(E)+F(x). The support of c is exactly A, and c_a^2=1/4 for a in A. For each hyperplane H let F_H retain precisely the terms with frequencies in H. For a real function G on V, let range(G)=max_{x in V}G(x)-min_{x in V}G(x), with both extrema over all ambient rows. Define

R=sum_H range(F_H)-k range(F).

The imported weighted range inequality states: for any d>=2, any A subset of V\{0}, and arbitrary real coefficients c_a, including zero coefficients, the above full-ambient-row functions satisfy

sum_H range(F_H)-(2^(d-1)-1)range(F)
>=2 sqrt(min_{t!=0} sum_{a in A intersect t-perp}c_a^2).

It includes A empty and identically zero functions. Applying it to each bit outcome yields R>=sqrt(tau(A)). Since 0<=tau<=k and k>0, sqrt(tau)>=tau/sqrt(k): for tau>0 this is equivalent to sqrt(tau)<=sqrt(k), and for tau=0 it is equality. Consequently

E R>=p q/[m sqrt(k)].

The simultaneous complementation of all actual class bits preserves their joint law, negates every c_a, and hence negates F and every F_H. Therefore E[min F]=-E[max F] and E[range(F)]=2E[max F]. All expectations exist because there are finitely many bounded summands. Each class bit has mean 1/2 regardless of its reuse, so E C=q/2. This proves

A_d(pi)=q/2+(E range(F))/2.

The same reasoning on a hyperplane restriction gives

A_H=k/2+(E range(F_H))/2.

Subtracting k times the first identity from the sum of the q restriction identities cancels the constants and gives exactly

sum_H A_H-k A_d(pi)=(E R)/2.

Using Section 3 and the defect estimate,

k A_d(pi)<=q(2k B_(d-1))-p q/[2m sqrt(k)].

Division by 2qk, which is positive, yields

A_d(pi)/(2q)<=B_(d-1)-p/[4m k^(3/2)].

This holds uniformly over all separated pi. Taking their supremum and using Section 2 proves the claimed recurrence. In particular the four in the denominator results from halving the range defect and then normalizing by 2q; there is no additional lost factor. The assumptions needed here are exactly d>=r and d>=2, equivalently d>=max(r,2).

## 6. Exact transfer to the full measurable infinite game

Fix any d>=1 and any deterministic measurable f,g:S->N. Write V=V_d and q=2^d-1. On an auxiliary product space choose independent uniform V-valued vectors Z_1,Z_2,..., independently of an infinite fair-sign sequence Y. For each of the finitely many tokens (a,b) in J_d define an entire infinite sequence and an index by

X_i^(a,b)=(-1)^(a dot Z_i+b), i in N,
J_(a,b)=g(X^(a,b)).

For a!=0 the functional a dot Z_i is fair: toggling a coordinate where a has entry one interchanges its two values. Independence of Z_i across i makes the signs independent across coordinates for each fixed token. Thus X^(a,b) has the fair product law; equality of its finite cylinder probabilities identifies this law on the product sigma-algebra. Each such sequence is independent of Y. No independence among token sequences is asserted or needed.

For fixed Z, equality among the natural numbers J_(a,b) defines a complete partition pi(Z) of J_d. Its actual classes correspond to distinct used indices, which need not be bounded uniformly in Z. Conditional on this fixed Z, the bits (1+Y_j)/2 at those distinct indices are independent fair bits. This is exactly the actual-class bit law in the definition of A_d, preserving all coincidences and same-label identifications.

For each Z,Y put i=f(Y) and x=Z_i. Since X_i^(a,b)=1 exactly when b=a dot x, the following pointwise identity and inequality hold:

sum_{a!=0,b in F_2} 1{X_(f(Y))^(a,b)=1}1{Y_(J_(a,b))=1}
=sum_{a!=0}(1+Y_(J_(a,a dot x)))/2
<=max_{z in V} sum_{a!=0}(1+Y_(J_(a,a dot z)))/2.

The selected row may depend on Y, but is included in the pointwise full-row maximum. For fixed Z the expectation of the right side over Y is A_d(pi(Z))<=2q B_d. Integrating over Z preserves this bound. Each of the 2q left-hand summands has expectation v(f,g), by its token sequence's fair product law and independence of Y. It follows that 2q v(f,g)<=2q B_d and hence v(f,g)<=B_d.

Here all compositions and integrations are legitimate for arbitrary measurable strategies. Coordinatewise measurability gives measurable maps Z->X^(a,b) into S. Composing with g gives measurable N-valued J_(a,b). Equality tests on the finite collection of such indices make pi(Z) a measurable finite-state map. Evaluation at a random natural-number index is measurable: events about the selected sign are countable unions over the selected index of coordinate events intersected with index events. A maximum over V is a finite maximum of measurable functions. The integrands are bounded, permitting iterated integration on this product probability space. No conditional law on a null singleton is needed: the preceding fixed-Z expectation is the integral of a measurable section in Y.

Because f,g were arbitrary, taking the supremum over all such pairs proves V_2<=B_d. This proof applies for every d>=1 independently of L(r,p). It neither approximates strategies nor exchanges a supremum with a limit, and it never assumes that V_2 or B_d is attained.

## 7. Telescoping and the convergent infinite bound

Suppose L(r,p) and B_s<=M, where s>=r>=2 are integers and M is real. For d=s the asserted finite inequality is just the base assumption. For d>s apply the recurrence at j=s+1,...,d and add the inequalities. Intermediate B_j cancel, giving

B_d<=B_s-p/[4(2^r-1)] sum_{j=s+1}^d (2^(j-1)-1)^(-3/2)
<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2).

All recurrence dimensions satisfy its hypotheses. The recurrence at d=r is valid in its own right and bounds B_r using B_(r-1); the base-at-s corollary does not need to use that endpoint.

For every n>=1, 2^n-1>=2^(n-1) and sqrt(2^n-1)>=1, so

0<(2^n-1)^(-3/2)<=2^(1-n).

The geometric series on the right converges, establishing convergence of the claimed tail. Put c=p/[4(2^r-1)]>=0 and S_s=sum_{n=s}^infinity(2^n-1)^(-3/2). For every finite d>=s, Section 6 and the finite bound give V_2<=M-c sum_{n=s}^{d-1}(2^n-1)^(-3/2). These right-hand sides converge to M-c S_s. If V_2 exceeded that limit, convergence would place a sufficiently late finite right-hand side strictly below V_2, a contradiction. This proves the infinite-game bound, without any optimizer or limit strategy.

## 8. Boundary checks and logical scope

At p=0, the local hypothesis is automatic and the same argument gives B_d<=B_(d-1) for every d>=r>=2. In particular choosing r=2 gives unconditional monotonicity for all d>=2. The tail multiplier is zero, so the infinite conclusion is simply V_2<=M; no division by p was used.

At r=2, the three nonzero vectors of F_2^2 have only one odd-cardinality zero-sum subset: all three. A singleton cannot sum to zero, and there are only three labels. Consider a triangle on three distinct actual vertices with its edges bijectively labelled by those vectors. It is impossible for a binary vertex assignment to cut all three edges: after crossing three edges the bit would be its opposite. Thus the event has probability zero. Consequently L(2,p) implies p=0. The theorem includes r=2 correctly, and its positive-p implications at r=2 are vacuous rather than asserted probability improvements.

At d=2 the quantity k is one, so all divisions and square roots above are defined and restriction leads to the defined B_1. The transfer and separation assertions also hold at d=1, where no recurrence is claimed. At d=s the finite sum is empty. Values p=1 and any other p in [0,1] are covered only when the stated universal graph hypothesis holds; the proof makes no unsupported existence assertion for them. A real M enters solely through the exact all-partition inequality B_s<=M. The theorem provides a reusable conditional upper-bound transfer, not a new numerical probability estimate, an equality classification, a lower-bound witness, or a determination of V_2.
