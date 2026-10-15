# All-dimension direct-count universal bound: proof v1

2026-10-08 UTC. New candidate, production only, zero search-wave credits. Frozen on delivery. No inherited gate clearance, new promotion, external audit, independent reconstruction, or exact-target completion is asserted.

## 1. Authorized premises and notation

The only mathematical premises are the six exact contracts copied unchanged in PREMISES: ODI001 (odd-subspace incidence), UB006 (all-dimension quantized universal bound), PMT (parameterized multiscale transfer), QJD (quantized joint range defect), R3S (rank-three sharp deletion), and HRP (sharp high-rank odd probability). The production authorization treats these six statements as promoted, notwithstanding historical headers preserved in the copies. Their original domains and all inherited limitations remain in force. In particular UB006's inherited E4 restriction is its all-separated upper conclusion, and its computational, archival, reconstruction, dependency, retraction, and dependent-review limitations are not erased. HRP's inherited source dependencies and its graph-only scope are not enlarged. No unexposed source or internal lemma is imported. Their contents beyond the exact displayed contracts have not been opened or assumed anew.

STATEMENT.md fixes the full infinite measurable game. Its background numerical bounds are not independent premises. The root count-chord note and W9 were read as guidance and shared provenance only: neither their claims nor their calculations are assumed. Every bridge and calculation used below is established here from the six contracts and elementary arguments. The separate manifest records all ten authorized inputs and all output hashes, with its own frozen hash in the delivery receipt.

There are two different quantities called B_d in the supplied inputs. To avoid ambiguity, write P_d for the all-partition quantity denoted B_d by PMT and UB006. Retain B_d(j) for the deterministic ODI001 count envelope. These are not interchangeable.

For d>=5 set

q_d=2^d-1, k_d=2^(d-1)-1, s_d=2^(d-3), r_d=2^(d-2)-1,
C_d=s_d r_d,
T_d=(2^d-1)(2^d-2)(2^d-4)/168.

For j>=1 define lambda(j)=floor(j(j-1)/6)-epsilon(j), where epsilon(j)=1 exactly if 6 divides j(j-1) and j+1 is not a power of two, and otherwise epsilon(j)=0. Set lambda(0)=0. For integers 0<=j<=k_d define

B_d(j)=min{T_d,C_d j-s_d binom(j,2)+(2s_d-1)lambda(j)}.

Define the finite index set and coefficients

K_d={j in {1,...,k_d}:B_d(j)>C_d},
a_d=min_(j in K_d) (ceil(sqrt(j))-1)/(B_d(j)-C_d),
b_d=1-a_d C_d,
D_d=3a_d T_d/16+b_d/2,
gamma_d=D_d/(4q_d k_d).

K_d is the set called J_d in the root note; a different letter avoids collision with the token set below. For every integer k>=2 let

alpha_k=min_(2<=j<=k) (ceil(sqrt(j))-1)/(j-1).

Use exactly UB006's coefficient

beta_d=[1/2+alpha_(k_d)(3q_d/112-1/2)]/(4q_d k_d),
c_d=max{beta_d,gamma_d}.

All integer minima here are exact mathematical definitions, not optimization claims or finite computational certifications.

## 2. Well-definedness and signs in every dimension

Fix d>=5 and abbreviate s=s_d, q=q_d, k=k_d, C=C_d, T=T_d. Then s>=4,

q=8s-1, k=4s-1, C=s(2s-1),
T=(8s-1)(4s-1)(2s-1)/21,
T/C=(32s^2-12s+1)/(21s).

The factorization of T follows by factoring 2 and 4 out of its second and third factors and dividing 168 by 8. In particular T>8C/3: the required inequality is

32s^2-12s+1>56s,

and its difference is s(32s-68)+1>0 for s>=4. Hence T>2C>C>0.

Take the deterministic active set A=F_2^d minus {0}. Each three-dimensional subspace contains a binary line {u,v,u+v}, an odd relation, so N(A)=T by ODI001's total-subspace count. Every hyperplane has k nonzero points. ODI001 then gives T<=B_d(k)<=T. Thus B_d(k)=T>C and K_d is nonempty. Since lambda(1)=0, B_d(1)=min(T,C)=C, so 1 is not in K_d. Every ratio in the finite minimum therefore has positive numerator and denominator; a_d exists, is finite, and is strictly positive.

