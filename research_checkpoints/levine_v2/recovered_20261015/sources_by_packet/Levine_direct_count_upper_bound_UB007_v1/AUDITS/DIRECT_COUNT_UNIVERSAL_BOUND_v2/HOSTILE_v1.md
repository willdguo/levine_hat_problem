# Fresh hostile audit: DIRECT_COUNT_UNIVERSAL_BOUND_v2

Date: 2026-10-08 UTC.

## Decision and exact scope

**PASS: every mathematical output of CONTRACT_v2.md is supported by PROOF_v1.md, conditional on precisely the six authorized admitted statements, with their original domains and inherited limitations retained.** No counterexample, invalid bridge, missing quantifier case, incorrect displayed constant, or circular new inference was found.

This decision applies only to:

- PROOF_v1.md, SHA-256 `4b8b330ecd891ddb4d3cd7c9e1511868e11b1049efec5aeb571fb9ad3381aa64`.
- CONTRACT_v2.md, SHA-256 `956f6fb7d84dd7ad11231420039173caaf8e57a623d7b48f0bff4648f46180cd`.
- STATEMENT.md S0001 and AUDIT_CHECKLIST.md through r7, at the exact hashes recorded in the adjacent input manifest.
- The six adjacent premise copies at the exact authorized hashes recorded there.

**S0001 exact-target completion: NOT ESTABLISHED.** This candidate neither proves nor refutes V_2=7/20. Its own upper-bound expression remains strictly above 7/20, and it supplies no lower-bound witness. That is an explicitly declared limit of the candidate, not a defect in its narrower contract. There is no promotion, source replay, independent reconstruction, comparison with another reconstruction, or different-model-family certification in this report.

This was a fresh, isolated hostile reading. Only the ten authorized campaign files were opened. No mathematical code, numerical search, web access, delegation, directory listing, other audit, author report, production brief, addendum, provenance note, route, ledger, or history was inspected. The proof itself mentions unexposed historical guidance; those mentions were not treated as premises or evidence. Full input and exposure accounting is in HOSTILE_INPUT_MANIFEST_v1.md.

## 1. Premise interfaces and dependency discipline

The following are the exact used interfaces, not newly verified source theorems:

1. ODI001: the total number T_d of rank-three subspaces; deterministic N(A)<=B_d(tau(A)), N(A)<=C_d tau(A), and 0<=tau<=k_d. Its lambda bounds and boundary values agree with the new definitions.
2. QJD: for every bit assignment in the stated loopless labelled multigraph model, R>=ceil(sqrt(tau)). Only this pointwise conclusion is needed; the weaker expectation conclusion is not silently substituted for HRP.
3. R3S: the odd-relation probability is at least 3/16 for any seven-edge actual graph with the original independent vertex bits. Only its lower bound is used, not simultaneous sharpness or an equality description.
4. HRP: in each dimension d>=5 the full actual graph has odd-relation probability at least 1/2. Its sharpness claim and underlying proofs are not used.
5. PMT: every complete partition is dominated by a separated partition; and V_2<=P_d for the entire deterministic measurable infinite-strategy class. Its parameterized recurrence is not needed for the new decrement.
6. UB006: P_4<=57/160, the all-partition beta recurrence, and the stated alpha closed form for k>=15. The closed form is used only at k=15,31,63,127.

The P_d here is exactly the all-partition B_d of PMT and UB006, not the count envelope B_d(j). The models, factor 2q_d, original class-bit law, and inclusion of the zero row match literally. The baseline's unverified background numerical bounds are not used as independent facts.

Visible dependency flow is acyclic: ODI001 plus elementary finite arguments produce the count chord; QJD/R3S/HRP produce its expectation; an explicit partition identity plus PMT separation produce gamma; UB006 supplies the independent beta recurrence and base; PMT transfers the resulting bounds to the infinite game. Reusing HRP, QJD, and PMT both directly and through UB006 introduces shared dependence, not circularity or independent corroboration. No new conclusion is assumed to establish a premise. Nothing from the unexposed root note or W9 is necessary for any inference checked below.

This does not recertify unexposed premise proofs or their full internal dependency graphs. In particular UB006's E4 use remains restricted to its admitted all-separated upper conclusion, and all archival, computational, reconstruction, retraction, and dependent-review limitations remain attached. The promoted-treatment authorization for the six statements does not erase their preserved historical headers or create inherited clearance for this new candidate.

## 2. All-dimension coefficient definitions and pointwise outputs

### 2.1 Nonempty minimum and strict signs: PASS

