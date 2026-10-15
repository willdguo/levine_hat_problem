# Hostile audit: HALF_QUANTIZED_UNIVERSAL_BOUND_v1

Date: 2026-10-07 UTC.

## Verdict and exact scope

**PASS**, conditional on the six exact admitted mathematical statements and their authorized inherited scope. This verdict is bound to PROOF_v1.md SHA-256 `263ef23e4d3e9fdea5760c4e7a2b72f5eea23921f76026260eca12fa40858b39`, CONTRACT_v1.md SHA-256 `bc7cef246e9a2946ae1312b7445d8c430555b6ce30723b1d166d13d1ec6ff669`, S0001, and checklist r6 SHA-256 `4210b558e7c438a1414db321ad4ef7f1e0359836bff6a74e99cfa9a2d50b42dd`. All six local premise hashes match the contract; full bindings and exposures are in HOSTILE_INPUT_MANIFEST_v1.md.

No fatal gap, false numerical assertion, domain mismatch, improper law replacement, circular deduction, or unsupported infinite-scope extension was found in this submitted deduction. The resulting bound is

V_2 <= 57/160 - 179/583296 - 67/749952 - 821/31747968 - 9/1605632.

This is a PASS for the stated intermediate universal upper-bound theorem, **not** completion of S0001, not promotion, not an independent reconstruction gate, and not fresh validation of the source theorems. Each of the four losses is positive and less than 1/1000, so their sum is less than 1/250 < 1/160 = 57/160 - 7/20. In particular the displayed upper bound remains strictly above 7/20. No lower witness is supplied. The contract correctly disclaims exact-target resolution.

## Method and admission boundary

I read only the ten authorized files. I inspected the submitted arguments adversarially, checked the displayed arithmetic by hand, and matched every use of an imported result to its actual statement. No mathematical executable, search, optimizer, enumeration, browser, source replay, directory listing, team inspection, delegation, or other audit was used. Administrative file reads, SHA-256 hashing, and the two authorized report writes were the only filesystem work.

The parent explicitly admits E4, HRP, PMT, QJD, R3S, and SDA with inherited scope. Thus the historical candidate wording inside some unchanged premise copies does not invalidate their admission here, but neither does their admission promote this new packet. I do not independently attest the author’s claimed exposure history, the contents of its unread production brief or author manifest, or any historical source proof or gate. The references and hashes quoted inside admitted files are visible provenance, not additional independently read premises.

## Adversarial checks of the new argument

### 1. E4 bridge, orientations, and all-partition base

Potential failure: the E4 convention selects the opposite endpoint to T_pi; class relabelling could silently alter correlations.

Resolution: the map (a,b) -> (a,1+b) is a bijection of the complete token set. Its inverse is itself. Transporting entire classes through it gives a genuine complete partition sigma. It neither splits a class nor merges distinct classes. Consequently the natural correspondence of sigma classes with pi classes carries one independent fair bit per actual class, with every repeated occurrence preserved. Separation is retained. In E4, L_(a,b)(x)=1 exactly when b=1+a dot x; after this transport its class bit is E_[a,a dot x]_pi. The identity holds simultaneously for every assignment and every row, stronger than an equality of marginal row laws. All sixteen rows, including zero, remain in the maximum.

E4 alone only bounds separated partitions. The extension to all partitions uses precisely PMT’s separately admitted domination statement, not an excluded historical nonseparated E4 mechanism. Normalization is 2q_4=30, hence (171/16)/30=171/480=57/160. No game realization, equality case, or attaining partition is invoked.

### 2. Actual graph and range normalization

Potential failure: quotienting token occurrences could lose multiplicity or introduce independent edge bits.

Resolution: the vertices are the actual partition classes and each nonzero label has its own distinguishable edge object. Endpoint order is fixed as [a,0], [a,1]. Separatedness alone excludes loops; parallel edges and arbitrary cross-label incidences are explicitly retained. Bits are assigned to vertices, not edges. Both the HRP and QJD graph domains allow this graph without connectedness, simplicity, or orientation restrictions.

For z=a dot x, the summand in C+F is

(e_0+e_1)/2 + (e_0-e_1)(-1)^z/2.

It is e_0 for z=0 and e_1 for z=1. Therefore T=C+F pointwise. Every occurrence has expectation 1/2 regardless of class sharing, so E C=q/2. Complementing every original bit is a measure-preserving map of the full product law and sends F to -F simultaneously at every row. Thus E max F = -E min F and E range(F)=2 E max F. Correlation between C and F is harmless: max_x(C+F(x))=C+max_x F(x) holds before expectation. Equation (1), A_d=q/2+(E range F)/2, follows with the stated factors.

