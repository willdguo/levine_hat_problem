# Hostile audit: HEAVY_CORE_CONCENTRATION_v1

Audit version: HOSTILE_v1. Date: 2026-10-08 UTC.

## Exact decision

**PASS — the finite theorem in CONTRACT_v1.md is supported by PROOF_v1.md, at the exact versions hashed below.** No false conclusion, missing hypothesis, invalid exchange of minimum and expectation, incorrect concentration constant, circular mathematical dependency, or unhandled in-domain edge case was found in this hostile review.

This is a version-bound mathematical audit decision for the finite-object packet. It is not a proof or refutation of S0001, an infinite-game bridge, a leakage clearance, an independent-reconstruction certificate, a promotion, or a claim of different-model-family review. The files reviewed expressly exclude those stronger claims. No candidate or campaign status was changed.

The permitted input manifest is HOSTILE_INPUT_MANIFEST_v1.md in this audit directory. The mathematical inputs to this decision are exactly:

- STATEMENT.md, S0001: SHA-256 f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5.
- AUDIT_CHECKLIST.md, through r7: SHA-256 5972d4e93e04422f572c2f01647cc088f5e93c1d4d8169b38927dfd2f07008a4.
- CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/CONTRACT_v1.md: SHA-256 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7.
- CANDIDATES/HEAVY_CORE_CONCENTRATION_v1/PROOF_v1.md: SHA-256 50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823.

The three hashes pinned explicitly in the assignment matched. S0001's hash was measured locally and its revision header was checked; no prior expected hash for S0001 was supplied in this audit assignment.

## Review method and independence boundary

The audit was performed from the four permitted files and the parent's task instruction, with no inherited mathematical premises. I attempted to invalidate each conclusion by challenging its quantifiers, conditioning law, orientation conventions, constants, strict inequalities, and extreme cases. No web lookup, mathematical execution, enumeration, optimizer, symbolic computation, or numerical experiment was used. Shell activity was limited to input reading, hashing, and administrative creation of these audit records.

No brief, leakage report, author report, reconstruction, route file, registry, history file, team report, source repository, or other candidate file was inspected. The provided checklist itself contains source-labelled historical cautions, and the provided proof itself mentions exposed W4 guidance. Those mentions were necessarily visible but were not followed or adopted as mathematical premises. In particular, this review does not determine whether that guidance satisfies any separate leakage gate.

This was a fresh native-agent review. A different-model-family reviewer was neither supplied nor independently established. Same-family independence must not be described as different-family independence. No work was delegated.

## 1. Domain and conclusion matching

The contract and proof agree on the required domain: integer d >= 1; N = 2^d; q = N - 1; precisely one edge for every nonzero label in F_2^d; finite vertex set; distinct endpoints for each edge; arbitrary fixed orientation; parallel edges allowed except for the simple-graph conclusions; degrees and degeneracy counting multiplicity. Isolated vertices are permitted. The probability law is the uniform product law on vertex bits. All N rows, including zero, participate in the realized minimum before expectation.

Each claimed conclusion is proved at this domain and with the contract's constants:

1. The three successive fixed-H lower bounds in contract order: proof Sections 2–4, equations (5)–(16).
2. The necessary inequality for every fixed H: Section 5, equation (2) as derived there.
3. The deterministic H_400 size bound, strict low-expectation core bound, and non-strict r-improvement: Section 5, equations (17)–(19) and the final paragraph.
4. The simple-graph d >= 32 bound and the all-d additive loss (2^31 - 1)/20: Section 7, equations (21)–(23) and the small-d argument.
5. The all-d multiplicity-counting k-degeneracy bound with C(k) = 200k[log(8000k) - 1] + 3/20: Section 6, equation (20) and the logarithmic majorization.

No contract conclusion is silently weakened. Conversely, proof Section 8 does not supply an additional infinite-game or unrestricted-multigraph conclusion. The finite theorem is not enough to settle S0001, and is not presented as enough.

## 2. Adversarial checks of the fixed-set inequality

### Deleting edges and the order of extrema