For d>=5, s=2^(d-3)>=4, q=8s-1, k=4s-1, C=s(2s-1), and

T=(8s-1)(4s-1)(2s-1)/21,
T/C=(32s^2-12s+1)/(21s).

Thus T>8C/3 because 32s^2-68s+1=s(32s-68)+1>0. This proves T>2C>0 in every allowed dimension, not just in tested dimensions.

Take A=V_d minus {0}. Every rank-three U contains a binary line, so N(A)=T, while tau(A)=k. ODI001 gives T<=B_d(k)<=T. Hence B_d(k)=T>C and K_d is nonempty. This deterministic A need not be a likely graph outcome; the invoked premise is deterministic for all A.

Lambda(1)=0 gives B_d(1)=C, excluding j=1 from K_d. Every remaining numerator is strictly positive and every included denominator is strictly positive. The minimum is over a nonempty finite set, so a_d exists and is positive.

At j=4, lambda(4)=1 and

B_d(4)=min(T,4C-4s-1)>2C,

since (4C-4s-1)-2C=4s^2-6s-1>0. Therefore j=4 belongs to K_d and a_d<=1/(B_d(4)-C)<1/C. It follows that 0<b_d=1-a_d C<1, D_d>0, and gamma_d>0. All denominators are positive. There is no attainment or uniqueness assumption beyond an ordinary finite minimum.

### 2.2 Universal chord and envelope: PASS

For arbitrary A, choose any minimizing hyperplane and set j=tau(A). ODI001 gives j in {0,...,k} and N<=B_d(j). All three cases are covered:

- j=0: N<=Cj=0, hence N=I=0, while every permitted R_0 is nonnegative.
- j>0 and B_d(j)<=C: a_d B_d(j)+b_d<=1<=ceil(sqrt(j)).
- j>0 and B_d(j)>C: j belongs to K_d, whose defining minimum gives a_d(B_d(j)-C)<=ceil(sqrt(j))-1.

These establish both R_0>=a_d N+b_d I for every real R_0 above the stated threshold and a_d B_d(j)+b_d<=ceil(sqrt(j)) for every integer 1<=j<=k. The latter covers even j that are not realized as a particular tau; no realizability premise is needed. Minimizing-hyperplane ties are harmless because only its minimal cardinality enters.

The auxiliary identity I(A)=1[an odd relation exists] is also correct. Tau=0 supplies a functional equal to one on A, excluding odd zero sums. Conversely absence of odd relations makes the parity of a representation well defined on span(A); it is linear, has value one on A, and for nonempty A extends to a nonzero ambient functional. The empty set is handled separately by any nonzero functional. No choice of stopping time or random independence is embedded in this deterministic argument.

## 3. Original graph-bit law and all-partition bridge

### 3.1 Expected count and expected defect: PASS

For each rank-three U the seven retained labelled edge objects still have distinct endpoints individually, and the same actual original vertices with the same independent fair bits. Parallel edges, isolated vertices, disconnected components, and unused original vertices are explicitly allowed by R3S. A linear label isomorphism preserves distinctness, sums, and odd cardinality. Thus each local odd event has probability at least 3/16 under the original common law. Linearity of a finite sum gives E N>=3T/16; independence among different U events is neither true in general nor needed.

HRP applies to the full graph for every d>=5. Its event is exactly I=1 by the deterministic identity above, giving E I>=1/2. QJD applies pointwise with the identical coefficients, fixed orientations, and full evaluation-row domain. Since both a_d and b_d are positive, taking expectations yields E R>=3a_d T_d/16+b_d/2=D_d.

This reasoning survives the extreme dependence of all edges sharing one endpoint pair; it never replaces vertex-induced activity by independent edge bits. Arbitrary orientations affect coefficients but not the applicability of QJD or the two odd-event probability statements. No common extremizer for these separate inequalities is asserted.

### 3.2 Exact graph-to-partition identity: PASS

For a separated complete partition, its actual classes are the graph vertices and each label joins its two distinct classes. Cross-label identification gives permitted shared vertices or parallel edges, not independent copies. The class bits are precisely the graph's vertex bits.

The identity T_pi(x,E)=M(E)+F_E(x) is exact for b=a dot x equal to either 0 or 1, with E M=q/2. Global complementation of all actual class bits is measure preserving and sends F to -F. Hence E max F=-E min F, giving

A_d(pi)=q/2+(1/2) E range(F).