All variables here are finite and bounded. There is no exchange of infinite sums, conditional coloring law, stopping-time claim, or unproved independence.

### 3. Hyperplane restriction and exact identity

Potential failure: restriction could split a source color into fresh random colors; an arbitrary identification of a hyperplane could fail to preserve its dot-product rows, particularly if the restricted ambient dot product is degenerate.

Resolution: intersecting each actual class with the restricted token set gives exactly one nonempty restricted class for each surviving original class. Restricted classes are not further subdivided. The surviving original bits retain their independent fair law; discarded vertices contribute nothing. The induced partition remains complete and separated on the restricted token set.

The proof does not assume that a basis identification is an isometry of the restricted ambient bilinear form. Instead it uses the restriction map from the full ambient dual to H*. Every functional on H extends to the ambient space, and ambient dot product identifies the ambient space with its full dual. Hence all intrinsic row functionals on H occur as ambient x varies. Repetitions do not affect max or min. This handles hyperplanes with degenerate restricted bilinear form as well as all other hyperplanes.

There are q=2^d-1 hyperplanes because nonzero linear functionals over F_2 have distinct kernels; each has k=2^(d-1)-1 nonzero labels. From E range(F_H)=2A_(d-1)(pi_H)-k and E range(F)=2A_d(pi)-q, direct subtraction gives

E R = 2 sum_H A_(d-1)(pi_H) - qk - 2k A_d(pi) + kq
    = 2(sum_H A_(d-1)(pi_H)-k A_d(pi)).

Using each A_(d-1)(pi_H)<=2k B_(d-1), dividing first by 2k and then by 2q, gives exactly

A_d(pi)/(2q) <= B_(d-1) - E R/(4qk).

Thus the direction and the factor 4qk are correct. A uniform lower bound for E R applies to every separated pi; PMT domination then applies to every complete pi and taking a supremum needs no attainment or compactness argument.

### 4. Odd-relation equivalence, including empty and deficient-span sets

Potential failure: absence of odd relations might yield only an affine constraint, not a nonzero linear functional on the ambient space; representations with repeated generators might spoil parity.

Resolution: if tau=0, a nonzero functional takes value one on every element of A. It takes an odd zero-sum subset both to one (by parity) and zero, a contradiction. Conversely, if there is no odd zero-sum subset, the parity of any representation of v in span(A) is well-defined: two representations differ by a zero-sum subset after cancellation in F_2, and cancellation removes an even number of occurrences. That subset has even cardinality by hypothesis. The parity assignment is additive, and is one on each generator. For nonempty A it is a nonzero functional on span(A); extending a basis extends it to a nonzero functional on the whole space. Nondegeneracy of the ambient standard pairing gives a nonzero representing t. Then every a in A has t dot a=1 and tau=0. Proper span causes no obstruction. For A empty, O is false and tau=0 directly. Since tau is nonnegative integral, the two implications prove O iff tau>0 exactly.

### 5. R3S, SDA, HRP, and a single original joint law

For each three-dimensional U, there are exactly seven retained distinguishable edge objects. Endpoints remain distinct, with parallelism and all incidences unchanged. Keeping isolated original vertices is expressly allowed. An isomorphism U -> F_2^3 is a bijection of nonzero labels and preserves odd cardinality and vector sum zero. R3S therefore gives the required local event probability at least 3/16 for every U. The law of these retained bits is the marginal of the original product law, not a conditional law.

SDA requires measurable active-label events and a bound for each U, not independence of these events or a common witnessing subset. All active-label events here depend on finitely many original bits and are measurable. With r=3 and p=3/16, it yields E tau >= (3/16)q/7=3q/112. The global actual graph has exactly q labelled edge objects and d>=5, so HRP gives P(O)>=1/2 in this same original law. The proved event equivalence converts this to P(tau>0)>=1/2.

No edge activations have been treated as independent. No conditioning on agreement of class bits has occurred. No equality example from HRP or R3S, and no sharpness or equality classification, is needed.

### 6. Quantized chord and coefficient signs

The orientation and definition c_a=(epsilon_u-epsilon_v)/2 exactly match QJD. Its residual uses precisely the ambient ranges and k used in Section 3. Since d>=5, its d>=4 hypothesis holds. The active labels and tau are also identical.

For integers j>=2, 1<=ceil(sqrt(j))<=j, so each defining ratio lies in [0,1], and so does alpha_k. In particular both coefficients of E tau and P(tau>0) are nonnegative. Taking expectation in QJD’s pointwise chord therefore gives

E R >= alpha_k E tau + (1-alpha_k)P(tau>0)
    >= alpha_k(3q/112)+(1-alpha_k)/2.