For every coloring and every row, removing the B internal edges subtracts nonnegative summands. Thus L >= L' pointwise and min L >= min L'. A potentially dangerous reversal does not occur. The later comparison is likewise pointwise: L'(x) >= min_y mu_h(y) - max_y[mu_h(y) - L'(y)]. Taking the minimum and then expectations is legitimate. The proof never replaces E min L' by min E L'.

### Conditional law and orientation

A fixed H is chosen from deterministic graph data before bits are sampled. Conditioning on its full bit vector leaves all remaining bits independent and fair, including when H or its complement is empty. This is essential and correctly proved from the product mass. There is no conditioning on color agreement or on a loss event.

For an edge oriented heavy-to-light, its conditional mean is one half times 1{a dot x = h_j}. For light-to-heavy it is one half times 1{a dot x = 1 + h_j}. The proof's r_a convention matches both. Therefore z_h(a) = 1 + h_j + r_a gives exactly half the Hamming disagreement from the restricted row. Each light-light edge has mean 1/4 because its two endpoints are distinct and fair. Neither assertion assumes independence among edges. Shared endpoints and opposite orientations of parallel edges therefore do not invalidate equation (6).

### Complement pairing and restricted code

Complementing all heavy bits is a bijection of their original uniform law and complements every crossing target bit. This gives complement invariance of the target-word distribution even though its coordinates can be arbitrarily correlated. It does not assert that any realized minimum is invariant under complementing original vertex bits.

For restricted row code C_S, the distance from c_x to the complement of c_y equals C minus the number of a in S satisfying a dot (x+y) = 1. Every t is available as x+y because zero is an allowed row. Hence the minimum distance between C_S and its complement is exactly D(S). The triangle inequality with separate nearest words for w and its complement gives d(w,C_S) + d(bar w,C_S) >= D(S); complement invariance then yields the required average at least D(S)/2. This remains true if the two codes intersect, if D(S) = 0, or if different ambient rows restrict to the same word. The proof does not require the complement of a codeword to be a codeword.

For nonzero t exactly N/2 ambient labels have dot product one; zero is not one of them. The unique-label hypothesis implies W(S) <= min(C,N/2). This use of the full-labelled domain would not survive arbitrary repeated labels, but such objects are excluded explicitly. Combining the inequalities gives [M+D(S)]/4 and its two stated relaxations. In the last relaxation, M + (C-N/2)_+ >= M+C-N/2 and N=q+1 give exactly (q-1)/8-B/4. Negative lower bounds cause no logical problem.

### Concentration and its constant

For a fixed row and heavy pattern, changing one light bit changes at most its multiplicity-counting degree D_v summands, each by at most one. Coupling all other light bits identically bounds the difference of the two conditional means by D_v. The centered Doob increment thus has range length at most D_v, not 2D_v. The asserted range length, which controls the eventual constant, is valid.

The finite-support exponential estimate is derived: the tilted logarithmic second derivative is a variance at most c^2/4, so the logarithmic moment-generating function of a centered variable is at most s^2 c^2/8. The proof applies this conditionally and iterates expectations, giving exp(lambda^2 T/8) for each row. No independence between rows is used. Log-sum-exp over all N ambient rows, together with the established logarithmic averaging inequality, gives log N/lambda + lambda T/8. For T>0 its stated choice of lambda gives exactly sqrt(T log N/2). All sums are finite and log N>0 throughout the domain.

For T=0, all outside degrees vanish, so no retained edge exists. Thus C=M=0 and L'=mu_h=0 identically. The proof handles this case without dividing by T. Equations (10), (11), and (16) consequently prove every line of the fixed-set bound.

## 3. Adversarial checks of core and structural conclusions

### Necessary condition for every fixed H

Writing s = sqrt(T log N/2), the last lower bound and E delta < q/20 imply B+4s > 3q/10-1/2. The identity 4s = sqrt(8T log N) is exact. Strictness follows from the strict expectation hypothesis, not from an unjustified strengthening of a weak estimate. A fixed H can be any deterministic subset; no optimizing choice is needed. This is not a statement about a subset chosen adaptively from the random bits.

### Degree threshold and quantitative r condition

