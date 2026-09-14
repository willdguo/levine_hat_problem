# HYPERPLANE_RECURSION preparatory kill deliverable v1

Immutable substantive deliverable. Every mathematical result below is **self-audited** only. The S-0001 target and unrestricted numerical recurrence remain **candidate**. No closure, promotion, independent audit, or independent-wave credit is claimed. This is one preparatory kill in an unmatured new family.

## Exact input scope

Only KILL_BRIEF_v1.md, STATEMENT.md S-0001, BASELINE_AUDIT_AC0001.md, BASELINE_FAILED_F0001.md, and BASELINE_PROVED_P0001.md were read. The four route-specific input files reside in ROUTES/HYPERPLANE_RECURSION/. No other live route, root record, candidate, audit, source, archive, conversation, web source, executable mathematical calculation, or subagent was used. The admitted rank-three theorem is an external assumption reported in BASELINE_PROVED_P0001.md; its source verification has not been repeated. Its inherited status is not strengthened.

Durable accounting and reasoning: KILL_INPUT_MANIFEST_v1.md, KILL_DERIVATION_v1.md, and KILL_INPUT_AND_DERIVATION_SHA256_v1.txt in this directory. All calculations below are hand proofs.

## KHR-L1 — exact shared-bit folding identity — self-audited

Write d=n+1, a=(u,v), x=(y,t), H={v=0}, and chi_u(y)=(-1)^(u dot y). Using the original global class bits, put D_a=e_c(a,1)-e_c(a,0), T=sum_(a!=0,b)e_c(a,b),

F(y)=sum_(u!=0)D_(u,0)chi_u(y),
G(y)=sum_(u in F_2^n)D_(u,1)chi_u(y).

Pointwise for every class-bit assignment,

max_(y,t) score(y,t)=T/2+(1/2)max_y[F(y)+|G(y)|].

Indeed, each complementary pair contributes (e_0+e_1)/2+(e_1-e_0)chi_a(x)/2, and maximizing (-1)^t G(y) gives |G(y)|. Define

Delta=max_y[F(y)+|G(y)|]-max_y F(y).

Averaging gives the exact recursion

A_d(pi)=A_n(pi|H)+2^(d-2)+(1/2)E Delta.

For d=4, E Delta<=13/4 is a sufficient unproved increment inequality for 171/16 using the admitted A_3<=81/16. For nonsharp H, E Delta<=53/16 suffices using the admitted A_3<=161/32. Neither was assumed.

Let I be the classes meeting H and J the remaining classes. The valid conditional expression is

delta(p)=2^(-|J|)sum_q max_y[F_p(y)+|G_(p,q)(y)|]-max_y F_p(y),
E Delta=2^(-|I|)sum_p delta(p).

All coset uses of an I-class keep its p bit. Only J bits are averaged as fresh. This identity covers disconnected classes, shared classes, absent local classes, arbitrary class counts, and even nonseparated pairs; separation enters only later claims.

## KHR-C1 — uniform conditional caps refuted inside the exact target subcase — self-audited

Named false intermediate claims: delta(p)<=13/4 for every H assignment p, and the weaker delta(p)<=53/16 for every p when H is nonsharp.

Construction with full sharing: for all fifteen frequencies use endpoint classes (B0,B1). It is all separated. With D=e_B1-e_B0,

F(y)=D(8*1_(y=0)-1),  G(y)=8D*1_(y=0).

When (e_B0,e_B1)=(0,1), the conditional folding increment is 8. When D=-1 or D=0 it is zero. Thus E Delta=2, and A_4=19/2. Every rank-three restriction has four equiprobable maximal scores 0,7,7,4, hence A_3=9/2<81/16. Therefore all fifteen restrictions are nonsharp. This is a valid counterexample to both conditional auxiliary claims, not to S-0001.

Construction with disconnected H and coset components: use endpoint classes (B0,B1) at all seven H frequencies and (C0,C1) at all eight coset frequencies, with all four classes distinct. Set U=e_B1-e_B0, V=e_C1-e_C0. These differences are independent and have probabilities 1/4,1/2,1/4 on 1,0,-1. The same formulas hold with U in F and V in G. Conditional E Delta is 4 when U=0 or U=1 and 0 when U=-1. Thus the conditional caps fail even with every coset class fresh, including the revealed state F=0. Equality of revealed bits does not identify their distinct classes.

For this second construction E max F=2, E Delta=3, and A_4=10. Its distinguished H has A_3=9/2. Every other hyperplane intersects H in dimension two and has four coset frequencies. For this pattern in rank d, let m=2^(d-1). The folded centered maximum is

max{U(m-1)+m|V|,-U}.

Its conditional means at U=0,1,-1 are m/2,3m/2-1,1, respectively, hence its unconditional mean is 5m/8. In rank three, m=4 gives A_3=19/4<81/16. Thus every one of the other fourteen hyperplanes is also nonsharp. The linear frequency identification changes no constant b.

## KHR-C2 — absolute folding is not closed within ordinary projection fields — self-audited