There is no need for independence between tau and its positivity event, nor between either statistic and R. The proof does not improperly add QJD’s older expectation bound to the new one; that old bound is unused. As a supplementary domain check, 0<=tau<=k because each hyperplane has k labels. The zero and one cases of tau are included in the admitted pointwise chord, not inferred from a minimum over j>=2.

### 7. Every chord constant and finite loss

For a ceiling block (m-1)^2<j<=m^2 with m>=2 the numerator is m-1, so the ratio decreases with j and its full-block minimum is 1/(m+1). Boundary squares are included in the correct earlier block.

- k=15: full blocks m=2,3 give 1/3,1/4; the partial block m=4 gives 3/14. Since 12<14, 3/14<1/4, hence alpha_15=3/14.
- k=31: full blocks through m=5 have minimum 1/6 at j=25; the partial m=6 block gives 5/30=1/6. Hence alpha_31=1/6.
- k=63: full blocks through m=7 have minimum 1/8 at j=49; partial m=8 gives 7/62<1/8 since 56<62. Hence alpha_63=7/62.

The ensuing arithmetic checks by hand:

- d=5: q=31, k=15; (3/14)(93/112)=279/1568; (11/14)/2=616/1568; total 895/1568. Here 4qk=1860. Product 1568*1860=2,916,480; canceling 895=5*179 and 2,916,480=5*583,296 gives 179/583,296.
- d=6: q=63, k=31; (1/6)(189/112)=27/96 and (5/6)/2=40/96; total 67/96. Here 4qk=7812 and 96*7812=749,952, giving 67/749,952.
- d=7: q=127, k=63; (7/62)(381/112)=2667/6944; (55/62)/2=3080/6944; total 5747/6944. Here 4qk=32,004. Since 5747=7*821 and 32,004=7*4572, the quotient reduces to 821/(6944*4572). The latter product is 31,248,000+499,968=31,747,968, as claimed.

All losses are positive and uniform in the partition. Consecutive applications at d=5,6,7, starting from the separately proved B_4 base, prove exactly the four contract inequalities. No numerical approximation, computational search, or heuristic optimizer enters these checks.

### 8. Infinite tail, indexing, and rational truncation

R3S supplies precisely PMT’s L(3,3/16) hypothesis: seven labelled loopless edge occurrences, arbitrary actual vertex incidence, original independent fair bits, and the same odd-relation event. The local expected-tau conclusion and sharpness claim are not needed. PMT’s tail accepts the all-partition base B_7<=M, r=3, p=3/16, s=7, with s>=r. Its coefficient is (3/16)/(4*7)=3/448. The series starts at n=7, corresponding to the next d=8 step, so the finite losses through B_7 are not double-counted.

The strict comparisons 127 sqrt(127)<128*12=1536 and 255 sqrt(255)<256*16=4096 are valid for positive quantities. Taking reciprocals reverses the inequalities in the required direction. Consequently the series exceeds 1/1536+1/4096=11/12288. Also 12288=512*24 and 3584=512*7, so 11/12288>3/3584 is exactly 77>72. Finally 448*3584=1,605,632, giving (3/448)(3/3584)=9/1,605,632. Subtracting a lower bound for the positive tail produces a valid (slightly weaker) upper bound for V_2. The resulting weak inequality is justified even though intermediate comparisons are strict.

The infinite-game conclusion is PMT’s explicitly admitted theorem for deterministic measurable maps on the full infinite fair product space, not an extrapolation from finite partitions or a claim that strategies have finite dependence. Convergence is part of PMT. There is no assumption of an attained supremum or an interchange of an unproved strategy approximation with a limit. The game and index set match S0001, including null modifications. For each strategy pair v(f,g)<=V_2 follows from the definition of supremum. These steps prove the full stated scope of the intermediate contract.

## Circularity and dependency direction

The new deduction has the following directed structure:

- E4 plus PMT separation gives B_4.
- Actual-class algebra gives the restriction identity without using a numerical B_d bound.
- R3S plus SDA bounds E tau; HRP plus the newly proved event equivalence bounds its positive-event probability.
- QJD’s pointwise conclusion combines those two estimates; exact arithmetic gives the three finite losses.
- PMT’s tail and the already established B_7 base give the infinite-game bound.

The same premise may be used at more than one point without circularity. In particular PMT separation and PMT tail are admitted conclusions with distinct roles; neither is proved by appealing to this new bound. SDA’s overlap with a PMT interface and R3S’s compatibility with that interface cause no circular inference. No improvement claimed here is assumed in any new step. Source-level dependency correctness remains inherited under the admission boundary; it was not inspected or asserted afresh.

## Checklist r6: every stable item