The factor 1/2 is essential and correct. The proof does not claim that a signed equation-violation minimum is complement invariant. It uses the correct maximum/minimum correspondence, so the r7 complement safeguard is satisfied.

Restricting a partition to a hyperplane removes empty intersections and keeps one bit per distinct remaining original class. Two disjoint nonempty original classes do not become equal merely by restriction. Their inherited bits remain independent and fair; no conditioning, splitting into fresh bits, or merging occurs.

The row correspondence is valid even when the ambient dot product restricted to H is degenerate: the map V_d to H* is surjective with a one-dimensional kernel. All lower-dimensional functional rows occur, each twice, including zero. No orthonormal or dot-product-preserving basis of H is assumed. Therefore

A_(d-1)(pi_H)=k/2+(1/2) E range(F_H).

There are q distinct hyperplanes and each nonzero label belongs to k of them. The constant terms cancel exactly, leaving

sum_H A_(d-1)(pi_H)-k A_d(pi)=(1/2) E R.

Bounding each summand by 2k P_(d-1) and dividing by 2qk produces gamma_d=D_d/(4qk), with no missing multiplicity or normalization factor. The inequality is uniform over separated partitions. PMT's actual separation domination then extends it to P_d over all complete partitions, including within-label identifications. It does not assert that arbitrary loop-containing graphs have the separated graph's law.

### 3.3 Recurrences and finite bounds: PASS

The newly proved P_d<=P_(d-1)-gamma_d and the admitted UB006 beta recurrence have the same left side and the same P_(d-1). Taking the larger decrement gives c_d=max(beta_d,gamma_d). With the admitted all-partition P_4<=57/160, ordinary finite induction proves

P_D<=57/160-sum_(d=5)^D c_d

for every integer D>=5. No maximizing partition is chosen and no supremum is presumed attained. All partition maxima and expectations are finite.

## 4. Uniform summability and the full infinite strategy class

### 4.1 Coefficient upper bound and convergence: PASS

The envelope at k, where B_d(k)=T, gives a_d T+b_d<=ceil(sqrt(k)). Nonnegative coefficients and 3/16,1/2<=1 imply D_d<=ceil(sqrt(k)).

For beta, 0<alpha_k<=1 follows from its finite minimum and j=2, while alpha_k(k-1)<=ceil(sqrt(k))-1 follows from j=k. With mu=3q/112, q=2k+1 gives mu<=k because 3<=106k. Consequently

0<alpha_k mu+(1-alpha_k)/2
<=alpha_k k+(1-alpha_k)
<=ceil(sqrt(k)).

Both gamma and beta, hence c, satisfy the asserted positive upper bound ceil(sqrt(k))/(4qk).

For odd d=2m+1, k=2^(2m)-1 lies strictly between (2^m-1)^2 and (2^m)^2, so its square-root ceiling is 2^m. For even d=2m, the ceiling is at most 2^m. Thus the numerator is at most 2^floor(d/2). The uniform denominator estimates q>=(31/32)2^d and k>=(15/16)2^(d-1) are valid for all d>=5 and give

c_d<=(256/465)2^(floor(d/2)-2d).

The bounds at dimensions five and six are 1/465 and 1/930; their sum is 1/310. Each two-dimension shift multiplies the bound by 1/8. The paired geometric sum is therefore (1/310)(8/7)=4/1085. The strict comparison with 1/160 is exactly 640<1085. This establishes convergence without numerical extrapolation. Beta and gamma are nonnegative and dominated by c, so their series converge as well.

### 4.2 Infinite model, null sets, and nonattainment: PASS

PMT's admitted V_2<=P_D already quantifies over every deterministic measurable pair with arbitrary coordinate dependence and unbounded output range on the full product space. The new proof does not reduce that class or introduce a finite-prefix approximation. For every D the same real number V_2 is bounded by the finite c-sum expression; ordinary convergence of these numerical expressions then bounds V_2 by U_new,infinity. No exchange of a supremum and a limit and no strategy-dependent exceptional-set argument is required.

Changing f or g on a null set changes the winning event only when the corresponding observed input lies in that null set, a product-probability-zero event. No everywhere-defined witness is constructed or required for this upper-bound theorem. The supremum need not be attained.

The tail bound gives U_new,infinity>=57/160-4/1085>57/160-1/160=7/20. This lower bound is for the numerical upper-bound expression only; it is not a lower bound on the actual V_2. The proof makes this distinction correctly.

## 5. Exact constants, bands, and strict comparisons

All arithmetic below was checked symbolically by reading and hand reasoning; no mathematical execution or search was used.