For j=4, lambda(4)=1 and binom(4,2)=6 give

B_d(4)=min{T,4C-6s+2s-1}=min{T,4C-4s-1}.

Moreover

(4C-4s-1)-2C=4s^2-6s-1=s(4s-6)-1>0

for s>=4, while T>2C. Hence B_d(4)>2C, and 4<=k. This index lies in K_d and yields

0<a_d<=1/(B_d(4)-C)<1/C.

Consequently 0<b_d=1-a_d C<1; in particular both requested coefficients are nonnegative. Also D_d>0 and gamma_d>0. The stronger strict sign statements are not needed for the argument.

## 3. The deterministic pointwise count chord

For any subset A of V minus {0}, V=F_2^d, define tau(A) as the minimum of |A intersect ker(f)| over nonzero linear functionals f, let I(A)=1[tau(A)>0], and let N(A) count three-dimensional subspaces whose active labels contain an odd relation. A minimizing functional exists because the indexing set is nonempty and finite. Its choice need not be unique; no subsequent expression depends on a tie-breaking rule.

Suppose R is any real quantity with R>=ceil(sqrt(tau(A))). ODI001 gives 0<=tau<=k and N<=B_d(tau). Put j=tau. If j=0, ODI001 gives N<=Cj=0; hence N=I=0 and R>=0=a_d N+b_d I. If j>0 and B_d(j)<=C, then

a_d N+b_d<=a_d B_d(j)+1-a_d C<=1<=ceil(sqrt(j)).

If j>0 and B_d(j)>C, the defining minimum gives

a_d(B_d(j)-C)<=ceil(sqrt(j))-1,

so again a_d N+b_d<=ceil(sqrt(j)). Thus for every such A and R,

R>=a_d N(A)+b_d I(A).                                      (3.1)

This proof also establishes the envelope inequalities

a_d B_d(j)+b_d<=ceil(sqrt(j)) for every 1<=j<=k.             (3.2)

No probability model or realizability assumption has been used in (3.1).

For completeness, the odd-event interface can be proved without presuming any graph law. If tau=0 then A is contained in {f=1} for some nonzero f, and applying f to a zero sum shows that its cardinality must be even. Conversely, if A has no odd relation, assign to a vector in span(A) the parity of any representation as a sum of members of A. This is well defined: two representations of opposite parity, after cancelling repeated labels in characteristic two, would give an odd subset with sum zero. The assignment is linear and has value one on each member of A. For nonempty A it is nonzero and extends to a nonzero linear functional on V by completing a basis. For empty A choose any nonzero functional directly. Thus A avoids that functional's kernel, tau=0, and

I(A)=1[there is an odd relation in A].                    (3.3)

## 4. Expectation under the original graph law

Take precisely the graph model of QJD in dimension d>=5: a finite vertex set, exactly q distinguishable loopless edge objects bijectively labelled by V minus {0}, arbitrary fixed orientations, and independent fair bits on the distinct actual vertices. Parallel edges, isolated vertices, and disconnected components are permitted. Form c_a=(epsilon_u-epsilon_v)/2, F=sum_a c_a chi_a, and

R=sum_H range(F_H)-k range(F),

with every range evaluated over all of V, including zero. The random active set is A={a:epsilon_u!=epsilon_v}. QJD supplies the pointwise bound R>=ceil(sqrt(tau(A))).

For each three-dimensional U<=V, retain the seven labelled edge objects whose labels lie in U minus {0}. Keep the original entire vertex set and its original bits, including unused vertices. Choose any linear isomorphism F_2^3 -> U to transport labels. It preserves distinctness, sums, and odd subset cardinality. The restricted graph is exactly in R3S's domain. In particular no new vertex bits, conditioning, independent edge law, contractions, or resampling have been introduced. R3S gives probability at least 3/16 for this subspace's odd event. Writing N as the sum of these T indicator variables and using linearity of expectation gives

