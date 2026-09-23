# Hostile audit — `INC_DENSE_SUPPORT_v1` — version 1

Audit role: fresh isolated hostile mathematical auditor.

Exact version-bound verdict: **PASS** for the analytic proof of claim `INC-DENSE-SUPPORT-001`, version `1`, under `CLAIM_CONTRACT_v1.md`. No substantive mathematical defect was found. This verdict does not itself advance the candidate's status and does not certify the unresolved target in `STATEMENT.md`.

Candidate status remains **candidate** in this record. No promoted dependencies are asserted or used.

## Exact inputs and scope

The complete file input allowlist, verified against the assignment before auditing, was:

- `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `AUDIT_CHECKLIST.md`, revision `AC-0009`, SHA256 `00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200`.
- `CANDIDATES/INC_DENSE_SUPPORT_v1/CANDIDATE_PROOF_v1.md`, SHA256 `4b7f88426b99c7dc0806f2f6f9d9a67185fade10ac2f41891a26509595bc948c`.
- `CANDIDATES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md`, SHA256 `3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90`.

No reconstruction brief, reconstruction, other audit, source document, referenced route artifact, search transcript, registry, agent inventory, web source, or author defense was read. Paths mentioned inside the four inputs were not followed. Administrative Python read the four authorized files, checked hashes, and serialized these two output files; no mathematical computation or search was performed. The accompanying `HOSTILE_INPUT_MANIFEST_v1.md` records the input exposure and administrative procedure.

The theorem under audit is the standalone assertion that a connected loopless multigraph with fifteen bijectively frequency-labelled edges has bad-cut probability at least \(3/8\) whenever \(m\leq13\) or \(C\leq6\), under the original independent uniform vertex-bit law. It makes no assertion about token orientations, local sharpness, disconnected graphs, or any graph with both \(m\geq14\) and \(C\geq7\). This is a proper auxiliary claim, not a purported proof of the full statement in `STATEMENT.md`.

## Contract and quantifier check

The proof's theorem and the contract specify identical objects and quantifiers: \(V=\mathbb F_2^4\); every finite connected loopless multigraph with exactly fifteen edges; every bijection of those edges with \(V\setminus\{0\}\); the original independent fair bit at every vertex; arbitrary distinct endpoint pairs and arbitrary parallel multiplicities; and the disjunctive hypothesis \(m\leq13\) or \(C\leq6\). The definitions of \(D_e\), \(Q_z\), and bad support coincide. The proof supplies the required analytic lower bound for all objects in that domain. There is no hidden condition on the graph labelling, degrees, score, or sharpness.

The graph hypotheses force at least two vertices, since a loopless graph with fifteen edges cannot have at most one vertex. Connectedness excludes isolated vertices. Thus the kernel and complement arguments do not encounter an exceptional one-vertex or empty-edge case. Disconnected graphs are explicitly outside this contract; the proof does not purport to reduce arbitrary target partitions to its contract.

## Adversarial review of the mathematical argument

### Original law and elementary obstructions

The form \(u_a=e_{i_a}+e_{j_a}\) is nonzero because the endpoints differ. Equality of two such coordinate forms means equality of their two-element endpoint sets, so the number of distinct forms is exactly \(m\), including parallel edges correctly.

The kernel of the cut map consists exactly of the two constant assignments: a zero cut makes the bits equal along every path, and connectedness provides a path between any two vertices. Each cut state therefore has exactly two preimages under the original independent-bit law. The resulting cut distribution is uniform with mass \(2^{1-C}\). This is derived from the actual law, rather than substituted for it. The span/dual-evaluation discussion is also valid: its kernel is the same, so its rank is \(C-1\), and the dual evaluation is surjective. That discussion is not needed as an additional premise later.

Distinct nonzero forms over \(\mathbb F_2\) are independent as linear forms; their joint evaluation is uniform on \(\mathbb F_2^2\). This supports the stated probabilities without assuming mutual independence of every edge form. The proof retains all dependencies among the edge forms for the later union and spanning arguments.

An odd collection of distinct crossing labels with zero sum cannot be contained in any \(Q_z\): summing evaluations would make zero equal one. For distinct nonzero \(a,b\), the three labels \(a,b,a+b\) are indeed distinct and nonzero. Also every nonzero \(z\) defines an eight-element \(Q_z\), by the nonzero linear functional's two equal fibers. Consequently any support with at least nine distinct labels is bad. Bijective labelling makes support size equal to crossing-edge count, even for parallel edges.

The empty cut is good and never counted as bad. If a bipartite cut contains all fifteen edges, its support is bad by size; the proof does not assume that such a cut exists. Complementary assignments give the same edge forms and are handled as one cut state.

### The multiplicity argument

A repeated endpoint form \(r\) at labels \(a,b\) gives a triangle obstruction when \(r=u_{a+b}=1\). If the third form equals \(r\), this has probability \(1/2\); otherwise it is a codimension-two affine event of probability \(1/4\). Both conclusions are valid on the original vertex assignment space.

For distinct codimension-two affine events, an intersection is either empty or a proper affine subspace of either event. In the nonempty case it has codimension at least three: an intersection of the same dimension as either containing affine space would force equality of the spaces. Thus the intersection has probability at most \(1/8\) and the union has probability at least \(3/8\). The inequality has the correct direction because both events are subsets of the bad-support event. Low-dimensional ambient spaces introduce no exception: impossible intersection dimensions simply correspond to empty intersections.

Under the contrapositive assumption \(p<3/8\), every parallel pair must therefore produce the same codimension-two event \(E=\{u=v=1\}\). The proof correctly identifies the only forms constantly one on \(E\) as \(u,v\): a form constant on \(E\) annihilates its translation subspace, belongs to the two-dimensional annihilator spanned by \(u,v\), and only those two of its four elements evaluate to one. It follows that every repeated form is either \(u\) or \(v\), and the third form of each parallel-pair triangle is the other one.

If three distinct labels \(a,b,c\) carry \(u\), the three distinct nonzero labels \(a+b,a+c,b+c\) all carry \(v\) and sum to zero. Whenever \(v=1\), that triangle is crossing, which contradicts \(p<3/8\). Any possible coincidence of a pair sum with a label carrying \(u\) would already contradict the established form rule, so it supplies no exception. Interchanging the forms handles multiplicity at least three for \(v\).

If both forms occur twice, their label pairs are disjoint. Writing one \(v\)-label as \(a+b\), the rule for the sum of the two \(v\)-labels forces the other \(v\)-label to equal \(a\) or \(b\), a contradiction. Hence at most one form repeats, with multiplicity two, and \(m\geq14\). This proves the entire \(m\leq13\) part, for every vertex count admitted by the graph hypotheses. The equality threshold is correct: the strict contrapositive assumption establishes the non-strict conclusion \(p\geq3/8\).

As a boundary stress test, for two vertices all fifteen edges are parallel. The nonzero cut crosses all fifteen labels and the zero cut is empty, so \(p=1/2\). This agrees with the argument and verifies that extreme multiplicity and the smallest possible vertex count are not excluded accidentally.

### Reduction to the two six-vertex graph forms

For \(C\leq5\), looplessness yields \(m\leq\binom C2\leq10\), so the proved multiplicity case applies. For \(C=6\), fifteen edges allow only \(m=14\) or \(m=15\) after that case is removed. If \(m=15\), all fifteen possible endpoint pairs occur exactly once. If \(m=14\), one of the fifteen pairs is absent, one represented pair occurs twice, and each other represented pair occurs once. The absent and doubled pairs are different. These alternatives exhaust the remaining graphs.

All thirty-two cut states on six connected vertices have equal probability. The proposed representatives account for them exactly: the empty cut, six singleton cuts, fifteen pair cuts, and ten balanced cuts. The kernel characterization proves that no distinct representatives of size at most two coincide; balanced representatives are identified only with their complements. Hence every later count of distinct cut states translates to the claimed probability.

### The complete graph case

Every balanced cut of \(K_6\) has nine edges and is bad, giving ten bad states independently of the labelling. A pair cut has eight edges, so it is good exactly when its word is a nonzero word in the four-dimensional space \(S\) of frequency evaluations. Injectivity of the evaluation map defining \(S\) follows by testing the four coordinate frequency vectors; it does not rely on an unproved orbit assertion.

The even assignment subspace has dimension five and contains both kernel elements, because six is even. Its cut image \(B\) therefore has dimension four. Its fifteen nonzero words are precisely the fifteen pair cuts, because assignments of weight four complement assignments of weight two, and weights zero and six give the zero cut. Thus the nonzero elements of \(B\cap S\) are exactly the good pair cuts.

If this intersection has dimension at most three, at most seven pair cuts are good. At least eight pair cuts, together with the ten balanced cuts, are bad. These are disjoint cut classes, giving the stated \(18/32\) bound.

If the intersection has dimension four, then \(B=S\). For every \(z\), the corresponding word has an even assignment preimage. Summing its coordinates at a fixed vertex gives zero, since the degree is five and the sum of all six bits is zero. The displayed equation using \(4e_i+\sum_j e_j\) is correct in \(\mathbb F_2\); both terms vanish. Nondegeneracy of the coordinate dot product now gives that the five incident labels sum to zero. Those five distinct labels form the singleton cut and give an odd zero-sum obstruction. All six singleton cuts are therefore bad, yielding sixteen bad states with the ten balanced cuts. The cases exhaust the intersection dimension and establish at least \(1/2\) bad probability.

### One missing pair and one doubled pair

The crossing-edge formula subtracts the missing pair's cut indicator and adds the doubled pair's indicator to \(|T|(6-|T|)\). The indicators in this formula are interpreted as ordinary integers, as explicitly stipulated, so there is no erroneous modular edge count. The missing pair's form is legitimately defined on the same original vertex bits despite not being an edge. Naming vertices preserves every labelled graph object; no frequency permutation or completeness of graph-labelling orbits is assumed.

For disjoint special pairs, each of the four displayed pair cuts has the doubled pair crossing and the missing pair not crossing, hence size nine. A balanced cut is below size nine only when the doubled pair does not cross and the missing pair does. After complementing uniquely to put the doubled pair on the zero side, exactly one endpoint of the missing pair completes the three-element zero side; the remaining two vertices lie on the one side. This gives exactly two low-size balanced cuts, hence eight bad balanced cuts and twelve distinct bad states in total. The four pair cuts cannot coincide with the balanced cuts.

For adjacent special pairs, the four displayed pair cuts again have size nine. The low-size balanced cuts have the two endpoints of the doubled pair equal; choosing both zero forces the remaining endpoint of the missing pair to be one. Exactly two of the three remaining vertices must then be one. There are exactly three such balanced cut states, leaving seven balanced cuts bad by size. These and the four pair cuts give eleven distinct bad states.

The additional six representatives all have the doubled pair crossing. Their singleton or pair sizes exclude them from the seven balanced states; their pair representatives have the missing pair crossing and so exclude them from the four previously counted pair states. They are also distinct modulo complementation, since their sizes are at most two. Their six displayed assignment vectors span the entire original six-dimensional assignment space, as the proof demonstrates by recovering each coordinate basis vector. The form of the edge labelled by the sum of the doubled labels is nonzero, so it evaluates to one on at least one of those vectors. At that representative the three distinct labels of the frequency triangle cross. This supplies a twelfth bad cut, independent of the actual labelling or endpoints of the third edge. This argument neither assumes the third form independent of the doubled form nor assigns it arbitrary independent randomness.

The two configurations, disjoint and adjacent special pairs, are exhaustive for different unordered pairs. The proof has therefore covered all graphs in the contract.

## Checklist dispositions — `AC-0009`

Every checklist item is addressed below. A scope disposition means that the cited mechanism or object is not used by this standalone theorem; it does not certify an unseen artifact or a future application.

| ID | Disposition and evidence |
|---|---|
| `AC-001` | PASS for scope. The theorem bounds one graph's support probability, universally over its graph domain. It asserts neither the optimum score nor a target refutation. |
| `AC-002` | PASS for scope. All fifteen nonzero frequencies are present bijectively and all original vertex assignments are included. There is no maximization over rows or token-score sum to truncate. Every vertex count satisfying the contract is covered by the multiplicity proof or six-vertex classification. |
| `AC-003` | PASS. Every edge form is evaluated on the same original independent vertex bits. No independently resampled restrictions appear. |
| `AC-004` | NOT APPLICABLE to this claim. No induced hyperplane restriction is formed, split, or merged. |
| `AC-005` | NOT APPLICABLE to this claim. No sharp-catalogue membership or numerical local-score equality is asserted. |
| `AC-006` | PASS for scope. Distinct endpoints are explicit graph hypotheses and every cross-frequency endpoint identification compatible with the multigraph is allowed. Token orientation and sharpness are absent from the exact contract. |
| `AC-007` | PASS for scope. Arbitrary parallel multiplicity, degree-one vertices, and high-degree vertices are covered whenever the disjunctive contract holds. Connectedness explicitly excludes disconnected graphs. Local disappearing classes are not used. |
| `AC-008` | PASS. Bad subevents give lower bounds by inclusion; the affine-event union uses an upper bound on intersection. Cut-state counts are converted with the proved uniform law. No maximum/expectation exchange occurs. |
| `AC-009` | NOT APPLICABLE. No incidence sum or local numerical score bound occurs. |
| `AC-010` | PASS. Only vertex names are changed to describe the two possible configurations of a doubled pair and a different missing pair. This renaming transports all attached labels and bits and is not an orbit reduction of frequency labellings. |
| `AC-011` | PASS. The multiplicity and six-vertex arguments prove their quantitative claims directly. No global compatibility lemma or equivalent restatement of the unresolved target is used. |
| `AC-012` | PASS. The proof is analytic with exact rational counts and complete structural case coverage. No finite experimental evidence or floating-point value is a premise. |
| `AC-013` | NOT APPLICABLE. The candidate does not claim a refutation of the target. |
| `AC-014` | NOT APPLICABLE. No equality optimum or infinite-game consequence is asserted. |
| `AC-015` | PASS. The exact proof and contract versions match; promoted dependencies are explicitly absent. The proof and this record do not claim promoted or independent status. |
| `AC-016` | NOT EVALUATED here: the reconstruction brief is outside this hostile auditor's authorized inputs. Its leakage and hint limit belong to the separately required leakage check. The contract itself is checked below under `AC-038`. |
| `AC-017` | PASS for scope. The empty cut is explicitly good and excluded from the bad counts; a full support is bad by size when present. There is no universal positive row-incompatibility assertion. Single-edge supports have no imposed badness. |
| `AC-018` | NOT APPLICABLE. No deficit-plus-incidence-slack identity is used as a quantitative substitute. |
| `AC-019` | PASS for scope. Actual frequency labels and their sums are retained. No weight enumerator substitutes for labelled placement. |
| `AC-020` | NOT APPLICABLE. No polynomial or statewise minimum extraction occurs. |
| `AC-021` | PASS for scope. The conclusion is independent of token endpoint orientation because it concerns only whether the two original endpoint bits differ. No sharpness inference from unordered edges occurs. |
| `AC-022` | PASS for scope. Low-class dense graphs are included. The thirty-singleton token partition would have a disconnected graph and is outside this explicitly connected contract; the proof claims no forbidden-pattern classification covering it. |
| `AC-023` | PASS. The independent original-bit law is used throughout. Pairwise independence is invoked only for the exact two-form probability, while affine intersections and all remaining dependence are handled on the original assignment space. |
| `AC-024` | NOT APPLICABLE. No vertex/class merge, graph coarsening, or monotonicity is assumed. |
| `AC-025` | NOT APPLICABLE. The support-probability theorem makes no Fourier-width or score-normalization assertion. |
| `AC-026` | NOT APPLICABLE. No common maximizing-row conclusion is inferred from pairwise compatibility. The union argument concerns two actual affine subsets of the original assignment space. |
| `AC-027` | NOT APPLICABLE. No circuit-packing, transversal, or state-dependent optimization appears. |
| `AC-028` | NOT APPLICABLE. No partitions or local token relations are glued. |
| `AC-029` | PASS for scope. The basis/spanning argument applies to the explicitly linear endpoint form \(t\), not to a quadratic endpoint-parity function. Linearity and nonzeroness have been proved before the test is used. |
| `AC-030` | NOT APPLICABLE. No component averaging or sharpness-preserving reduction is performed. |
| `AC-031` | PASS for the analogous linear-algebra checks. The cut rank is \(C-1\); the even cut image and frequency space each have dimension four in the complete-graph case; their intersection counts are exact. No saturation of score bounds or ignored endpoint orientation is used. |
| `AC-032` | NOT APPLICABLE. A size-eight good support is identified with some \(Q_z\) by equal cardinality. No claim about a second affine eight-set inside an enlarged support is needed. |
| `AC-033` | NOT APPLICABLE. No assertion about connectivity of any sharp template is made. Connectedness is an explicit hypothesis of this theorem itself. |
| `AC-034` | PASS for scope. The proof never identifies frequency-labelled graphs from an unlabelled isomorphism. All fifteen labels remain arbitrary; only graph-vertex names are selected. The incident-label sum is proved from the labelled space equality \(B=S\). |
| `AC-035` | NOT APPLICABLE. No coefficient realization with prescribed means or cell masses is asserted. |
| `AC-036` | NOT APPLICABLE. No local catalogue or mixture of local score thresholds is used. |
| `AC-037` | NOT APPLICABLE. No local restriction or surviving local-class count is asserted. |
| `AC-038` | PASS for the supplied contract. It states only graph hypotheses, quantified objects, definitions, the final probability inequality, final analytic-proof output, and absence of promoted dependencies. It contains no internal case split, witness values, classifier counts, or proof mechanism. The unseen reconstruction brief is not certified by this finding. |

## Citations, circularity, and residual scope

The candidate cites no external theorem or source requiring independent verification. The elementary finite-dimensional linear algebra it uses is justified in the candidate or checked explicitly above. References in `STATEMENT.md` and checklist source-route columns were not opened and supply no mathematical premise in this audit.

No step invokes the none-sharp upper bound, local catalogue, incidence slack inequality, or a reformulation requiring the target to be true. The graph theorem is therefore standalone within its stated domain. The audit does not extend it to disconnected graphs or to the remaining connected graphs with \(C\geq7\) and \(m\geq14\), and does not turn the support-probability theorem into the target score inequality.

There is no mathematical correction requested for this exact version. Separate leakage, proof-blind reconstruction, comparison, and any required new-checklist supplement remain independent gates. This hostile PASS alone grants no status advance.