| Item | Disposition and evidence |
| --- | --- |
| AC-001 | Conventions match frozen S0001 and PMT. Source URL/blob are inherited; no independent remote source audit performed. |
| AC-002 | Exact target S0001 remains V_2=7/20; no revision or substituted target. |
| AC-003 | This review is pinned to supplied r6 and exact input versions. Remaining global protocol freeze cannot be certified from the allowed packet and is not silently marked complete. |
| AC-004 | Exact-target completeness is **not achieved**: only a universal upper-bound theorem above 7/20 is proved; no lower witness. This is correctly disclosed, not a defect in the narrower contract. |
| AC-005 | No finite verification, special class, or reduction is represented as target completion. All-partition scope follows from admitted separation; full game scope follows from admitted PMT. |
| AC-006 | This auditor’s read boundary is recorded exhaustively. A separate author leakage check is not performed or certified. |
| AC-007 | This report completes the hostile mathematical review of the exact version, with PASS conditional on the admitted premises. |
| AC-008 | No separate independent reconstruction gate is claimed by this adversarial review. |
| AC-009 | Submitted proof conclusions match its contract and are compared here with S0001. Comparison to an independently reconstructed artifact is pending outside this assignment. |
| AC-010 | No promotion decision made or implied. |
| AC-011 | Fresh isolated auditor role, restricted to authorized inputs. No different-model-family or outside-family review is claimed; same-system review must not be represented as such. No author, team, or history inspection. |
| AC-012 | E4 is used only at its admitted separated finite interface. Older rank-4/source results are not treated as resolution of the universal target; game transfer is separately supplied by PMT. |
| AC-013 | Candidate status and inherited premise admissions remain distinct. PASS records this one audit only; no inherited gate or promotion is assigned to this packet. |
| AC-014 | No observed-triple or finite-output strategy construction occurs. Token ranges, both endpoints, ambient row sets, and intrinsic restricted rows are matched explicitly in Sections 1–3 above. |
| AC-015 | No first-level matrix pairing or rearrangement of infinite sums occurs in this new proof. Infinite transfer is exactly the admitted PMT interface, with its scope inherited. |
| AC-016 | No new strategy or stopping-time/freshness argument is introduced. Full measurable strategies and null conventions are carried by PMT. All finite bit assignments and empty-active cases are defined. |
| AC-017 | No collision-energy or higher-odd stability inequality is inferred or truncated. QJD’s complete pointwise result is applied without removing terms; underlying source proofs remain admitted. |
| AC-018 | No finite tests establish a dimension-uniform claim; the argument uses universal admitted statements and symbolic inequalities. Arithmetic is hand-checked and not tied to optimizer correctness. |
| AC-019 | No auxiliary counterexample or game-value refutation is claimed. The only game consequence is the explicitly transferred upper bound. |
| AC-020 | Endpoint transport preserves the complete class-bit law pointwise; simultaneous bit complement preserves the full original product law. Restriction and subspace isomorphism preserve actual incidences and the asserted event. Marginal matching is never substituted for joint constraints. |
| AC-021 | All row maxima include x=0 as required. This finite row convention is not confused with an unrestricted opponent’s unused-coordinate option. No opponent score optimization is newly performed; that part of game transfer is admitted in PMT. |
| AC-022 | No conditioning colors to agree, collapse-and-resample step, or unconditional replacement of a conditional law occurs. Restricted classes inherit single actual source bits. |
| AC-023 | No capacity-active/inactive output perturbation or zero-output identification is made. Actual classes, all occurrences, and new restricted moments are handled directly. |
| AC-024 | No signed-field relaxation, multi-action context, or unproved vertex rounding is used. Actual partitions remain actual partitions. Arbitrary-law SDA is used only for its admitted scalar inequality on the actual active set. |
| AC-025 | The only symmetries are proved to preserve the exact required quantity/law: endpoint transport is a pointwise bridge; complement negates F on all rows; linear identifications preserve row-functional sets and zero-sum events. No residual-envelope quotient or conditioned symmetry is assumed. |
| AC-026 | No scalar-to-centroid transfer is attempted. Normalizing factors 2q and 4qk are checked explicitly, all dimensional hypotheses are met, and countable/nonattainment scope is invoked only through PMT’s exact conclusion. |
| AC-027 | No three-root centering or zero-sum-root assumption appears. The random row-constant C is retained until its actual expectation q/2 is computed; constant cancellation in the restriction identity is explicit. The symmetry F -> -F is a symmetry in the bit law, not a false assertion that unrelated coarse shifts sum to zero. |

## Residual limitations

There are no requested mathematical repairs within this version-bound audit. A substantive defect in an admitted premise would require dependent-version review. The inherited E4 computational and archival limitations, including missing older separate manifests and the distinction between historical attestations and fresh outside-family review, remain intact. This report does not cure those limitations, certify unviewed author provenance, complete other review gates, or resolve the original conjecture.
