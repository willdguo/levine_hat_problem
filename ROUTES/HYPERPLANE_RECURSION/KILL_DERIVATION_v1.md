# HYPERPLANE_RECURSION preparatory kill derivation v1

Status: self-audited work in progress; no promotion, closure, or independent-wave credit.

Inputs are exactly KILL_INPUT_MANIFEST_v1.md. Mathematical reasoning is by hand; no executable mathematical calculation is used.

## First exact folding identity

Write d=n+1, frequencies a=(u,v), rows x=(y,t), and split at H={v=0}. Put D_a=e_{c(a,1)}-e_{c(a,0)}, T=sum_{a!=0,b}e_{c(a,b)}, and chi_u(y)=(-1)^(u dot y). All symbols e_c denote the original shared class bits.

Define F(y)=sum_{u!=0}D_(u,0)chi_u(y), and G(y)=sum_{u in F_2^n}D_(u,1)chi_u(y). Then, for each individual global class-bit assignment,

max_(y,t) score(y,t) = T/2 + (1/2) max_y [F(y)+|G(y)|].

Proof: e_(a,0)L_(a,0)(x)+e_(a,1)L_(a,1)(x)=(e_(a,0)+e_(a,1))/2 + D_a chi_a(x)/2; chi_(u,v)(y,t)=chi_u(y)(-1)^(vt). Sum and maximize first over t. Consequently

A_d(pi)=(2^d-1)/2 + (1/2) E max_y[F(y)+|G(y)|].

No independence of F and G was asserted or used. The H restriction satisfies A_n(pi|H)=(2^n-1)/2+(1/2)E max_y F(y).

Define the nonnegative folding increment Delta=max_y[F(y)+|G(y)|]-max_y F(y). Then A_d(pi)=A_n(pi|H)+2^(d-2)+(1/2)E Delta. This identity holds with arbitrary identifications, absent classes, disconnected class graphs, and nonseparated pairs as well.

For d=4 the sufficient inequality E Delta<=13/4, together with the admitted A_3<=81/16, gives the suggested bound 171/16. For a nonsharp selected H, the less stringent sufficient inequality E Delta<=53/16 gives 171/16 using the admitted 161/32 bound. Neither increment inequality has yet been proved. The recurrence itself is not a premise.

## Conditional recursion and first adversarial construction

Let I be the set of global classes that meet H and J the remaining classes. Write p for the assignment to I and q for the assignment to J. The q bits remain independent fair bits conditional on p, while every coset occurrence of a class in I keeps its fixed p value. Set

R(p)=2^(-|J|) sum_q max_y [F_p(y)+|G_(p,q)(y)|],

delta(p)=R(p)-max_y F_p(y).

Then E Delta=2^(-|I|)sum_p delta(p), exactly. Classes shared across H and the coset are not resampled.

Construction C1 in dimension four: c(a,0)=B0 and c(a,1)=B1 for every a!=0. This is all separated. Put D=e_B1-e_B0. Then F(y)=D(8*1_(y=0)-1), G(y)=8D*1_(y=0). If D=1, Delta=8; if D=-1 or D=0, Delta=0. Therefore E Delta=2 and A_4=19/2. Conditioning on e_B0=0,e_B1=1 gives delta(p)=8, refuting either bound delta(p)<=13/4 or delta(p)<=53/16.

Every rank-three restriction of C1 has A_3=9/2: its four equally likely bit assignments have maximal scores 0,7,7,4. Thus C1 meets all separation and all fifteen nonsharp hypotheses, using the literal score-equality definition. It does not refute the target. This example retains maximal H/coset class sharing and is not based on any false independence claim.

## Disconnected construction C2 and fresh-bit conditional failure

Fix H={v=0} in dimension four. Give all H endpoints b=0 class B0, all H endpoints b=1 class B1; give all eight affine-coset endpoints b=0 class C0 and endpoints b=1 class C1. These four classes are distinct, so the class graph has two disconnected components. Write U=e_B1-e_B0 and V=e_C1-e_C0. Then U and V are independent, with probabilities 1/4,1/2,1/4 on 1,0,-1; F(y)=U(8*1_(y=0)-1), G(y)=8V*1_(y=0).

If U=0, conditional E Delta=4. If U=1, conditional E Delta=4. If U=-1, conditional E Delta=0. Consequently E Delta=3. In particular, even when every coset class is fresh and independent of the H classes, the conditional cap 13/4 (or 53/16) fails at the legitimate revealed H assignment U=0. A pointwise F=0 conditional state does not make this a nonseparated construction: the classes remain distinct, and their bits happen to agree.

The full score is A_4=10. Indeed E max F=2 and E Delta=3, giving 15/2+(2+3)/2=10.

All fifteen restrictions are nonsharp. The distinguished H has A_3=9/2. Every other three-dimensional frequency hyperplane K meets H in a two-dimensional subspace and has four frequencies outside H. Its restriction therefore has the same two-component pattern in dimension three, with m=4 replacing m=8. For general m=2^(d-1), the folded centered maximum is

M(U,V)=max{U(m-1)+m|V|,-U}.

For U=0, its conditional mean is m/2; for U=1 it is 3m/2-1; for U=-1 it is 1. Thus E M=5m/8. At d=3, m=4, A_3=7/2+(1/2)(5/2)=19/4, below 81/16. The transport uses only a linear frequency identification and hence changes no constants b.

