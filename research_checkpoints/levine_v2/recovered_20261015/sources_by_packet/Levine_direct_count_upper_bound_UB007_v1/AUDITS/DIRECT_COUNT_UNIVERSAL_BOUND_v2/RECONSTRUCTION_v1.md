# Independent reconstruction of DIRECT_COUNT_UNIVERSAL_BOUND_v2

Version: RECONSTRUCTION_v1. Date: 2026-10-08 UTC.

## Result and scope

Every mathematical output of CONTRACT_v2.md follows from the six exact admitted statement contracts, with their authorized inherited limitations retained. This is a proof-blind reconstruction of the stated theorem, not a verdict on any unseen candidate proof and not a promotion or an exact-target resolution. No proof, audit, route, registry, author material, or other candidate material was consulted. No mathematical program, enumeration, web source, or additional worker was used.

The argument below treats the six statement contracts as admitted, exactly as authorized. It does not reverify their proofs or their inherited dependencies. In particular, UB006's inherited E4 remains restricted to the all-separated upper conclusion, and all inherited archival, computational, reconstruction, retraction, and dependent-review limitations remain in force. The frozen S0001 measurable-strategy conventions are unchanged.

Notation is that of the target contract. Its all-partition quantity P_d is the B_d of PMT and UB006. Its numerical function B_d(j) is a different object throughout this reconstruction.

## 1. The coefficients and the deterministic bound

Fix d >= 5 and abbreviate

s = 2^(d-3), r = 2s-1, k = 4s-1, q = 8s-1,
C = s(2s-1), T = q k (2s-1)/21.

Thus s >= 4 and T/C = qk/(21s). The formula for T is obtained directly from the contract's formula by writing 2^d-2 = 2k and 2^d-4 = 4r.

Apply ODI001 to A = V_d minus {0}. Every three-dimensional subspace contains a binary line, namely {u,v,u+v} for independent u,v, and therefore has an odd relation. Consequently N(A)=T. Every hyperplane intersects A in exactly k labels. ODI001 gives T <= B_d(k), whereas the definition of B_d gives B_d(k) <= T. Therefore

B_d(k)=T.

Furthermore

qk-42s = 32s^2-54s+1 > 0   (s >= 4),

so T > 2C, in particular T > C. Thus k belongs to K_d and K_d is nonempty.

The boundary values of lambda in ODI001 give B_d(1)=C and

B_d(4)=min{T,4C-4s-1}.

Both terms of this last minimum exceed 2C: this was just proved for T, while

(4C-4s-1)-2C = 4s^2-6s-1 > 0.

Hence 4 belongs to K_d. All elements of K_d are at least 2, so all numerators and denominators in its finite minimum defining a_d are strictly positive. Also the j=4 term gives

0 < a_d <= 1/(B_d(4)-C) < 1/C.

It follows that 0 < b_d=1-a_d C < 1. Since T is positive, both D_d and gamma_d are strictly positive and all the defined coefficients are well defined.

For 1 <= j <= k there are two cases. If B_d(j) <= C, then

a_d B_d(j)+b_d <= a_d C+b_d = 1 <= ceil(sqrt(j)).

If B_d(j)>C, the definition of a_d gives

a_d(B_d(j)-C) <= ceil(sqrt(j))-1,

which yields the same claimed inequality. Thus, for every such j,

a_d B_d(j)+b_d <= ceil(sqrt(j)).                 (1)

Now take any deterministic A subset of V_d minus {0} and write j=tau(A). ODI001 gives 0 <= j <= k and N(A) <= B_d(j). If j=0, it also gives N(A)=0, and I(A)=0 by definition. Hence any R_0 >= ceil(sqrt(j)) is at least a_d N(A)+b_d I(A). If j>=1, then I(A)=1, so by (1) and a_d>0,

a_d N(A)+b_d I(A) <= a_d B_d(j)+b_d <= ceil(sqrt(j)) <= R_0.

This proves the full deterministic claim, including the zero case and every real R_0 in its stated domain.

## 2. Expectation in the original graph-bit model

Fix any graph, edge labelling, and orientation in the target contract, with its original independent fair bits on distinct actual vertices. No independence of edge activations is used.

For each three-dimensional subspace U, keep its seven labelled edge objects and the vertices incident to them. This remains a loopless multigraph with parallel edges allowed. Under any linear identification U with F_2^3, the labels satisfy the exact R3S domain. The marginal law on the retained actual vertices is still the independent fair-bit law. The R3S statement therefore gives

