# All-dimension quantized universal bound: theorem contract v1

2026-10-08. New candidate theorem only; no promotion, outside audit, search-wave credit, or exact-target resolution.

## Domain and definitions

For each integer d>=1 let V_d=F_2^d with the usual dot product, q_d=2^d-1, and J_d=(V_d\{0}) times F_2. A complete partition pi partitions all tokens of J_d into nonempty actual classes, without restrictions on class sizes or token identifications. Give each distinct actual class C one independent uniform bit E_C in {0,1}, shared by all its occurrences. With [a,b]_pi denoting the actual class of the token (a,b), define

T_pi(x,E)=sum_(a in V_d\{0}) E_[a,a dot x]_pi,
A_d(pi)=E max_(x in V_d) T_pi(x,E),
B_d=sup_(complete partitions pi of J_d) A_d(pi)/(2q_d).

Every maximum includes every row, including zero. A partition is separated when [a,0]_pi and [a,1]_pi are different for every a; cross-label identifications remain unrestricted.

For each integer k>=2 define

alpha_k=min_(integers 2<=j<=k) (ceil(sqrt(j))-1)/(j-1).

For each integer d>=5 put k_d=2^(d-1)-1 and

beta_d=[1/2+alpha_(k_d)(3q_d/112-1/2)]/(4q_d k_d).

Let S={-1,1}^N, N={1,2,...}, carry its product sigma-algebra and fair product probability measure. Let X,Y be independent samples. For deterministic measurable f,g:S->N, with N discrete, define

v(f,g)=P[X_(f(Y))=Y_(g(X))=1],
V_2=sup_(all such measurable f,g) v(f,g).

Strategies may depend on all coordinates and have unbounded ranges. No supremum is assumed attained; null-set modifications do not change value.

## Exact admitted premises

Exactly the following six unchanged adjacent statements, including their authorized inherited dependency closures and original domains, are admitted:

- E4: PREMISES/E4_STATEMENT_v1.md; SHA-256 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc.
- PMT: PREMISES/PMT_STATEMENT_v1.md; SHA-256 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.
- QJD: PREMISES/QJD_STATEMENT_v1.md; SHA-256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.
- R3S: PREMISES/R3S_STATEMENT_v1.md; SHA-256 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.
- SDA: PREMISES/SDA_STATEMENT_v1.md; SHA-256 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83.
- HRP: PREMISES/HRP_STATEMENT_v2.md; SHA-256 cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8.

E4 is restricted to its admitted all-separated upper conclusion. All historical status wording, archival limitations, computational and reconstruction inheritance, dependency closures, and retraction/dependent-review consequences are retained. No fresh source replay, independently repeated premise verification, or outside-family audit is asserted. No internal lemma of the predecessor half-quantized packet is admitted as a premise.

## Theorem

For every integer k>=15, writing n=floor(sqrt(k)),

alpha_k=min{1/(n+1),n/(k-1)}.

The complete all-partition quantities satisfy

B_4<=57/160,
B_d<=B_(d-1)-beta_d for every integer d>=5,
B_D<=57/160-sum_(d=5)^D beta_d for every integer D>=5.

Every beta_d is strictly positive, and sum_(d=5)^infinity beta_d converges. Set

U_infinity=57/160-sum_(d=5)^infinity beta_d,
U_8=57/160-179/583296-67/749952-821/31747968-1381/174101760,
U_old=57/160-179/583296-67/749952-821/31747968-9/1605632.

Then B_8<=U_8, and for every deterministic measurable strategy pair in the full infinite game,

v(f,g)<=V_2<=U_infinity<U_8<U_old.

Here U_old is the exact upper-bound expression recorded in HALF_QUANTIZED_UNIVERSAL_BOUND_v1/CONTRACT_v1.md (UB005), used only to specify the numerical comparison. The closed form is not asserted for k=2. No equality characterization, lower-bound witness, optimality, or proof or refutation of V_2=7/20 is asserted.
