# Hostile audit — INC-PUNCTURED-TRIANGLE-UNION-001 version 1

Verdict: **PASS for the exact candidate and contract versions identified below.** No mathematical objection was found. The argument proves both contracted implications for every contracted map. This record is only one component of the required cadence; the mathematical claim remains **candidate** until the other required records and promotion steps pass.

## Exact input binding

- Candidate: `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CANDIDATE_PROOF.md`, SHA256 `926560b4be9d36482de3ce6d68110d3d0595eb89d6a6eaaca07e7af40c8c3890`.
- Contract: `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CLAIM_CONTRACT.md`, SHA256 `41211e7a078b7f827a5ca69d0187c2642c38ed577dab2ea5b183c022d62908f9`.
- Fixed statement: `STATEMENT.md`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- Checklist: `AUDIT_CHECKLIST.md`, revision `AC-0009`, SHA256 `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200`.
- Complete input and isolation record: `AUDITS/INC_PUNCTURED_TRIANGLE_UNION_v1/HOSTILE_INPUT_MANIFEST_v1.md`.
- Promoted dependencies: none.

The audit does not claim to prove or refute the fixed hat-problem target. Its exact subject is the auxiliary contract for the punctured-domain map and the union of its triangle events.

## 1. Quantifiers, objects, and boundaries

All statements in this audit about the argument's mathematics are audit findings about the bound **candidate**, not newly promoted claims.

The domain contains thirteen vectors. Distinct nonzero \(a,b\) are independent over \(\mathbb F_2\); therefore \(P=\operatorname{span}\{a,b\}\) has dimension two, \(c=a+b\) is in \(X\), and \(V/P\) has exactly three nonzero cosets. These facts hold for every permitted deleted pair and require no orbit reduction. Every frequency triangle has exactly three distinct nonzero vectors and spans a two-dimensional linear subspace. Conversely, a two-dimensional binary subspace has exactly those three nonzero vectors, so different frequency triangles have different spans.

No injectivity of \(f\) is used. Repeated original values are permitted in the evaluation map and its rank. The original nonzero-value hypothesis is used exactly where the candidate excludes a one-coordinate odd dependence in its emptiness criterion. Reduced values in \(W/L\), and values in the extension lemma, may be zero. No nonzero assumption is reapplied to the quotient.

The spanning hypothesis gives \(r\leq13\). Dimension zero admits no such map because the nonempty set \(X\) cannot map into \(W\setminus\{0\}\); dimensions one through four are outside both asserted antecedents. Dimension five invokes only the first bound; dimensions six through thirteen invoke both. Dimensions above thirteen have no spanning map from this domain. All nonvacuous ranks covered by the contract are therefore addressed. At rank six the affine event dimensions used in Sections 5 and 6 are three, their hyperplanes have dimension two, and the quarter-sized intersections have dimension one, so no dimension argument fails at the endpoint.

The choice \(W=V\), \(f(x)=x\) is an analytic boundary check: all triangle events are empty and \(r=4\), which does not violate either implication and shows why an unconditional event-existence assertion below rank five would be false. This check is not a premise of the proof.

The probability space throughout is the entire original \(W^*\), with exactly \(2^r\) equally likely functionals. Quotienting \(f\) is used solely for rank bounds, never for replacing that probability law. The events in the contract and candidate coincide: ordered witnesses \(x,y\) in the contract produce exactly the unordered frequency triangles used by the candidate.

## 2. Stepwise hostile check

### Section 1: extension on the punctured domain

For \(x,y\) in different nonzero \(P\)-cosets, all five specified vectors are outside \(P\). In particular, the sum \(x+y\) is outside \(P\), and the pairs \((x,y)\) and \((x+a,y+a)\) have distinct entries. Both additivity relations are authorized by the hypothesis; comparing them proves \(A_x=A_y\). For points in the same nonzero coset, another nonzero coset exists, and the comparison through a point there proves constancy for every \(x\notin P\).

