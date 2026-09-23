# Exact comparison — `INC_SIMPLE_SMALL_v1`, version 1

**Verdict: NONVALIDATING for the exact original candidate.** The reconstruction satisfies the same theorem-only contract and its complete argument passes this comparator's mathematical check, but it bypasses the candidate's central bridge-count and leaf-core completion steps. It therefore cannot validate that candidate under the prescribed comparison rule. The reconstruction should enter a new candidate cadence.

Status of mathematical assertions in this comparison: **candidate**. This record neither promotes a result nor assumes any unseen audit has passed.

## Exact version binding

- Candidate: `CANDIDATES/INC_SIMPLE_SMALL_v1/CANDIDATE_PROOF_v1.md`, SHA256 `54e3a2f7ca1310ffc489ddc9fc128844596479e1a859a5cbd36e8d85ecff3daa`.
- Contract: `CANDIDATES/INC_SIMPLE_SMALL_v1/CLAIM_CONTRACT_v1.md`, SHA256 `100b42bb813602d83bfc36205a7afbedd96c8cc24fbdb904e3ee518b6b6bbfc2`.
- Accepted brief supplied to this role: `CANDIDATES/INC_SIMPLE_SMALL_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `9a9e20b1ae7998eb03cb17bcd17f46b68e30ebb0240b95c8186b1cc0623ec607`.
- Reconstruction: `AUDITS/INC_SIMPLE_SMALL_v1/RECONSTRUCTION_v1.md`, SHA256 `bc3d4a8791f574c76feed1bf2102ab94b185d15597e01a83034805b02fe83bf0`.
- Comparator access manifest: `AUDITS/INC_SIMPLE_SMALL_v1/COMPARISON_INPUT_MANIFEST_v1.md`, SHA256 `fb86440b48742322dd63a95278bf15067fbf3f5db5943fb0af6c405f3d022dc7`.

All seven actual input hashes, including both producer manifests and `STATEMENT.md`, are recorded in that access manifest. No file named by a producer manifest was followed. There are no promoted dependencies to map.

## Contract, objects, law, and outputs

| Requirement | Candidate implementation | Reconstruction implementation | Comparison |
| --- | --- | --- | --- |
| Arbitrary connected simple graph with fifteen edges and vertex count in the prescribed set | (G), (Cin{7,8,9}), Section 1 | (G), (nin{7,8,9}), opening section | Exact match under (n=C). |
| Every bijection onto the nonzero frequencies | Distinct labels comprising (Vsetminus{0}), (V=mathbb F_2^4) | The same fifteen labels and explicit identification through the given bijection | No average over labels or extra frequency hypothesis. |
| Original independent fair vertex bits | Uniform cut-space image of dimension (C-1), with two preimages per cut | Uniform image (K) with (2^{n-1}) elements, with two preimages per cut | Same probability law, not independent local laws. |
| Support contained in some affine half | Good cuts contained in some (Q_z), (z
e0) | Covered cuts contained in some (Q_z), (z
e0) | Same existential support test and same complementary event. |
| Empty support | Included in every good subspace | Included in every covered subspace | Both count the zero cut once in the union. |
| Hyperplanes and isolated vertices | (H_z) includes zero, but only its seven nonzero labels give graph edges; all original vertices retained | (H_z) denotes the seven nonzero labels; all original vertices retained in (G_z) | Notational difference only; edge sets and ranks coincide. |
| All three required probability inequalities | Final bounds (3/8), (25/64), (93/256) | Stronger final bounds (25/64), (13/32), (47/128), explicitly implying the contract | Required conclusions supplied. |
| No premise about token scores or none-sharp restrictions | Explicitly disclaims a full hat-problem conclusion | Explicitly disclaims that conclusion | Neither argument resolves the fixed target by itself. |
| Promoted dependencies and required proof output | None; self-contained analytic proof | None; self-contained analytic proof | No dependency substitution or missing required output. |

The reconstruction's notation (K) means its cut space; the candidate's (K) means the number of complete four-vertex subgraphs. In the comparison below the latter is written (k_4(G)). The candidate's (n_4,J,g) map to the reconstruction's (m,t,N), respectively.

## Complete mathematical check of the reconstruction

No mathematical computation was used. The following checks cover each component on which its conclusion depends.

1. **Cut law and local dimensions.** Connectedness makes the kernel of the vertex-to-edge map precisely the two constant assignments. Constancy on every component of (G_z) gives (2^{c_z}) admissible assignments, hence (2^{c_z-1}=2^{n-r_z-1}) global cut vectors. This preserves the original law even when a local subgraph has isolated vertices or several nontrivial components.

2. **Cycle-rank clique induction.** The displayed function (F) is nondecreasing. Its listed contributing pairs exhaust the pairs with both arguments at least three and sum at most nine; arguments below three contribute zero and are handled by monotonicity. Repeated pairwise superadditivity covers any number of summands. At a cut vertex, the induced pieces are smaller connected graphs, their cycle ranks add, and a clique cannot span different components after removing the cut vertex. For a graph on at least three vertices with no cut vertex, minimum degree is at least two and deletion of the chosen vertex leaves a connected graph. Minimum degree at least five implies at least six vertices and cycle rank at least ten, excluding that case. A vertex of degree (d) lies in at most (inom d3) four-vertex cliques, and deletion lowers cycle rank by (d-1). The finite displayed inequalities for degrees three and four are correct at every listed argument; their respective domains start at cycle ranks three and six because of the minimum-degree edge bounds. Degree two follows by monotonicity. The base cases and nonnegative cycle-rank range are covered. Thus the reconstruction supplies its own proofs of (k_4(G)le9,6,5) for the three vertex counts.

3. **Rank-four classification and isolation incidence.** The edge upper bound (sum_iinom{r_i+1}{2}leinom{1+sum_i r_i}{2}) implies local rank at least four. The partitions of rank four listed in the reconstruction exhaust all possible nontrivial-component ranks. Its two possible seven-edge forms and their isolated-vertex counts follow. A four-vertex clique has six labels, which, when contained in a frequency hyperplane, span that unique three-dimensional hyperplane. Consequently (tle k_4(G)). Counting isolated vertices in rank-four hyperplanes gives ((n-5)m-tle I), in the correct direction.

4. **Isolation bounds by vertex degree.** Each incident edge has a distinct nonzero label. One prescribed dot product of one has eight solutions, two have four because the labels are independent, and a consistent system on at least three distinct labels has rank at least three. Rank two would contain exactly the three nonzero vectors of a plane, for which prescribing all three dot products as one is inconsistent. Thus vertices of degree at least three contribute at most two isolations. This verifies (Ile2n+6u+2v); connectedness excludes degree zero.

5. **Corrected union bound.** Each nonzero covered cut contributes its coverage multiplicity to (sum_z(|K_z|-1)). A one-edge support has multiplicity eight and a two-edge support has multiplicity four, for every label bijection. Subtracting seven and three respectively leaves one count for each such cut. Every other covered nonzero cut retains at least one count. Therefore the direction of equation (2) is correct, with no independence assumption across hyperplanes.

6. **Distinct small cuts.** Leaf edges are distinct because a connected graph here cannot have an edge joining two leaves. Each degree-two vertex gives a distinct two-edge cut: two different vertices of a simple graph can share at most their mutual edge among their incident edge sets, so their two-element incident sets cannot coincide. Each pair of leaves gives the corresponding distinct pair of leaf edges. A collision with a degree-two vertex's incident set forces that vertex to be adjacent to both leaves and to no other vertices; it would give an isolated three-vertex component. Connectedness and (nge7) exclude this. Thus (a_1ge u) and (a_2ge v+inom u2) are valid simultaneous lower bounds.

7. **Final substitutions and exhaustion.** Substitution gives (Nle39-u-v-3inom u2le39) when (n=7). When (n=8), the bound is (Nle226/3+u-v/3-3inom u2); the maximum of (u-3inom u2) on nonnegative integers is one, so integer-valuedness gives (Nle76). When (n=9) and a four-vertex clique exists, (u+vle5), giving (Nle157+4u-3inom u2le162), since the maximum of the final variable expression is five. When there is no such clique, (t=0) and (u+vle9) give (Nle151+4u-3inom u2le156). These cases are exhaustive. Conversion by the original cut counts (64,128,256) yields the stated stronger probabilities and all three contract inequalities.

No missing quantifier, false calculation, unproved external premise, or mathematical failure was found in this complete check of the reconstruction. This is a comparator finding about the exact reconstruction, not completion of that argument's separate verification cadence.

## Mechanism mapping and the decisive mismatch

Both arguments implement the brief's two broad hints: original vertex-bit cuts and frequency hyperplanes; elementary graph counting and binary linear algebra. They also share a substantial preliminary mechanism: express good cuts as a union of hyperplane cut subspaces, classify seven-edge rank-four graphs, and bound their number through isolation incidences and four-vertex cliques.

The final proof mechanisms nevertheless differ materially:

| Candidate step | Reconstruction treatment | Significance |
| --- | --- | --- |
| Section 3 proves graph-order and edge-count clique estimates by deletion and missing-edge counting. | Proves a general cycle-rank clique bound by induction across cut vertices and minimum-degree deletion. | A new self-contained intermediate mechanism, with a stronger nine-vertex clique bound. |
| Sections 5, 6, and 9 sharpen degree-based isolation counts and derive explicit bounds on the number of rank-four hyperplanes. | Uses the coarser uniform bound (Ile2n+6u+2v), compensated by additional cut multiplicity corrections. | It does not reconstruct the candidate's detailed degree cases or their rank-four conclusions. |
| Sections 4, 7, and 8 restrict how global bridges occur in rank-four hyperplanes, then divide by bridge count. | Avoids that bridge-incidence argument and all bridge-count cases. | Central candidate restrictions are bypassed rather than independently derived. |
| Section 10 deletes a unique leaf bridge, adds a missing edge in the eight-vertex core with the deleted label, proves rank-four persistence, imports the Section 6 bound, and subtracts seven for one bridge cut. | Makes no graph completion or local-rank transfer. It subtracts repeated counts for every leaf cut, degree-two cut, and pair-of-leaves cut in the original graph. | The candidate's decisive nine-vertex leaf case has no reconstructed counterpart. |

In particular, the candidate's final leaf case requires the statement that its original graph has at most eight rank-four hyperplanes after the completion argument. The reconstruction never proves that statement and does not need it. It instead obtains a union bound directly by the lower bound on distinct two-edge cuts. The stronger final probability is therefore not an independent validation of the candidate's central completion step.

The broad accepted hints are satisfied, and the exact contract is satisfied, but these facts alone do not meet the stricter requirement that the reconstruction validate the candidate's mechanism without bypassing its central step. No judgment about an unseen disputed audit step is needed for this conclusion.

## Required disposition

Record this comparison as **NONVALIDATING**, permanently bound to the exact versions above. Do not use it to advance the original candidate's status. Preserve the reconstruction as a new candidate argument and give it its own immutable contract, brief, leakage check, hostile audit, independent reconstruction, and comparison if the campaign elects to pursue it. This record finds a mechanism mismatch, not a refutation of the theorem or a mathematical disproof of the original candidate.
