# Author-side conditional preflight — assembly draft version 2

Status: **candidate**. This is a proof-aware author-side adversarial check, not a cadence verification record, an independent reconstruction, an independent search wave, or a status promotion.

## Exact input manifest and scope

The following were the only file contents read. Their actual byte hashes were checked with SHA256, and the assembly hash matches the assignment exactly.

- `STATEMENT.md`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `ROUTES/INCIDENCE/ALL_LOW_ASSEMBLY_DRAFT_v2.md`, SHA256 `ed4dbd4ebb95f5478a9e0b513481a3dfd518df6748ee9e2baeecf94469ee2f3f`.
- `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CLAIM_CONTRACT.md`, SHA256 `41211e7a078b7f827a5ca69d0187c2642c38ed577dab2ea5b183c022d62908f9`.
- `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/CLAIM_CONTRACT_v1.md`, SHA256 `2c7ede950af17f4ee45ed3fdb3bb1058cc1fdf340bd5e52fc24a8cf763d2b503`.
- `CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md`, SHA256 `9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe`.
- `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md`, SHA256 `9a9f85084125db86167d205fbb7dd27941bd531fa7e8c3b618cb8353e5d9bc43`.

The first combined read was output-truncated inside the paired-loss argument. A subsequent complete read of the affected section supplied the missing text; the entire mathematical argument was available for this check. Historical source paths and contracts mentioned by the draft were not opened. No audit, status file, other route artifact, source reference, directory inventory, child agent, web search, or mathematical computation was used. The root assignment supplies the current promoted labels of the exact `D1`, `D3`, and `D4` contracts and the candidate label of `D2`; this preflight did not independently inspect promotion records or dependency proofs.

The proposition checked is exactly the draft's connected all-low proposition: an all-separated partition of the thirty tokens, with connected class graph and all fifteen actual restricted scores at most \(5\), has \(A_4\leq171/16\), conditional on the four named contracts. None-sharpness alone, disconnected class graphs, and unrestricted local scores are outside this proposition.

## Version-bound outcome

No mathematical flaw or uncovered case was identified in this exact conditional assembly. The original-bit loss inequality, multiplicity reduction, both six-vertex graph cases, punctured-domain quotient transfer, original-numerator rounding, and application of each current contract are consistent with the claimed conditional proposition. This is an author-side preflight outcome only. The assembly remains **candidate**, and `D2` remains a candidate premise. This record provides neither a full-cadence acceptance nor a claim that the fixed target has been resolved.

## Original-bit and score checks

The original score is the integer-valued sum specified in `STATEMENT.md`. Intersecting a global class with a frequency hyperplane preserves its original bit; deleting empty intersections leaves independent uniform marginal bits on the surviving classes. Two distinct surviving classes are never merged. Maximizing over ambient rows produces every functional on the three-dimensional frequency hyperplane, twice, so the ambient maximum agrees exactly with the actual restricted maximum. Dependence between different hyperplanes is permitted throughout: the proof uses linearity of expectation, not their independence.

The fifteen-edge class graph has no loops by all separation and no isolated vertices because every class contains a token. Connectivity implies \(2\leq C\leq16\). The common kernel of its edge forms consists exactly of the two constant vertex-bit assignments, hence the edge-form span has dimension \(q=C-1\). Evaluation of a uniform original assignment on that span is uniform on its full dual, with two original assignments above every dual state. Equality of two edge forms is exactly equality of their unordered endpoint pairs, since the original vertex-coordinate forms are linearly independent.

Every frequency belongs to seven frequency hyperplanes. Consequently the draft's loss \(\Delta(e)\) is nonnegative for each original assignment, by evaluating every local maximum at one global maximizing row. Complementing all original bits complements each full score to \(15\), and each local score to \(7\), with no change in the crossing support. This proves the displayed paired-range identity without imposing any orientation convention on the edges.

The coefficient of \(\chi_a(x)=(-1)^{a\cdot x}\) is exactly \((e_{c(a,1)}-e_{c(a,0)})/2\). Distinct retained frequencies remain distinct characters when restricting the frequency set to a hyperplane. Orthogonality therefore makes the global score nonconstant whenever the crossing support is nonempty, and the local score nonconstant whenever a crossing frequency is retained.

For a bad crossing support, choose global extreme rows \(x_+\) and \(x_-\). They are distinct, and \(z=x_++x_-\ne0\). Every local range is at least its difference at these two rows. On \(H_z\) that difference is zero, whereas badness provides a retained crossing frequency and hence a positive integer local range. Thus the sum of local ranges exceeds the sum of these row differences by at least one. This verifies

\[
\Delta(e)+\Delta(1-e)\geq1
\]

