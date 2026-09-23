# Exact comparison — `INC-SPARSE-SHORT-CYCLES-001` v1

Verdict: **PASS for exact comparison**. This is a version-bound comparison verdict, not status promotion. The candidate and all mathematical claims in this comparison retain **candidate** status until the campaign's separate required cadence has been reconciled. No unseen leakage verdict, hostile audit, supplemental audit, or outside-family audit is assumed.

## Exact versions and authorized scope

Candidate: `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CANDIDATE_PROOF_v1.md`, SHA256 `2dc592192e409f861e8b710cb9a1efe156912b4a3a2b5632b916703bbd917869`.

Reconstruction: `AUDITS/INC_SPARSE_SHORT_CYCLES_v1/RECONSTRUCTION_v1.md`, SHA256 `238392cdb544bac94a8324ce0ac85db948feeff480867e8c1ebc8b7933ed8358`.

Contract: `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md`, SHA256 `9a9f85084125db86167d205fbb7dd27941bd531fa7e8c3b618cb8353e5d9bc43`.

Brief: `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `26dbf5538af35b93844d1e09032fec70f18951e417062ec22e16023efce47dc3`.

The seven actually read files and their actual hashes are listed in `AUDITS/INC_SPARSE_SHORT_CYCLES_v1/COMPARISON_INPUT_MANIFEST_v1.md`. The author and reconstruction manifests were read solely as input inventories. No referenced source, earlier candidate, earlier reconstruction, other audit, checklist, registry, route record, or web content was opened. No mathematical computation or child assignment was performed. Administrative file hashing is not mathematical evidence.

## Claim and quantified-object correspondence

The following correspondence is exact between contract, candidate, and reconstruction.

- The universally quantified object is a finite loopless multigraph \(G=(W,E)\), with no isolated original vertices, exactly \(15\) distinct edge objects, and at least \(14\) distinct unordered endpoint pairs. Parallel edges remain distinct edge objects. Both arguments permit arbitrary degrees and disconnected graphs. Neither adds connectedness, simplicity, a degree bound, or a label-rank condition.
- The original component count is \(\kappa\). The candidate sets \(q=|W|-\kappa\) and requires \(q\geq10\); the reconstruction sets \(n=|W|\) and requires \(n-\kappa\geq10\). These are identical hypotheses. The candidate cycle dimension \(c=15-q\) is the reconstruction's \(t=15-n+\kappa\). Both derive \(0\leq c=t\leq5\), without replacing the graph domain by an independently chosen code.
- The label map in each argument is an arbitrary bijection \(\lambda:E\to\mathbb F_2^4\setminus\{0\}\). Both use its surjectivity to place exactly seven edges over each frequency hyperplane and its injectivity to bound the rank of the labels of cycle supports. No symmetry quotient or favorable labeling is used.
- All vertex bits \((e_w)_{w\in W}\) are independent uniform bits under one original probability law. Both compute probabilities by counting assignments in the same space \(\mathbb F_2^W\), of size \(2^{|W|}\). No graph restriction receives fresh bits, and neither argument requires the hyperplane events to be independent.
- The cut-label set in each argument is exactly \(D(e)=\{\lambda(uv):uv\in E,\ e_u\ne e_v\}\). For every nonzero \(z\in\mathbb F_2^4\), both use \(Q_z=\{a\in\mathbb F_2^4:a\cdot z=1\}\). Arithmetic and label spans are over \(\mathbb F_2\).
- The candidate defines \(H_z\) as the full kernel, including zero; the reconstruction uses the seven nonzero elements of that kernel. This is only a naming difference: because \(0\notin\lambda(E)\), their edge sets \(E_z\) are identical. Their auxiliary graphs are both \((W,E_z)\), retaining every original vertex, with local isolated vertices counted as components. Candidate \(k_z,c_z\) correspond respectively to reconstruction \(\kappa_z,\nu_z\).
- The candidate's \(B(G)\) and the reconstruction's \(B\) count exactly the nonzero even edge indicators supported on at most three edge objects. Their simple-graph triangle count is the same \(T\); the number of triangles containing the possible doubled endpoint pair is the same quantity despite differing temporary variable names.
- A cycle vector \(y\) and its label-span rank \(r(y)\) in the candidate correspond to \(c\) and \(\rho(c)\) in the reconstruction. The candidate includes the zero cycle vector by setting \(r(0)=0\); the reconstruction separates its contribution. Both give it exactly fifteen incidences.
- The conclusion and required output agree literally: a complete proof, for every contracted graph and every contracted bijection, that
\[
\Pr\bigl(D(e)\not\subseteq Q_z\text{ for every }z\ne0\bigr)\geq\frac{13}{32}.
\]
Neither claims equality or supplies only a finite sample. Neither introduces a score, orientation, or sharpness hypothesis. The empty cut set belongs to every subset event in both proofs. Promoted dependencies are empty in both proofs and in the contract.

## Full mathematical check of the reconstruction

### Cycle-space dimension

The reconstruction defines the binary incidence map correctly: each loopless edge contributes the two endpoint unit vectors, including when parallel edge objects have identical incidence columns. Its image is contained in the componentwise even-coordinate-sum subspace. For a component of order \(v\), that subspace has dimension \(v-1\); this includes an isolated vertex, which contributes zero. Therefore its dimension on the whole graph is \(|W_J|-\kappa(J)\).

The \(|W_J|-\kappa(J)\) spanning-forest edge columns are independent. In any nonempty subset of a forest there is a leaf in a nontrivial component, and its incidence coordinate is one. This proves the reverse rank inequality even when the original graph has parallel edges. Rank-nullity then gives \(\dim\mathcal C(J)=|E_J|-|W_J|+\kappa(J)\). The candidate proves the identical formula by a fundamental-cycle basis. These are two elementary verifications of the same ingredient, with no hypothesis or dependency change.

### Simple-graph triangle bounds

For a fixed edge \(uv\) in a simple graph, triangles through that edge are indexed by common neighbors \(w\). Their cycle vectors are independent because edge \(uw\) occurs in no other member of that collection. Consequently their number is at most the full cycle dimension \(s\).

The reconstruction's induction proving \(T(S)\leq s(s+1)/2\) is sound. At \(s=0\), a triangle would itself give a nonzero cycle vector. For \(s>0\), a spanning forest omits an edge \(f\); the forest path connects its endpoints, so \(f\) is not a bridge. Deleting \(f\) preserves components and reduces the cycle dimension by exactly one. At most \(s\) triangles contain \(f\), and all others survive, giving the claimed recurrence with the already proved local bound. Disconnected components and local isolated vertices remain covered by the dimension formula. The candidate instead deletes an edge of a triangle when any triangle exists, and treats a triangle-free graph separately. Both recurrences prove precisely the same triangle bound using the same mechanism; choosing a possibly nontriangular cycle edge does not skip an estimate.

### Short even supports and the doubled pair

A one-edge even support would require a loop and is excluded. A two-edge even support must be a parallel pair: otherwise one endpoint has odd degree. For three edges the total degree is six, every participating degree is positive and even, and there are at most three participating vertices. One vertex would require loops. With two vertices all three edges would join them and their degrees would be odd. Hence there are exactly three vertices of degree two. If the three pair multiplicities are \(x,y,z\), the degree equations force \(x=y=z=1\), so this support is a triangle. This verifies the reconstruction's classification completely, including multigraphs.

The multiplicity alternatives are exhaustive. With fifteen edges and at least fourteen represented pairs, either every pair occurs once, or there are exactly fourteen pairs and the single excess edge doubles just one pair. A triple pair or two doubled pairs would violate the hypothesis.

In the simple case, the short-support count is exactly the triangle count. In the doubled-pair case, removing one copy preserves all vertices and components, since the other copy remains. The simple graph's dimension is therefore \(s=t-1\), and \(t\geq1\). There is one even two-edge support. Triangles avoiding the special pair lift once and triangles using it lift twice; these supports are distinct as subsets of edge objects. Thus the reconstruction's identity \(B=1+T(S)+c\) is exact. Applying its two proved triangle bounds gives
\[
B\leq1+\frac{s(s+1)}2+s=\frac{(s+1)(s+2)}2=\frac{t(t+1)}2\leq15.
\]
The candidate uses the identical lifting count and bound. No global compatibility assertion has been assumed at this step.

### Exact hyperplane-event probability under the original law

For nonzero \(z\), the dot-product functional is nonzero, so its kernel has dimension three and exactly seven nonzero elements. Label bijectivity gives \(|E_z|=7\).

The event \(F_z=\{D(e)\subseteq Q_z\}\) says precisely that every edge whose label has zero dot product with \(z\) has equal endpoint bits. This equivalence uses all edges, not merely cycle edges. Those equalities hold if and only if each connected component of \(G_z\) is constant. The \(\kappa_z\) component values can be chosen independently, giving exactly \(2^{\kappa_z}\) assignments out of the original \(2^n\). Every isolated vertex is one such freely chosen component. Hence
\[
\Pr(F_z)=2^{\kappa_z-n}=2^{-7}2^{\nu_z}
\]
by the proved dimension formula. Disconnected original graphs require no change in this calculation. The candidate has precisely the same identity.

### Cycle/hyperplane incidence and its rank bound

Zero extension gives an actual identification of \(\mathcal C(G_z)\) with the even edge vectors of \(G\) supported in \(E_z\). Vertex parity is unchanged under this extension. Thus \(2^{\nu_z}\) counts exactly the intended vectors, and the double count contains every pair exactly once.

For a nonzero cycle vector, the support labels span a subspace of dimension \(\rho\). Nondegeneracy of the usual dot product makes its annihilator have dimension \(4-\rho\), and deleting zero leaves \(2^{4-\rho}-1\) possible nonzero \(z\). The zero vector is supported in all fifteen edge sets. This proves the reconstruction's incidence identity, identical to the candidate's identity.

Every nonzero even vector has at least two distinct edge objects. Their labels are distinct nonzero binary vectors, hence independent, so \(\rho\geq2\). If the support has at least four edge objects, its distinct nonzero labels cannot fit in a binary subspace of dimension two, which has only three nonzero elements; thus \(\rho\geq3\). Incidence multiplicity is at most three for any short support and at most one for every longer support. A short support of label rank three is merely overestimated, which is in the needed upper-bound direction. A support of rank four contributes zero and is also safely overestimated. There are exactly \(2^t-1\) nonzero cycle vectors, so
\[
\sum_{z\ne0}2^{\nu_z}\leq15+(2^t-1)+2B\leq15+31+30=76.
\]
The candidate retains the slightly more informative expression \(14+2^c+c(c+1)\) before applying \(c\leq5\). With \(c=t\), this is the same estimate, not a different extremal lemma.

### Union, complement, and endpoint cases

Both proofs apply the finite union bound to the fifteen events under the same probability measure. It yields an upper bound \(76/128=19/32\) for their union, and its complement is exactly the contracted universal noncontainment event. The lower bound is therefore \(1-19/32=13/32\), with the correct inequality direction and quantifier order.

The argument covers \(t=0\): there are no nonzero cycle vectors or short supports, and the intermediate incidence sum is fifteen. It covers \(t=5\), where the displayed numerical estimate is largest. In the doubled-pair alternative \(t=0\) is impossible by the proved dimension count, so no negative simple-graph dimension is invoked. Bridges, arbitrary vertex degrees, disconnected components, singleton local components, every labeling, and every original assignment are all included. The empty cut support triggers all fifteen subset events and is correctly excluded from their complement. Overlap, even complete overlap on particular assignments, is allowed by the union bound.

## Mechanism and dependency reconciliation

The brief's two hints are graph triangles with cycle-space dimension and incidence with frequency hyperplanes. The reconstruction implements both. Its complete mechanism agrees with the candidate: control the number of short even edge supports by triangle bounds and the sole possible parallel pair; count cycle-vector incidences with hyperplanes by label rank; convert local cycle dimension to the probability of a componentwise-constant event; and apply the union bound. The reconstruction proves the short-support estimate rather than importing or bypassing it. It uses the same graph domain and joint probability law at every stage.

The difference between an incidence-rank proof and a fundamental-cycle-basis proof of the dimension formula, the choice of a cycle edge versus a triangle edge in the triangle induction, the inclusion versus omission of zero in the named hyperplane set, and the order of the final numerical relaxation are logically equivalent implementations within that mechanism. None changes the contracted claim, adds a premise, or evades a central missing step. Therefore the reconstruction is validating for this exact version; a new-candidate cadence is not required on comparison grounds.

The author inventory lists an earlier reconstruction and contract as provenance, but the present candidate re-proves every ingredient used. No result from those unread files is an implicit premise of the present proof. The reconstruction inventory lists only the fixed statement, exact contract, and exact brief; its listed hashes agree with the actual authorized files. Inventory declarations establish what was reported, not omniscient verification of unseen context or a substitute for a leakage audit. There are no promoted mathematical dependencies to reconcile.

## Scope of the verdict

The reconstruction supplies the complete universally quantified auxiliary probability proof required by this contract, and both versions are mathematically correct on that contract. The overall none-sharp all-separated target in `STATEMENT.md` is broader; this comparison neither asserts that the auxiliary theorem resolves it nor promotes any claim. The parent must separately reconcile leakage, hostile audit, checklist supplements, and all other required records before any status advancement.
