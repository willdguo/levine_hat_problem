# All-dimension direct-count universal bound: theorem-only contract v2

2026-10-08 UTC. New candidate theorem. No promotion, inherited gate clearance, outside audit, independent reconstruction, search-wave credit, or exact-target resolution is asserted.

## Exact admitted statements and retained scope

The only admitted mathematical statements are these unchanged adjacent contracts, under the production authorization that treats the six contracts as promoted:

- ODI001: PREMISES/ODI001_STATEMENT_v1.md; SHA-256 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25.
- UB006: PREMISES/UB006_STATEMENT_v1.md; SHA-256 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088.
- PMT: PREMISES/PMT_STATEMENT_v1.md; SHA-256 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.
- QJD: PREMISES/QJD_STATEMENT_v1.md; SHA-256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.
- R3S: PREMISES/R3S_STATEMENT_v1.md; SHA-256 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.
- HRP: PREMISES/HRP_STATEMENT_v2.md; SHA-256 cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8.

Every statement retains its original domain, historical wording, and authorized inherited limitations and dependency closure, including UB006's restriction of inherited E4 to its all-separated upper conclusion and all archival, computational, reconstruction, retraction, and dependent-review consequences. No additional proof, internal lemma, root-note claim, or W9 claim is a premise. No source replay or fresh verification of the admitted statements is asserted.

## Definitions

For every integer d>=1 set V_d=F_2^d and q_d=2^d-1.

For integers d>=5 set k_d=2^(d-1)-1, s_d=2^(d-3), r_d=2^(d-2)-1,

C_d=s_d r_d,
T_d=(2^d-1)(2^d-2)(2^d-4)/168.

For integers j>=1 let lambda(j)=floor(j(j-1)/6)-epsilon(j), where epsilon(j)=1 if 6 divides j(j-1) and j+1 is not a power of two, and epsilon(j)=0 otherwise. Let lambda(0)=0 and, for 0<=j<=k_d,

B_d(j)=min{T_d,C_d j-s_d binom(j,2)+(2s_d-1)lambda(j)}.

Define

K_d={j in {1,...,k_d}:B_d(j)>C_d},
a_d=min_(j in K_d) (ceil(sqrt(j))-1)/(B_d(j)-C_d),
b_d=1-a_d C_d,
D_d=3a_d T_d/16+b_d/2,
gamma_d=D_d/(4q_d k_d).

For k>=2 set alpha_k=min_(2<=j<=k)(ceil(sqrt(j))-1)/(j-1), and for d>=5 set

beta_d=[1/2+alpha_(k_d)(3q_d/112-1/2)]/(4q_d k_d),
c_d=max{beta_d,gamma_d}.

For a subset A of V_d minus {0}, an odd relation is an odd-cardinality subset of distinct vectors with sum zero. Let N(A) count three-dimensional subspaces U for which A intersect U has an odd relation, let tau(A)=min_(f!=0)|A intersect ker(f)| over nonzero linear functionals on V_d, and let I(A)=1[tau(A)>0].

The graph domain in dimension d>=5 consists of any finite loopless multigraph with exactly q_d distinguishable edge objects, bijectively labelled by V_d minus {0}, and any fixed orientation (u_a,v_a) of each edge. Parallel edges, isolated vertices, and disconnected components are allowed. Distinct actual vertices have independent fair bits epsilon_b. Put

c_a(epsilon)=(epsilon_(u_a)-epsilon_(v_a))/2,
F_epsilon(x)=sum_(a!=0)c_a(epsilon)(-1)^(a dot x),
F_(epsilon,H)(x)=sum_(a in H minus {0})c_a(epsilon)(-1)^(a dot x),
R(epsilon)=sum_H range(F_(epsilon,H))-k_d range(F_epsilon),
A(epsilon)={a:epsilon_(u_a)!=epsilon_(v_a)}.

Here H ranges over distinct hyperplanes and every range is max minus min over all x in V_d, including zero.

For every d>=1, a complete partition pi partitions all tokens (V_d minus {0}) times F_2 into nonempty actual classes. Give each distinct actual class C one independent fair bit E_C. Cross-label identifications and within-label identifications are unrestricted. Write

T_pi(x,E)=sum_(a!=0)E_[a,a dot x]_pi,
A_d(pi)=E max_(x in V_d)T_pi(x,E),
P_d=sup_(all complete pi) A_d(pi)/(2q_d).

These P_d are exactly the all-partition quantities denoted B_d in UB006 and PMT; they are distinct from B_d(j). All rows including zero occur in each maximum. Separated means [a,0]_pi != [a,1]_pi for every a.

Let S={-1,1}^N, N={1,2,...}, have the product sigma-algebra and fair product measure. Let X,Y be independent samples. For arbitrary deterministic measurable f,g:S->N, with N discrete, put

v(f,g)=P[X_(f(Y))=Y_(g(X))=1],
V_2=sup_(all such measurable pairs) v(f,g).

There is no bounded-range or finite-prefix restriction and no attainment assumption. Null-set changes to strategies do not affect value.

## Theorem outputs

For every integer d>=5, K_d is nonempty, B_d(k_d)=T_d>C_d, and the finite-minimum coefficients are well defined with

0<a_d<1/C_d, 0<b_d<1, D_d>0, gamma_d>0.

For every deterministic A subset of V_d minus {0} and every real R_0>=ceil(sqrt(tau(A))),

R_0>=a_d N(A)+b_d I(A).

Also a_d B_d(j)+b_d<=ceil(sqrt(j)) for 1<=j<=k_d. In the full original graph-bit model specified above,

E R>=D_d,
D_5>=777/1072, D_6>=265/272,
gamma_5>=777/(1072*1860)>beta_5,
gamma_6>=265/(272*7812)>beta_6.

The complete all-partition quantities satisfy

P_4<=57/160,
P_d<=P_(d-1)-gamma_d and P_d<=P_(d-1)-c_d for every d>=5,
P_D<=57/160-sum_(d=5)^D c_d for every integer D>=5.

Moreover,

0<c_d<=ceil(sqrt(k_d))/(4q_d k_d),
sum_(d>=5)c_d<=4/1085<1/160.

In particular the c_d series converges. Define

U_new,infinity=57/160-sum_(d>=5)c_d,
U_UB006,infinity=57/160-sum_(d>=5)beta_d,
U_8,new=57/160-259/664640-265/2124864-821/31747968-1381/174101760,
U_8,UB006=57/160-179/583296-67/749952-821/31747968-1381/174101760.

Then

P_8<=U_8,new,
v(f,g)<=V_2<=U_new,infinity<U_8,new<U_8,UB006,
U_new,infinity<U_UB006,infinity,
U_new,infinity>=57/160-4/1085>7/20.

These statements do not assert that U_8,new is the exact c-series truncation or that any bound is attained. No equality classification, optimality, explicit lower-bound witness, universal bound V_2<=7/20, or proof or refutation of V_2=7/20 is included.
