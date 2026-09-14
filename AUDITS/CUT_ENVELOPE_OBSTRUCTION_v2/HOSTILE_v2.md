# Hostile audit of CUT-ENVELOPE-OBSTRUCTION-001, exact v2

**Verdict: PASS for the exact auxiliary claim in CLAIM_CONTRACT_v2.md.** No mathematical defect was found. The displayed partition satisfies every contracted hypothesis, and its envelope expectation is exactly 13/2, exceeding 51/8 by 1/8. This verdict does not assert an A4 value, a target violation, a universal A4 bound, minimality, promotion, or independently audited status. This is a same-family isolated hostile review. The excluded reconstruction brief is explicitly **unassessed** (AC-016); this report is not approval of that procedural item or of the full campaign workflow.

## Frozen input and actual access manifest

Auditor: `/root/hostile_cut_envelope_v2`. The four intake hashes were captured before reading mathematical input. The initial manifest was saved before the candidate and contract were read, at `AUDITS/CUT_ENVELOPE_OBSTRUCTION_v2/HOSTILE_v2_INPUT_MANIFEST.md`. Its SHA-256 is `ebb5f34e436ba3af2f53a51e9d922419677614d77ca398e808b80c2128e1fc41`.

| Actual mathematical input | Exact authorized scope read | Intake and closing SHA-256 |
|---|---|---|
| `STATEMENT.md` | S-0001 | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/CUT_ENVELOPE_OBSTRUCTION_v2/CANDIDATE_PROOF_v2.md` | Entire exact v2 proof | `c7775e69ca5d977c4de007e2b9c85c7f5eba98ec2a450befec3bc50c859b5ca1` |
| `CANDIDATES/CUT_ENVELOPE_OBSTRUCTION_v2/CLAIM_CONTRACT_v2.md` | Entire exact v2 contract | `6d0c207b9b6ab22e117d8a2830626d004feec768e570328d4ad47963faa91227` |
| `AUDIT_CHECKLIST.md` | AC-0001 through AC-0008, checks AC-001 through AC-037 | `82163c58778099608185083cd1d0495f177780c43367398eb8de819193fd82f3` |

Closing hashes match the intake hashes. Actual input operations were working-directory display, hashing these files, heading location in the authorized statement/checklist, and text reads of the four authorized scopes. No previous version, previous audit, reconstruction, brief, search deliverable, registry, external source, or promoted dependency was opened. Names of excluded artifacts printed inside the authorized checklist were not followed. No web, subagent, numerical experiment, executable mathematics, or original-score computation was used. File creation and hashing were administrative text operations only. S-0001's literal catalog and its stipulated equivalence with sharpness are fixed definitions for this audit, not an independently rederived source theorem.

## Scope and hypothesis attacks

The claim is existential: this one specified partition disproves a proposed universal bound for the envelope on the none-sharp all-separated domain. It is not a proposed classification of all partitions. Therefore it must verify all thirty tokens and all fifteen restrictions of this witness, but does not need to analyze every possible global class count or compute A4.

The endpoint list assigns one class to each of the distinct tokens `(a,0)` and `(a,1)` for each a=1,...,15, exactly once. All displayed pairs have unequal endpoints, so all fifteen complementary pairs are separated. The actual global classes are:

| Class | Tokens | Size |
|---|---|---:|
| 0 | (1,1), (2,0), (4,0), (7,0), (9,1), (10,0), (12,0), (15,0) | 8 |
| 1 | (1,0), (3,0), (5,0), (7,1), (9,0), (11,1), (13,1), (15,1) | 8 |
| 2 | (2,1), (3,1), (6,0), (8,0), (10,1), (11,0), (14,0) | 7 |
| 3 | (4,1), (5,1), (6,1), (8,1), (12,1), (13,0), (14,1) | 7 |

These four nonempty disjoint classes contain all thirty tokens. Their four class bits remain the original independent fair bits throughout. A restriction means intersection with the actual token set and deletion of empty classes; no new partition or independently resampled local bits are substituted.

## Exact envelope audit: every original assignment and every z

Write a=u+8t, using the low-bit-first convention, with u in F2^3. For u=1,...,7 the two frequencies u and u+8 have unordered edges 01,02,12,03,13,23,01 respectively. Frequency 8 has edge 23. Relative to increasing endpoint order, precisely a=1,9,11,13 are reversed. Orientation does not affect the cut D, but is retained below for sharpness.

Let r=(e1+e0,e2+e0,e3+e0). The map from the four original bits to `(e0,r)` is bijective, since ei=e0+ri for i=1,2,3. Thus each r has exactly two original assignments, each of probability 1/16. No independence approximation is used. The cut contains either both frequencies of a pair `{u,u+8}` or neither, according to dot products with edge vectors 1,2,3,4,5,6,1. It contains 8 exactly when r2+r3=1.

For any nonzero z, the set Q_z of nonzero frequencies with a dot z=1 has exactly eight members: translating F2^4 by a coordinate vector where z is 1 pairs its sixteen vectors with opposite dot products, and zero contributes no member. Hence R(D)<=8 for every D; z=0 contributes zero and is included in the maximum.

When r2=r3, the exceptional vector at u=7 agrees with the usual u=7 dot product and 8 is uncut. For r=1,6,7 this gives D=Q_(r,0), and for r=0 it gives D empty. When r2 differs from r3 and r1=1 (r=3,5), D contains Q_(r,0), plus the two u=7 frequencies and frequency 8; its size is eleven. Therefore R=8 in these two cases too. This uses containment and the universal eight-member cap, without any uniqueness claim about the maximizing z.

The remaining r=2,4 give three complete pairs and frequency 8. For z=(s,0), 8 is missed and at most six paired points are captured; z=(r,0) captures all six. For z=(s,1), exactly one point of each of the three pairs and also 8 are captured, giving exactly four, for every s. Thus R=6. This exhausts all sixteen z, including z=0.

The following expanded table also displays the maxima in the two groups of eight z. For z=(s,1), every present pair contributes exactly one, so the listed values are exact independently of s. In the original assignment column, strings are in order `(e0,e1,e2,e3)`.

| r | Original assignments | u whose entire pair is cut | 8 cut? | max over z=(s,0) | max over z=(s,1) | R |
|---:|---|---|---|---:|---:|---:|
| 0 | 0000, 1111 | none | no | 0 | 0 | 0 |
| 1 | 0100, 1011 | 1,3,5,7 | no | 8 | 4 | 8 |
| 2 | 0010, 1101 | 2,3,6 | yes | 6 | 4 | 6 |
| 3 | 0110, 1001 | 1,2,5,6,7 | yes | 8 | 6 | 8 |
| 4 | 0001, 1110 | 4,5,6 | yes | 6 | 4 | 6 |
| 5 | 0101, 1010 | 1,3,4,6,7 | yes | 8 | 6 | 8 |
| 6 | 0011, 1100 | 2,3,4,5 | no | 8 | 4 | 8 |
| 7 | 0111, 1000 | 1,2,4,7 | no | 8 | 4 | 8 |

The expectation is consequently

    E R = [2(0+8+6+8+6+8+8+8)]/16
        = 104/16 = 13/2 = 52/8 > 51/8.

The maximum is computed for each global state before averaging. No maximum/expectation exchange, score normalization, or equality between this envelope and the original score is asserted.

## All fifteen actual restrictions

Every hyperplane has normal z=(s,h). It contains frequency 8 exactly when h=0. If h=1, its frequencies form t=s dot u, giving eight graph planes indexed by s=0,...,7. If h=0, then s is nonzero and u ranges over the two-dimensional kernel of s; the plane contains 8 and both t-values of each of the three nonzero u in that kernel. These are seven further planes. The following two tables therefore cover every nonzero normal z=1,...,15 exactly once.

### The eight graph planes: complete T0 representation attack

Each graph plane has all four surviving classes and the same frequency-labeled unordered edge list in u coordinates. A map F from the T0 frequencies j=1,...,7 to u is

    F(1),...,F(7) = 1,7,6,2,3,5,4.

Its basis images F(1)=1, F(2)=7, F(4)=2 are independent: their nonzero linear combinations are precisely the seven distinct displayed nonzero vectors. Its required sums are F(3)=1+7=6, F(5)=1+2=3, F(6)=7+2=5, F(7)=1+7+2=4. Thus F is a linear isomorphism and matches every edge with the same class names. The graph map u -> u+8(s dot u) is also linear and injective, proving the claimed transport to each actual plane.

The actual endpoint-flip function relative to increasing class order is q_s(u)=1_(u=1)+(s dot u)(1_(u=3)+1_(u=5)). This follows from the actual reversals 1,9,11,13, including both t-values at u=1. The T0 constraint set S1={1,2,4,7} maps to {1,7,2,4}; only u=1 in that set is flipped. Therefore its parity is 1 in every one of the eight planes, whereas the catalog requires 0.

Failing in one representation alone would be insufficient. Here the candidate correctly excludes every alternative representation. The T0 unordered graph is K4 with exactly one doubled edge, 01. Every vertex permutation preserving this graph must preserve the sets {0,1} and {2,3}, hence is generated by alpha=(01) and beta=(23). If the vertices are fixed, each of the five single-edge frequencies 3,4,5,6,7 is fixed. These span F2^3, since 1=4+5, 2=4+6, and 4 itself is present. Thus a linear frequency map fixing the classes is the identity, even though two edges have the same endpoints. There can be at most one linear realization for each vertex permutation.

The four possibilities all have the candidate's realizations. Alpha fixes 1,2,3 and sends 4,5,6,7 to 5,4,7,6; its images on basis 1,2,4 are 1,2,5 and the sums verify linearity. Beta fixes 1,2,3 and sends 4,5,6,7 to 7,6,5,4; basis images 1,2,7 similarly verify linearity. Their compositions supply the other two possibilities.

Let S2={1,2,5,6}, the other T0 constraint. Alpha interchanges S1 and S2; its class relabeling reverses just the two endpoints at frequencies 1 and 2, so its added parity is 0 on each constraint. Beta preserves S1 and S2 and reverses just frequency 3, outside both. Consequently the condition that both constraint parities vanish is invariant under all four possible changes of representation. The actual failed constraint cannot be repaired by a different linear frequency identification or class canonicalization.

| Normal z | s | Actual seven nonzero frequencies | Surviving classes | Exclusion |
|---:|---:|---|---|---|
| 8 | 0 | 1,2,3,4,5,6,7 | 0,1,2,3 | T0 constraint parity 1, invariant under every alternative representation |
| 9 | 1 | 2,4,6,9,11,13,15 | 0,1,2,3 | Same proved invariant |
| 10 | 2 | 1,4,5,10,11,14,15 | 0,1,2,3 | Same proved invariant |
| 11 | 3 | 3,4,7,9,10,13,14 | 0,1,2,3 | Same proved invariant |
| 12 | 4 | 1,2,3,12,13,14,15 | 0,1,2,3 | Same proved invariant |
| 13 | 5 | 2,5,7,9,11,12,14 | 0,1,2,3 | Same proved invariant |
| 14 | 6 | 1,6,7,10,11,12,13 | 0,1,2,3 | Same proved invariant |
| 15 | 7 | 3,5,6,9,10,12,15 | 0,1,2,3 | Same proved invariant |

For completeness, T1 has a different unordered graph (four distinct edges, versus T0's six). T2 and T3 each have five nonempty classes, and T4 has six. A linear frequency permutation, endpoint swap, or canonical relabeling preserves these class counts and graph distinctions. Thus no other template rescues any of these eight planes.

### The seven planes containing 8: actual classes and endpoint parities

The nonzero triples in the kernels are listed individually below. The seven possible triples {a,b,a+b} exhaust the two-dimensional subspaces: each of the seven possible a has six choices of b outside its span, and each triple is counted by its six ordered distinct pairs, giving seven. The direct association with each normal also checks that no plane was lost or repeated.

For T1, write the three doubled-edge reversal parities as p01, p03, p13. Its repeated frequency groups are {1,2}, {4,7}, {5,6}; the two allowed masks require p01+p03=0 and p01+p13=0. Hence all three parities must agree in every catalog member. This is a representation-independent necessary condition: changing a class ordering reverses both occurrences of an edge and does not change their XOR, and any frequency transport or graph isomorphism only permutes the three doubled-edge groups. No assertion that every graph isomorphism is a linear transport is needed for this exclusion.

In the table, an exponent is an edge multiplicity. All listed classes are actual nonempty intersections with this plane.

| Normal z | Nonzero u triple K | Actual seven nonzero frequencies | Surviving classes | Actual unordered edges | Complete exclusion |
|---:|---|---|---|---|---|
| 1 | 2,4,6 | 2,4,6,8,10,12,14 | 0,2,3 | 02^2,03^2,23^3 | Three classes excludes every template; also multiplicity 3 excludes every template |
| 2 | 1,4,5 | 1,4,5,8,9,12,13 | 0,1,2,3 | 01^2,03^2,13^2,23 | T1 doubled-edge parities are 0,0,1; T0 graph differs; T2–T4 class counts differ |
| 3 | 3,4,7 | 3,4,7,8,11,12,15 | 0,1,2,3 | 12^2,03^2,01^2,23 | Four-cycle: neither T0 nor T1 graph; T2–T4 class counts differ |
| 4 | 1,2,3 | 1,2,3,8,9,10,11 | 0,1,2,3 | 01^2,02^2,12^2,23 | T1 doubled-edge parities are 0,0,1; T0 graph differs; T2–T4 class counts differ |
| 5 | 2,5,7 | 2,5,7,8,10,13,15 | 0,1,2,3 | 02^2,13^2,01^2,23 | Four-cycle: neither T0 nor T1 graph; T2–T4 class counts differ |
| 6 | 1,6,7 | 1,6,7,8,9,14,15 | 0,1,2,3 | 01^4,23^3 | Multiplicities 4 and 3 exclude all five templates; this actual graph is disconnected |
| 7 | 3,5,6 | 3,5,6,8,11,13,14 | 1,2,3 | 12^2,13^2,23^3 | Three classes excludes every template; also multiplicity 3 excludes every template |

For z=4, frequencies 1 and 9 are both reversed on edge 01, neither 2 nor 10 is reversed on edge 02, and only 11 is reversed among 3 and 11 on edge 12. The group parities are therefore 0,0,1. For z=2, the same 01 pair has parity 0, neither 4 nor 12 is reversed on edge 03, and only 13 is reversed among 5 and 13 on edge 13, again giving 0,0,1. A representation change cannot make these three values equal. These are orientation arguments on actual tokens, not an inference from the unordered graph alone.

Every catalog template has at least four classes and every edge multiplicity is at most two, as inspection of the five literal template lists shows. T0 has six distinct edges. T1 is a triangle with a pendant edge, whereas each cycle case above has four vertices of simple-graph degree two. T2 is not presumed connected: it is excluded using its five classes or, where applicable, its maximum multiplicity two. Thus the disconnected-template exception does not invalidate the graph exclusions.

All fifteen restrictions inherit separation from the global endpoint list. The tables and invariant arguments exclude literal catalog membership for each actual inherited partition; by the fixed S-0001 definition, each is nonsharp.

## Checklist disposition: AC-001 through AC-037

“Not invoked” below means that this specific existential auxiliary proof makes no claim requiring the corresponding construction. It is not a claim that the listed failure mode is impossible in the larger target problem.

| Check | Disposition and hostile finding |
|---|---|
| AC-001 | Pass within scope. A score of one partition, the optimum, and the envelope are not identified. Only the envelope assertion is refuted. |
| AC-002 | Pass within scope. All thirty tokens are listed above; all sixteen original assignments and sixteen z are covered. C=4 is enough for this existential counterexample; no claim over all class counts is made. The envelope's zero z is included. |
| AC-003 | Pass. Four original class-bit identities are retained. No local independence is asserted. |
| AC-004 | Pass. Every H_z is listed by actual normal and frequencies, with inherited surviving classes and no split or merge. |
| AC-005 | Pass relative to the fixed catalog. Linear T0 transport and exhaustive changes of its representation are proved. T1 exclusion is a necessary invariant for every representation. Catalog cardinality 3920 is not used as evidence. |
| AC-006 | Pass. Every actual endpoint pair has distinct classes; arbitrary cross-frequency equalities are exactly those in the witness. |
| AC-007 | Pass for the witness. Actual parallel edges and high class sizes are retained; H_6 is disconnected; H_1 and H_7 lose a class. Singleton or other graph families are not excluded by a purported universal classification. |
| AC-008 | Pass. Each statewise envelope maximum is proved before averaging. Containment gives a lower bound and eight-member row sets give the matching upper bound in the correct directions. No relaxation to A4 is asserted. |
| AC-009 | Not invoked. No sevenfold incidence sum or local 161/32-to-global deduction is made. |
| AC-010 | Pass. Frequency maps are linear on basis and all sums; endpoint reversals from class swaps are explicitly included; all T0 representation automorphisms are covered. The r reduction has an exact two-preimage proof. No affine row shift or constant-term transformation is used. |
| AC-011 | Pass. The proof derives a finite witness's exact envelope and local membership exclusions from the displayed data, with no target-equivalent compatibility premise. |
| AC-012 | Pass. Coverage is analytic and complete for the witness; the exact excess is 1/8. No floating-point or finite-search evidence substitutes for a universal assertion. |
| AC-013 | Scope respected. Validity and all local hypotheses are proved, and the contracted envelope inequality is strictly violated. No strict original-score violation is proved or claimed, so this is not a target refutation. |
| AC-014 | Not invoked. No equality optimum, matching lower-bound partition, or game consequence is asserted. |
| AC-015 | Pass within authorized mathematical scope. Exact v2 inputs are hashed. Only S-0001 definitions/catalog are used; the provenance sentence in the proof supplies no dependency. This same-family review does not promote the claim. |
| AC-016 | UNASSESSED. The reconstruction brief is an expressly excluded input. Its hint count, encoding, and leakage properties were not inspected or certified. |
| AC-017 | No incompatibility claim is invoked. The exact state table includes original all-zero and all-one states, both r=0, and every one-selected-class state. This witness has no one-active-token class-bit state because every class has size at least seven. |
| AC-018 | Not invoked. No deficit-plus-incidence identity is treated as a quantitative target proof. |
| AC-019 | Pass. The actual coordinate sets and their dot products with z are retained. A support-size or weight-enumerator surrogate is not used for the r=2,4 maxima. |
| AC-020 | Pass in the analogous relevant order. A maximum is computed separately at each original state before expectation. No polynomials or minimum-exponent aggregation are used. |
| AC-021 | Pass. Actual endpoint b-orientation is essential in both T0 and T1 exclusions, and is explicitly retained. |
| AC-022 | Scope respected. This is one four-class counterexample, not a universal forbidden-pattern theorem. The thirty-singleton partition is not implicitly declared covered by a graph classification. |
| AC-023 | Pass. The full independent fair four-bit law is reduced bijectively to `(e0,r)`. No covariance or pairwise-independence replacement occurs. |
| AC-024 | Not invoked. No class coarsening or monotonicity assumption is used. |
| AC-025 | Not invoked. No Fourier-width normalization or A4 rescaling is asserted; the expectation is the definition of R in the contract. |
| AC-026 | Not invoked. No common global maximizer is inferred from pairwise intersections; the envelope maximizers/caps are analyzed directly. |
| AC-027 | Not invoked. No static/state-dependent packing or transversal interchange occurs. |
| AC-028 | Pass by direct object. The global token-class map is explicitly given first, so local restrictions require no gluing theorem or inferred transitivity. |
| AC-029 | Not invoked. No class-selection endpoint-parity polynomial is checked only on a basis. The parity tests here are explicit XOR constraints on deterministic endpoint-flip data; the s dependence is checked for every s by the formula. |
| AC-030 | Not invoked. No component-averaging reduction changes the witness or creates unexamined sharp leaves. |
| AC-031 | Pass for the potentially related range issue. Bounds used for R have explicit equality witnesses and the r law has a bijective image-count proof. Original endpoint orientations are separately checked for local sharpness. No saturated sum of Fourier range bounds is assumed. |
| AC-032 | Not invoked as a uniqueness claim. For the eleven-point cuts the proof needs only that a specified Q_(r,0) is contained and every Q_z has eight points. No assertion that a different affine eight-set cannot occur is used. |
| AC-033 | Pass. T2's disconnected graph is never ruled out by connectedness. All graph exclusions check its five classes or its multiplicity cap. The actual disconnected H_6 is handled. |
| AC-034 | Pass. T0 uses a linear transport on every frequency, with all endpoint adjustments included, and proves all alternative linear representations are covered. T1 uses a necessary condition even under arbitrary edge-group permutations, so no unlabelled-to-linear orbit implication is needed. |
| AC-035 | Not invoked. No coefficient feasibility, output-mean, total-variation, or common-output realization claim occurs. |
| AC-036 | Not invoked. Only the exact fixed sharp catalog is excluded; classifications at different score thresholds are not combined. No bound for intermediate score ranges or global incidence is claimed. |
| AC-037 | Pass. H_1, corresponding to triple 246, has exactly classes 0,2,3; H_7, corresponding to triple 356, has exactly classes 1,2,3. The other thirteen restrictions have exactly four surviving classes. Both disappearing classes are deleted, not retained artificially. |

## Final determination

The exact v2 proof establishes the exact v2 contract using the allowed S-0001 definitions: a valid four-class all-separated partition, fifteen actual nonsharp restrictions, and E R=13/2. This refutes only the named auxiliary assertion E R<=51/8 on that domain. There is no counterexample to the proof's mathematical claims in this hostile review and no required mathematical correction identified.

Excluded material, particularly the reconstruction brief, remains unassessed. No claim of independent-family review, promotion, route closure, an original A4 value, or target resolution is made. This report and its intake manifest are frozen audit artifacts; any correction must be a separately named append-only artifact, not an overwrite.