The d=1 fold is max(e_0,e_1), giving 3/4 for separated endpoints and 1/2 for identical endpoint classes.

In d=2 let F(y)=U chi(y), G(y)=D0+D1 chi(y). Since D0,D1 belong to {-1,0,1},

|G(y)|=k+h chi(y),  k=max(|D0|,|D1|),  h=D0 D1,
max_y(F+|G|)=k+|U+h|.

Assign endpoint classes (A,B) at (0,1), (B,C) at (1,1), and (A,C) at (1,0). This is all separated, with D0=e_B-e_A, D1=e_C-e_B, U=e_C-e_A. Then h=-1 exactly when e_A=e_C!=e_B, probability 1/4; otherwise h=0. Hence E h=-1/4 and E(U+h)=-1/4.

An ordinary centered rank-one projection field has Fourier coefficient e_Q-e_P of expectation zero. A random row-constant term cannot change that coefficient. Thus neither the folded coset field nor the full folded field, modulo any row-constant term, has the law of an ordinary rank-one centered projection field. Simply treating the fold as a smaller projection problem loses necessary nonlinear dependence.

The centered folded maximum in this example is zero for the two all-equal bit assignments and two for the other six. Therefore A_2=3/2+(1/2)(3/2)=9/4 and E Delta=1. This supplies a complete smallest-nontrivial-dimensional score check.

## KHR-L2 — deterministic rank-three range lemma — self-audited

For F(y)=sum_(u!=0)d_u chi_u(y) with d_u in {-1,0,1}, let K count its nonzero coefficients. Then

range(F)>=K.

Proof: orthogonality gives mean zero and second moment K. If m=min F and M=max F, average (F-m)(M-F)>=0 to get K<=-mM<=(M-m)^2/4. All F(y) have parity K, so the range is even. For K=1,...,6 the minimum permitted even ranges are 2,4,4,4,6,6, each at least K. K=0 is trivial. For K=7 every coefficient is +/-1. Between any distinct rows, exactly four nonzero characters change sign; the field difference is twice a sum of four +/-1 values and is divisible by four. Thus the range is a multiple of four. The second-moment bound excludes range four, so the range is at least eight. This exhausts all possibilities.

## KHR-L3 — concentrated-coset increment bound with arbitrary shared classes — self-audited

Assume all H pairs are separated. Suppose the coset uses a single separated endpoint pair P,Q with character-aligned orientations: D_(u,1)=epsilon chi_u(y*)D, where D=e_Q-e_P and epsilon is a fixed sign. Equivalently,

G(y)=8 epsilon D*1_(y=y*).

H may share P,Q arbitrarily, and its remaining classes and identifications are unrestricted. Then

E Delta<=25/8.

Proof: let E={e_P!=e_Q}, of probability 1/2. Off E the increment vanishes. On E set R=max F-F(y*). A difference between two H rows involves four coefficients with multipliers +/-2, so 0<=R<=8. Consequently Delta=8-R on E. Complementing every original class bit preserves E and sends F to -F. Therefore E[F(y*)|E]=0 and E[max F|E]=(1/2)E[range(F)|E]. It follows exactly that

E Delta=4-(1/4)E[range(F)|E].

At each separated H pair, its difference is nonzero with conditional probability one if its endpoint pair is {P,Q}, and 1/2 otherwise. The latter statement holds with one shared endpoint or with two other distinct classes; all remaining bits remain independent fair conditional on E. Thus E[K|E]>=7/2. No independence among the H differences is needed. Apply KHR-L2 to obtain E Delta<=4-7/8=25/8.

Using the admitted external A_3<=81/16 theorem yields the special-case upper bound

A_4<=81/16+4+25/16=85/8<171/16.

If the selected H is nonsharp, using the admitted A_3<=161/32 gives A_4<=339/32. These are partial-family consequences only. They show that concentrating the coset character sum at a single row does not by itself defeat the unconditional increment mechanism, even with shared classes.

## Exact obstruction, status, and decisive next test

The uniform conditional-cap mechanism is refuted; the ordinary-projection closure mechanism is refuted. The single-peak coset family admits the stronger unconditional increment bound 25/8. The unrestricted inequality E Delta<=13/4 remains unproved and unrefuted, as does the requested S-0001 target. The preparatory kill does not close or promote this route and earns no independent-wave credit. Cross-family review has not run.

The decisive next test is the two-peak coset family. Fix w!=0, put separated endpoint pair (P0,P1) on the four coset frequencies with u dot w=0 and separated pair (Q0,Q1) on the other four; permit all cross-identifications and all sharing with arbitrary separated H pairs. With D_P=e_P1-e_P0 and D_Q=e_Q1-e_Q0, its exact field is

G(y)=4(D_P+D_Q)1_(y=0)+4(D_P-D_Q)1_(y=w).

Prove or refute E Delta<=13/4 for this family with all original class identities retained. This is a concrete extension beyond KHR-L3. A violation refutes that sufficient increment bound for the chosen split; it does not refute the S-0001 target without a full hypothesis check and strict full-score violation. A proof would still leave unrestricted coset patterns open.