### 5.1 Dimension five: PASS

q=31, k=15, C=28, T=155. The first four envelopes are 28,52,79,95, and every B_5(j)<=155. The proposed chord (B_5(j)+39)/67 is at most 1 at j=1, at most 2 for j=2,3,4, and at most 194/67<3 for every j>=5. This covers the entire declared domain 1<=j<=15, including all later square-root bands.

It gives a_5>=1/67; j=4 in fact gives equality. Since 3T/16-C/2>0, substitution is in the correct direction:

D_5>=(465/16+312/16)/67=777/1072,
gamma_5>=777/(1072*1860)=259/664640.

The normalizer 1860 is exactly 4*31*15.

### 5.2 Dimension six: PASS

q=63, k=31, C=120, T=1395. The first four envelopes are 120,232,351,447. Lambda(j)<=binom(j,2)/3 gives B_6(j)<=120j-3 binom(j,2) on the declared domain. For 5<=j<=8 its largest bound is 876 at j=8 because each increment is 120-3j>0. At j=9, the correct exceptional lambda(9)=11 gives 957. Hence the entire band 5<=j<=9 is bounded by 957, and all remaining B values by 1395.

The chord (B_6(j)+305)/425 is 1 at j=1, at most 752/425<2 for j=2,3,4, at most 1262/425<3 for j=5,...,9, and at most 4 for every j>=10. This includes j=16 and all j with square-root ceiling 5 or 6; no omitted quantization boundary remains. The empty case is separately zero.

Thus a_6>=1/425, and the positive objective slope gives

D_6>=(4185+2440)/(16*425)=6625/6800=265/272,
gamma_6>=265/(272*7812)=265/2124864.

The normalizer 7812 is exactly 4*63*31. Section 9's phrase 'for every integer j' is read on B_6's explicitly declared domain 0<=j<=31; no output extends B_6 to undefined integer arguments.

### 5.3 Old coefficients and strict improvement: PASS

UB006's closed form is applicable at all four k values used. It gives

alpha_15=3/14, alpha_31=1/6, alpha_63=7/62, alpha_127=1/12.

The first two old numerators are 895/1568 and 67/96. The proof's strict cross-products are correct:

777*1568=1218336>959440=895*1072,
265*96=25440>18224=67*272.

After division by the common positive dimensional normalizers these show that the displayed lower bounds for gamma_5 and gamma_6 already strictly exceed beta_5 and beta_6. Thus c_d>=beta_d for all d and strictness holds at both specified dimensions. Convergence makes the strict full-series comparison legitimate; it does not rely on comparing two unevaluated divergent series.

The exact normalized losses checked are

beta_5=179/583296,
beta_6=67/749952,
beta_7=821/31747968,
beta_8=1381/174101760.

For dimension seven the numerator is 5747/6944=821/992 and 4qk=32004. For dimension eight the numerator is 1381/1344 and 4qk=129540. Their products are exactly the denominators displayed above. The new first-two loss reductions are 777/1993920=259/664640 and 265/2124864. No rounding enters any comparison.

### 5.4 Finite rational corollary and all final chains: PASS

The recurrence at D=8 subtracts the actual c_5,...,c_8, which dominate respectively the two new lower losses and beta_7,beta_8. Therefore P_8<=U_8,new; equality between that rational expression and the actual c-series truncation is not assumed.

Every c_d is positive. In particular the convergent tail from d=9 is strictly positive. Consequently

U_new,infinity < 57/160-sum_(d=5)^8 c_d <= U_8,new.

The exact dimension-five and dimension-six strict comparisons, with identical dimension-seven and dimension-eight rational terms, give U_8,new<U_8,UB006. Termwise dominance with strictness at dimension five already gives U_new,infinity<U_UB006,infinity. Combining these facts with PMT and the verified tail bound proves every final chain and inequality in the contract for every permitted f,g.

## 6. Complete r7 checklist disposition

The following are this review's dispositions, not edits to the append-only campaign checklist and not assertions that unperformed campaign gates have passed.

