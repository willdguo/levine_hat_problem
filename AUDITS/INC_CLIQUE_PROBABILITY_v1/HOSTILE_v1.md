# Hostile audit — <code>INC-CLIQUE-PROBABILITY-001</code>, version 1

Record: <code>HOSTILE_v1.md</code>. Verdict: **PASS for the exact auxiliary claim contract**.

Mathematical status in this record: **candidate**. This hostile verdict alone does not advance the claim to verifier-backed, promoted, or independently audited. It does not resolve the fixed target.

## Exact binding and isolation

The candidate is <code>CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CANDIDATE_PROOF_v1.md</code>, SHA256 <code>012f7a44d8402201d55f7d22b7b27ceccf04f104313437ffcb8aece16ed1cb06</code>. Its contract is <code>CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md</code>, SHA256 <code>d8e13c0d5316e4ac96a85ee460c2631b77d647aff134787ae35ce29a503cc49f</code>. The checklist is <code>AUDIT_CHECKLIST.md</code>, revision <code>AC-0009</code>, SHA256 <code>00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200</code>. The fixed statement is <code>STATEMENT.md</code>, revision <code>S-0001</code>, SHA256 <code>e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020</code>.

All four hashes matched the assignment, and all four files were read in full. There are no promoted dependencies. No referenced file, reconstruction brief, other audit, or route artifact was read. No mathematical computation or external source check was performed. The separate manifest records the full actual input scope.

## Contract and quantifiers

The proof addresses every connected simple graph with exactly fifteen edges and each allowed vertex count \(C\in\{7,8,9\}\), under every bijection of its actual edge set with \(\mathbb F_2^4\setminus\{0\}\). The number \(K\) counts actual four-element vertex subsets with all six edges, without a labelling or hyperplane restriction. All original independent uniform vertex-bit assignments remain in the probability law.

The event is the complement of containment in at least one \(Q_z\), with exactly the fifteen nonzero indices \(z\). The three required outputs match the contract, and no condition on \(K\), degrees, local connectivity, sharpness, or generic labels has been added.

Disconnected original graphs and parallel edges are excluded by the contract; a later application cannot treat them as covered without a separate reduction. This is explicitly an auxiliary probability theorem. It is not presented as a resolution of the none-sharp partition target.

## Proof-step review

### Original-bit multiplicity

The boundary symmetric-difference identity is valid over \(\mathbb F_2\). Equal cuts imply that the indexing subsets differ by a subset with empty boundary. Original connectedness forces that subset to be empty or the whole vertex set. Conversely both possibilities do give equal cuts. Thus each cut has exactly two indexing subsets, related by complementation. The complement involution has no fixed point on subsets of this nonempty vertex set.

There are therefore \(2^{C-1}\) cuts, each with probability \(2/2^C\). Injectivity of the edge labelling preserves distinctness of their label supports. Both constant assignments yield the empty cut, which is good because the empty support is contained in every \(Q_z\). Consequently \(p=1-U/2^{C-1}\) has the correct complement and denominator.

### Hyperplane families and charging

For every nonzero \(z\), the dot product defines a nonzero linear functional. Its three-dimensional kernel contains exactly seven nonzero vectors; label bijectivity gives exactly seven edges in \(G_z\). All original vertices, including new isolates, are retained.

A cut avoids the edges of \(G_z\) exactly when its vertex-subset indicator is constant on each component of \(G_z\). Precisely the \(2^{c_z}\) component unions index \(\mathcal U_z\). Original connectedness shows that complementary unions are the only duplicates. Thus \(|\mathcal U_z|=2^{c_z-1}\), even when \(G_z\) is highly disconnected.

A singleton subset is a component union exactly when its vertex is isolated. A two-vertex subset is a component union exactly when its two vertices are isolated or constitute a single component of order two. These alternatives are disjoint. This establishes the exact local counts \(i_z\) and \(\binom{i_z}{2}+j_z\).

Distinct nonempty subsets of size at most two cannot be complementary for \(C\ge7\), and cannot have empty boundary in the original connected graph. Their cuts and the empty cut are therefore all distinct. The global charging sets have the asserted sizes.

Equations (3) and (4) use a set containment followed by an ordinary union bound. They subtract exactly each family's intersection with the globally charged set. A charged cut that is not good only enlarges the upper bound. Repeated cuts outside that set likewise only enlarge it. The direction of the resulting upper bound on \(U\), and therefore lower bound on \(p\), is correct. No relation or independence between different hyperplanes is presumed.

### Component classification and clique injection

