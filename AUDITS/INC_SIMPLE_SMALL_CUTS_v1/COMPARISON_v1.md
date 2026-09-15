# Exact comparison — `INC-SIMPLE-SMALL-CUTS-001`, version 1

Verdict: **NONVALIDATING**.

Status of every mathematical assertion and the alternate argument assessed here: **candidate**. This record does not promote either argument and does not assume any unseen audit outcome.

## Exact binding and scope

This comparison binds the following exact versions:

- Candidate: `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/CANDIDATE_PROOF_v1.md`, SHA256 `ed727f4f42e71aaa2a67bf7178db3e456b18d7431ece510bddbf36f2fa26cc87`.
- Contract: `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/CLAIM_CONTRACT_v1.md`, SHA256 `2c7ede950af17f4ee45ed3fdb3bb1058cc1fdf340bd5e52fc24a8cf763d2b503`.
- Accepted brief: `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/PREAUDIT_BRIEF_v2.md`, SHA256 `5178efbf7e38d0a6092fa69a3a23c4b4298461f5b00645931e582d8f8dc38d65`.
- Reconstruction: `AUDITS/INC_SIMPLE_SMALL_CUTS_v1/RECONSTRUCTION_v1.md`, SHA256 `9f71641b96daa5a5eebae27e2e256c241408015bd141af4e0669e7eaa362cc83`.

Promoted dependencies are empty for both arguments. The complete seven-file actual input inventory is in `COMPARISON_INPUT_MANIFEST_v1.md`. File references appearing in the supplied manifests were not followed. All mathematical checking for this record was analytic; no mathematical computation or external source was used.

The reconstruction is a complete, analytically correct proof of the contract. The nonvalidating verdict is a mechanism mismatch, not a mathematical refutation of the contract or either argument: the reconstruction replaces the candidate's central correction for cuts with one or two edges, including cuts from pairs of leaves, by an exact correction over all singleton-vertex cuts. It then supplies different degree bounds to complete the argument. This bypasses the candidate's central leaf-pair collision step rather than independently reconstructing it.

## Contract, quantifier, and object mapping

| Required item | Candidate implementation | Reconstruction implementation | Assessment |
| --- | --- | --- | --- |
| A finite connected simple graph with exactly \(15\) edges | Exact theorem, with \(n=|B|\) | Statement, with \(C=|B|\) | Identical graph domain; \(n=C\). |
| Every vertex count in \(\{7,8,9\}\) | Separate terminal evaluations and probability conversions | Sections 3–5 cover all three counts | No omitted count or extra restriction. |
| Every bijection \(\ell:E\to\mathbb F_2^4\setminus\{0\}\) | Used for distinct edge labels and all hyperplane counts | Same use throughout | No special label configuration or symmetry reduction. |
| Independent uniform bits on all original vertices | Linear cut map with two-element kernel | Equality of cuts only for complementary vertex subsets | Both give the uniform law on \(2^{C-1}\) cuts from all \(2^C\) assignments. |
| The exact support \(D_\varepsilon\) | Label image of the cut of the bit-one vertices | Same definition and cut interpretation | Same random object; no quotient changes its law. |
| All nonzero \(z\in\mathbb F_2^4\), with \(Q_z=\{a:a\cdot z=1\}\) | Covered cut means membership in at least one such set | Good cut means the same event | Same union and same complement event. |
| The empty support is covered | Zero cut counted once in the union | Empty cut counted once by the initial \(1\) | Exact convention preserved. |
| Bounds \(25/64,13/32,47/128\) | All three displayed as conclusions | Gives \(1/2\ge25/64\), then the other two exact requested bounds | The stronger first bound implies the same required output; this alone is not a claim mismatch. |
| No promoted dependency | Self-contained proofs | Self-contained proofs | No changed external premise. |
| No hat-score conclusion in this contract | Explicit final scope limitation | No such inference made | Both remain auxiliary graph statements. |

Some symbols have different meanings and must not be identified by spelling. The candidate's covered-cut count \(N\) is the reconstruction's \(U\). The reconstruction's \(N\) counts vertices whose singleton cuts are covered. The candidate's rank-four count \(m\) is the reconstruction's \(a\). The candidate's cut-space symbol \(K\) differs from the reconstruction's clique-count symbol \(K\). The candidate's \(a_1,a_2\) count cuts by edge-support size, whereas the reconstruction's Section 4 symbols \(a_1,a_2\) count vertices by degree. The candidate's \(t\) counts a type of hyperplane subgraph; the reconstruction's Section 3 \(t\) counts cliques lost under deletion. The isolated-incidence total \(I\) has the same meaning in both proofs.

The reconstruction writes \(H_z=\{a:a\cdot z=0\}\), including the zero vector as a vector-space element, whereas the candidate omits zero from its displayed label set. This has no effect: zero labels occur on no edge, and both spanning subgraphs have exactly the same seven edges.

