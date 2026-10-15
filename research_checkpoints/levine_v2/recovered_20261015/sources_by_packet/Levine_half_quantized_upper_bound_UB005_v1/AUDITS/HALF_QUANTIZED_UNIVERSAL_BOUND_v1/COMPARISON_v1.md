# Half-quantized universal bound: comparison v1

Date: 2026-10-07 UTC.

## Exact verdict

**PASS**, conditional on the six expressly admitted premise statements and their authorized inherited dependency closures, under PROTOCOL_AMENDMENT_EQUIVALENCE_v1.md.

This verdict compares exactly:

- Candidate PROOF_v1.md, SHA-256 `263ef23e4d3e9fdea5760c4e7a2b72f5eea23921f76026260eca12fa40858b39`.
- CONTRACT_v1.md, SHA-256 `bc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669`.
- BRIEF_v1.md, SHA-256 `0797bf02fda1794f2195d0fab4b2cac25352712e554b4640f8fe2f9c4148f68b`.
- RECONSTRUCTION_v1.md, SHA-256 `1ed9c1e3c6efd4072a8dc492103502df064de813ba4c38659d2ca251302080f0`.
- Amendment, SHA-256 `bdc20a8d0c1ea5112d1f1ec3e86ddc2ced2281f13ef4724925a5a1523c59a441`.

All fourteen input hashes and the complete exposure boundary are in COMPARISON_INPUT_MANIFEST_v1.md. No other versions are covered. The reconstruction independently establishes every contracted output. Both arguments use the same central actual-partition restriction and half-probability quantized-defect mechanism. Their final deductions differ genuinely and are adjudicated explicitly in Section 5; they are not silently identified.

This is a comparison gate only, not promotion, an audit of inherited premises, a verdict on unseen gates, or completion of the frozen conjecture. It does not group this packet with any other candidate; no other candidate argument was available or inspected.

## 1. Statement, hypotheses, quantifiers, and objects

The following mapping is exhaustive for the theorem's operative assumptions and objects.

1. **Finite spaces and dimensions.** Contract and reconstruction Section 1 use V_d=F_2^d, q_d=2^d-1 and J_d=(V_d minus {0}) times F_2 for every integer d>=1, exactly as the candidate. The finite conclusions concern d=4,5,6,7. The candidate's derived half-probability transfer is used at d>=5; reconstruction derives the restriction formula at d>=4 and applies its half-probability bound only at d>=5, including d=8. This harmless extension of an elementary identity does not apply HRP below its threshold.
2. **Partitions.** Both quantify over every complete partition of all 2q_d tokens into nonempty actual classes, including nonseparated partitions, arbitrary sizes and cross-label identifications. Neither silently replaces the all-partition supremum by a special family: both invoke the identical admitted PMT domination to reduce to separated partitions and then take the supremum. No maximizer is required.
3. **Probability law.** Each distinct actual class gets one independent fair {0,1} bit, reused at every occurrence. Both proofs preserve this law, including after restriction to surviving classes. Neither asserts edge-activation independence or splits a surviving class into independently sampled parts.
4. **Rows and normalization.** T_pi(x,E)=sum_a E_[a,a dot x], A_d=E max_x T_pi, and B_d=sup_pi A_d/(2q_d) agree exactly. Every x, including zero, is included. The denominator is 2q_d, not q_d. Restricted ambient rows exhaust all functionals of the hyperplane; repeated rows do not alter extrema.
5. **Actual graph.** Candidate Section 3 and reconstruction Section 3 take vertices to be actual classes and edge object a to join [a,0] to [a,1], in that orientation. Separation gives distinct endpoints. There are exactly q_d distinguishable edges bijectively labelled by the nonzero vectors. Parallel edges, disconnected components and identifications remain allowed. Retaining all original vertices, including newly isolated ones, in local restrictions is permitted by the premises.
6. **Fourier objects.** Both define c_a=(E_[a,0]-E_[a,1])/2, F=sum_a c_a(-1)^(a dot x), and C=(1/2)sum_a(E_[a,0]+E_[a,1]). Their pointwise identity T=C+F, complement symmetry and E C=q/2 yield exactly A_d=q/2+(1/2)E range(F). R=sum_H range(F_H)-k range(F), k=2^(d-1)-1, is exactly QJD's R, with every range over the full ambient row set.
7. **Restrictions.** H ranges over every distinct linear hyperplane, of which there are q_d; each has k nonzero labels. pi_H is obtained by intersection and deletion of empty classes, not random resampling. Its rows are identified through a linear basis isomorphism and extension of functionals. The candidate's pi_H and reconstruction's A_H are the same restricted partition quantity.
8. **Active labels and deletion statistic.** Both use A={a: endpoint bits differ} and tau=min_(t!=0)|A intersect t-perp|. In candidate Section 4 the symbol O(A) denotes existence of an odd-cardinality zero-sum subset, including the convention that the empty active set fails it. Reconstruction Section 4 uses precisely this event. Both use the original joint law and all nonzero t. No common witness for distinct three-dimensional subspaces is required.
9. **Quantization.** Both use alpha_k=min_(2<=j<=k)(ceil(sqrt(j))-1)/(j-1), QJD's pointwise chord, and 0<=alpha_k<=1. The expectation combination has identical nonnegative coefficients. No rounding surrogate replaces the ceiling in the three required finite improvements.
10. **Infinite game.** The contract, candidate Section 6 and reconstruction Sections 1 and 6 match frozen S0001: independent infinite fair sign sequences on the product sigma-algebra, deterministic measurable f,g into discrete N, event X_f(Y)=Y_g(X)=1, and supremum over all such pairs. Dependence on all coordinates, unbounded ranges, nonattainment, and null-set invariance are preserved. Each uses the expressly admitted PMT full-game bridge; neither infers an unproved finite-prefix approximation.

