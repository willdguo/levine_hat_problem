# Half-probability quantized universal bound: proof v1

2026-10-07. New candidate proof only. No promotion, independent audit, search credit, or exact-target resolution is asserted.

## 1. Premises and conventions

The only six imported mathematical conclusions are the unchanged adjacent E4, PMT, QJD, R3S, SDA, and HRP statements identified in CONTRACT_v1.md and AUTHOR_INPUT_MANIFEST_v1.md. Their admission is the production brief's explicit authorization, including inherited dependency closure; historical candidate/status wording in unchanged copies is not a restriction of that authorization and does not promote this packet. No source proof, audit, older numerical proof, or other route was consulted.

Use q_d=2^d-1, J_d=(F_2^d\{0}) times F_2, and the all-partition quantities T_pi, A_d(pi), B_d of the contract. All row maxima include zero. All classes carry independent fair bits, shared by every occurrence. Supremums need not be attained. The game is the full deterministic measurable countably infinite game of the frozen statement.

## 2. The admitted four-dimensional base and endpoint bridge

For a separated partition pi of J_4, form sigma by declaring the sigma-class of (a,b) to be the pi-class of (a,1+b), with addition in F_2. This is a bijective relabelling of all thirty tokens, hence a separated partition with exactly the same actual class-bit law. For each a,x, precisely the token with b=1+a dot x has L_(a,b)(x)=1 in the admitted E4 convention. Its sigma-class is the pi-class of (a,a dot x). Thus, for every assignment of class bits and every x,

sum_(a,b) L_(a,b)(x) E_[a,b]_sigma = T_pi(x,E).

Taking the maximum over all sixteen rows and expectation gives A_4(pi)<=171/16 from E4. PMT's separation conclusion dominates every complete, possibly nonseparated partition by a separated partition. Therefore the all-partition supremum satisfies

B_4 <= (171/16)/(2(2^4-1)) = 171/480 = 57/160.

Neither an extremizing partition nor any game realization is used. The E4 admission is only its separated upper conclusion; no nonseparated E4 conclusion is imported.

## 3. Exact restriction identity for actual partitions

Fix d>=5 and a separated partition pi of J_d. Put q=2^d-1 and k=2^(d-1)-1. Make a finite loopless multigraph whose vertices are the actual classes and whose distinguishable edge labelled a joins [a,0]_pi to [a,1]_pi, oriented in that order. Separation makes its endpoints distinct. Parallel edges, disconnected components and all cross-label identifications are retained.

For independent fair bits epsilon_C on its vertices define

c_a=(epsilon_[a,0]-epsilon_[a,1])/2,
F(x)=sum_(a!=0)c_a(-1)^(a dot x),
C(epsilon)=(1/2)sum_(a!=0)(epsilon_[a,0]+epsilon_[a,1]).

Directly checking the two values of a dot x gives T_pi(x,epsilon)=C(epsilon)+F(x). Each occurrence has expectation 1/2 even when occurrences share a class, so E C=q/2. Complementing every original vertex bit preserves their joint law and replaces F by -F. Consequently E max F= -E min F=(1/2)E range(F), whence

A_d(pi)=q/2+(1/2)E range(F).                                      (1)

Let H be a linear hyperplane. Restrict pi to the tokens with a in H\{0}, intersecting each original class with this token set and discarding empty intersections. There is one restricted class for each surviving original class: no original class splits into independently sampled pieces and no new identification occurs. Thus the restricted class bits have precisely the law induced by the original independent vertex bits. Denote the restricted partition, after any linear identification H congruent to F_2^(d-1), by pi_H.

All linear functionals on H extend to F_2^d: choose a basis of H, extend it to a basis of F_2^d, and prescribe an arbitrary value on the added basis vector. The standard dot product identifies the full ambient space with its dual. Therefore as x ranges over F_2^d, the functions a -> a dot x on H range over every functional on H. After a basis identification of H, these are exactly all dot-product rows of F_2^(d-1); repetitions do not change a maximum or a minimum. Thus the ambient range of F_H=sum_(a in H\{0})c_a(-1)^(a dot x) is exactly the range belonging to pi_H. The same complement argument gives

