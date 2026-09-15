# Hostile audit — `ALL-LOW-CONNECTED-001` version 3

Record: `HOSTILE_v1.md`. Verdict: **PASS for the exact candidate and the six supplied promoted premises**. This audit found no mathematical failure, missing case, or unsupported application in `CANDIDATE_PROOF_v3.md`. The audited theorem remains **candidate** pending the rest of its verification cadence. This record neither promotes the theorem nor asserts the full fixed campaign target.

The audit is bound to `STATEMENT.md` revision `S-0001`, `AUDIT_CHECKLIST.md` revision `AC-0009`, and the exact candidate, contract, and promoted-dependency bundle identified below and in `HOSTILE_INPUT_MANIFEST_v1.md`. The reconstruction brief, earlier candidate versions, earlier verdicts, dependency proofs, and all search material were excluded. No mathematical computation, web search, child agent, or additional mathematical source was used.

## Exact identity and audit boundary

- `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `AUDIT_CHECKLIST.md`, revision `AC-0009`, SHA256 `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200`.
- `CANDIDATES/ALL_LOW_CONNECTED_v3/CANDIDATE_PROOF_v3.md`, SHA256 `5343219f8747932e88a5572647c95d306d2bcf11d691aaa2dbdce1081b1ba718`.
- `CANDIDATES/ALL_LOW_CONNECTED_v3/CLAIM_CONTRACT_v3.md`, SHA256 `6a02b2fa85cd19aea4aa46e2f74eac36b37a1a0abc3e9522e3c5847a90fbc67b`.
- `CANDIDATES/ALL_LOW_CONNECTED_v3/PROMOTED_DEPENDENCIES_v3.md`, SHA256 `3f6367fcada4b6064d62962f72343baed939caa5532a8cc1d801abd5d55bafa4`.

All five hashes matched the assignment. All five files were read in full; the candidate was reread separately after its first display was truncated. Referenced files were not opened.

The exact claim is universal over partitions of the thirty labelled tokens that are all separated, have connected original class graph, and satisfy \(A(H_z)\leq5\) at every one of the fifteen actual restrictions. The conclusion is the single-partition inequality \(A_4(\pi)\leq171/16\). Disconnected partitions, local scores greater than \(5\), a matching equality partition, and the infinite-game conclusion are outside this contract. The proof expressly preserves that scope at its beginning and end. In particular, this audit does not replace “nonsharp” by “score at most \(5\)” in the fixed target.

The supplied exact dependency statements, labelled `D1` through `D6`, are accepted as **promoted** premises under the audit assignment. Their proofs and promotion provenance are outside the input bundle and were not re-audited. I checked that the candidate's summaries have the same mathematical scopes and constants as those exact statements, and checked every application below. No extra premise is silently supplied by a citation.

## Mathematical checks and attempted failure points

### Original objects and probability law

Section 2 uses exactly one vertex for every original nonempty class and exactly one edge for each nonzero frequency. Its two endpoints are the two original complementary token classes. All separation excludes loops; nonempty classes exclude isolated vertices. Parallel edges remain distinct edges with distinct frequency labels. Connectedness gives \(2\leq C\leq16\), since there are fifteen edges and a connected graph on \(C\) vertices requires at least \(C-1\) edges. The proof does not use this bound for a disconnected partition.

The actual restricted score agrees with the ambient-row expression in equation (2.2). Surviving names retain independent uniform original bits, and deleting other names only takes a marginal. Every linear functional on a frequency hyperplane extends to the ambient vector space; the nondegenerate ambient dot product realizes each extension. Thus the ambient sixteen rows induce all eight local functionals, each twice. The repetition does not affect a maximum. This verifies local scores even when many global classes disappear in a particular hyperplane and avoids assuming that a hyperplane's internal dot product is nondegenerate.

The edge form \(u_a\) is the sum of two different vertex coordinate forms. It is nonzero. Equality of two such forms is exactly equality of their unordered endpoint pairs, since the vertex coordinate forms are a basis and the field is binary. The kernel of the complete vertex-to-edge evaluation map consists of the two constant assignments because the graph is connected. Its rank is consequently \(q=C-1\). Identifying its coordinate-form span with \(W\), evaluation from the original bit space onto \(W^*\) is surjective with exactly two preimages at every dual state. This proves the uniform full dual law used later; pairwise independence alone is not substituted for it.

The bad event is always \(D_e\nsubseteq Q_z\) for every nonzero \(z\). The empty support is good, meaning it is excluded from this event. The versions of \(Q_z\) with frequency domain \(V\) and \(V\setminus\{0\}\) coincide because \(0\cdot z=0\). A frequency triangle cannot be contained in a \(Q_z\): its three dot products sum to zero, while three ones sum to one in \(\mathbb F_2\). Each \(Q_z\) has eight elements, so a support of size at least nine is bad. The latter observation is harmless and is not used as a substitute for the subsequent coverage.

### Paired incidence loss, including degenerate states

For a fixed nonzero frequency, its annihilator contains seven nonzero normals. Therefore the sum over all fifteen local score functions is exactly seven times the global score function. Evaluating all local maxima at one globally maximizing row gives \(\Delta(e)\geq0\), with the inequality in the correct direction.

At each frequency the complementary token functions sum to one as integer-valued functions. Complementing every original bit therefore gives the identities \(f_e+f_{1-e}=15\) and \(f_{H,e}+f_{H,1-e}=7\). Writing \(M_H,m_H,M,m\) for the local and global maxima and minima, respectively, yields

\[
\Delta(e)+\Delta(1-e)
=\sum_H(M_H-m_H)-7(M-m).
\]

The fifteen constant terms of size seven and the global term of size \(7\cdot15\) cancel exactly. There is no missing constant or extra factor from complement pairing.

The Fourier coefficient is \((e_{c(a,1)}-e_{c(a,0)})/2\). This follows directly from the integer formulas for the two token functions, \((1-\chi_a)/2\) and \((1+\chi_a)/2\). It is nonzero precisely on \(D_e\), with the actual endpoint orientation retained. Distinct ambient binary characters are orthogonal, so a nonempty support gives a nonconstant global function. The same ambient-character argument applies to a local function whose retained crossing support is nonempty. It does not require arbitrary signs to be independent.

For bad \(D_e\), nonconstancy ensures that a maximizing row and a minimizing row differ by a nonzero \(z\). Their local values agree in \(H_z\). Badness supplies a crossing frequency in \(H_z\); thus this local function is nonconstant. Its integer range is at least one. Every other local range is at least its difference between those same two rows, even if that difference is negative. Summing gives at least one unit above the total row difference \(7R_e\). Hence the proof has an actual quantified loss mechanism:

\[
\Delta(e)+\Delta(1-e)\geq\boldsymbol{1}_{\{D_e\text{ bad}\}}.
\]

No pairwise-intersection or global-compatibility assertion is needed. Complementation preserves the original uniform measure, so taking expectation gives \(2\mathbb E\Delta\geq p\). Combined with the fifteen separate assumptions \(A(H)\leq5\), this yields \(7A_4\leq75-p/2\). All local restrictions may be correlated: only linearity of expectation was used.

The all-zero and all-one original assignments have empty support, constant global and local functions, and zero paired loss. They are correctly outside the bad event. A one-crossing-frequency support is contained in some \(Q_z\), so no positive loss is demanded there either. More generally, a one-active-class assignment may have many crossing frequencies; if its support is bad, the same nonconstant-character and integer-range argument applies without any new independence assumption.

At \(p=3/8\), the right side is \(75-3/16=1197/16=7\cdot171/16\), so equality at the probability threshold suffices. Each global score maximum is an integer, and the original measure has \(2^C\) equally likely states. Consequently \(N_C=2^CA_4\) is an integer. The candidate correctly uses this original numerator, rather than claiming the same denominator from the cut rank alone.

### Dense graphs and exhaustive multiplicity split

For `D5`, the original graph is finite, connected and loopless, with fifteen bijectively frequency-labelled edges. Its original vertex bits, crossing forms, support, and bad event coincide exactly with the dependency's. The alternative \(m\leq13\) or \(C\leq6\) is exactly its numerical hypothesis. The dependency contains no hidden local-score, degree or multiplicity assumption. Thus its conclusion \(p\geq3/8\) applies throughout that entire domain.

Outside that domain, \(7\leq C\leq16\) and \(14\leq m\leq15\). For \(m=15\) every endpoint pair is unique, giving a simple graph. For \(m=14\), the sum of the nonnegative multiplicity excesses is one, so exactly one endpoint pair occurs twice and all others occur once. There is no unhandled triple edge or second doubled pair. High multiplicities and all smaller class counts have already fallen under `D5`.

### Conditional application of `D1`

Let \(a,b\) label the unique doubled endpoint pair and let its nonzero form be \(u\). These are distinct nonzero frequency labels. Their sum is a different nonzero frequency; its form \(t\) is nonzero and differs from \(u\), since only the two labels \(a,b\) carry \(u\). Over \(\mathbb F_2\), these two distinct nonzero forms are linearly independent. Under the original uniform law the event \(u=t=1\) has probability \(1/4\). It supplies exactly the crossing triangle \(\{a,b,a+b\}\).

Conditioning on \(u=0\) gives the uniform law on the annihilator of \(u\) in \(W^*\), canonically the full dual of \(W/\operatorname{span}\{u\}\). This branch has probability \(1/2\). The quotient has dimension \(q-1\); the original twofold fiber multiplicities are uniform on this branch too. This is conditioning the original law, not sampling fresh local bits.

Only the forms at \(a,b\) vanish in the quotient: a nonzero binary form lies in \(\operatorname{span}\{u\}\) only when it equals \(u\). The other thirteen forms are nonzero and span the quotient because the original fifteen span \(W\). Repetitions among quotient values are explicitly permitted by `D1`. Its domain is exactly \(V\setminus\{0,a,b\}\), and its random functional is exactly the just-established uniform quotient dual functional. An all-one triangle supplied there is an original crossing triangle on this branch.

The two bad-event contributions lie in disjoint branches, \(u=1\) and \(u=0\). Thus `D1` gives \(p\geq1/4+(1/2)(1/8)=5/16\) for \(q\geq6\), and \(p\geq1/4+(1/2)(7/32)=23/64\) for \(q\geq7\). Every required hypothesis and probability factor fits the exact promoted statement.

### Original-numerator rounding

I checked all three separate rounding exclusions. For \(C=7\), the first quotient bound gives \(7N_7\leq9580\); the consecutive relevant multiples are \(7\cdot1368=9576\) and \(7\cdot1369=9583\). Hence \(N_7\leq1368=128\cdot171/16\).

For \(C=8\), the stronger quotient bound gives \(7N_8\leq19154\); the consecutive multiples are \(7\cdot2736=19152\) and \(7\cdot2737=19159\). Hence \(N_8\leq2736=256\cdot171/16\).

For \(C=9\), it gives \(7N_9\leq38308\); the consecutive multiples are \(7\cdot5472=38304\) and \(7\cdot5473=38311\). Hence \(N_9\leq5472=512\cdot171/16\). In each case the next numerator is strictly excluded. The proof does not mistakenly compare either of these weaker probability bounds directly with \(3/8\).

### Simple graphs, remaining class counts, and dependency identities

For simple graphs on \(C\in\{7,8,9\}\), both `D2` and `D6` concern the same original connected simple fifteen-edge graph. Their clique statistic counts the same four-element original vertex subsets, once each, with all six pairs present. It is not an ordered-embedding count. `D6` requires no prior bound on that statistic, so the application is not circular. The label bijection and the independent original vertex-bit law are unchanged.

For \(C=7\), substituting \(K\leq9\) into \((41-K)/64\) gives \(p\geq1/2>3/8\). For \(C=8\), substituting \(K\leq6\) gives \(p\geq53/128>48/128\). For \(C=9\), substituting \(K\leq5\) gives \(p\geq110/256>96/256\). The expressions decrease with \(K\), so the inequality directions are correct.

For \(C=10\), the remaining original graph has exactly the connected loopless ten-vertex, fifteen-edge, at-least-fourteen-endpoint-pair hypotheses of `D3`; its labels and bit law are exactly those required. The lower bound \(201/512\) is greater than \(3/8=192/512\).

For \(11\leq C\leq16\), the original graph is loopless with no isolated vertices and incidence rank \(C-1\geq10\). It has the fifteen edges and at least fourteen endpoint pairs required in `D4`. Although that premise allows disconnected graphs, its connected subcase applies here with \(\kappa=1\). Its lower bound \(13/32\) is greater than \(3/8=12/32\).

These cases exhaust the entire contracted class-count and multiplicity domain. The only graph-space quotient occurs in the verified `D1` application, where no local-score hypothesis is invoked. At no point is a modified partition assumed to inherit local scores or sharpness. There is no target-equivalent unproved compatibility assertion, finite enumeration used as universal coverage, or dependence on an unpromoted intermediate result outside this candidate.

## All checklist dispositions — revision `AC-0009`

| ID | Disposition and exact evidence |
|---|---|
| `AC-001` | PASS. The contract and conclusion concern one arbitrary partition in the stated connected all-low subcase. Neither the optimum nor the full nonsharp target is claimed proved. |
| `AC-002` | PASS. Equation (2.1) includes all thirty labelled tokens and all sixteen rows, including zero. All class counts compatible with connectedness are covered; \(2\leq C\leq16\) is derived. |
| `AC-003` | PASS. Section 2 uses the shared original bits throughout; equation (2.2) takes marginals. The incidence expectation does not require independent restrictions. |
| `AC-004` | PASS. All fifteen nonzero normals and their actual restrictions appear. Local classes are intersected and empty classes removed without splitting or merging. |
| `AC-005` | NOT INVOKED. No sharp-catalog equality, cardinality, membership or transport inference is used. The stronger local hypothesis \(A(H)\leq5\) is explicit. |
| `AC-006` | PASS. All separation excludes only complementary-token loops. Cross-frequency identifications are arbitrary, including parallel pairs. |
| `AC-007` | PASS FOR CONTRACTED DOMAIN. Singleton classes and arbitrary degrees are permitted; parallel multiplicities are exhausted by `D5` and the exact split. Local disappearance is handled by marginalization. Disconnected graphs are expressly outside the theorem, not tacitly dismissed in a universal target proof. |
| `AC-008` | PASS. Local maxima dominate values at one chosen global row. Each local range dominates its chosen row difference. Expectation is linear, all loss inequalities have the correct direction, and every probability substitution is a lower bound on a subtracted loss. |
| `AC-009` | PASS. Incidence multiplicity is seven. The local bound used is \(5\), giving total \(75\); the necessary loss is obtained from the paired argument rather than assuming that the nonsharp gap alone reaches the target. |
| `AC-010` | PASS. No orbit reduction or frequency-coordinate symmetry is used. Original-bit complementation preserves the uniform law, and local functional extension is justified. |
| `AC-011` | PASS. The crucial positive loss is proved using the actual maximizing/minimizing row difference, a crossing frequency in its annihilator, and integer local range. No unproved target-strength compatibility premise is assumed. |
| `AC-012` | PASS. Constants and rounding are exact rational and integer arguments. All graph forms and contracted class counts are covered analytically using the six promoted premises. No finite experiment is offered as universal evidence. |
| `AC-013` | NOT INVOKED. The candidate is a proof of its contracted auxiliary theorem, not a refutation or purported target counterexample. |
| `AC-014` | NOT INVOKED. The contract expressly excludes an equality optimum or infinite-game conclusion. No matching partition or game factor is asserted by this candidate. |
| `AC-015` | PASS WITH STATED AUDIT BOUNDARY. All six premises have exact version identities and source-contract hashes in the authorized bundle. Their scope and every application were checked. Their promoted status is supplied by the assignment; the new theorem remains candidate. |
| `AC-016` | OUTSIDE HOSTILE INPUT SCOPE. No reconstruction brief was authorized or read, so this audit makes no assertion about its hints or acceptance. This protocol check must be satisfied by the separate leakage record before promotion; it is not inferred from this PASS. |
| `AC-017` | PASS. Zero and full assignments have empty support and zero loss, as allowed. Single-frequency support is good. Positive loss is asserted only for bad support, with a proof valid for every such original assignment. |
| `AC-018` | PASS. Equation (3.4) is backed by the explicit paired-loss mechanism and the promoted graph probability bounds. It is not merely an identity restating the target. |
| `AC-019` | NOT INVOKED. No weight enumerator or replacement of coordinate placement relative to a row code is used. Actual frequency labels remain in the support. |
| `AC-020` | NOT INVOKED. No polynomial minimum-exponent extraction or averaging of decoding polynomials appears. Maxima are taken separately in every original state. |
| `AC-021` | PASS. Endpoint orientation is retained in the coefficient \((e_{c(a,1)}-e_{c(a,0)})/2\). Graph support is used only for orientation-independent nonconstancy and probability bounds, not to infer sharpness. |
| `AC-022` | PASS FOR CONTRACTED DOMAIN. Dense low-class multigraphs are covered by `D5`. The thirty-singleton partition is disconnected and expressly outside this theorem; no all-partition forbidden-pattern classification is claimed. |
| `AC-023` | PASS. Original class bits are jointly independent and uniform. Uniform full dual evaluation and its conditional quotient law are proved by ranks and equal fibers, not inferred from pairwise covariance. |
| `AC-024` | NOT INVOKED. No class coarsening or score monotonicity is asserted. Conditioning the dual law in Section 6 does not claim a merged partition has any score bound. |
| `AC-025` | PASS. Only the direct Fourier coefficient identity is used, with factor \(1/2\) correctly derived. No Fourier-width score formula or unverified rescaling is invoked. |
| `AC-026` | PASS. No common maximizer is inferred from pairwise compatibility. Two actual global extreme rows determine one explicit hyperplane carrying the positive loss. |
| `AC-027` | NOT INVOKED. No static or state-dependent circuit packing, fractional packing, or integral transversal optimization is used. |
| `AC-028` | NOT INVOKED. No local partition gluing is attempted. All restrictions come from the original global token partition. |
| `AC-029` | NOT INVOKED. No endpoint-parity quadratic form or basis-only polarization test appears. |
| `AC-030` | PASS. There is no component averaging or passage to a new partition. Connectedness is an original theorem hypothesis; sharp leaves are neither generated nor assumed absent. |
| `AC-031` | PASS. The proof does not infer termwise equality from a saturated range bound. It instead identifies a single strict integer excess and retains nonnegative excesses elsewhere. Rank and uniform image counts are proved separately. |
| `AC-032` | NOT INVOKED. No uniqueness assertion for an affine eight-set or for the maximizing-row difference is used. Any chosen pair of actual extreme rows suffices. |
| `AC-033` | NOT INVOKED. The proof makes no assertion about connectivity of sharp template graphs, including the disconnected template. |
| `AC-034` | PASS. No unlabelled graph isomorphism is used to identify frequency orbits. Dependencies quantify over every bijective labelling, and every actual label is retained in their applications. |
| `AC-035` | NOT INVOKED. No first-level coefficient feasibility, prescribed output means, cell masses or contraction realization is asserted. |
| `AC-036` | PASS. The exact hypothesis is that every actual local score is at most \(5\). The proof makes no claim that this exhausts all nonsharp restrictions or that a bound strictly above \(5\) is covered. |
| `AC-037` | PASS. Surviving class names are handled by restriction and marginalization. No local class-count constancy is assumed or needed. |
| `AC-038` | PASS FOR THE AUTHORIZED CONTRACT; BRIEF NOT ASSESSED. The contract gives the exact objects, hypotheses, conclusion and six promoted dependencies. It does not leak a cycle-classification split, paired-loss bridge, rounding route or internal witness through required outputs. The excluded reconstruction brief still requires its own leakage check. |

## Version-bound conclusion

The exact candidate proves its exact contract from the six authorized promoted statements. No substantive objection was found after checking its original probability law, local restriction identity, quantitative paired loss, conditional quotient application, all integer rounding exclusions, all dependency scopes, and exhaustive case coverage.

This **PASS** is conditional only on the six premises accepted as promoted in the assignment, not on new unproved assertions. It does not certify the excluded reconstruction brief, reconstruction, comparison, dependency-proof provenance, a later checklist revision, or any candidate version other than the recorded version. Those requirements remain separate. The audited theorem remains **candidate** until the full cadence passes.