P(A(epsilon) intersect U has an odd relation) >= 3/16.

There are T such subspaces by ODI001. Summing their indicators gives

E N(A(epsilon)) >= 3T/16.                       (2)

ODI001 states that tau(A)=0 exactly when A has no odd relation. Hence I(A(epsilon)) is exactly the full graph's odd-relation event. The HRP statement, applied to the original full graph in dimension d>=5, gives

E I(A(epsilon)) >= 1/2.                         (3)

QJD applies to the same graph, orientation, bit law, and full-row ranges and gives pointwise

R(epsilon) >= ceil(sqrt(tau(A(epsilon)))).

Use this R(epsilon) as R_0 in Section 1. Taking expectations, and then using (2), (3), and positivity of a_d,b_d, proves

E R >= a_d E N+b_d E I >= 3a_d T/16+b_d/2 = D_d. (4)

All restrictions above are marginal restrictions of the same original bit law; no conditioning, resampling, or substitution of a different graph law occurs.

## 3. The explicit dimensions 5 and 6

### Dimension 5

Here s=4, C=28, k=15, q=31, and T=155. From the stated lambda values and its definition,

B_5(1)=28, B_5(2)=52, B_5(3)=79, B_5(4)=95.

For j=2,3,4 the respective ratios defining a_5 are

1/24, 1/51, 1/67.

For every j>=5 that belongs to K_5, the numerator is at least 2 and B_5(j)-C <= 155-28=127. Its ratio is therefore at least 2/127 > 1/67. Thus

a_5=1/67, b_5=39/67,
D_5 = (3*155)/(16*67)+(39/67)/2 = 777/1072.       (5)

### Dimension 6

Here s=8, C=120, k=31, q=63, and T=1395. The elementary upper bound lambda(j) <= j(j-1)/6, already stated in ODI001, gives for all j in range

B_6(j) <= 120j-3 binom(j,2).                    (6)

The right side increases from j=2 through j=8: its successive difference from j to j+1 is 120-3j>0 there.

For 2<=j<=4, (6) gives B_6(j)-120 <= 462-120=342<425, while ceil(sqrt(j))-1=1. For 5<=j<=8, it gives B_6(j)-120 <= 876-120=756<850, while the numerator is 2. At j=9 the admitted value lambda(9)=11 gives

B_6(9)=1080-288+165=957,
B_6(9)-120=837<850,

and again the numerator is 2. These facts show that every ratio for j=2,...,9 that occurs in K_6 exceeds 1/425.

For all j>=10 in K_6 the numerator is at least 3 and its denominator is at most T-C=1275. Hence its ratio is at least 3/1275=1/425. Finally, lambda(16)=39: here 16*15/6=40 and 17 is not a power of two, so the epsilon correction is 1. Therefore

B_6(16)=min{1395,1920-960+15*39}=1395.

The j=16 ratio is exactly 3/1275=1/425. It follows that

a_6=1/425, b_6=61/85,
D_6 = (3*1395)/(16*425)+(61/85)/2 = 265/272.     (7)

Thus both requested lower estimates in fact hold with equality for the defined D_d.

The admitted alpha values, or equivalently UB006's closed form, yield

alpha_15=3/14, alpha_31=1/6.

Writing delta_d=4q_d k_d beta_d gives

delta_5 = 1/2+(3/14)(93/112-1/2)=895/1568,
delta_6 = 1/2+(1/6)(189/112-1/2)=67/96.

We have 777/1072 > 7/10 > 3/5 > 895/1568, and 265/272 > 9/10 > 7/10 > 67/96. Since gamma_d and beta_d have the same positive denominator 4q_d k_d, this proves

gamma_5=777/(1072*1860)>beta_5,
gamma_6=265/(272*7812)>beta_6.                   (8)

Here 4q_5k_5=1860 and 4q_6k_6=7812. For subsequent use, reducing the fractions gives

gamma_5=259/664640, gamma_6=265/2124864,
beta_5=179/583296, beta_6=67/749952.             (9)

## 4. From graph defect to all-partition decrement

This section proves the transfer needed for the new gamma bound directly; no unstated internal lemma of an admitted result is used.

Fix a separated complete partition pi in dimension d>=5. Its distinct actual classes are vertices of a graph. For every nonzero label a, make one oriented edge from [a,0]_pi to [a,1]_pi. Separation makes the graph loopless; identifications across labels simply allow shared vertices and parallel edges. This graph lies in the exact domain of Section 2. Set epsilon_C=E_C and