A_(d-1)(pi_H)=k/2+(1/2)E range(F_H).                             (2)

There are q distinct hyperplanes: each is the kernel of one nonzero functional, uniquely so over F_2. Each contains k nonzero vectors. For R=sum_H range(F_H)-k range(F), equations (1) and (2) yield the exact identity

E R = 2(sum_H A_(d-1)(pi_H)-k A_d(pi)).                         (3)

Indeed the constant terms on the right are qk-kq=0. Since every pi_H is a complete partition in the all-partition definition of B_(d-1), each A_(d-1)(pi_H)<=2k B_(d-1). Hence (3) implies

A_d(pi)/(2q) <= B_(d-1) - E R/(4qk).                           (4)

This identity is proved here, not taken from any earlier numerical argument. A bound for E R uniform over separated pi gives an all-partition bound for B_d by PMT separation and then a supremum; no attaining partition is required.

## 4. The two joint-law inputs to quantization

For any subset A of F_2^d\{0}, define tau(A)=min_(t!=0)|A intersect t-perp|. Let O(A) be the existence of an odd-cardinality subset of A summing to zero. We prove

O(A) if and only if tau(A)>0.                                 (5)

If tau(A)=0, some nonzero t has t dot a=1 for every a in A. Applying t to a zero-sum subset shows that subset must have even size, so O(A) fails. Conversely, suppose O(A) fails. For v in span(A), assign h(v) the parity of the number of selected generators in an expression of v as a sum of elements of A. Any two expressions differ by a subset of A summing to zero; its size is even by the assumption. Thus h is well-defined and linear, and h(a)=1 for a in A. Extend h linearly to all of F_2^d. If A is nonempty the extension is nonzero and equals a dot t for some nonzero t, giving tau(A)=0. If A is empty, tau(A)=0 directly. This proves (5), including the empty set.

Now take A to be the active labels of the actual graph in Section 3. For every 3-dimensional subspace U, retaining exactly its seven nonzero-labelled edge objects gives a graph satisfying R3S. Keep the original vertices (isolated ones are allowed); their original independent fair bits supply exactly the required law. A linear isomorphism U congruent to F_2^3 preserves odd cardinality and zero sums. Thus R3S gives probability at least 3/16 of an odd zero-sum subset in A intersect U. SDA applies with r=3 and p=3/16, yielding

E tau(A) >= (3/16)q/7 = 3q/112.                               (6)

For every d>=5 the entire graph satisfies HRP, so P(O(A))>=1/2. By the internally proved (5),

P(tau(A)>0)>=1/2.                                            (7)

No independent-edge assumption has been introduced: both (6) and (7) use the same original vertex-bit law. No common odd subset across different U is needed.

QJD's pointwise quantized chord is applicable to this oriented actual graph (d>=5 implies its d>=4 requirement). For alpha=alpha_k it gives R>=alpha tau+(1-alpha)1_(tau>0). The defining ratios for alpha lie in [0,1], since 1<=ceil(sqrt(j))<=j for integers j>=2. Using (6) and (7) with nonnegative coefficients therefore proves, in the original joint law,

E R >= alpha_k(3q/112)+(1-alpha_k)/2.                         (8)

Only QJD's pointwise conclusion is used in (8); its older expectation bound is neither substituted for nor mixed with the new probability estimate.

## 5. Exact chord constants and finite losses

For integers m>=2, the integers j with ceil(sqrt(j))=m are (m-1)^2<j<=m^2. On such a block the ratio defining alpha is (m-1)/(j-1), decreasing as j increases. On a full block its minimum is (m-1)/(m^2-1)=1/(m+1).

For k=15 the full blocks m=2,3 have minima 1/3,1/4; the last block m=4 ends at 15 and has minimum 3/14. Since 3/14<1/4<1/3, alpha_15=3/14.

For k=31 the full blocks m=2,3,4,5 have minimum at least 1/6, attained at j=25. The last block m=6 ends at 31 and has minimum 5/30=1/6. Therefore alpha_31=1/6.