E N>=3T/16.                                               (4.1)

Dependence among these events is unrestricted. HRP applies to the full original q-edge graph, and (3.3) identifies its event with I=1. Hence

E I=P(I=1)>=1/2.                                          (4.2)

Taking expectations in (3.1), with a_d,b_d nonnegative, now yields

E R>=3a_d T_d/16+b_d/2=D_d.                               (4.3)

This applies to every original graph and every fixed orientation in the contracts' domain. Sharpness assertions in R3S and HRP are not needed, and no claim that their extremizers coincide is made.

## 5. Rebuilt all-partition range bridge

For every d>=1 let V_d=F_2^d, q_d=2^d-1, and let the token set be (V_d minus {0}) times F_2. A complete partition pi consists of nonempty actual classes of all its tokens. Assign one independent fair bit E_C to each distinct actual class. Define, exactly as in PMT and UB006,

T_pi(x,E)=sum_(a!=0) E_[a,a dot x]_pi,
A_d(pi)=E max_(x in V_d) T_pi(x,E),
P_d=sup_pi A_d(pi)/(2q_d).

Every maximum includes every row, especially x=0. Separated means [a,0]_pi != [a,1]_pi for every label a. PMT's stated separation theorem gives P_d as the supremum over separated partitions without imposing any restriction on cross-label identifications.

Fix any separated pi in dimension d>=5. Make an actual graph whose vertices are its classes and whose labelled edge a joins [a,0]_pi to [a,1]_pi. Orient this edge from the first class to the second. Separation makes it loopless; repeated endpoint pairs cause only allowed parallel edges. Its independent vertex bits are exactly the original class bits, not fresh bits for individual token occurrences. Set

M(E)=sum_(a!=0) (E_[a,0]+E_[a,1])/2,
c_a(E)=(E_[a,0]-E_[a,1])/2,
F_E(x)=sum_(a!=0) c_a(E)(-1)^(a dot x).

Directly for either bit b=a dot x,

E_[a,b]=(E_[a,0]+E_[a,1])/2+c_a(-1)^b.

Therefore T_pi(x,E)=M(E)+F_E(x), and E M=q_d/2. Complementing all actual class bits simultaneously preserves their joint distribution and sends F_E to -F_E. Since these are finite random variables,

E max F= -E min F=(1/2) E range(F),
A_d(pi)=q_d/2+(1/2) E range(F).                           (5.1)

No independence of coefficients c_a is required for this identity.

For each distinct hyperplane H<=V_d, restrict pi to its 2k_d tokens with a in H minus {0}; discard empty intersections of classes and keep the other intersections as actual classes. Distinct nonempty intersections correspond to distinct original classes. Their bits remain independent and fair, with the same joint marginal as before. An isomorphism H -> F_2^(d-1) transports these tokens to a complete partition pi_H in dimension d-1. It is separated.

The evaluation rows match exactly, as follows. A row x in V_d acts on H by a -> a dot x. The nondegenerate ambient dot product identifies V_d with its dual. Every linear functional on H extends to V_d by extending a basis, so x -> (a -> a dot x)|_H is surjective onto H*. Its kernel is H-perp, of dimension one, so each functional appears twice. After identifying H with F_2^(d-1), its dual is precisely the set of all dimension-(d-1) dot-product rows. Thus restricting F_E to H labels and taking a range over all ambient x gives exactly the range over all lower-dimensional rows, including the zero functional. The duplication of rows changes neither maximum nor minimum. Keeping the unused original vertex bits has no effect on this restricted polynomial or its expectation. Applying (5.1) in dimension d-1 gives

A_(d-1)(pi_H)=k_d/2+(1/2) E range(F_H).                   (5.2)

There are q_d distinct hyperplanes: each is the kernel of a nonzero functional, and over F_2 distinct nonzero functionals have distinct kernels. Each nonzero label belongs to exactly k_d hyperplanes: its annihilator in the dual has dimension d-1, hence k_d nonzero members. Consequently the constant terms cancel when summing (5.2) and subtracting k_d times (5.1), giving the exact identity

sum_H A_(d-1)(pi_H)-k_d A_d(pi)=(1/2) E R.               (5.3)