For nontrivial component orders \(r_i+1\), simplicity gives capacity \(\sum_i\binom{r_i+1}{2}\). With \(r=\sum_i r_i\), the identity
\[
\binom{r+1}{2}-\sum_i\binom{r_i+1}{2}=\sum_{i<j}r_i r_j
\]
is valid. Thus \(r\le3\) would allow at most six edges and is impossible.

The positive partitions of \(r=4\) are exactly \((4)\), \((3,1)\), \((2,2)\), \((2,1,1)\), and \((1,1,1,1)\), with capacities ten, seven, six, five, and four. Only the first two allow seven edges. The first gives one nontrivial connected component of order five. The second gives components of orders four and two; achieving seven edges forces both complete. Isolates contribute no rank or edges. Therefore the classification is exhaustive and yields \(c_z\le C-4\).

A Type B graph specifies a unique four-clique in the original graph. Its six edges have six distinct nonzero labels in \(H_z\). A binary space of dimension at most two contains at most three nonzero vectors, so the six labels span exactly the three-dimensional \(H_z\).

If two Type B indices selected the same four-element vertex subset, its six fixed edge labels would span both kernels. Nonzero binary functionals with the same kernel agree both on that kernel and on its complement, and hence are equal. Nondegeneracy of the dot product then makes their coefficient vectors equal. Thus the Type B indices inject into actual four-cliques and \(b\le K\). No disjointness of original cliques or extremal upper bound on \(K\) is used.

### Complete vertex-count cases and arithmetic

For \(C=7\), \(c_z\le3\). If \(c_z\le2\), then \(2^{c_z-1}-1-i_z\le1\). If \(c_z=3\), Type A has two isolates and contributes one; Type B has one isolate and contributes two. Thus every index contributes at most \(1+b_z\). Equation (3) gives \(U\le23+b\le23+K\); dividing by \(64\) gives the required \((41-K)/64\).

For \(C=8\), \(c_z\le4\). If \(c_z\le3\), the same expression is at most three, hence at most four. For \(c_z=4\), Type A has three isolates and contributes four; Type B has two isolates and contributes five. Thus every index contributes at most \(4+b_z\). Equation (3) gives \(U\le69+b\le69+K\); dividing by \(128\) gives \((59-K)/128\).

For \(C=9\), \(c_z\le5\). For the stated \(R_z\), if \(c_z\le3\), dropping its nonnegative subtractions gives \(R_z\le3\). If \(c_z=4\) with no isolate, four component orders at least two would sum to nine only as \(3,2,2,2\). Their total edge capacity is six, contradicting seven actual edges. Hence \(i_z\ge1\), giving \(R_z\le8-1-i_z\le6\).

If \(c_z=5\), the rank-four classification applies. Type A has \(i_z=4,j_z=0\) and \(R_z=16-1-4-6=5\). Type B has \(i_z=3,j_z=1\) and \(R_z=16-1-3-3-1=8\). Therefore \(R_z\le6+2b_z\) in every case. Equation (4) gives \(U\le1+9+36+90+2b=136+2b\le136+2K\); dividing by \(256\) gives \((120-2K)/256\).

Each \(G_z\) has a nonempty vertex set, so \(c_z\ge1\) throughout. All component cases and all contracted vertex counts are covered. A nonpositive displayed lower bound causes no difficulty because the same derivation did not assume its positivity.

## All checklist dispositions at <code>AC-0009</code>

Each disposition is limited to the exact auxiliary contract. Items beyond this scope are not claimed to have been solved for the fixed target.