For k=63 the full blocks m=2,...,7 have minimum at least 1/8, attained at j=49. The last block m=8 ends at 63 and has minimum 7/62<1/8 because 56<62. Hence alpha_63=7/62. These calculations use the exact ceiling blocks, not an approximation to a square root.

Substitution into (8) gives:

* d=5, q=31, k=15: E R >= (3/14)(93/112)+(11/14)/2 = 279/1568+616/1568 = 895/1568.
* d=6, q=63, k=31: E R >= (1/6)(189/112)+(5/6)/2 = 27/96+40/96 = 67/96.
* d=7, q=127, k=63: E R >= (7/62)(381/112)+(55/62)/2 = 2667/6944+3080/6944 = 5747/6944.

The normalizing factors 4qk in (4) are respectively 1860, 7812, and 32004. Thus the corresponding losses are exactly

(895/1568)/1860 = 179/583296,
(67/96)/7812 = 67/749952,
(5747/6944)/32004 = 821/31747968.

For transparency, 1568*1860=2916480=5*583296 and 895=5*179; 96*7812=749952; 5747=7*821, 32004=7*4572, and 6944*4572=31747968. Therefore separation, (4), and the base of Section 2 successively prove the four all-partition outputs

B_4 <= 57/160,
B_5 <= 57/160-179/583296,
B_6 <= 57/160-179/583296-67/749952,
B_7 <= 57/160-179/583296-67/749952-821/31747968.   (9)

Every displayed number was derived in Sections 2–5; numerical suggestions in the production brief were not taken as premises.

## 6. Tail and the full measurable infinite game

R3S's probability conclusion, with exactly the graph domain in the definition of PMT's L(r,p), establishes L(3,3/16). Put

M=57/160-179/583296-67/749952-821/31747968.

By (9) this is an all-partition base bound B_7<=M. All PMT tail hypotheses hold: r=3>=2, p=3/16 in [0,1], and s=7>=r. PMT therefore gives, for precisely the full measurable infinite game in the frozen statement,

V_2 <= M-(3/448)sum_(n=7)^infinity(2^n-1)^(-3/2).             (10)

The coefficient is (3/16)/(4(2^3-1))=3/448. PMT includes convergence and requires neither finite-prefix strategies nor attainment; its conclusion is used as stated, not through an assumed finite-prefix approximation.

Here is a purely rational lower bound for the series. The n=7 denominator is 127 sqrt(127)<128*12=1536, using 127<128 and 127<12^2. The n=8 denominator is 255 sqrt(255)<256*16=4096. All terms are positive. Hence

sum_(n=7)^infinity(2^n-1)^(-3/2)
 > 1/1536+1/4096 = 11/12288 > 3/3584,

where the last comparison reduces, after factoring 512 from the denominators, to 11/24>3/7, or 77>72. In particular the weak lower bound 3/3584 is valid. Multiplication by 3/448 gives the further loss 9/(448*3584)=9/1605632, because 448*3584=1605632. Applying it in (10) proves

V_2 <= 57/160-179/583296-67/749952-821/31747968-9/1605632.

This is a universal upper bound for every deterministic measurable strategy pair on the infinite product space, with no bound on its range or dependence on coordinates. Null-set modifications cause no issue under the inherited PMT convention. No lower witness, equality characterization, or proof or refutation of V_2=7/20 is supplied.

## 7. Provenance limitations and status

E4 is used only through its admitted statement, with all its inherited limitations: historical computational correctness and isolated reconstructions were not rerun; some older selected-plane separate archival manifests remain unavailable with embedded hashes/full reports retained; historical human attestations are provenance, not a new current outside-family audit. The excluded nonseparated mechanism and missing balanced-transfer brief/author manifest are not imported as proof ingredients. The inherited dependency closure remains as authorized, including E4's D-CATALOG, D-SEEDS, D-LOW, D-COMP, D-SHARP and D-LOW's graph premises, and the closure of the other five statements. None was independently read or reproved here. A substantive defect in any inherited premise would require dependent-version review. This new packet has no inherited gate or promotion and must receive its own required review.