Each A_(d-1)(pi_H)<=2k_d P_(d-1), irrespective of whether the supremum is attained. With (4.3), equation (5.3) gives

k_d A_d(pi)<=2q_d k_d P_(d-1)-D_d/2,
A_d(pi)/(2q_d)<=P_(d-1)-D_d/(4q_d k_d).

The uniform inequality holds for every separated pi, so PMT's separation theorem and the elementary order property of suprema imply

P_d<=P_(d-1)-gamma_d for every d>=5.                     (5.4)

No maximizing partition was selected. In particular the proof covers all original complete partitions, not just separated ones, through the stated domination theorem rather than an assumed preservation of their original graph laws.

## 6. Combined recurrence and full measurable game

UB006 states P_4<=57/160 and P_d<=P_(d-1)-beta_d for every d>=5, with exactly the beta_d defined above. Combining this recurrence with (5.4) gives

P_d<=P_(d-1)-max{beta_d,gamma_d}=P_(d-1)-c_d.

Induction yields, for every integer D>=5,

P_D<=57/160-sum_(d=5)^D c_d.                             (6.1)

PMT's stated infinite-game transfer applies to every deterministic measurable pair f,g:{-1,1}^N -> N, with unrestricted coordinate dependence and unbounded ranges. With independent fair product sequences X,Y and

v(f,g)=P[X_(f(Y))=Y_(g(X))=1],
V_2=sup_(all such pairs) v(f,g),

it gives v(f,g)<=V_2<=P_D for every D. Thus no finite-prefix approximation, attainment of V_2, interchange of a supremum and a limit, or countable union of exceptional strategy sets is being presumed. The numerical limit in (6.1), justified next, gives the bound simultaneously for the entire measurable strategy class. Null-set modifications do not affect these probabilities.

## 7. Convergence and a rigorous noncompletion ceiling

Because B_d(k_d)=T_d, (3.2) gives

a_d T_d+b_d<=ceil(sqrt(k_d)).

Nonnegativity of a_d,b_d and 3/16<=1, 1/2<=1 therefore imply

D_d<=a_d T_d+b_d<=ceil(sqrt(k_d)).                         (7.1)

For the old coefficient, 0<alpha_k<=1 follows from its positive finite minimum and the j=2 term. Also its j=k term gives alpha_k(k-1)<=ceil(sqrt(k))-1. Write mu=3q_d/112. Since q_d=2k_d+1 and k_d>=15,

3q_d<=112k_d

is equivalent to 3<=106k_d, so mu<=k_d. Hence the old numerator satisfies

1/2+alpha_k(mu-1/2)
=alpha_k mu+(1-alpha_k)/2
<=alpha_k k+(1-alpha_k)
=1+alpha_k(k-1)
<=ceil(sqrt(k)).                                         (7.2)

It is strictly positive. Equations (7.1)-(7.2) prove

0<c_d<=ceil(sqrt(k_d))/(4q_d k_d).                        (7.3)

For odd d=2m+1, k_d=2^(2m)-1 and ceil(sqrt(k_d))=2^m: it lies strictly above (2^m-1)^2 and below (2^m)^2. For even d=2m, k_d=2^(2m-1)-1<(2^m)^2, so ceil(sqrt(k_d))<=2^m. Thus in all cases the numerator is at most 2^floor(d/2).

For d>=5,

q_d>= (31/32)2^d, k_d>= (15/16)2^(d-1).

Substituting these two inequalities into (7.3) gives

c_d<= (256/465)2^(floor(d/2)-2d).                         (7.4)

Indeed 4(31/32)(15/16)2^d 2^(d-1)=(465/256)2^(2d). For d=5 the right side of (7.4) is 1/465, and for d=6 it is 1/930; their sum is 1/310. Advancing either dimension by two decreases the exponent by three, a factor 1/8. Pairing (5,6), (7,8), and so on therefore yields

sum_(d>=5) c_d <= (1/310) sum_(j>=0)8^(-j)
= (1/310)(8/7)=4/1085<1/160.                             (7.5)