## Smallest-dimensional checks and failure of closure under folding

In d=1 there is no nonzero H frequency. The identity reduces to (e_0+e_1+|e_1-e_0|)/2=max(e_0,e_1). It gives A_1=3/4 for separated endpoints and A_1=1/2 when they share a class.

In d=2 write F(y)=U chi(y) and G(y)=D0+D1 chi(y). Since D0,D1 belong to {-1,0,1}, direct examination of whether zero, one, or both are nonzero proves

|G(y)|=k+h chi(y),  k=max(|D0|,|D1|),  h=D0*D1.

Hence the exact centered folded maximum is k+|U+h|. The coefficient h is nonlinear in the original class bits. This already obstructs an induction that identifies the folded field with an ordinary projection field on the same original fair bits.

Explicit all-separated shared-path example: at coset frequency (0,1), assign endpoints (A,B); at (1,1), assign endpoints (B,C); at H frequency (1,0), assign endpoints (A,C). Then D0=e_B-e_A, D1=e_C-e_B, U=e_C-e_A. The product h equals -1 exactly when e_A=e_C!=e_B, probability 1/4, and is zero otherwise. Thus E h=-1/4. An ordinary rank-one centered projection field has a coefficient e_Q-e_P with expectation zero for any original fair classes P,Q (including coincident classes). Subtracting an arbitrary row-constant random term cannot change h. Thus neither |G| nor F+|G|, modulo a row-constant term, has the law of an ordinary rank-one centered projection field. This is an exact nonclosure obstruction, not a score counterexample.

This example also provides a full small-dimensional score check. If all three class bits agree, k+|U+h|=0; for each of the other six assignments it equals 2. Thus E max(F+|G|)=3/2, A_2=9/4, and E Delta=1 because E max F=E|U|=1/2.

## Deterministic rank-three range lemma

Let F(y)=sum_(u!=0)d_u chi_u(y), d_u in {-1,0,1}, and let K be the number of nonzero d_u. Then

range(F):=max_y F(y)-min_y F(y) >= K.

Proof. Character orthogonality gives row mean zero and row second moment K. If m=min F and M=max F, averaging (F-m)(M-F)>=0 gives K<=-mM<=(M-m)^2/4. All F(y) have the same parity K, so the range is an even integer. For K=1,...,6 the variance inequality and evenness give minimum possible ranges respectively 2,4,4,4,6,6, each at least K. K=0 is immediate. If K=7, then every coefficient is +/-1. For any two distinct rows y,z, exactly four nonzero characters change sign, so F(y)-F(z) is -2 times a sum of four +/-1 terms and is divisible by four. The range is therefore a multiple of four. The variance inequality excludes ranges zero and four because K=7>4^2/4. Thus the range is at least eight, which exceeds seven. This exhausts K.

## Positive concentrated-coset lemma, including shared classes

Suppose d=4, H is the selected split, the H pairs are all separated, and all coset endpoints use a single distinct class pair P,Q with character-aligned orientations. Precisely, for some y* and epsilon in {+1,-1}, D_(u,1)=epsilon chi_u(y*) D, where D=e_Q-e_P. This means G(y)=8 epsilon D*1_(y=y*). The H classes may include either or both of P,Q arbitrarily; no independence from H is required.

Let E be the event e_P!=e_Q, of probability 1/2. Off E, Delta=0. On E, define R=max F-F(y*). Each difference F(y)-F(y*) involves four coefficients with multiplier +/-2, so 0<=R<=8. Consequently the pointwise folding formula yields Delta=8-R on E. Conditional global complementation of all original class bits preserves E and sends F to -F. It follows that E[F(y*)|E]=0 and E[max F|E]=(1/2)E[range(F)|E]. Therefore

E Delta = 4-(1/2)E[max F|E] = 4-(1/4)E[range(F)|E].

For each H frequency u, the endpoint classes are distinct. Conditional on E, its coefficient is nonzero with probability one if the endpoint pair is {P,Q}; otherwise the probability is 1/2. This includes one shared endpoint and two fresh endpoints, since all remaining original class bits retain their independent fair distribution conditional on E. Linearity of expectation therefore gives E[K|E]>=7/2, with no independence among H edges needed. Applying the range lemma proves

E Delta <= 4-(1/4)(7/2)=25/8.

Combined with the admitted external A_3<=81/16 theorem, the exact folding identity yields A_4<=81/16+4+25/16=85/8. If the selected H is nonsharp, the admitted 161/32 theorem yields the stronger A_4<=339/32. Neither statement handles unrestricted coset class patterns.

## Decisive next test

The conditional uniform-cap induction is refuted. The numerical unconditional recurrence is still unproved and unrefuted here. The next concrete adversarial slice is the two-peak coset family: fix w!=0, put coset endpoint pair (P0,P1) on u dot w=0 and pair (Q0,Q1) on u dot w=1, with both pairs separated but cross-identifications allowed. Allow every H class to share any of these bits. Its exact coset field is

G(y)=4(D_P+D_Q)1_(y=0)+4(D_P-D_Q)1_(y=w).

Settle the unconditional claim E Delta<=13/4 for this family, preserving the original shared class assignments and arbitrary all-separated H. A violation kills this stronger sufficient increment mechanism for that split, not the S-0001 target unless all target hypotheses and the full score violation are additionally proved. A proof advances a precisely defined new slice beyond the single-peak lemma; it does not close the unrestricted route.