on the bad event. Off the event, both losses remain nonnegative. Uniform complementation now gives \(\mathbb E\Delta\geq p/2\). The local-score hypothesis is used exactly as \(\sum_H A(H)\leq75\), establishing

\[
7A_4\leq75-\frac p2.
\]

The empty crossing support is good and is excluded from the nonconstancy argument. The row \(0\) is retained. No assumed independence of local maximizing rows, no replacement of the original bits, and no unproved compatibility of different restrictions enters this calculation.

## Multiplicity check

For any two labels sharing a form \(u\), their sum label either also has form \(u\), yielding a bad event of probability \(1/2\), or has a distinct nonzero form \(v\), yielding the affine event \(u=v=1\) of probability \(1/4\). Distinct affine events of this latter kind have intersection probability at most \(1/8\): if their nonempty intersection had the full cardinality \(2^{C-2}\), containment and equal cardinalities would make them equal. Their union therefore already yields \(p\geq3/8\).

Under the contrapositive assumption \(p<3/8\), all such events coincide. The only linear forms constantly one on \(\{u=v=1\}\) are \(u\) and \(v\); annihilating the direction forces membership in their two-dimensional span, and \(u+v\) takes value zero. Every repeated form is consequently one of \(u,v\), and any frequency sum of two copies of one carries the other form.

Three distinct copies of one form produce three distinct, nonzero pairwise sum labels, which form a frequency triangle and all carry the other form. Their all-crossing event has probability \(1/2\), contradicting the contrapositive assumption. Thus each form occurs at most twice. If both occurred twice, write their disjoint label pairs as \(\{a,b\}\) and \(\{c,d\}\). Relabel the second pair to have \(c=a+b\). The requirement \(c+d\in\{a,b\}\) then forces \(d\in\{a,b\}\), contradicting disjointness. Hence at most one pair is doubled, giving \(m\geq14\). This verifies the contrapositive and covers all \(m\leq13\), at every allowed \(C\), without graph-specific rank assumptions.

## Complete low-class check

For \(C\leq5\), there are at most \(10\) unordered endpoint pairs, so multiplicity applies. For \(C=6\), the remaining possibilities \(m=15\) and \(m=14\) are exactly \(K_6\) and \(K_6\) with one pair removed and a different pair doubled. These graphs remain connected, so the \(32\) complement classes of vertex assignments are equiprobable cut states. Bijective edge labels ensure that cut size is crossing-support cardinality even for the doubled edge.

For \(K_6\), the \(10\) balanced cut states have size \(9\) and are bad. The even-assignment cut image \(B\) has dimension \(4\): even assignments have dimension \(5\), and their kernel consists of the two constant assignments, both even for six vertices. Its \(15\) nonzero vectors are exactly the pair cuts. The frequency code \(S\) has dimension \(4\) and its nonzero vectors are exactly the \(Q_z\) indicators. A size-eight pair cut is good if and only if its vector is in \(S\).

If \(\dim(B\cap S)\leq3\), at most seven pair cuts are good; at least eighteen cut states in total are bad. Otherwise \(B=S\). For each vertex, the sum of its incident labels evaluates to zero against every \(z\), since the sum of its five incident cut bits on an even assignment is \(4e_i+\sum_j e_j=0\). That label sum is therefore zero. Its five-edge singleton support cannot lie in any \(Q_z\), since five evaluations equal to one have nonzero sum. All six singleton cuts and all ten balanced cuts are bad. Both branches give the claimed \(p\geq1/2\).

For the graph with one doubled pair and one missing pair, cut size differs from its \(K_6\) size by \(u-w\). Distinct pairs either are disjoint or meet; these cases exhaust all possibilities.

- Disjoint pairs \(12\) and \(34\): the four listed pair cuts \(\{1,5\},\{1,6\},\{2,5\},\{2,6\}\) have \(u=1,w=0\), hence size \(9\). Among balanced cuts, precisely two have \(u=0,w=1\): put \(1,2\) on the zero side, choose either \(3\) or \(4\) as its third vertex, and put \(5,6\) on the one side. The other eight balanced cuts have size at least \(9\). These are twelve distinct bad cut states.
- Meeting pairs \(12\) and \(13\): the four listed pair cuts \(\{1,3\},\{2,4\},\{2,5\},\{2,6\}\) have size \(9\). Exactly three balanced cuts have \(u=0,w=1\): in the representative with \(e_1=e_2=0,e_3=1\), choose two of \(4,5,6\) for the one side. The other seven balanced cuts are bad, giving eleven so far. The six additional listed cuts all have \(u=1\); their two singleton and four size-eight pair cuts are distinct from these eleven. Their representative indicator vectors span \(\mathbb F_2^6\). The nonzero form \(t\) at the sum of the doubled labels cannot vanish on all six, so at least one additional cut makes the doubled-label triangle all crossing. This gives twelve bad cut states.