M(E)=sum_(a!=0) (E_[a,0]+E_[a,1])/2.

Then for every x in the full V_d,

T_pi(x,E)=M(E)+F_epsilon(x),
E M=q_d/2.

Complementing all the vertex bits sends F_epsilon to -F_epsilon and preserves their joint law. Consequently

E max_x F_epsilon(x) = -E min_x F_epsilon(x)
                         = (1/2) E range(F_epsilon),

where every x, including zero, is present. Therefore

A_d(pi)=q_d/2+(1/2) E range(F_epsilon).          (10)

For any hyperplane H, restrict pi to the tokens with label in H minus {0}; intersect the original classes with this token set and discard empty classes. Each remaining distinct class is still one original actual class and receives its original bit. These bits remain independent and fair. A linear identification of H with F_2^(d-1) identifies this restriction with a complete separated partition in dimension d-1. Every linear functional on H extends to V_d, so restricting rows indexed by all x in V_d produces exactly the full set of evaluation rows in dimension d-1, possibly with repetition. Thus the relevant maximum and range are unchanged.

Call the resulting expected maximum A_H. Since H has k_d nonzero labels, the same complement argument gives

A_H=k_d/2+(1/2) E range(F_(epsilon,H)),
A_H <= 2k_d P_(d-1).                           (11)

There are q_d distinct hyperplanes: over F_2 each nonzero linear functional has a different kernel. Each fixed nonzero label lies in k_d hyperplanes, since its annihilator in the dual has dimension d-1. In particular the definition of the defect uses precisely the same k_d as in (10)-(11).

Substituting (10)-(11) into the definition of R and cancelling the constant terms gives the exact identity

E R = 2 sum_H A_H - 2k_d A_d(pi).              (12)

Together with (4) and (11), this implies

2k_d A_d(pi) <= 4q_d k_d P_(d-1)-D_d,
A_d(pi)/(2q_d) <= P_(d-1)-D_d/(4q_d k_d)
                 = P_(d-1)-gamma_d.           (13)

PMT states that every complete partition is dominated in A_d by some separated partition, with unrestricted cross-label identifications retained. Taking the supremum over separated partitions in (13) therefore gives the full all-partition statement

P_d <= P_(d-1)-gamma_d.                         (14)

UB006, with its admitted scope and inherited limitations unchanged, separately supplies

P_4 <= 57/160,
P_d <= P_(d-1)-beta_d   (d>=5).                 (15)

Combining (14) and (15), using c_d=max{beta_d,gamma_d}, yields

P_d <= P_(d-1)-c_d.

Induction starting at P_4 proves for every finite integer D>=5

P_D <= 57/160-sum_(d=5)^D c_d.                 (16)

All maxima and all partition suprema used here are in the original all-row and all-partition domains. No equality case or attainment is assumed.

## 5. Uniform upper bounds and convergence

Let m_d=ceil(sqrt(k_d)) and t_d=m_d/(4q_d k_d). Applying (1) at j=k_d and using B_d(k_d)=T_d gives

a_d T_d+b_d <= m_d.

Because a_d T_d and b_d are positive,

D_d=3a_d T_d/16+b_d/2 <= a_d T_d+b_d <= m_d,

and hence 0<gamma_d<=t_d.

For alpha=alpha_(k_d), the defining finite minimum gives 0<alpha<=1 and

1+alpha(k_d-1) <= m_d.

Since q_d=2k_d+1, we have 3q_d/112<=k_d. Thus

4q_d k_d beta_d
 = alpha(3q_d/112)+(1-alpha)/2
 <= alpha k_d+(1-alpha)
 <= m_d.

Its left side is strictly positive (also an admitted UB006 conclusion). We conclude

0<c_d<=t_d.                                   (17)

For every d>=5, k_d=2^(d-1)-1 is 3 modulo 4, so it is not a square. Since m_d is an integer this implies k_d<=m_d^2-1. Furthermore

k_(d+2)=4k_d+3 <= 4m_d^2-1,
q_(d+2)=4q_d+3.

Therefore m_(d+2)<=2m_d, while

q_(d+2) k_(d+2)>16q_d k_d.

It follows that

t_(d+2)<t_d/8.                                (18)

The first two terms are

t_5=4/1860=1/465,
t_6=6/7812=1/1302 <= 1/930=t_5/2.

Grouping the odd and even dimensions and summing the geometric majorant from (18) now gives

sum_(d>=5) c_d <= sum_(d>=5) t_d
 <= (8/7)(t_5+t_6)
 <= (8/7)(3/2)(1/465)
 = 4/1085 < 1/160.                            (19)