The relation involving \(c\) is valid since \(c\in X\), while \(x,x+c\notin P\) and are distinct. The shifts by \(a\) and \(c\) preserve the complement of \(P\), so their combination really gives the shift by \(b\). On \(P\), the assigned values satisfy \(g(a)+g(b)=g(c)\). For one point inside and one outside \(P\), the shift equations give additivity. For two outside points in different cosets, the defining relation applies. For two outside points in the same coset, \(y=x+p\) and the shift equation gives the required sum, including \(p=0\), when the pair consists of the same point. Two inside points are covered by linearity on \(P\). Thus every pair in \(V\) is covered and the extension is linear. No missing-point value is assumed before it is constructed.

### Section 2: empty events and quotient rank

The elementary separation statement for the image of \(\Phi_T\) is valid: if \((1,1,1)\) is outside that linear image, a basis for the image can be extended first by \((1,1,1)\) and then to a basis of \(\mathbb F_2^3\); assign a functional zero on the image basis and one on the added vector. The annihilating coefficient relation has odd weight. Among three coordinates its only possibilities are weight one or three. Original nonzero values exclude every weight-one relation. This proves exactly

\[
E_T=\varnothing\iff \sum_{t\in T}f(t)=0.
\]

Repeated values do not spoil this equivalence: a repeated pair gives an even-weight relation, which does not obstruct the all-one right-hand side. For a consistent system, the evaluation rank is the dimension of the span of its normal vectors. Hence the event is a coset of \(N_T^\perp\), with probability \(2^{-\dim N_T}\). The rank may be one, two, or three; it is never required to be three prematurely.

Given \(L\) containing every nonempty event's normal space, every empty-event triangle has zero reduced sum and every nonempty-event triangle has all three reduced values zero. The extension lemma therefore applies to \(\bar f\). Because the original values span \(W\), their images span \(W/L\), and because they lie in the image of the extension, that extension is surjective. Each frequency vector in a nonempty-event triangle is in its kernel, so the entire subspace \(U\) generated by any such triangles lies in the kernel. Rank-nullity proves the displayed inequality (2). This is an actual proved global statement, not an assumption of compatibility or a restatement of the hat target.

### Section 3: the first threshold

If every event is empty, the original map satisfies every required additivity relation. The extension has image containing all its values and hence equals \(W\), forcing \(r\leq4\). For \(r\geq5\), at least one event therefore exists. Its normal rank is at most three, so its probability is at least \(1/8\). Both inequality directions are correct.

### Section 4: two events at the second threshold

A nonempty event of codimension at most two has probability at least \(1/4\), which suffices. Otherwise every nonempty event has codimension three. If all are the same affine set, they have the same intrinsic three-dimensional normal space. Equation (2), using any one triangle of frequency rank two, yields \(r-3\leq2\), contradicting \(r\geq6\). Thus two distinct nonempty events exist.

For disjoint events, the union has probability \(1/4\). For intersecting events, their common direction is the intersection of directions and its annihilator is \(N_1+N_2\); the consistent combined equation system has that rank. Inclusion-exclusion gives \(1/4-2^{-\dim(N_1+N_2)}\). Normal-sum dimension can only be three through six. Dimension three means equal normals, and intersecting cosets of their common annihilator must be equal, which is excluded. Dimensions five and six give at least \(7/32\). The remaining dimension four gives exactly \(3/16\). The proof covers every case, including equal normal spaces with distinct, necessarily disjoint, affine sets.

### Section 5: why the remaining pair does not cover every event

Let \(F\) have the same dimension as the events and be contained in their union. If it is contained in one event, equality follows from its dimension. Otherwise each nonempty intersection with an event is a proper affine subspace of \(F\), so has at most half its cardinality. Covering \(F\) forces both intersections to have exactly half its cardinality and to be disjoint. They are affine hyperplanes of \(F\). Hyperplanes of a fixed affine space with distinct directions correspond to two independent nonzero functionals on its direction space; the combined map to \(\mathbb F_2^2\) is surjective, so both affine equations can be solved. Thus disjointness forces equal hyperplane directions.

