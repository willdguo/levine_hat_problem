# Exact comparison — `INC_RANK_NINE_TREE_v1`

Record revision: `COMPARISON_v2.md`. This is a formatting-only replacement for `COMPARISON_v1.md`, whose inline mathematical delimiter backslashes were lost during the first write. The earlier file remains untouched. No mathematical assertion, reasoning, version binding, or verdict has changed.

Status: **candidate**. This record is a version-bound comparison verdict; it does not promote any claim or assert that another verification step has passed.

Verdict: **PASS — validating comparison for the exact candidate version and accepted reconstruction brief identified below.**

The complete reconstruction is mathematically correct, proves the entire claim contract with the same quantified objects and probability law, and implements the candidate's spanning-tree, basis-exchange, compatible-frequency-subset mechanism. It changes some internal derivations, which are identified explicitly below. Those changes prove the same central intermediate assertions from the same hypotheses and do not substitute a different mechanism, weaken the claim, assume a new dependency, or bypass a required assertion.

## Exact versions and scope

- Fixed statement: `STATEMENT.md`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- Candidate: `CANDIDATES/INC_RANK_NINE_TREE_v1/CANDIDATE_PROOF_v1.md`, SHA256 `10421ea89200c83585e2493cc1718730f865dfec97e0088f2ec6ba57187cf163`.
- Contract: `CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md`, SHA256 `9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe`.
- Accepted brief: `CANDIDATES/INC_RANK_NINE_TREE_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `2297352d19951e4db385aca08548351c8a9614eb563bfaeb6abff2b408fc7420`.
- Candidate author manifest: `CANDIDATES/INC_RANK_NINE_TREE_v1/INPUT_MANIFEST_v1.md`, SHA256 `9f3eddbdccb6d44444e35820f586cbd724b70f984978a44abdd3f27be316ac1d`.
- Reconstruction: `AUDITS/INC_RANK_NINE_TREE_v1/RECONSTRUCTION_v1.md`, SHA256 `4d92117f6163bded4f7058d8fb6a52677a52f41d8f8f45a9892ac4edf16c2d84`.
- Reconstruction manifest: `AUDITS/INC_RANK_NINE_TREE_v1/RECON_INPUT_MANIFEST_v1.md`, SHA256 `1c5d7982d6ee924720dd8d6b53ee3ce2078134046ece86962a2684e30e5cbae2`.

These hashes were obtained from the actual bytes read. The two manifests were read as input inventories only. Referenced earlier proofs, source documents, computations, evidence, or audit records were not opened. No mathematical execution, external reference, web search, child agent, or agent inventory was used. No promoted-dependency statement was supplied; both arguments declare and use none. No unseen leakage or hostile-audit outcome is assumed.

This is an auxiliary graph probability claim. Neither this verdict nor either compared document by itself proves the full target in `STATEMENT.md`; no such completion claim is being made.

## Claim-contract map

| Contract item | Candidate implementation | Reconstruction implementation | Finding |
| --- | --- | --- | --- |
| \(W=\mathbb F_2^4\), with arithmetic and dot product over \(\mathbb F_2\) | Exact theorem and all frequency calculations | Universally quantified conclusion and elementary frequency facts | Identical field, dimension, and arithmetic. |
| Every connected loopless multigraph \(G=(X,E)\), with \(\lvert X\rvert=10\), \(\lvert E\rvert=15\) | Exact theorem; tree lemma; random-cut application | Universally quantified conclusion; tree construction; probability transfer | Identical quantified graph. Neither argument replaces it by a simple graph or an unrelated graph. |
| At least fourteen distinct unordered endpoint pairs | Contradiction from eight forced bridges, which permits at most nine endpoint pairs | Existence of a non-tree edge whose endpoint pair differs from the exceptional tree edge, since otherwise there are only nine pairs | Same hypothesis; both arguments in fact need only that the number of endpoint pairs exceeds nine. No weakening of the theorem domain occurs. |
| Arbitrary bijection \(\lambda:E\to W\setminus\{0\}\) | Tree labels are nine distinct frequencies; forced edges and halfspaces identified through this same bijection | Tree labels are nine distinct frequencies; an outside edge has a label outside the original tree label set | Same edge and label identities. No label permutation or restricted choice is imposed. |
| Parallel edges are separate edges with distinct labels | Exchange connectivity explicitly covers cycles of length two | A tree cannot contain parallel edges; non-tree parallel edges are allowed, and the chosen exchange uses the actual graph | All allowed multiplicities remain covered. |
| Independent fair vertex bits \(\varepsilon\in\mathbb F_2^X\) | Tree-edge bit assignment has exactly two of the \(2^{10}\) vertex assignments | Same root-bit reconstruction with exactly two preimages | Same probability space, no independence assumption on non-tree edges. |
| \(D_\varepsilon=\{\lambda(uv):\varepsilon_u+\varepsilon_v=1\}\) | Exact theorem and application | Universally quantified conclusion and final transfer | Same full-cut random set. |
| \(Q_z=\{a:a\cdot z=1\}\), for every nonzero \(z\) | Compatibility and counting range over all fifteen normals | Same definition; all fifteen normals appear in the moments and cases | Same halfspaces and quantifiers; zero normal is never admitted. |
| Empty set is compatible and excluded from the event of interest | Size-zero compatible count and explicit final convention | Size-at-most-four upper bound includes it; final convention explicit | No empty-event reversal. |
| No orientations or local hat-score conditions | Explicitly disclaimed as hypotheses | Explicitly absent throughout | No imported hypothesis from the surrounding hat problem. |
| Required universal lower bound \(201/512\) | Complement of compatibility probability at most \(311/512\) | Incompatibility event on a tree has probability at least \(201/512\), then is included in the full-cut event | Identical conclusion for every allowed graph and label bijection. |
| Promoted dependencies and required outputs | None; self-contained proof of full contract | None; self-contained proof of full contract | No dependency or output mismatch. |

The connectedness requirement excludes disconnected graphs, so neither proof needs to establish the stated ten-vertex cut law on a disconnected graph. Both proofs admit bridges, pendant vertices, arbitrary degrees, and every multiplicity compatible with the contract. The original target's sharpness conditions are not silently assumed in this auxiliary contract.

## Mathematical check of the full reconstruction

### Frequency-space facts

Nondegeneracy of the coordinate dot product ensures that a nonzero normal gives a nonzero linear functional. Exactly half of the sixteen vectors have functional value one, so every \(Q_z\) has eight points and excludes zero. Two distinct nonzero binary vectors are independent. Therefore prescribing their two functional values gives four solutions; prescribed values of three independent vectors give two solutions. The reconstruction justifies these counts by extending independent functionals to a dual basis. Consequently distinct \(Q_z,Q_w\) intersect in four points. All these counts apply in either variable of the symmetric dot product.

### Compatible subsets of nine frequencies

Let \(S\subseteq W\setminus\{0\}\) have nine points and contain no full \(Q_z\). Then \(2\le k_z=\lvert S\cap Q_z\rvert\le7\): the lower bound follows inside the fifteen-point nonzero universe, and the upper bound follows from the exclusion of a full halfspace. There are fifteen nonzero normals.

There are \(256\) subsets of \(S\) of size at most four, so counting all of them as compatible is a valid upper bound. A compatible subset of at least five points has a unique containing halfspace because intersections of two distinct halfspaces have only four points. Thus every such compatible subset is counted exactly once, and the possible contributions from intersections of sizes five, six, and seven are respectively \(1,7,29\). No compatible subset can have size eight or nine. This proves the reconstruction's inequality
\[
N(S)\le256+n_5+7n_6+29n_7.
\]

When \(n_7=0\), double counting gives \(\sum_z k_z=72\) and \(\sum_z k_z(k_z-1)=288\). Expanding the polynomial verifies
\[
\sum_z(k_z-4)(k_z-5)=288-8\cdot72+20\cdot15=12.
\]
For integer \(k_z\in\{2,3,4,5,6\}\), every summand is nonnegative, and it is two when \(k_z=6\). Hence \(n_6\le6\), while \(n_5\le15-n_6\). The resulting bound is \(N(S)\le256+15+6\cdot6=307\le311\). There is no omitted negative summand or unjustified estimate of the moment.

When \(k_{z_0}=7\), write \(S=(Q_{z_0}\setminus\{q\})\cup\{r,s\}\). The distinct nonzero vectors \(r,s\) lie in the kernel of \(z_0\), while \(q\) is outside it. Therefore \(q,r,s\) are independent. For each other nonzero normal, the reconstruction's intersection identity follows by removing \(q\), if present, from the four-point halfspace intersection and adding \(r,s\), if present. It implies \(k_z\le6\), so \(n_7=1\). The equality \(k_z=6\) is equivalent to the three independent prescribed equations with values \(0,1,1\). They have exactly two solutions, neither zero nor \(z_0\). Thus \(n_6=2\), \(n_5\le12\), and \(N(S)\le256+12+14+29=311\). The cases are exhaustive.

### Spanning-tree construction

A connected finite graph has a spanning tree by the construction given, and such a tree on ten vertices has nine edges. Injectivity of \(\lambda\) gives nine distinct labels. If those labels contain a full halfspace, they equal \(Q_{z_0}\cup\{p\}\), with \(p\notin Q_{z_0}\).

A tree has nine distinct endpoint pairs: two parallel tree edges would form a cycle. If all edges outside the tree had the endpoint pair of the edge labelled \(p\), the entire graph would have only nine distinct endpoint pairs. The hypothesis therefore supplies an outside edge \(f\) with a different pair. Its nonempty tree path cannot consist only of the edge labelled \(p\), and hence contains an edge labelled \(q\in Q_{z_0}\). Removing that edge and adding \(f\) reconnects the two tree components and gives another spanning tree. This is an actual single-edge basis exchange on the same multigraph.

The label of \(f\) is outside the entire old tree label set because \(\lambda\) is injective. The new tree labels consist of seven points of \(Q_{z_0}\) and two points outside it. They contain neither \(Q_{z_0}\) nor another halfspace: each other halfspace contributes at most four of the first seven points and at most two outside points, a total at most six, below eight. Thus the reconstruction proves exactly the tree-existence assertion used by the candidate, without excluding allowed parallel edges or special vertex degrees.

### Probability law and event inclusion

Fixing a root bit and all nine tree-edge cut bits determines all remaining vertex bits uniquely. Conversely, either root bit works for every tree-edge pattern. Consequently every pattern has exactly two preimages among the \(2^{10}\) equally likely vertex assignments, so the tree-label cut set is uniform over all \(512\) subsets of its nine-label set. The count therefore gives tree incompatibility probability at least \(201/512\).

The tree cut set is a subset of the full cut set for each individual vertex assignment. If the full cut were compatible, every subset would be compatible with that same normal. Its contrapositive gives the exact event inclusion used by the reconstruction, so the full-cut incompatibility probability is at least the tree probability. The direction is correct, and no independence across full-cut edges or across different normals is used. The empty subset is never declared incompatible. This proves the entire required output.

## Exact mechanism comparison and internal differences

The accepted hint names spanning trees, basis exchange, and compatible frequency subsets. Both documents implement the same chain of central mathematical assertions:

1. There exists a spanning tree whose nine frequency labels contain no full \(Q_z\).
2. Every nine-frequency set with that property has at most \(311\) compatible subsets, proved analytically through halfspace intersections and their sizes.
3. Its tree-edge cut bits are uniformly distributed, and incompatibility of the tree cut implies incompatibility of the full cut.

Each assertion is proved in full by the reconstruction. None is replaced by an assumption, a finite experiment, a theorem-strength unproved reformulation, or a different dependency. The tree is a subgraph of the original quantified graph in both documents, and the family of compatible sets is identical.

The internal differences are substantive derivation choices and have been checked explicitly:

- The candidate proves the tree assertion by exchange connectivity of the set of spanning trees: adjacent trees cannot carry distinct full halfspaces; consequently a halfspace would be present in every tree, forcing eight bridges and at most nine endpoint pairs. The reconstruction instead performs one direct basis exchange in any tree containing a full halfspace. Both use the same exchange mechanism and the same endpoint-pair obstruction to prove the identical tree assertion. The reconstruction does not bypass that assertion; it establishes it constructively. For completeness, the candidate's longer argument is also sound: distinct halfspaces have twelve labels in their union, whereas adjacent nine-edge trees have ten; eight bridges leave nine components on ten vertices, forcing the seven remaining loopless edges onto a single vertex pair.
- The candidate counts small compatible subsets exactly as \(256-7l\), where \(l\) counts zero-sum triples, and uses \(l\ge3\) and \(n_6\le9\) in the no-seven-intersection case to obtain \(304\). The reconstruction upper-bounds small subsets by \(256\), then uses the first two intersection moments to obtain \(n_6\le6\) and the sufficient bound \(307\) in that same case. It still proves the same universally quantified \(311\) compatible-subset assertion by the same halfspace-intersection counting mechanism. No candidate-only auxiliary bound is treated as a premise. The candidate's exact small-subset formula is also correct: triples are incompatible exactly when they sum to zero; four-sets are incompatible exactly when they contain such a triple; each triple has six extensions and no four-set contains two such triples. The lower bound \(l\ge3\) follows by the seven-pair pigeonhole argument at every point of \(S\).
- In the seven-intersection case, the candidate needs \(n_6\le2\), whereas the reconstruction proves \(n_6=2\) using the same independent three-equation system. Both obtain the same sufficient total \(311\).
- The candidate proves uniqueness of the containing normal for a compatible set of at least five points via spanning; the reconstruction uses the equivalent four-point intersection obstruction directly. These are consistent consequences of the same frequency geometry, with the same count and no change of domain.
- The candidate complements the compatibility event after bounding it. The reconstruction includes the tree incompatibility event directly in the full-cut incompatibility event. These are logically identical applications of subset containment on the same probability space.

No disputed-step information was supplied or inferred. This verdict does not dismiss any unseen objection. In the compared documents themselves, there is no unproved central compatibility or tree-existence assertion for the reconstruction to evade. The different internal estimates do not require a new candidate cadence because the accepted mechanism, all central assertions, the hypotheses, the dependencies, and the required output remain the same.

## Input-manifest comparison and limitations

The author manifest's frozen hashes for the candidate, contract, and brief match the actual bytes. The reconstruction manifest's stated hashes for its three authorized source documents also match the actual bytes. Both documents use no external mathematical premise. The earlier proof and reconstruction source named in the author manifest was not read by this comparator. The reconstruction manifest records self-generated exploratory computation; the proof above contains an analytic derivation of every needed count, so none of that inventory is a hidden computational premise of the mathematical argument.

The manifest isolation statements are recorded statements of provenance, not something this comparator can independently observe retrospectively. No unlisted content was imported into this comparison. This check confers neither a hostile-audit verdict nor a leakage-check verdict, and it does not establish cross-family independence.

The version-bound comparison passes. Promotion, if any, requires the remaining prescribed records and their exact-version checks by the orchestrator.