| ID | Disposition and evidence |
|---|---|
| <code>AC-001</code> | Scope passed. Only graph probability inequalities are claimed, not a partition optimum or target refutation. |
| <code>AC-002</code> | No row maximum or thirty-token partition is evaluated. Every original bit assignment for each contracted graph size, including both constants, is counted. |
| <code>AC-003</code> | Passed. All cut families use the same original graph and bit law; their union estimate is deterministic. |
| <code>AC-004</code> | Passed for the graph operation. All fifteen nonzero indices occur and every \(G_z\) retains all vertices. Component constancy describes an event, not a modification of the global bits or partition classes. |
| <code>AC-005</code> | Not used. No sharp-catalog membership, numerical sharpness, or transport assertion occurs. |
| <code>AC-006</code> | Scope respected. Simple labelled graphs are the declared objects; no extension to arbitrary all-separated partitions is inferred. |
| <code>AC-007</code> | Original disconnected graphs and parallel edges are excluded explicitly by the contract. Arbitrary local component structures, isolates, order-two components, and unrestricted original degrees are handled. |
| <code>AC-008</code> | Passed. Charging bounds \(U\) above; its probability complement bounds \(p\) below. No maxima exchange or graph relaxation is used. |
| <code>AC-009</code> | The relevant incidence fact is proved: each nonzero kernel selects exactly seven edges. No local or global score bound is invoked. |
| <code>AC-010</code> | No symmetry reduction or orbit enumeration occurs. The kernel uniqueness argument preserves the actual labels. |
| <code>AC-011</code> | Passed. All necessary counting and compatibility assertions are proved directly, without the target or any equivalent global lemma. |
| <code>AC-012</code> | Passed. Integer partitions exhaust the classification, all allowed \(C\) are covered, and the arithmetic is exact. No experiment substitutes for universal proof. |
| <code>AC-013</code> | Not applicable: no target or route refutation is claimed. |
| <code>AC-014</code> | Not applicable: no matching partition, optimum equality, or game consequence is claimed. |
| <code>AC-015</code> | Passed. No promoted dependencies are used, and all necessary facts are established internally. This verdict alone does not promote the candidate. |
| <code>AC-016</code> | Separate leakage-lane check. No reconstruction brief is an authorized hostile input or a premise of the proof. No verdict on an unseen brief is supplied; the independent leakage check remains required. |
| <code>AC-017</code> | No maximizing-row incompatibility is asserted. Empty supports from both constants are good; every other assignment, including singleton active-vertex states, enters the exact cut count. |
| <code>AC-018</code> | No deficit identity is used as a target solution. The claim has a direct quantitative charging proof. |
| <code>AC-019</code> | Passed. Actual frequency placement is retained, with no weight-enumerator substitution. |
| <code>AC-020</code> | Not used. There are no summed polynomials, minimum-exponent extraction, or decoding claims. |
| <code>AC-021</code> | Scope respected. No sharpness claim or endpoint-\(b\) orientation reconstruction is made from unordered graph edges. |
| <code>AC-022</code> | Outside the contract. No forbidden-pattern classification of all partitions, low-class multigraphs, or thirty-singleton partitions is claimed. |
| <code>AC-023</code> | Passed. The full independent uniform vertex-bit law is counted exactly; covariance or pairwise independence does not replace it. |
| <code>AC-024</code> | Not used. Neither graph vertices nor their bits are merged or coarsened. |
| <code>AC-025</code> | Not used. No Fourier-width conversion to \(A_4\) occurs. Probability normalization has the direct two-to-one cut proof. |
| <code>AC-026</code> | Passed. No pairwise-to-global maximizing-row inference occurs. The union bound allows every overlap pattern. |
| <code>AC-027</code> | Not used. No circuit packing, transversal, or state-dependent optimization occurs. |
| <code>AC-028</code> | Not used. No token gluing or transitivity assertion occurs. Component unions are checked against the fixed graph. |
| <code>AC-029</code> | Not used. No endpoint parity, polarization, or basis-test reduction occurs. |
| <code>AC-030</code> | Not used. No component averaging or preservation of sharpness is asserted. |
| <code>AC-031</code> | No range-bound saturation argument occurs. Exact cut and component-union counts have direct multiplicity proofs; no orientation consistency is assumed. |
| <code>AC-032</code> | No uniqueness of a contained affine eight-set is asserted. The only kernel uniqueness follows from the proved span of six distinct nonzero labels. |
| <code>AC-033</code> | No sharp template is declared connected or excluded. Connectedness is a declared hypothesis on the original graph only. |
| <code>AC-034</code> | Passed. No unlabelled graph isomorphism transports frequencies. Clique injection uses each actual fixed edge label. |
| <code>AC-035</code> | Not used. No coefficient feasibility, prescribed means, total variation, or common-output realization occurs. |
| <code>AC-036</code> | Not used. No score thresholds or local catalog completeness claims occur. |
| <code>AC-037</code> | Passed for the declared graph operation. All vertices are retained and local isolates are explicitly counted. This retained-vertex convention is never equated with a surviving-class count for partition restrictions. |
| <code>AC-038</code> | The read contract contains only the objects, hypotheses, event, final inequalities, empty-support convention, scope, and dependencies. It does not transmit the internal component types, charging families, or clique injection as acceptance conditions. Any unseen brief remains the separate leakage check's responsibility. |

## Outcome and limitations

No mathematical failure, contract mismatch, missing case, circular dependency, unsupported citation, or unjustified global compatibility step was found. The full argument supports **PASS** for this exact candidate and contract against checklist revision <code>AC-0009</code>.

This verdict does not audit later target assembly, an extremal bound on \(K\), reductions beyond the graph hypotheses, a reconstruction not supplied to this role, or checklist additions after <code>AC-0009</code>. The remaining cadence, including any required supplemental checklist audit, must finish before a status advance.