- AC-001: Conventions match S0001 exactly. External authoritative-source verification was not performed; the recorded source blob remains the baseline's supplied provenance.
- AC-002: Exact frozen target V_2=7/20 is preserved. No replacement target was adopted.
- AC-003: Other baseline/protocol freeze history was outside this authorized read set and is not certified here.
- AC-004: Exact-target completeness is not established. Neither the required 7/20 universal upper bound nor a lower-bound witness is supplied.
- AC-005: Satisfied as a scope safeguard. The theorem expressly identifies itself as a stronger upper bound short of completion; no finite result or reduction is substituted for S0001.
- AC-006: No separate campaign leakage gate was performed or inherited. This auditor's own exposures are fully limited and recorded; author-process assertions in the proof are not independently certified.
- AC-007: This exact-version hostile audit is completed with the conditional PASS specified above.
- AC-008: No independent reconstruction was performed or inspected. The proof author's sections titled 'Internal reconstruction' do not count as this separate gate.
- AC-009: The contract was compared with its proof and S0001. Comparison against an independent reconstruction remains unperformed.
- AC-010: No promotion decision is made and no promotion evidence beyond this audit is claimed.
- AC-011: Fresh-context isolation is recorded. No different-model-family audit is claimed; no verified different-family identity was supplied. Same-family review must not be represented as different-family review.
- AC-012: Historical-source scope is preserved. The exact rank-four upper conclusion is inherited only through admitted UB006; no historical ledger is imported as proof of the infinite-game conjecture.
- AC-013: This report records an exact-version audit result only. It neither changes the candidate's promotion status nor erases historical or inherited limitations.
- AC-014: Actual token classes and output rows are preserved. Hyperplane rows are checked through V_d to H* with multiplicity two, rather than assuming that ambient and lower-dimensional coordinates coincide.
- AC-015: No first-level operator objective, entrywise/transpose replacement, or infinite coefficient rearrangement is used. The only infinite operation is a proved convergent nonnegative numerical series.
- AC-016: No selected-index construction, stopping-time argument, or unproved freshness assertion occurs. The full measurable strategy interface is the exact admitted PMT conclusion; null-set invariance is valid.
- AC-017: No antipodal-collision or higher-odd energy stability inequality is invoked. The proof counts actual odd relations and uses QJD's stated pointwise defect interface.
- AC-018: All-dimension claims have symbolic uniform proofs. Finite minima are definitions; no optimizer output, finite test, or witness computation establishes the general result.
- AC-019: The upper-bound expression being greater than 7/20 is not reported as a game-value counterexample. No actual winning-probability witness or conjecture refutation is asserted.
- AC-020: The only new probabilistic symmetry is global complementation of all actual independent class bits; the proof explicitly checks its joint action F to -F. Linear relabelling preserves the exact odd-event constraints.
- AC-021: All partition and polynomial optimizations include the zero functional row. Unrestricted coordinate choices and unused-coordinate issues are covered by the admitted full PMT transfer, not by a newly restricted finite score maximization.
- AC-022: No conditioning of output colors is used. Restrictions keep actual original class bits and their unchanged joint marginal law. Complete-to-separated domination is used as a theorem rather than as an invalid conditioning identity.
- AC-023: No equality-selector or support-changing perturbation is used. Arbitrary complete partitions and unrestricted measurable strategies remain within the declared upper-bound domains.
- AC-024: The proof builds an actual graph from actual partition classes. There is no convexified, signed-field, or incompatible multi-action object claimed to be a realizable policy. Relaxed envelopes are used only in the valid upper-bound direction.
- AC-025: No computational symmetry quotient is performed. Every employed relabelling or complement action preserves the exact quantity needed, with maximum/minimum correspondence stated explicitly.
- AC-026: No centroid-matrix transfer or inference from scalar invariance to matrix regularity occurs. The scalar partition identity is exact, its factor 1/2 and final factor 4qk are checked, and infinite/nonattainment limits are handled separately.
- AC-027: No free-coordinate root sum or false zero-centering premise is invoked. M is retained in T=M+F and removed only using its explicitly calculated expectation q/2. The range identity does not require unproved coarse-root centering.
- AC-028: Complementation flips F and exchanges its maximum with the negative minimum. The proof uses this exact law and the resulting averaging factor, not cut-set invariance to infer an oriented violation minimum. There is no statewise loss table or balanced-cut quotient needing an omitted partner state.

## 7. Final limits of the decision

No repair is required for the mathematical outputs of this exact contract and proof under the authorized premise treatment. This PASS is conditional on those admitted statements, not a fresh certification of their hidden sources, archived computations, or dependency history. Statements in the proof about how its author worked or what unexposed historical notes said were not independently verified and play no part in the mathematical PASS.

The independent reconstruction, separate leakage gate, subsequent comparison, and any promotion remain separate work. The original exact-target gap remains unchanged: V_2<=7/20 and an explicit value-at-least-7/20 witness are not delivered by this candidate.