The user-supplied background bounds in STATEMENT.md do not replace any proof obligation. The candidate and reconstruction assert a partial universal upper bound, not the frozen equality V_2=7/20. Neither supplies a lower witness or exact-target solution; neither claims one.

## 2. Exact admitted dependencies and their roles

Both have the same authorized six-statement admission boundary. Differences in which ancillary conclusions are used do not create a new premise.

- **E4, adjacent statement v1.** Only its universal all-separated thirty-token upper conclusion 171/16 is used. Both explicitly flip the token bit to align E4's L_(a,b)=a dot x+b with selection of [a,a dot x]. Candidate uses 1+b and reconstruction 1-b; these are identical in F_2. This relabeling preserves every actual class and the class-bit law. PMT, not an excluded nonseparated E4 assertion, extends the result to all partitions. The inherited D-CATALOG, D-SEEDS, D-LOW, D-COMP, D-SHARP and D-LOW graph closure remains admitted and unopened. No D-NONSEP, D-ATTAIN or D-MATRIX is introduced.
- **PMT, adjacent statement v1.** Both use complete-to-separated domination and the same all-partition quantities. Candidate Section 6 uses the infinite-tail conclusion with r=3, p=3/16, s=7 and its proved B_7 base. Reconstruction Section 6 instead uses the universal game bridge V_2<=B_8. Both are conclusions of this exact admitted statement. The weighted-range and arbitrary-law interfaces described inside PMT remain inherited, not independently imported stronger theorems. The final-use difference is addressed below.
- **QJD, adjacent statement v1.** Both use the pointwise quantized chord on exactly the required oriented loopless labelled multigraph, with d>=5 ensuring d>=4. Neither uses its older expectation bound with probability 3/8 as though it contained 1/2. Candidate derives alpha_15 and alpha_31 directly; reconstruction uses those two values explicitly present in this same admitted statement. Both derive alpha_63 by ceiling blocks. Reconstruction additionally proves a lower bound on alpha_127; this is not admitted without proof. QJD's other ancillary outputs are unnecessary.
- **R3S, adjacent statement v1.** Both use only P(O)>=3/16 for every seven-edge loopless graph with the specified rank-three bijection and vertex-bit law. Its E tau conclusion and sharpness witness are not needed. Candidate also uses precisely this probability conclusion to establish PMT's L(3,3/16).
- **SDA, adjacent statement v1.** Both apply the arbitrary-law statement with r=3, p=3/16 to the active random subset, after checking every three-dimensional U by R3S. Thus E tau>=3q/112. Membership measurability follows from the finite vertex-bit space. No additional independence, uniformity of the random subset, coefficient assumption or shared odd subset is imposed.
- **HRP, adjacent statement v2.** Both apply only its P(O)>=1/2 conclusion for all d>=5, with q distinct labelled edge objects, unequal endpoints and the original independent fair vertex bits. The exact-sharpness existence conclusion is unused. The statement's R4C001/CDP001 admission closure is inherited without opening those sources; neither proof assumes an equality classification or a game conclusion from HRP.