## Analytic correctness of the complete reconstruction

### Cut law, ranks, and union counting

Equality of \(\delta(S)\) and \(\delta(T)\) gives an empty cut for \(S\mathbin\triangle T\). Connectedness forces this subset to be empty or all vertices. Thus every cut has exactly two original bit assignments, including the empty cut. The reconstruction's probability expression is exact.

The hyperplane subgraph has seven edges under any allowed labelling. If its component ranks sum to at most three, merging two ranks increases the maximal simple-graph edge bound by their nonnegative product; consequently it has at most six edges. Therefore every graphic rank is at least four. Being constant on each hyperplane component gives exactly \(2^{C-r_z-1}\) covered cuts for that hyperplane. The nonempty incidence bounds in reconstruction equation (1) are consequently \(15+2a\), \(45+4a\), and \(105+8a\). All isolated vertices are included in the component count.

For each vertex \(v\), its singleton cut appears in exactly \(m_v\) hyperplanes. It is nonempty. Two different singleton cuts could coincide only if the two-element vertex subset had empty boundary, impossible for a connected graph on at least seven vertices. The covered singleton cuts can therefore be subtracted independently, each by its exact excess multiplicity \(m_v-1\). Reconstruction equation (2), \(U\le1+S_0-I+N\), follows in the correct direction; uncounted excesses are nonnegative. No independence between hyperplane events is used.

A rank-four, seven-edge simple graph has either one five-vertex nontrivial component or a complete four-vertex component and a separate edge. Component-rank partitions with all parts at most two cannot supply seven edges. The two allowed forms have \(C-5\) and \(C-6\) isolated vertices. Six distinct nonzero labels on a fixed complete four-vertex subgraph have span dimension at least three, hence are orthogonal to at most one nonzero vector in the four-dimensional binary space. A fixed clique can therefore account for at most one exceptional hyperplane. Summing isolation incidences gives reconstruction equation (3). Substitution into equation (2) gives every coefficient in reconstruction equation (4), including the cancellation of \(I\) for \(C=7\).

### Complete four-vertex subgraph bound

In the reconstruction's deletion procedure, a vertex of degree at most two loses no clique, and a degree-three vertex loses one clique exactly when its neighbors form a triangle. In that event the remaining component stays connected: every remaining vertex connects to a former neighbor, and those neighbors remain mutually connected. The cycle-rank decrease is exactly two. In any other deletion of positive degree \(d\), the former component splits into at most \(d\) components, so the cycle-rank decrease is nonnegative. An isolated-vertex deletion preserves cycle rank. This proves the resource inequality in reconstruction equation (6), including cases where intermediate graphs are disconnected.

A nonempty terminal graph of minimum degree at least four has components of at least five vertices. With at most nine vertices it is connected, and with at most fifteen edges it has at most seven vertices. The remaining vertex sets induce subgraphs, so contracting the terminal connected graph in the original graph leaves precisely the external edges; connectedness proves equation (7).

For five terminal vertices, the terminal graph is complete with clique count five and cycle rank six. The deletion budget permits at most one, one, and zero further lost cliques for the three original vertex counts. For six terminal vertices, minimum degree four forces missing edges to be a matching. The external-edge bound excludes a complete six-vertex graph. The possible edge counts are twelve, thirteen, and fourteen, with clique counts zero, four, and nine and cycle ranks seven, eight, and nine. The matching arguments in the reconstruction give exactly those counts, and its permitted-row and deletion-budget arithmetic is correct for each original vertex count.

For seven terminal vertices, the permissible edge counts are fourteen or fifteen. At fourteen edges the complement is a graph of degree two at every vertex, hence a seven-cycle or the disjoint union of a three-cycle and a four-cycle. Both have independence number three. At fifteen edges the complement has maximum degree two and exactly one path component, counting an isolated vertex as a path. Its displayed six path/cycle decompositions exhaust seven vertices. Their independent four-set counts are respectively one, zero, two, zero, two, and zero, as justified by the path endpoints and alternating cycle sets. The remaining cycle-rank budgets permit no lost clique in these cases. The reconstruction consequently proves precisely the clique bounds \(9,6,5\) used later, without computational enumeration or an external extremal theorem.

### Isolated-incidence bounds and final arithmetic

For each vertex the defining equations \(\ell(e)\cdot z=1\) either have no solution or have \(2^{4-r}\) solutions, where \(r\) is the incident-label rank. A consistent restriction is a nonzero linear functional on that span, so at most \(2^{r-1}\) distinct labels can receive value one. This proves all degree cases in reconstruction equation (8); zero is never a counted solution. Connectedness excludes degree-zero vertices and simplicity bounds degree by \(C-1\).