That common direction has dimension \(r-4\) and lies in both \(D_1\) and \(D_2\). Their intersection also has dimension \(r-4\), so equality follows, and \(D_1\cap D_2\subseteq D(F)\). Taking annihilators correctly reverses inclusion and proves \(N(F)\subseteq L\). Consequently, if the pair covered all nonempty events, equation (2) would apply to that same four-dimensional \(L\).

The triangles defining the two selected distinct affine events must be distinct triangles, and their two-dimensional frequency spans must consequently be distinct. Their joined span has dimension at least three, including the extremal case of a one-dimensional intersection. Equation (2) then gives \(r-4\leq1\), contradictory already at \(r=6\). This forces a third event outside the union, without a hypothesis about graphical realizability or independence.

### Section 6: the added mass

The third event is distinct from either earlier event and is not contained in either. Thus its intersections with them are proper affine subspaces or empty. If one occupies at most one quarter and the other at most one half, the covered fraction is at most three quarters. Otherwise each occupies exactly one half, since proper affine-subspace fractions are powers \(2^{-k}\) for positive integers \(k\). They are hyperplanes. If disjoint, their halves cover the third event, contrary to its selection. If equal, the covered fraction is one half. If distinct and intersecting, their defining functionals are independent and their intersection occupies exactly one quarter, so their union occupies exactly three quarters.

At least one quarter of the third event is outside the first pair. Its probability is \(1/8\), giving an increment of at least \(1/32\). Together with \(3/16=6/32\), this gives \(7/32\) in the original probability space. No equality premise is silently assumed and no estimate is averaged over a changed distribution.

## 3. Disposition of every checklist item

“Pass” means the relevant failure mode was checked in this candidate. “Outside scope” means the contracted auxiliary theorem makes no assertion requiring that hat-specific check; the explanation identifies the boundary rather than granting a general exemption.