In either modified-graph case \(p\geq12/32=3/8\). The spanning argument uses representatives only to evaluate a nonzero form; it does not assert that score numerators use a reduced number of original bits.

## Conditional quotient and exact contract applications

For \(m=14\), exactly one form \(u\) occurs twice, at labels \(a,b\), and every other form occurs once. In particular the sum-label form \(t=u_{a+b}\) is nonzero and differs from \(u\), because \(a+b\) differs from both \(a,b\). Thus \(u=t=1\) is a bad event of probability \(1/4\).

Conditioning the uniform dual state on \(u=0\) gives the uniform dual of \(W/\langle u\rangle\), of dimension \(q-1\). Exactly the two labels \(a,b\) vanish in this quotient: a nonzero original edge form vanishes precisely when it equals \(u\). The remaining thirteen forms are nonzero and span the quotient. Quotient collisions cause no problem because `D1` expressly permits repeated values. Its punctured domain is precisely \(V\setminus\{0,a,b\}\), and its triangle event is an actual original crossing triangle on this conditional branch.

The branch has probability \(1/2\) and is disjoint from \(u=t=1\), so `D1` gives exactly \(p\geq5/16\) for \(q\geq6\), and \(p\geq23/64\) for \(q\geq7\). No quotient graph or modified partition is needed, and no local-score assumption is transferred through the quotient.

The simple cases at \(C\in\{7,8,9\}\) match current `D2` exactly: connected simple graph, fifteen edges, arbitrary bijective nonzero-frequency labels, original independent vertex bits, and the same empty-support convention. The values invoked are precisely \(25/64\), \(13/32\), and \(47/128\). Only the last needs numerator rounding.

For \(C=10\), the remaining graph is connected, loopless, has fifteen distinctly labelled edges and at least fourteen endpoint pairs. It matches current `D3` including its allowance for one doubled pair. Its bound \(201/512\) exceeds \(3/8=192/512\).

For \(11\leq C\leq16\), the graph has no isolated vertices and incidence rank \(C-1\geq10\); every other hypothesis of `D4` has already been verified. It is legitimate to apply a contract allowing disconnected graphs to this connected special case. Its bound \(13/32\) exceeds \(3/8\).

## Original-numerator arithmetic and coverage

The relevant integer is \(N_C=2^C A_4\), a sum of integer maxima over all original assignments. The loss inequality gives \(7N_C\leq75\cdot2^C-p2^{C-1}\). None of the following uses cut rank as the score denominator.

| Original class count and graph | Conditional lower bound on \(p\) | Upper bound on \(7N_C\) | Target \(N_C\) | Value at the next integer numerator |
| --- | --- | --- | --- | --- |
| \(C=7\), one doubled pair | \(5/16\) | \(9580\) | \(1368\) | \(7\cdot1369=9583\) |
| \(C=8\), one doubled pair | \(23/64\) | \(19154\) | \(2736\) | \(7\cdot2737=19159\) |
| \(C=9\), one doubled pair | \(23/64\) | \(38308\) | \(5472\) | \(7\cdot5473=38311\) |
| \(C=9\), simple | \(47/128\) | \(38306\) | \(5472\) | \(7\cdot5473=38311\) |

Each next integer numerator is strictly impossible. Dividing the stated target numerators by \(128\), \(256\), and \(512\), respectively, yields \(171/16\). For all other assembled cases, \(p\geq3/8\) directly gives \(75-p/2\leq75-3/16=1197/16=7\cdot171/16\).

Coverage is exhaustive for the stated conditional theorem: first all \(m\leq13\), then \(m\in\{14,15\}\) with \(C\leq6\), followed by each of \(C=7,8,9,10\), and finally \(11\leq C\leq16\). There is no further multiplicity pattern with fifteen edges and at least fourteen endpoint pairs. Bridges, singleton classes, arbitrary orientations, and arbitrary bijective label placements remain permitted by the arguments and contracts.

## Exact remaining boundary

The complete universal statement of current `D2` is still a candidate external premise. This preflight did not check its proof or the proofs of `D1`, `D3`, or `D4`. The assembly's elementary arguments and applications must still pass the entire required cadence for a future exact frozen candidate version. A dependency's promoted status does not promote this draft or this preflight record.

The connected all-low theorem does not cover disconnected partitions or the none-sharp cases having a restricted score above \(5\). Those are logically separate gaps between this conditional proposition and `STATEMENT.md`; the draft explicitly preserves that boundary. No flaw repair, counterexample, route closure, dependency promotion, or target resolution is claimed here.