For eight vertices, each displayed incidence bound is at most \(9-d_v\) for every degree from one through seven. The degree sum thirty therefore gives \(I\le42\).

For nine vertices, four degree-one vertices would leave at most ten edges among the other five vertices and at most four edges incident to the selected leaves, contradicting fifteen edges. Eight vertices of degree at most two would force total degree at most twenty-four. Thus the reconstruction's bounds on leaf count and on \(L\) are valid. Counting all edges by high-degree internal edges plus low-degree incidences gives equation (11) as an upper bound even if a low-degree edge is counted twice. Its values for \(L=5,6,7\) correctly imply every stated bound on degree-two vertices for each leaf count. The resulting incidence estimate is at most thirty-seven: the only coarse bound of thirty-eight has three leaves and one degree-two vertex, making the other five degrees sum to twenty-five, so at least one degree is at least five and its incidence contribution improves from two to at most one. No additional structural assumption is used.

Finally reconstruction equation (4) gives \(U\le32,76,162\), respectively. With the exact cut denominators \(64,128,256\), these yield \(1/2\), \(13/32\), and \(47/128\). All three contract conclusions follow. Bridges, leaves, other low-degree vertices, arbitrary bijective labels, disconnected intermediate and hyperplane graphs, isolated hyperplane vertices, the empty cut, and all original bit assignments are covered. Parallel edges and globally disconnected graphs are outside this exact contract; the reconstruction does not silently extend to them.

## Accepted brief and candidate-mechanism comparison

The accepted brief names graphic ranks of hyperplane subgraphs, small cuts, complete four-vertex subgraphs, and cycle rank. The reconstruction uses graphic ranks, clique incidence, and cycle rank directly. It also counts singleton-vertex cuts, which include cuts of one or two edges when the vertex has low degree, but its decisive correction is not limited by edge-support size. It is compatible with the broad subjects named in that one-sentence hint. That broad compatibility does not by itself establish reconstruction of the candidate's actual mechanism.

Several parts are the same mechanism with legitimate differences of internal derivation. Both arguments use the exact cut law, the graphic-rank floor, the rank-four component classification, the unique hyperplane attached to a clique, and a cycle-rank budget for clique counting. The candidate proves a table bound for every connected simple graph of cycle rank at most nine; the reconstruction obtains the required three clique bounds by deleting low-degree vertices and inspecting the small terminal graph. Both supply the same clique-count interface from cycle rank and simplicity, with no new dependency. This difference alone would not cause a nonvalidating verdict.

The central overlap correction does change. Write \(T=\sum_{z\ne0}(|K_z|-1)\), use \(b_1,b_2\) for the numbers of cuts with one and two edges, and let \(u,v\) count vertices of degrees one and two. Candidate equations (9) and (10) prove

\[
N_{\mathrm{covered}}\le1+T-7b_1-3b_2
\le1+T-7u-3v-3\binom u2.
\]

The term \(3\binom u2\) specifically depends on cuts arising from pairs of leaves and on the proof that those cuts do not collide with each other or with degree-two singleton cuts. The candidate combines this correction with a degree-based upper bound on \(I\) and, in the nine-vertex case, a split according to the existence of a complete four-vertex subgraph.

The reconstruction instead proves

\[
U\le1+T-\sum_{v:m_v>0}(m_v-1)=1+T-I+N_{\star},
\qquad N_{\star}\le C.
\]

This correction includes singleton cuts of vertices of degree at least three and contains no cut from a pair of leaves. It uses the exact same isolated-incidence total that constrains rank-four hyperplanes, so it cancels that quantity directly before applying new degree bounds. In particular, the reconstruction never proves or uses the leaf-pair lower bound on \(b_2\), never reconstructs its cross-collision argument, and does not reproduce the candidate's nine-vertex clique-existence split. It replaces those steps by \(I\le42\) and \(I\le37\) in the respective cases and obtains a stronger seven-vertex result.

These are different selected families of cuts and different terminal inequalities, not renamed variables or alternative proofs of the candidate's central small-edge-cut lemma. Their shared union-counting framework is too broad to remove this mismatch. No hostile-audit record was seen, so this record does not assert that any bypassed step was actually disputed by an auditor; the bypass concerns the central step identifiable directly from the candidate.

## Disposition

The exact reconstruction is preserved immutably at `AUDITS/INC_SIMPLE_SMALL_CUTS_v1/RECONSTRUCTION_v1.md`. It is a mathematically complete alternate **candidate** for the same contract and can be packaged as a new candidate with a frozen contract and appropriately bounded reconstruction brief. That alternate must receive its own full verification cadence. Its proof cannot be substituted into the current candidate version while retaining this version's audit identity.

This comparison therefore does not confer verifier-backed status on `CANDIDATE_PROOF_v1.md`. It supplies no refutation of that candidate and no resolution of the full fixed hat-problem statement. No claim is promoted by this record.