| ID | Disposition and exact reason |
|---|---|
| `AC-001` | Pass: the contract is an auxiliary probability theorem. It neither identifies a partition score with an optimum nor claims a target refutation. |
| `AC-002` | Outside scope: the contract has thirteen frequency vectors and the full dual space, not thirty tokens or sixteen score rows. Its full domain and every possible spanning rank are checked in Section 1 of this audit. |
| `AC-003` | Pass: all events depend on the same single uniform \(\lambda\in W^*\); intersections are computed within that law. No restriction independence is assumed. |
| `AC-004` | Outside scope: the theorem has no induced hat hyperplanes or inherited classes. It quantifies over all frequency triangles in the specified punctured domain. |
| `AC-005` | Outside scope: no sharpness test or catalog membership is invoked. |
| `AC-006` | Outside scope for token separation; the auxiliary map is arbitrary and need not be injective. The proof keeps all cross-frequency value coincidences. |
| `AC-007` | Pass on applicable generality: no graph or class restriction is imposed. Repeated values and zero quotient values are explicitly permitted. Graph degree, connectivity, parallel edges, or disappearing local classes play no role. |
| `AC-008` | Pass: the proof uses only event inclusion, exact intersection ranks, and inclusion-exclusion in one fixed probability space. Every lower-bound direction is checked above. |
| `AC-009` | Outside scope: neither incidence multiplicity nor local score bounds are used. |
| `AC-010` | Pass: no symmetry enumeration or change of endpoint coordinates occurs. The proof treats arbitrary independent \(a,b\) intrinsically. |
| `AC-011` | Pass: the extension theorem and quotient rank bound are proved in full. The affine geometry argument then closes the exact auxiliary claim; no target-strength premise is assumed. |
| `AC-012` | Pass: all probabilities and dimensions are exact, and the argument quantifies over all permitted maps. There is no numerical or fixed-size experimental substitute. |
| `AC-013` | Outside scope: the candidate is not a refutation and supplies no purported hat counterexample. |
| `AC-014` | Outside scope: no optimal-value equality or game bound is claimed. |
| `AC-015` | Pass: no promoted dependency is used or claimed; exact candidate and contract hashes are bound in this record. This audit does not elevate status by itself. |
| `AC-016` | Outside this role's permitted input: no reconstruction brief was read, so its hint boundary is neither passed nor failed here. A separate leakage record is required before promotion. |
| `AC-017` | Outside scope for maximizing-row incompatibility. The zero functional yields no triangle event and remains in the original uniform sample; no statewise positive-loss assertion is made. |
| `AC-018` | Pass on applicable concern: no deficit/slack identity is presented as a bound. The quantitative \(1/32\) increment is proved by affine subspace cardinalities. |
| `AC-019` | Outside scope: no activation-space weight enumerator is used. Actual frequency triples and actual values determine every event. |
| `AC-020` | Outside scope: no polynomial minimum or averaging of decoding information occurs. |
| `AC-021` | Outside scope: no unordered class-edge representation or endpoint-dependent sharpness claim occurs. |
| `AC-022` | Outside scope for forbidden graph patterns; the theorem assumes no graph realizability and covers every nonzero spanning map, with repetitions allowed. |
| `AC-023` | Pass: the full uniform dual law is retained; neither pairwise independence nor covariance substitutes for it. |
| `AC-024` | Pass: no class coarsening or unproved monotonicity occurs. The quotient only supplies a rank contradiction and does not compare probabilities of quotient events. |
| `AC-025` | Outside scope: no Fourier width or hat-score normalization occurs. The probabilities are counted directly as affine coset cardinalities. |
| `AC-026` | Pass: no pairwise intersection is taken to imply a common maximizer or common event point. Pair intersections and the third event's covered fraction are treated explicitly, including disjoint hyperplanes. |
| `AC-027` | Outside scope: no static or state-dependent circuit packing is used. |
| `AC-028` | Pass on applicable concern: the only extension is of an additive punctured-domain map, and every pair of domain vectors is explicitly checked. No class gluing or generic pairwise compatibility is invoked. |
| `AC-029` | Outside scope: there is no endpoint parity, quadratic class-selection function, or unsupported polarization argument. |
| `AC-030` | Outside scope: no component averaging or sharpness-preserving reduction occurs. |
| `AC-031` | Pass on applicable concern: all rank/image counts are proved. The claim that two half-sized intersections cover \(F\) forces both to be hyperplanes and disjoint by exact cardinality; it is not inferred from an unsaturated inequality. Endpoint orientations do not occur. |
| `AC-032` | Outside scope: no affine eight-set support assertion or uniqueness of row difference is used. |
| `AC-033` | Outside scope: no template connectivity or graph catalog exclusion is used. |
| `AC-034` | Pass on applicable concern: actual vector addition determines each triangle; no unlabelled graph orbit identification or transported local case is used. |
| `AC-035` | Outside scope: there are no prescribed output means, cell masses, or contraction claims. |
| `AC-036` | Outside scope: no local score threshold or catalog combination occurs. |
| `AC-037` | Outside scope: no surviving-class count is asserted. Quotient zero values are allowed explicitly and do not masquerade as surviving classes. |
| `AC-038` | Pass for the visible contract: it gives precisely objects, hypotheses, the two final implications, and absence of dependencies, without supplying proof steps or intermediate classifier information. The unseen reconstruction brief remains the separate leakage check's responsibility. |

## 4. Final version-bound disposition

The exact candidate proves both implications in the exact contract. No counterexample, target mismatch, circular premise, missing rank boundary, or invalid probability-space substitution was found. No changes to the candidate are requested by this hostile audit.

The verdict is restricted to the four recorded inputs and checklist revision `AC-0009`. A later checklist addition requires the prescribed supplemental review; a mathematical edit of the candidate requires a new version and a new cadence. This record does not replace the leakage check, proof-blind reconstruction, comparison, promotion, or any available external-family audit.