The last strict inequality is 4*160=640<1085. This proves convergence, and also convergence of the dominated beta and gamma series. Define

U_new,infinity=57/160-sum_(d>=5)c_d.

Taking limits of the numerical upper bounds in (6.1) gives

v(f,g)<=V_2<=U_new,infinity,
U_new,infinity>=57/160-4/1085>7/20.                       (7.6)

Here 57/160-1/160=56/160=7/20. The strict last comparison concerns this upper-bound expression; it says nothing about a strict lower bound on the actual game value.

## 8. Internal reconstruction of the proposed rank-five chord

At d=5, q=31, k=15, s=4, r=7, C=28, and

T=(31*30*28)/168=31*5=155.

The ODI001 formula, with lambda(1)=lambda(2)=0 and lambda(3)=lambda(4)=1, gives

B_5(1)=28,
B_5(2)<=56-4=52,
B_5(3)<=84-12+7=79,
B_5(4)<=112-24+7=95,
B_5(j)<=155 for every j.

These envelope bounds prove, for all 1<=j<=15,

(B_5(j)+39)/67<=ceil(sqrt(j)).                            (8.1)

For j=1 the left side is at most 1. For 2<=j<=4 it is at most (95+39)/67=2. For j>=5 it is at most (155+39)/67=194/67<3, while ceil(sqrt(j))>=3. In particular every quantization band has been covered. Together with the j=0 case from Section 3, this independently proves R>=(N+39 I)/67 in the relevant pointwise model.

Since 39/67=1-28/67, inequality (8.1) implies that each defining ratio for a_5 is at least 1/67. Hence a_5>=1/67. In fact the j=4 expression is 95<T and forces equality, but the lower bound suffices.

In every d>=5, write

D_d=1/2+a_d(3T_d/16-C_d/2).

Its coefficient of a_d is positive by T_d>8C_d/3, proved in Section 2. Therefore

D_5>=(3*155/16+39/2)/67
=(465/16+312/16)/67=777/1072,
gamma_5>=777/(1072*1860),                                (8.2)

where 4q_5 k_5=4*31*15=1860.

## 9. Internal reconstruction of the proposed rank-six chord

At d=6, q=63, k=31, s=8, r=15, C=120, and

T=(63*62*60)/168=9*31*5=1395.

Here the same boundary values of lambda give

B_6(1)=120,
B_6(2)<=240-8=232,
B_6(3)<=360-24+15=351,
B_6(4)<=480-48+15=447.

For every integer j the inequality lambda(j)<=binom(j,2)/3 implies directly from the defining expression

B_6(j)<=120j-3 binom(j,2).

For 5<=j<=8 this is at most its value 960-84=876 at j=8, since the increment from j to j+1 is 120-3j>0 throughout that interval. At j=9, lambda(9)=11 instead gives

B_6(9)<=1080-8*36+15*11=1080-288+165=957.

Thus B_6(j)<=957 throughout 5<=j<=9, and always B_6(j)<=1395. These bounds establish, for every 1<=j<=31,

(B_6(j)+305)/425<=ceil(sqrt(j)).                          (9.1)

The j=1 bound equals 1. For 2<=j<=4 it is at most 752/425<2 because 752<850. For 5<=j<=9 it is at most 1262/425<3 because 1262<1275. For j>=10 it is at most (1395+305)/425=4<=ceil(sqrt(j)). This covers all indices, including those with loss five or six. As before the empty case is zero, proving the proposed pointwise graph chord anew.

Since 305/425=1-120/425, (9.1) implies a_6>=1/425. Using the same strictly increasing affine objective as in Section 8 gives

D_6>=(3*1395/16+305/2)/425
=(4185+2440)/(16*425)=6625/6800=265/272,
gamma_6>=265/(272*7812),                                 (9.2)

where 4q_6 k_6=4*63*31=7812. Nothing from W9's conclusions was needed for these reconstructions.

## 10. Exact strict comparisons and rational corollary

For completeness the exact old coefficients are evaluated from UB006's formula rather than inferred from its numerical conclusions. Its stated closed form for k>=15 is

alpha_k=min{1/(n+1),n/(k-1)}, n=floor(sqrt(k)).