The copied historical status words do not independently confer current verification. The task expressly admits these six statements and inherited closures. The E4 archival and historical-computation limitations, absence of a new outside-family review, and dependency-review implications remain in force. The same caveat applies to all other inherited premises. No source proof was read or reverified in this comparison.

## 3. Reconstruction correctness and matched central mechanism

### Base and restriction identity

The token flip in Section 2 of each argument is pointwise correct: the selected E4 token has b=1+a dot x, whose flipped class is [a,a dot x]. Thus separated A_4<=171/16 and all-partition B_4<=171/(16*30)=57/160.

For restrictions, full-bit complementation sends F to -F while preserving the law. Finite maxima justify all expectations without a limiting argument. Restricting to a hyperplane leaves one bit per surviving original class, and extension of functionals proves the row identification. The candidate records

E R=2(sum_H A_(d-1)(pi_H)-k A_d(pi)).

The reconstruction obtains the same consequence by bounding each E range(F_H) first. Substituting A_H=k/2+(1/2)E range(F_H) and A_d=q/2+(1/2)E range(F) gives exactly the candidate identity: the qk constant terms cancel. Thus both establish, for each separated pi,

A_d(pi)/(2q)<=B_(d-1)-E R/(4qk).

These are genuinely equivalent algebraic reorganizations of the same intermediate fact, not different transfer mechanisms.

### Joint-law improvement

Candidate Section 4 proves the full equivalence O(A) iff tau(A)>0. Its converse is valid: parity of expressions in the generators is well-defined when all zero-sum subsets have even cardinality; the resulting linear functional extends, is nonzero for nonempty A, and gives a disjoint hyperplane. The empty case is handled separately.

Reconstruction needs and proves only O(A) implies tau(A)>0: an odd zero-sum subset cannot have dot product 1 with every member against any fixed t. This is exactly the forward half used by the candidate to infer P(tau>0)>=1/2 from HRP. The unused converse is ancillary, not a bypass of the operative step.

Both restrict the graph to each rank-three subspace under the same vertex law, apply R3S and SDA, and combine E tau>=3q/112 with P(tau>0)>=1/2 in QJD's pointwise chord. Both therefore derive, uniformly over actual separated partitions and every d>=5,

E R>=alpha_k(3q/112)+(1-alpha_k)/2.

This is the central mechanism: the half-probability improvement enters the quantized chord, and the exact restriction identity converts the resulting defect into a universal all-partition decrement. The reconstruction reproduces this mechanism, rather than replacing it with an unrelated numerical bound or treating proposed intermediate constants as admissions.

## 4. Required outputs and arithmetic

The proof and reconstruction have exactly matching required outputs:

- B_4<=57/160, by the admitted separated base and the proved convention alignment.
- B_5<=57/160-179/583296.
- B_6<=57/160-179/583296-67/749952.
- B_7<=57/160-179/583296-67/749952-821/31747968.
- Every permitted f,g satisfies v(f,g)<=V_2<=57/160-179/583296-67/749952-821/31747968-9/1605632.

Direct analytic checks of the finite arithmetic give:

- k=15: alpha=3/14, E R>=895/1568, 4qk=1860, decrement 179/583296.
- k=31: alpha=1/6, E R>=67/96, 4qk=7812, decrement 67/749952.
- k=63: complete ceiling blocks have minimum 1/8, while the last block has minimum 7/62<1/8. Thus alpha=7/62, E R>=5747/6944=821/992, 4qk=32004, decrement 821/31747968.

The candidate's block computations for alpha_15 and alpha_31 also agree with the values imported by the reconstruction. All divisions are by positive numbers. Each expectation lower bound is uniform in pi, so PMT separation followed by the supremum proves the all-partition bounds without attainment. These calculations were checked by reasoning, not mathematical execution.

## 5. Explicit adjudication of the different final deduction

The final deductions are **not identical auxiliary statements and are not asserted to be logically equivalent**.

### Candidate's closing argument

Let M be its displayed B_7 upper bound. R3S establishes exactly PMT's universal hypothesis L(3,3/16), including parallel edges and the original vertex-bit law. With r=3, p=3/16 and s=7, every PMT tail hypothesis holds, so

V_2<=M-(3/448)sum_(n=7)^infinity(2^n-1)^(-3/2).

Its series estimate is correct: the first two denominators are respectively less than 1536 and 4096, giving a sum greater than 11/12288. The comparison 11/12288>3/3584 reduces to 77>72. Hence the additional decrement is at least (3/448)(3/3584)=9/1605632. This author step is fully checked here despite not being reproduced by the reconstruction. Series convergence and full-game transfer are explicitly admitted in PMT, not newly assumed.

### Reconstruction's closing argument

Reconstruction Section 6 applies the already established uniform half-quantized defect mechanism once more at d=8. Its new bound is proved: for 2<=j<=127,

(ceil(sqrt(j))-1)/(j-1)>=1/(sqrt(j)+1)>1/16,

since j<=127<225. Thus alpha_127>=1/16. The multiplier 3q/112-1/2=709/112 is positive, so the substitution has the correct direction and gives E R>=1605/1792. The same transfer identity gives

B_8<=B_7-1605/(1792*4*255*127)
     =B_7-107/(1024*7*17*127).

The comparison of this decrement with 9/1605632 reduces to 107*32*7>9*17*127, namely 23968>19431. Finally PMT's expressly universal V_2<=B_8 implies the required final output. This is a valid additional finite instance, with no tail theorem, hidden asymptotic claim or finite-prefix assumption.

### Mechanism verdict for this difference

**The difference does not cause FAIL under the specified central-mechanism standard.** It is a different sufficient closing certificate for the last rational decrement, not a different central argument for the contracted bound. Both reproduce the same new uniform defect inequality, the same actual-class restriction transfer, and the exact three required finite decrements. The reconstruction's additional step is a further instance of that very mechanism. Its full-game endpoint and the author's tail endpoint are both express conclusions of the same admitted PMT, with their hypotheses checked separately.

This decision does not use the amendment to declare any two proofs of the same final number equivalent. The decisive evidence is the identical operative intermediate inequality, probability law, transfer identity and finite outputs. The final auxiliary claims themselves remain different. No disputed or unproved author step has been excused because of the alternate route: the author's tail parameters, local graph hypothesis, series comparison and normalization are all independently checked above. Likewise, the reconstruction's extra dimension-eight estimate has its own complete derivation. The stronger auxiliary finite certificate is not added to the contracted theorem or assigned a separate promotion.

## 6. Limits of this verdict

No mathematical mismatch, missing operative hypothesis, unsupported admission or central-mechanism substitution was found in these exact bytes. This is a conditional PASS of correspondence and correctness for the specified theorem, with the explicit final-deduction distinction preserved. It neither validates the provenance claims in unopened historical records nor supplies other gates. The exact target V_2=7/20 remains unresolved by this packet: its missing lower witness and sharp upper-bound resolution are acknowledged limitations, not silently satisfied obligations.
