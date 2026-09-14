# SUPPORT-LOSS-001 hostile audit v1

Date: 2026-09-11. Verdict: **PASS for the exact auxiliary universal expectation claim, bound to the four input versions below.** No counterexample or mathematical gap was found in the permitted proof-only hostile review. This is a fresh isolated same-family audit, not cross-family independent review and not promotion. The candidate's recorded status is not changed by this artifact. No conclusion resolving S-0001 is certified.

## Exact input boundary

The immediate immutable manifest is `AUDITS/SUPPORT_LOSS_v1/HOSTILE_INPUT_MANIFEST_v1.md`. The mathematical inputs, rehashed before recording this verdict, are:

| File | SHA-256 |
|---|---|
| `STATEMENT.md` (S-0001) | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/SUPPORT_LOSS_v1/CANDIDATE_PROOF_v1.md` | `8a72a9bedafe10291c2607a6bac100931af8d3c7baabc2720293816f81aff879` |
| `CANDIDATES/SUPPORT_LOSS_v1/CLAIM_CONTRACT_v1.md` | `cca49af8cd8977cd7f9272e206b125f0bc0c7e61f368b29f0aca3f79d876dc7b` |
| `AUDIT_CHECKLIST.md`, through AC-0008 | `82163c58778099608185083cd1d0495f177780c43367398eb8de819193fd82f3` |

Promoted dependencies: none. Reconstruction brief, reconstructions, searches, registries, other audits, source proofs and other candidates were excluded and their contents were not read. The initial administrative file inventory exposed some filenames only; no mathematical evidence was taken from them. No web, child agents, or executable mathematical checking was used. All mathematical checks below are deductive. File discovery, hashing, reading and artifact creation were administrative only. This report is immutable; a correction would require a new version.

## Exact certified scope and normalization

For every all-separated partition of all thirty S-0001 tokens, under its original independent fair bits on its C nonempty classes, the proof establishes

    E[sum_H max_x f_(H,e)(x) - 7 max_x f_e(x)] >= 3/32.

All fifteen actual induced restrictions and all sixteen ambient rows are retained. No nonsharpness, sharp catalog membership, optimality of the constant, equality witness, or universal S-0001 conclusion is claimed or used.

This normalization matters. The claimed Delta is seven times the loss in the averaged incidence inequality. Thus the improvement to an upper bound for A_4 is 3/224, not 3/32. Conditional on the local ceiling 161/32 mentioned in AC-009, this auxiliary result would give

    A_4 <= (15*(161/32) - 3/32)/7 = 603/56,
    603/56 - 171/16 = 9/112.

This arithmetic is a scope warning only; the local ceiling was not used as a premise of the audited claim. It agrees with the proof's express statement that its mean-loss bound alone does not resolve S-0001.

## Hostile examination of the analytic step

**Original law and restriction.** A class corresponds to exactly one original fair bit, even when it has tokens in several hyperplanes. In any restriction H, the surviving class bits retain their original identities. If C_H classes survive, each assignment to them has exactly 2^(C-C_H) extensions to the original bit cube, so its induced law is the correct uniform product law. No independence between restrictions follows or is used.

**Incidence and maximum direction.** For a fixed nonzero frequency a, the normals z satisfying a dot z=0 form a three-dimensional space with eight elements, seven nonzero. Hence each labelled token occurs in exactly seven restrictions and sum_H f_(H,e)(x)=7f_e(x) pointwise. At a row maximizing the global function, each local maximum is at least its value at that same row. The sum therefore gives Delta(e)>=0 in the stated direction. The restriction map from ambient linear functionals to H* is onto by basis extension; every local row is represented among the sixteen ambient rows. In particular, the zero row is present and no nonexistent local maximizer is introduced.

**Complement identity.** At each frequency, L_(a,0)+L_(a,1)=1. Complementing all original class bits therefore gives f_(1-e)=15-f_e and f_(H,1-e)=7-f_(H,e), regardless of identifications between frequencies. Direct substitution into Delta yields

    Delta(e)+Delta(1-e)
      = sum_H (max f_(H,e)-min f_(H,e))
        -7(max f_e-min f_e).

The constant terms cancel as 15*7-7*15=0. This verifies the factor seven and excludes an unnoticed factor of two.

**Support and nonconstancy.** The exact Fourier expansion at frequency a is

    e_(c(a,0)) L_(a,0) + e_(c(a,1)) L_(a,1)
      = (e_(c(a,0))+e_(c(a,1)))/2
        +(e_(c(a,1))-e_(c(a,0)))*chi_a/2.

Thus its character coefficient is nonzero precisely on the cut support K_e. Distinct actual nonzero frequency characters are orthogonal on the full row set; summing a nontrivial character gives zero by translation at a coordinate with nonzero coefficient. Nonempty support cannot cancel to a constant. The same argument applies to the subset of frequencies in a restriction. Swapping endpoint b-orientations changes coefficient signs but does not invalidate this argument.

**Bad support forces paired loss.** Empty support is contained in every Q_z and is not bad. For bad support, the function is nonconstant, so any maximum row x+ and minimum row x- differ, and z=x++x- is nonzero. For every H, its range is at least the signed difference f_H(x+)-f_H(x-); these signed differences sum to 7r_e. Some can be negative, which does not affect this inequality. At the actual H_z, each character has equal values at the two rows, so that signed difference is exactly zero. Badness implies K_e intersects H_z, giving a nonconstant integer-valued local function with range at least one. Consequently the sum of ranges is at least 7r_e+1. For nonbad support the paired loss is still nonnegative because both Delta terms are nonnegative.

The complement map is a bijection of the original uniformly weighted 2^C assignments and preserves K_e. Averaging the preceding pointwise inequality gives 2 E Delta>=p, hence E Delta>=p/2. This does not assert positive loss in every assignment and does not replace the original law with a weaker covariance hypothesis.

**Failed attack using triangle-free bad supports.** Bad support need not contain a frequency triangle: for an independent basis a,b,c,d, the five-element set {a,b,c,d,a+b+c+d} is bad because its odd number of frequencies sums to zero, yet no three sum to zero. The proof only uses triangle events as sufficient events for badness, and its paired-loss argument applies to every bad support. Thus this possible converse failure is not a gap.

## Hostile examination of all graph branches

Each class graph vertex is a nonempty original class, and each of the fifteen actual nonzero frequencies contributes its own edge. All separation excludes loops and nothing more. Parallel edges and disconnected components remain admissible.

**Parallel case.** For parallel frequencies a,b, their common crossing indicator u is the nonzero linear form e_i+e_j. The crossing indicator v for a+b is also nonzero because there are no loops. If v=u, all three frequencies cross with probability 1/2. Otherwise two distinct nonzero forms over F_2 are linearly independent; their joint linear map has rank two and each output has 2^(C-2) preimages. The all-crossing probability is 1/4. In either case the frequency triangle cannot fit in any Q_z, since its three frequency vectors sum to zero but three required dot products sum to one. Thus p>=1/4 in the entire parallel branch. No assumption about components or endpoint orientations enters this calculation.

**Simple case: forests and rank.** In a simple graph, the B_a are distinct nonzero weight-two vectors. For three distinct edges, sum B_a=0 means every degree in that three-edge subgraph is even. A nonempty finite even-degree simple graph contains a cycle; with only three edges, that cycle must be the whole graph triangle. Every other three-edge simple subgraph has no cycle and is a forest. Incidence vectors of a forest are independent: a leaf coordinate forces the coefficient of its incident edge to vanish in any dependence, and removal of leaf edges completes the argument. Its three all-crossing equations are consistent by coloring each tree alternately. Their solution set has exactly 2^(C-3) points, including free bits at vertices outside the forest, and probability 1/8.

**Existence of a nonzero defect.** If every frequency triangle has zero defect, defining B_0=0 makes a->B_a additive, including the cases a=b and either argument zero. It is injective since its nonzero inputs have nonzero images. For independent a,b, the edges B_a and B_b must share exactly one endpoint, because their sum B_(a+b) has weight two. These three edges are the sides of a graph triangle. For c outside span{a,b}, its edge is distinct from these three, and the sum of B_c with each side again has weight two. Its edge must therefore meet every side. An edge with both endpoints in the triangle is already one of its sides; one with just one endpoint in the triangle misses the opposite side; one with neither misses all. This is impossible. The proof covers arbitrary ambient class count without a graph classification assumption.

**Existence of a second defect.** For d(a,b)!=0 choose c outside span{a,b}. Expanding the three terms

    d(a,c)+d(b,a+c)+d(a+b,c)

cancels B_c, B_(a+c), and B_(a+b+c) twice each, leaving B_a+B_b+B_(a+b)=d(a,b). Every triangle on the right is valid and differs from the original triangle because it contains a frequency outside span{a,b}. At least one has nonzero defect. This supplies two distinct actual frequency triangles whose graph edges are forests; no symmetry quotient or frequency relabeling is used.

**The two affine events cannot coincide.** Suppose the two forest events were equal. Their common direction space is the kernel of each three-row incidence matrix. Each matrix has rank three, so its row span is exactly the three-dimensional annihilator of that kernel. Thus the two incidence spans agree. For one forest, its incidence span consists of vectors with even parity on each tree component and zero coordinates at all vertices outside the forest: the forward inclusion follows from each edge; for the reverse, pair the marked vertices within each component and sum the incidence vectors along the unique paths joining each pair. In particular, every weight-two vector in the span joins two vertices of one tree component.

Every edge of the second forest must consequently lie within a component of the first, and equality of events requires its endpoints to lie on opposite sides of that component's fixed bipartition. For a three-edge forest, all possibilities are: a four-vertex star, with 3 opposite-color pairs; a four-vertex path, with 4; a two-edge path and an edge, with 2+1; or three disjoint edges, with 1+1+1. Isolated vertices contribute none. The union of the two forests could therefore contain at most four distinct simple edges. Yet two distinct frequency triangles share at most one frequency, since two frequencies determine the third. Their union has five or six distinct frequencies, hence five or six distinct edges in a simple graph. Contradiction. Disconnected components and free outside bits are explicitly covered by the span argument.

**Intersection probability.** Two distinct nonempty codimension-three affine subspaces either have empty intersection or an intersection of codimension at least four: an intersection of codimension three would have the same dimension as each and, being contained in each, would equal both. Equivalently, their combined consistent equation system has rank at least four. Uniformity on the entire original bit cube then gives intersection probability at most 1/16. Thus

    p >= Pr(E_T union E_T') >= 1/8+1/8-1/16 = 3/16.

Together with the parallel case and E Delta>=p/2 this establishes exactly 3/32. The intersection need not be nonempty; when empty the union is larger.

## Quantified edge-case stress tests

* **Class counts:** all separation gives 2<=C<=30. If C<=5, fifteen edges cannot be simple since there are at most C(C-1)/2<=10 unordered pairs, so the stronger parallel bound p>=1/4 applies. For every larger C, either the same branch applies or the proof covers the simple graph without assuming connectedness or bounded degree.
* **No crossing frequencies:** if the graph has k connected components, exactly 2^k of the 2^C assignments are constant on each component and have empty K. Each such assignment produces row-constant scores, hence Delta=0. Their probability is exactly 2^(k-C). This includes the all-zero and all-one assignments and is consistent with the expectation claim.
* **One selected token:** when precisely one singleton-class token is selected, the global maximum is 1 and exactly seven local maxima are 1, so Delta=0. The complementary assignment also has Delta=0. A single selected class containing many tokens is a different case and is covered through its actual cut support; the proof does not conflate these states.
* **Two-class extreme:** put all (a,0) tokens in one class and all (a,1) in the other. The two constant assignments have Delta=0. Selecting only the first class gives global maximum 8 and fifteen local maxima 4, hence Delta=60-56=4. Selecting only the second gives global maximum 15 and fifteen local maxima 7, hence Delta=0. Thus E Delta=1 and p=1/2. This is an exact admissible low-class stress test, not a purported equality example for 3/32.
* **Thirty singleton classes:** the graph is a matching of fifteen edges, with independent fair crossing indicators. Two disjoint frequency triangles exist by taking {a,b,a+b} and {c,d,c+d} for a basis a,b,c,d. Their events are independent, with union probability 1/8+1/8-1/64=15/64. Therefore p>=15/64 and the argument gives E Delta>=15/128 in this extreme. A local restriction has fourteen surviving classes, with sixteen original classes absent; discarded bits stay free.
* **Maximum-degree simple star:** with one center and fifteen leaves, conditional on the center bit, all fifteen crossing indicators remain independent fair bits. The same 15/64 support lower bound applies. Each restriction has the center and seven leaves, so eight of the sixteen original classes disappear locally. This confirms that neither high degree nor a varying surviving subset requires a new probability law.
* **Disconnected simple graphs and parallel components:** the incidence rank and forest event counts are computed inside the complete C-bit cube; each unused vertex is free and each tree component may be reversed. Parallel indicators are compared as original bit forms whether or not their other triangle edge lies in the same component. All cases above preserve actual frequency labels and permit arbitrary b-orientations.

## Checklist coverage through AC-0008

PASS means the applicable failure mode was checked and no defect was found. N/A means the claim and proof do not invoke that mechanism. NOT ASSESSED records an explicit input exclusion and is not a certification of the excluded item.

| Item | Result and evidence |
|---|---|
| AC-001 | PASS. A universal statement for each separated partition is proved; no optimum or target refutation is asserted. |
| AC-002 | PASS. All thirty tokens, sixteen rows including zero, and every 2<=C<=30 are retained; class-count stress checks appear above. |
| AC-003 | PASS. All events and expectations use the original C-bit product cube. Restrictions share surviving bits. |
| AC-004 | PASS. Exactly fifteen actual hyperplanes are summed; restriction intersects classes and discards empty intersections without splitting or merging. |
| AC-005 | N/A. No sharp catalog membership, transport, or numerical sharpness assertion is used. |
| AC-006 | PASS. Separation is exactly looplessness; cross-frequency identifications are arbitrary. |
| AC-007 | PASS. Parallel and simple branches are exhaustive; disconnected graphs, singleton classes, high degrees and absent local vertices are explicitly covered. |
| AC-008 | PASS. Each maximum comparison has the correct lower-bound direction for Delta; the union of triangle events is a subset of bad supports. |
| AC-009 | PASS. Multiplicity seven is derived. The distinction between raw Delta and averaged incidence loss is explicitly checked above; no target conclusion is inflated. |
| AC-010 | PASS. No symmetry quotient or orbit enumeration is used. Bit complement is a proved probability-preserving bijection; local functional extension retains b. |
| AC-011 | PASS. Both quantitative ingredients, paired loss and support probability, have elementary proofs independent of the target. |
| AC-012 | PASS. The constants 1/2, 1/4, 1/8, 1/16, 3/16 and 3/32 arise from exact rank/count arguments covering all graphs; no numerical evidence is substituted. |
| AC-013 | N/A. No S-0001 counterexample is asserted; the stress examples only check the auxiliary claim. |
| AC-014 | N/A. No optimum equality, matching partition for 171/16, or infinite-game consequence is asserted. |
| AC-015 | PASS. Exact input hashes are fixed; there are no promoted dependencies and no inherited audit-status inflation. This report does not promote the candidate. |
| AC-016 | NOT ASSESSED. The reconstruction brief was explicitly excluded, was not read, and is not approved by this audit. |
| AC-017 | PASS. Zero/full, empty-cut, one-selected-token and complementary states can have Delta=0; the proof only requires paired loss on bad support. |
| AC-018 | PASS. The auxiliary quantitative mechanism is p>=3/16 together with paired loss>=1 on bad support. It is not represented as sufficient for the full deficit-plus-slack target. |
| AC-019 | N/A. No activation weight enumerator or replacement of coordinate placement is used; actual frequency labels are retained. |
| AC-020 | PASS. Maxima, minima and the paired inequality are proved per original assignment before expectation; no polynomial/minimum interchange occurs. |
| AC-021 | PASS. Graph edges are used only for cut probabilities and forest ranks. The analytic expansion preserves actual endpoint signs; no graph-only sharpness claim appears. |
| AC-022 | PASS. The parallel branch covers low-class dense multigraphs and the simple branch covers the thirty-singleton matching; both are quantified above. |
| AC-023 | PASS. Full uniform class-bit independence is used for exact linear-system probabilities and complementation; covariance alone is never substituted. |
| AC-024 | N/A. No class coarsening, merging or monotonicity assertion occurs. |
| AC-025 | PASS. The direct 0/1-token coefficient is (e_1-e_0)/2; complement pairing introduces exactly the factor 1/2 in E Delta>=p/2. No alternate width normalization is used. |
| AC-026 | N/A. No common maximizer is inferred from pairwise compatibility; the chosen global maximum/minimum only give valid signed local differences. |
| AC-027 | N/A. No static or state-dependent circuit packing optimization is used. |
| AC-028 | N/A. No patch gluing or reconstruction of token equalities is invoked; the original global partition remains fixed. |
| AC-029 | PASS. The only bit equations used are the explicitly linear edge crossings e_i+e_j=1. No quadratic endpoint-parity reduction or basis-only feasibility assertion appears. |
| AC-030 | N/A. No component averaging or production of new partitions occurs; sharpness is not assumed. |
| AC-031 | PASS. No saturated equality classification is used. All required incidence ranks, solution counts and Fourier signs are directly justified above. |
| AC-032 | N/A. No uniqueness claim for an affine eight-set or row difference is needed; any chosen maximizing/minimizing pair works. |
| AC-033 | N/A. No graph connectivity claim about sharp templates is used; disconnected graphs are directly allowed. |
| AC-034 | PASS. Frequency triangles use actual XOR labels throughout. No unlabelled graph isomorphism is used to identify frequency orbits. |
| AC-035 | N/A. No first-level coefficient feasibility, prescribed means, or common-output realization argument appears. |
| AC-036 | N/A. No local score classification or threshold union is used in the proof. The ceiling arithmetic above is expressly conditional scope analysis. |
| AC-037 | PASS. No constant surviving local class count is claimed. The original C-bit treatment retains disappeared classes as free bits, and explicit star/matching local counts are checked above. |

## Verdict limitation

The proof's universal auxiliary claim survives this hostile review in its exact submitted version. No excluded brief, reconstruction, promotion comparison, or outside-family referee check has been assessed. Cross-family review has not run. Any later assembly into S-0001 must preserve the raw-Delta normalization, supply its additional arguments, and undergo the remaining required checks on their exact versions.