For k=15, n=3 and alpha_15=min{1/4,3/14}=3/14, since 12<14. For k=31, n=5 and alpha_31=min{1/6,5/30}=1/6. Thus the old numerators in dimensions five and six are respectively

1/2+(3/14)(93/112-1/2)
=1/2+111/1568=895/1568,

1/2+(1/6)(189/112-1/2)
=1/2+133/672=469/672=67/96.

The exact comparisons with (8.2)-(9.2) are

777*1568=1,218,336>959,440=895*1072,
265*96=25,440>18,224=67*272.

Dividing each strict numerator comparison by its common positive 4q_d k_d proves gamma_5>beta_5 and gamma_6>beta_6. Hence c_d>=beta_d for every d and the inequality is strict at both d=5 and d=6. Since both series converge,

U_new,infinity<57/160-sum_(d>=5)beta_d=U_UB006,infinity.   (10.1)

This is a strict improvement over the full old series, not merely over a finite truncation.

The four exact terms needed for the requested finite corollary are as follows. First

777/(1072*1860)=777/1,993,920=259/664640,
265/(272*7812)=265/2,124,864.

For d=7, q=127, k=63, and n=7. The closed form gives alpha_63=7/62 because 7*8=56<62. Its numerator is

1/2+(7/62)(381/112-1/2)
=1/2+2275/6944=5747/6944=821/992.

The normalizing factor is 4*127*63=32004, giving

beta_7=821/(992*32004)=821/31,747,968.

For d=8, q=255, k=127, and n=11. Now alpha_127=1/12 because 126<132=11*12. The numerator is

1/2+(1/12)(765/112-1/2)
=1/2+709/1344=1381/1344.

The normalizing factor is 4*255*127=129540, giving

beta_8=1381/(1344*129540)=1381/174,101,760.

Thus, defining exactly

U_8,new=57/160-259/664640-265/2124864
                 -821/31747968-1381/174101760,

we have P_8<=U_8,new from (6.1), because c_5,c_6 dominate the first two losses and c_7,c_8 dominate the last two. All c_d are positive, so the convergent tail from d=9 is strictly positive. Consequently

v(f,g)<=V_2<=U_new,infinity<U_8,new.                       (10.2)

For comparison, the old first two finite losses reduce to

(895/1568)/1860=895/2,916,480=179/583296,
(67/96)/7812=67/749952.

The strict comparisons already proved, with identical dimension-seven and dimension-eight losses, give U_8,new<U_8,UB006 for UB006's displayed rational U_8. Every factor and reduction used in the new corollary is displayed above; no numerical execution or approximation was used.

## 11. Scope, remaining gap, and freeze

The generic coefficients and proofs cover every integer d>=5, all allowed finite multigraphs under their original vertex-bit laws, all complete partitions, and every deterministic measurable strategy in the frozen infinite game. Finite minima define the coefficients explicitly. No fixed-dimension computation substitutes for an all-dimension argument. The argument includes empty active sets, minimizing-hyperplane ties, zero local functional rows, original unused vertices, dependent restriction events, parallel edges, all fixed orientations, and nonattained suprema.

The root note's proposed construction, its rank-five/six targets, its requested rational corollary, and its ceiling all hold as stated; no mathematical repair or changed target was necessary. Historical provenance is shared with both the root note and W9. This is a new candidate proof and theorem package, not an independent rediscovery claim or a claim of inherited gate passage. Only administrative reading, writing, copying, hashing, and filesystem freeze operations were executed; no mathematical execution, web access, additional files, other live routes, audits, ledgers, history, team inspection, or delegation were used.

The exact remaining campaign gap is unchanged: no universal bound V_2<=7/20 is proved, and no explicit lower-bound witness with value at least 7/20 is supplied. Indeed this theorem's own universal upper expression is rigorously greater than 7/20 by (7.6). It neither proves nor refutes V_2=7/20. No equality classification, optimality of the new coefficients for actual graph laws, or completion of any promotion/audit/reconstruction gate is claimed. This version and its adjacent premise copies are immutable on delivery; any later correction belongs to a new version.
