# Parameterized multiscale transfer: theorem contract v1

2026-10-07. Candidate theorem only; no promotion, wave credit, or exact-target resolution is asserted.

## Definitions

For every integer d>=1 put V_d=F_2^d with its usual dot product, V_d*=V_d\{0}, q_d=2^d-1, and J_d=V_d* times F_2. A complete partition pi partitions all 2q_d tokens (a,b) into nonempty actual classes, without restrictions on class sizes or token identifications. In particular (a,0) and (a,1) may lie in the same class. Each distinct actual class C receives one independent uniform bit E_C in {0,1}; every occurrence of that class uses that same bit. For all x in V_d, including zero, define

T_pi(x,E)=sum_{a in V_d*} E_[a,a dot x]_pi,
A_d(pi)=E[max_{x in V_d}T_pi(x,E)],
B_d=sup_{complete partitions pi of J_d} A_d(pi)/(2q_d).

The notation [a,b]_pi denotes the actual class of (a,b). A partition is separated when [a,0]_pi != [a,1]_pi for every label a. Identifications between different labels remain unrestricted.

Let S={-1,1}^N have its product sigma-algebra and fair product measure, with N={1,2,...}. Let X,Y be independent samples. Define

v(f,g)=P[X_{f(Y)}=Y_{g(X)}=1],
V_2=sup_{deterministic measurable f,g:S->N}v(f,g),

where N is discrete. Strategies may depend on all coordinates and have unbounded ranges. No supremum is assumed attained.

For an integer r>=2 and p in [0,1], L(r,p) means the following universal graph hypothesis. Take any finite undirected loopless multigraph with exactly 2^r-1 edge occurrences, bijectively labelled by F_2^r\{0}, allowing parallel edges, disconnected components, and isolated vertices. Assign independent uniform bits to its distinct actual vertices. A label is active precisely when its edge has unequal endpoint bits. The probability that there exists an odd-cardinality subset of active labels with vector sum zero in F_2^r is at least p. No edge-activation independence is assumed. L(r,p) is an explicit hypothesis, not a claimed numerical probability theorem.

## Conclusions

For every d>=1 and every complete partition pi of J_d, there exists a separated partition rho of the same token set with A_d(pi)<=A_d(rho). Therefore

B_d=sup_{separated rho} A_d(rho)/(2q_d).

For every d>=1 and every measurable strategy pair in the stated infinite game,

v(f,g)<=V_2<=B_d.

For every integer r>=2 and every real p in [0,1] satisfying L(r,p), and every integer d>=max(r,2),

B_d<=B_(d-1)-p/[4(2^r-1)(2^(d-1)-1)^(3/2)].

For every such r,p, every integer s>=r, and every real M satisfying the exact all-partition base bound B_s<=M, for all integers d>=s,

B_d<=M-p/[4(2^r-1)] sum_{n=s}^{d-1}(2^n-1)^(-3/2).

The sum is zero for d=s. Moreover the series below converges and the full measurable infinite game satisfies

V_2<=M-p/[4(2^r-1)] sum_{n=s}^{infinity}(2^n-1)^(-3/2).

The statements include p=0 and r=2. L(2,p) can hold only for p=0. No positive local-probability hypothesis or numerical base bound is asserted here. No equality classification, lower-bound witness, optimality, or proof or refutation of V_2=7/20 is asserted.

## Mathematical interfaces permitted as premises

Only the following two general inequalities are imported. Everything in the conclusions beyond them must be established within the proof.

Weighted range inequality: For every integer d>=2, let V=F_2^d, let A be any subset of V\{0}, including the empty subset, and let (c_a)_{a in A} be arbitrary real coefficients, allowing zero. Put F(x)=sum_{a in A}c_a(-1)^(a dot x). For every distinct linear hyperplane H of V put F_H(x)=sum_{a in A intersect H}c_a(-1)^(a dot x). For any real function G on V let range(G)=max_{x in V}G(x)-min_{x in V}G(x). Every range is taken over all of V, including for F_H, and empty sums are zero. Then

sum_H range(F_H)-(2^(d-1)-1)range(F)
>=2 sqrt(min_{t in V\{0}} sum_{a in A, a dot t=0}c_a^2).

This includes identically zero F and imposes no graph or probability hypothesis.

Arbitrary-law subspace inequality: For integers d>=r>=2, let V=F_2^d and V*=V\{0}. Let A be a random subset of V* on any probability space, with each event {a in A} measurable. For p in [0,1], suppose every r-dimensional linear subspace U of V satisfies

P(there exists B subset of A intersect U with |B| odd and sum_{b in B} b=0)>=p.

For t!=0 put t-perp={a in V:a dot t=0}, and define tau(A)=min_{t in V*}|A intersect t-perp|. Then

E tau(A)>=p(2^d-1)/(2^r-1).

There is no additional independence, uniformity, finite-probability-space, graph, coefficient-sign, or common-subset hypothesis. This interface asserts only its displayed auxiliary inequality.
