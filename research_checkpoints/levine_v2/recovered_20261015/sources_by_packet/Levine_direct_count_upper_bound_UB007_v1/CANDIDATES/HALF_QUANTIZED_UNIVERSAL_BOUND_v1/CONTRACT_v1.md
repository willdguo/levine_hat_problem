# Half-probability quantized universal bound: theorem contract v1

2026-10-07. New candidate theorem; no promotion or exact-target resolution.

## Definitions and hypotheses

For each integer d>=1 let V_d=F_2^d, q_d=2^d-1, and J_d=(V_d minus {0}) times F_2. A complete partition pi partitions all tokens of J_d into nonempty actual classes, with no restrictions on class sizes or identifications. Every distinct actual class C receives one independent uniform bit E_C, shared by every occurrence. Write [a,b]_pi for the class of (a,b), and define, with maxima over every x in V_d including zero,

T_pi(x,E)=sum_(a in V_d minus {0}) E_[a,a dot x]_pi,
A_d(pi)=E max_(x in V_d) T_pi(x,E),
B_d=sup_(complete partitions pi of J_d) A_d(pi)/(2q_d).

Let S={-1,1}^N, N={1,2,...}, have its product sigma-algebra and fair product probability measure. Let X,Y be independent samples. For deterministic measurable maps f,g:S->N, where N is discrete, put

v(f,g)=P[X_(f(Y))=Y_(g(X))=1],
V_2=sup_(measurable f,g) v(f,g).

Strategies may depend on all coordinates and have unbounded ranges. No supremum is assumed attained, and null-set modifications do not change value.

## Admitted premise bindings

Exactly these six adjacent, unchanged statements are admitted, including their authorized inherited dependency closures. Historical status wording is retained verbatim in their copies.

* E4: PREMISES/E4_STATEMENT_v1.md; SHA-256 7d14b335a213458f37319fa3305ed4f7a2ce9ea67ff74997723d96597a3682dc.
* PMT: PREMISES/PMT_STATEMENT_v1.md; SHA-256 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2.
* QJD: PREMISES/QJD_STATEMENT_v1.md; SHA-256 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd.
* R3S: PREMISES/R3S_STATEMENT_v1.md; SHA-256 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d.
* SDA: PREMISES/SDA_STATEMENT_v1.md; SHA-256 69c88927a05bb84043a5bba1fd7afb117ab9e71c892718d8e7c567d26a119b83.
* HRP: PREMISES/HRP_STATEMENT_v2.md; SHA-256 cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8.

The E4 binding is only its admitted all-separated upper conclusion and retains all stated archival and audit limitations. No fresh source replay, computational verification, or outside-family audit is asserted. Other premises likewise retain their complete domains and inherited scope.

## Final conclusions

The all-partition quantities obey

B_4 <= 57/160,
B_5 <= 57/160-179/583296,
B_6 <= 57/160-179/583296-67/749952,
B_7 <= 57/160-179/583296-67/749952-821/31747968.

For every deterministic measurable strategy pair in the stated infinite game,

v(f,g) <= V_2 <= 57/160-179/583296-67/749952-821/31747968-9/1605632.

No equality characterization, lower-bound witness, optimality, or proof or refutation of V_2=7/20 is asserted.