The final strict comparison is simply 640<1085. In particular the c_d series converges. The beta_d series also converges because 0<beta_d<=c_d (as well as by UB006).

## 6. Finite numerical bounds and the full infinite game

For k=63, UB006's closed form has n=7 and gives

alpha_63=min{1/8,7/62}=7/62.

For k=127, it has n=11 and gives

alpha_127=min{1/12,11/126}=1/12.

Substituting in the definition of beta gives

4q_7k_7 beta_7
 = 1/2+(7/62)(381/112-1/2)
 = 821/992,
4q_7k_7=4*127*63=32004,
beta_7=821/31747968;

4q_8k_8 beta_8
 = 1/2+(1/12)(765/112-1/2)
 = 1381/1344,
4q_8k_8=4*255*127=129540,
beta_8=1381/174101760.                         (20)

By (8), c_5=gamma_5 and c_6=gamma_6. Also c_7>=beta_7 and c_8>=beta_8. Combining (9), (16), and (20) yields

P_8 <= 57/160-gamma_5-gamma_6-beta_7-beta_8
     = 57/160-259/664640-265/2124864
                -821/31747968-1381/174101760
     = U_8,new.                               (21)

This deduction does not require c_7=beta_7 or c_8=beta_8, so it makes no assertion that U_8,new is the exact c-series truncation.

For every deterministic measurable strategy pair in the full frozen infinite-game domain, PMT gives

v(f,g)<=V_2<=P_D

for every dimension D. Combining with (16) and taking the limit of its convergent numerical right side proves

v(f,g)<=V_2<=57/160-sum_(d>=5)c_d
           =U_new,infinity.                   (22)

The PMT statement explicitly includes strategies depending on infinitely many coordinates, unbounded index ranges, null-set modifications, and a possibly unattained supremum. We do not introduce a finite-prefix or bounded-range assumption, or need a limit theorem for the sequence P_D itself.

Every c_d is strictly positive. Hence the positive terms from d=9 onward, together with the lower estimates on c_5,...,c_8 in (21), show

U_new,infinity<U_8,new.

Equations (8)-(9) show that both the d=5 and d=6 decrements in U_8,new strictly exceed their counterparts in U_8,UB006; the d=7 and d=8 displayed terms agree. Therefore

U_8,new<U_8,UB006.

Likewise c_d>=beta_d for every d, and c_5>beta_5. Convergence of both nonnegative series therefore gives

U_new,infinity<U_UB006,infinity.

Finally (19) gives

U_new,infinity>=57/160-4/1085>7/20,

because 57/160-7/20=1/160 and 4/1085<1/160. This proves every infinite and finite comparison in the target contract.

## 7. Dependency and limitation accounting

- S0001 supplies the exact infinite-game conventions and target only. Its user-stated numerical background bounds are not used as proof premises.
- ODI001 supplies T, the bounds N(A)<=B_d(tau(A)), lambda's upper bound and boundary values, and the equivalence between tau(A)=0 and absence of an odd relation. Section 1 independently establishes the new coefficients and affine bound.
- R3S supplies only the original-bit-law local odd-relation probability >=3/16, applied to each three-dimensional restriction. Its sharpness conclusion is unnecessary.
- HRP supplies only the original full-graph odd-relation probability >=1/2 in dimensions d>=5. Its sharpness conclusion is unnecessary.
- QJD supplies only its pointwise bound R>=ceil(sqrt(tau)). No stronger expectation claim is silently substituted.
- PMT supplies all-partition domination by separated partitions and V_2<=P_d for the full measurable infinite game. Section 4 proves the specific gamma-decrement transfer directly.
- UB006 supplies the admitted base P_4<=57/160, the beta-decrement, and its stated alpha closed form in its permitted k>=15 domain. Its inherited E4, SDA, and other dependencies were not opened or expanded, and their authorized limitations are retained.

There is no missing step in the reconstruction of the requested outputs from these admitted premises. This conclusion concerns this independently written argument only. It does not evaluate an unseen candidate proof, establish fresh verification of admitted premises, supply a lower-bound witness, prove optimality, or prove or refute V_2=7/20. No promotion is requested or asserted.

## Administrative record

The complete exact input hashes and exposure inventory are in the adjacent RECONSTRUCTION_INPUT_MANIFEST_v1.md. These two version-1 outputs were created exclusively with no-overwrite file creation and are frozen on delivery; any correction must be a new version.