For K>0, Delta=q/(K log N)>0. Handshaking gives total degree 2q with multiplicity. The strict threshold implies |H_K|<2K log N, with the empty set treated separately. On the complement, D_v<=Delta and the total outside degree is C+2M<=2q. Therefore T<=2qDelta and s<=q/sqrt K. These bounds remain true when Delta<1, in which case every nonisolated vertex is heavy and T=0.

For K=400, 4q/sqrt K=q/5; subtracting this from 3q/10 gives q/10. Thus B_400>q/10-1/2 under the strict hypothesis. Under E delta<=q/20-r, rearrangement first gives B+4s>=3q/10-1/2+4r, then the same upper bound on s yields B_400>=q/10-1/2+4r. There is no unwarranted strictness in the r conclusion. If the expectation hypothesis itself is impossible because its right side is negative, the implication is simply vacuous.

### Multiplicity-counting degeneracy

The removal argument for an induced h-vertex graph charges each parallel edge exactly once, when its first endpoint is removed, and at most k edges to each removed vertex. Hence B<=kh. This uses the full stated induced-subgraph degeneracy and does not follow from degeneracy of the simple support. Substitution at K=400 yields 3q/40-1/8-200k log(q+1), as written.

With a=200k and A=40a=8000k, log u<=u-1 at u=(q+1)/A yields a log(q+1)<=a(log A-1)+(q+1)/40. Substitution leaves q/20 and constant a(log A-1)+1/8+1/40, namely C(k). This works in every d>=1 and k>=1; there is no unverified finite range. The optional observation that multiplicity-counting k=0 is impossible for a graph with q>=1 is also valid.

### Simple graphs and dimension threshold

Simplicity gives B<=h(h-1)/2<=h^2/2. The bound h<800 log N then gives B<320000(log N)^2, including h=0. Dividing by four in the fixed-set inequality and using s<=q/20 yields equation (22) with coefficient 80000 and residual 3q/40-1/8.

The numerical base comparison in the text is correct by direct integer arithmetic: at d=32, the asserted right side is 3276800006 and the left side is 4294967296. For d>=3, 2d^2 >= (d+1)^2, so doubling the preceding lower bound propagates the claimed inequality, including its additive 6. Consequently q/40 >= 80000d^2+1/8. Since log 2<1, this absorbs 80000(log N)^2+1/8 and proves E delta>=q/20 for every d>=32. This is an analytic induction, not a finite numerical test standing in for a uniform theorem.

For 1<=d<=31, q<=2^31-1 and delta>=0 prove the stated additive bound immediately. The large-d result supplies the other cases. Neither a maximum-degree nor a degeneracy hypothesis was inadvertently introduced into this simple-graph conclusion.

## 4. Explicit edge-case inventory

- d=1: N=2, q=1, log N>0; all definitions, row enumeration, and thresholds remain valid. No small-d exact q/20 claim is made for simple graphs.
- d=0: excluded by the contract; the optional empty convention does not purport to define thresholds dividing by log N.
- Too few vertices for an edge: there is no object satisfying the domain when distinct endpoints cannot be supplied; universal claims over such nonexistent objects are vacuous.
- H empty: S empty, B=0, M=q; all conditioning, distance, and concentration arguments still apply.
- H all vertices: C=M=T=0, B=q; retained losses vanish and all bound relaxations remain valid.
- Isolated vertices: degree zero, no loss dependence, zero Doob increments, never threshold-heavy; their presence can enlarge the coloring space but does not alter any assertion.
- S empty or repeated restricted words: the unique empty word and/or duplicate row words do not affect minima or the N-row upper bound.
- T=0 and empty light set: separately and correctly handled, without a singular optimizing parameter.
- Arbitrary repeated endpoint pairs and fixed orientations: supported by the conditional-mean and bounded-differences arguments; only the separately labelled simple-graph conclusion excludes repeats.
- Shared heavy or light endpoints: target-word and edge correlations remain in the actual probability law; independence is required only for distinct original vertex bits.
- Threshold below one, threshold exactly equal to an integer degree, or heavy set empty: the strict > threshold definition and weak <= complement definition are consistent with every estimate.
- k larger than relevant graph degrees, disconnected induced subgraphs, or h=0: the charging proof and constants remain valid.
- Strict low-loss versus non-strict quantitative hypotheses: treated with the correct inequality direction; necessary conditions are not claimed sufficient.

## 5. Complete checklist disposition

The statuses below distinguish this finite mathematical audit from campaign gates that are outside the permitted inputs or task. A gate marked NOT PERFORMED is not silently passed.

- AC-001 — SOURCE/CONVENTIONS: CHECKED LOCALLY; INDEPENDENT SOURCE AUDIT NOT PERFORMED. Read S0001 and verified its recorded infinite-game conventions and source identifier. No source URL was fetched. The finite packet does not rely on that source for its mathematical inequalities.
- AC-002 — EXACT STATEMENT FREEZE: CHECKED. S0001 retains V_2=7/20 with all countably infinite measurable strategies; the candidate does not alter it.
- AC-003 — REMAINING BASELINE/FULL PROTOCOL: NOT PERFORMED. No other baseline or protocol file was permitted; this audit makes no freeze-completion claim.
- AC-004 — EXACT-TARGET COMPLETENESS: NOT SATISFIED BY THIS FINITE PACKET; OUTSIDE ITS CLAIM. It supplies neither the universal game upper bound nor the game lower witness. This does not negate the version-bound PASS for its expressly finite contract.
- AC-005 — INSUFFICIENT-RESULT EXCLUSION: PASS AS A SCOPE SAFEGUARD. The contract boundary and proof Sections 1 and 8 explicitly prevent treating these finite results as S0001 completion.
- AC-006 — LEAKAGE CHECK: NOT PERFORMED. No leakage artifact was opened and no leakage clearance is asserted.
- AC-007 — HOSTILE AUDIT: PERFORMED, PASS for the four-hash input identity above. This document records the evidence and scope.
- AC-008 — INDEPENDENT RECONSTRUCTION: NOT PERFORMED AS A SEPARATE GATE. No reconstruction artifact was read or produced; this hostile verification must not be renamed that gate.
- AC-009 — COMPARISON: PARTIAL/SCOPE-LIMITED. Contract-to-proof conclusion comparison and finite-versus-S0001 scope comparison are recorded above. No claimed-result/reconstruction/frozen-target three-way comparison was performed.
- AC-010 — PROMOTION: NONE. This audit does not authorize or record a promotion decision.
- AC-011 — AUDITOR INDEPENDENCE/FAMILY: DISCLOSED. Fresh restricted-input native-agent audit, with no established different-model-family reviewer. No different-family claim.
- AC-012 — HISTORICAL SOURCE SEPARATION: PASS AS A SCOPE SAFEGUARD. No historical source files or old rank-4 bounds were imported. S0001's user-stated background bounds were not premises.
- AC-013 — RESULT STATUS INTEGRITY: PASS AS A SCOPE SAFEGUARD. The verdict is version-bound to this audit; no candidate, registry, historical record, or promotion status was changed.
- AC-014 — OUTPUT/OBSERVATION ALIGNMENT: CHECKED; THE NAMED GAME FAILURE MODE IS INAPPLICABLE. The actual finite coordinate set is exactly S for the code argument and all N ambient rows remain choices. The domain's endpoints, labels, and restrictions are used consistently; no observed-triple/output reduction is asserted.
- AC-015 — TRANSPOSE PAIRING/INFINITE REARRANGEMENTS: INAPPLICABLE, WITH SCOPE CHECKED. No first-level matrix objective or infinite sum occurs. All probability and row sums are finite, so no entrywise-for-transpose substitution or infinite rearrangement is hidden.
- AC-016 — TOTAL MAPS/NULL FALLBACKS/FRESHNESS: CHECKED IN FINITE FORM. Every coloring and every ambient row has an explicit loss, and the finite minimum is attained. No null pattern is dropped and no stopping-time assumption is made. Conditional freshness is proved from the original product law.
- AC-017 — ANTIPODAL VERSUS HIGHER-ODD ENERGIES: INAPPLICABLE. No energy-stability inequality is asserted. The complement argument is a directly proved Hamming-distance inequality, without dropping either sort of energy term.
- AC-018 — DIMENSION-UNIFORM CLAIMS/FINITE TESTS: PASS. The fixed-set theorem is analytic for all d>=1; the simple threshold uses an explicit inductive integer comparison; all remaining small dimensions follow from nonnegativity. No optimizer or finite test supplies a theorem premise.
- AC-019 — AUXILIARY COUNTEREXAMPLE VERSUS GAME VALUE: PASS AS A SCOPE SAFEGUARD. No game counterexample or game value is claimed or inferred. The proved object is the finite expectation of a realized row minimum.
- AC-020 — JOINT-CONSTRAINT SYMMETRY: PASS. The only probabilistic symmetry needed is h->h+1_H under the full uniform heavy-bit law. It complements the whole correlated target word; no marginal-only symmetry is substituted for the joint law.
- AC-021 — UNRESTRICTED OPPONENT/ZERO COORDINATE: INAPPLICABLE TO THIS FINITE CONTRACT. The proof does retain the ambient zero row, which is used in realizing every x+y=t. It does not restrict or optimize an unrestricted game opponent or omit an outside zero-score action.
- AC-022 — CONDITIONAL COLORING LAW/LABEL IDENTIFICATION: PASS. There is no conditioning on equal output colors and no identification of input vertices. Conditioning on fixed heavy bits explicitly retains the original light-bit product law and then averages the original heavy law. Coincident restricted row words are duplicates of actual rows, not a replacement selector.
- AC-023 — CAPACITY-INACTIVE OUTPUTS/SUPPORT CHANGES: INAPPLICABLE, WITH DEGREE ACCOUNTING CHECKED. There is no selector perturbation or inactive-capacity argument. Every outside original degree, including crossing and light-light incidences with multiplicity, is retained; only truly isolated vertices contribute zero.
- AC-024 — ACTUAL ACTIONS/RELAXATION REALIZATION: PASS FOR THE ACTUAL FINITE MINIMUM. Both the loss and conditional mean are minimized over genuine full-space rows; their comparison is a one-sided pointwise inequality. No signed Hilbert field, incompatible multi-action vector, convexified policy, or deterministic realization claim is introduced.
- AC-025 — EXACT QUANTITY UNDER SYMMETRY: PASS. No statewise loss quotient or representative reconstruction is used. Only the explicitly justified target-word expectation is paired with its complement, and no loss invariance is inferred from source symmetry.
- AC-026 — CENTROID TRANSFER/GAUSSIAN REGULARITY/COUNTABLE LIMITS: INAPPLICABLE. No centroid transfer, Gaussian approximation, energy-factor transfer, or countable/nonattainment passage is made. Finite concentration has its own proved constant and dimensional dependence.
- AC-027 — FREE-MODE ROOT CENTERING: INAPPLICABLE. There are no affine roots, free-coordinate moments, root ranges, or zero-sum identity in the theorem or proof.
- AC-028 — ORIENTED COMPLEMENT SAFEGUARD: PASS. The orientation bit r_a is checked in both edge directions. The proof does not say complementing original vertex bits preserves delta, violated-equation counts, or a statewise loss table. It pairs conditional target words through the distance-to-complement-code estimate and averages with the correct factor 1/2. Thus the cited cut-set-versus-oriented-loss failure does not occur.

The historical r0 checklist obligations correspond to AC-001 through AC-010 and are explicitly accounted for above. Historical r1/r2 status statements are not treated as current mathematical premises or as evidence that later gates have been completed.

## Final version-bound finding

PASS for every mathematical conclusion of CONTRACT_v1.md at SHA-256 90f805b615e2b26036fac28a562738fae4e536be6afe36d35d73d08f346b8fc7, as proved by PROOF_v1.md at SHA-256 50147aef9a1ea446d66a7517cb0d33481aa2829874d358cbf9e8bf7dbb5e5823. No repair is required by this audit. The verdict expires for any changed version and provides no unperformed campaign gate or stronger-target conclusion.
