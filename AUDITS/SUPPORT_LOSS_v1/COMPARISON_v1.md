# SUPPORT-LOSS-001 exact comparison v1

Status: candidate audit artifact. Frozen on creation. This comparison confers no promotion and no independently audited status.

## Version-bound verdict

**The reconstruction is a mathematically correct proof of the exact claim contract. The candidate proof also withstands the direct mathematical checks below. Nevertheless, this is not a completed exact-mechanism reconstruction validation of CANDIDATE_PROOF_v1.** The reconstruction replaces the candidate's central simple-graph additive-defect/cocycle argument with a new graph-triangle counting argument. It consequently supplies an alternate proof variant that requires its own cadence under the comparison assignment's strict mechanism rule. Matching final inequalities do not remove that distinction.

This is a mechanism-comparison failure, not a counterexample to the contract, not an identified mathematical error in either proof, and not a refutation of S-0001. Neither proof establishes the full S-0001 target by itself.

The exact candidate SHA-256 is `8a72a9bedafe10291c2607a6bac100931af8d3c7baabc2720293816f81aff879`. The exact reconstruction SHA-256 is `3309f5819024cd4579eda8259c0d2d426e825e862376380b5f670c03066d6810`. The contract SHA-256 is `cca49af8cd8977cd7f9272e206b125f0bc0c7e61f368b29f0aca3f79d876dc7b`; the accepted brief SHA-256 is `47981e6832ea7d7a2ba139bfef31f1204d4f0e6cc02cd8c715041c9a36d810a3`. All assigned hashes match. The complete actual input list and hashes appear in `COMPARISON_ACTUAL_INPUT_MANIFEST_v1.md`.

## 1. Exact contract and object correspondence

| Required item | Candidate implementation | Reconstruction implementation | Finding |
| --- | --- | --- | --- |
| Every all-separated partition of S-0001's thirty labelled tokens | Class vertices and fifteen frequency-labelled loopless edges | Same construction, with endpoints u_a and v_a | Exact agreement. Separation is used only to exclude loops. |
| Arbitrary nonempty class count and identifications across frequencies | Original vertex set, parallel edges and disconnected components allowed | Same original vertex set and multigraph allowance | No extra hypothesis. Simple-graph arguments occur only after the parallel case is discharged. |
| Original independent fair class bits | e on the full C-bit cube | e on the full V-bit cube | These are the same product law; no conditioning changes the unconditional model. |
| All fifteen actual hyperplanes | H_z for every nonzero z | Same fifteen H_z | No averaging over substitute planes, sampled planes, or independent copies. |
| Actual restricted classes and locally absent classes | Restriction deletes absent contributions without changing bits | Same global bits; absent vertices remain unrestricted | No splitting, merging, or resampling. |
| All sixteen rows, including zero | Global and local maxima on the original ambient rows | Same maxima and character averages over all sixteen rows | Exact agreement. |
| Local interpretation under an identification with F_2^3 | Explicit extension-of-functional argument | Uses the ambient-row formulation of the contract | No gap for this contract. Every linear functional on H extends to the ambient space by extending a basis, so ambient rows realize every local row. |
| Correct affine token convention and constants | Fourier coefficient (e_(a,1)-e_(a,0))/2; complementary totals 15 and 7 | Formula (4) derives the same coefficient; complementary totals 15 and 7 | Both endpoint signs and the b term are correct. |
| Definition of Delta | Sum of fifteen local maxima minus seven global maxima | Same definition, rewritten as a sum of local deficits | Exact agreement. |
| No none-sharp hypothesis | None used | None used | The auxiliary theorem is universal over all-separated partitions. |
| Required output E Delta >= 3/32 | Derived from p/2 and p >= 3/16 | Derived from paired loss on B and P(B) >= 3/16 | Exact conclusion agreement, with differing intermediate arguments recorded below. |
| No equality, optimality, or full target claim required | Explicitly disclaims these conclusions | Explicitly disclaims these conclusions | No conclusion inflation. |
| Promoted dependencies: none | All specialized ingredients proved | All specialized ingredients proved | No additional external dependency. |

The graph representation preserves all partition information relevant to the cut support. It does not require connectedness, distinct endpoint pairs, bounded vertex degree, or any prescribed endpoint orientation. The Fourier step keeps the endpoint orientation that the graph cut itself does not need. Singleton classes are ordinary degree-one vertices and are covered. Every global class remains an original independent coordinate even when a particular restriction contains none of its tokens.

## 2. Direct verification of the loss mechanism

Both proofs correctly count each fixed nonzero frequency in seven hyperplanes: its annihilator in the normal space has eight vectors, exactly seven nonzero. Thus the sum of actual restricted scores is seven times the global score, pointwise in the original assignment and row. At a global maximizing row this proves Delta >= 0. Delta is an integer because every score is an integer.

Complementing every original class bit preserves the product law and the crossing support. The paired affine tokens at each frequency sum to one on every row. Consequently the global complementary scores sum to 15 and each local pair sums to 7. The candidate's exact paired-range identity follows: the two global maxima sum to 15 plus the global range, and each local pair of maxima sums to 7 plus its local range; the constant terms cancel after weighting by seven.

The Fourier assertions are valid. Distinct frequency characters are orthogonal on all sixteen rows, by translating along a coordinate on which their frequency difference is one. A coefficient is nonzero exactly when its two original endpoint bits differ. Thus nonempty crossing support implies a nonconstant global score, and a crossing frequency in H implies a nonconstant restricted score.

For the candidate's bad support K, take a global maximum row x and minimum row y. Nonconstancy ensures z=x+y is nonzero. Every local range dominates its value difference between these rows, and these differences sum to seven times the global range. At the actual H_z every affine token has the same value at x and y. Badness ensures that H_z nevertheless contains a crossing frequency. Its restricted range is therefore a positive integer, at least one. This proves the candidate's paired-loss lower bound on every bad support. The expectation step uses only complementation invariance, and is correct.

The reconstruction instead starts from two zero losses. Its formula (3) shows that a global maximizer simultaneously maximizes every local score; complementing the assignment gives a global minimizer that simultaneously minimizes every local score. If the two rows coincide, the global score is constant and the crossing support is empty. Otherwise H_(x+y) has equal local maximum and minimum values, so its restricted score is constant and contains no crossing frequency. Hence the support lies in Q_(x+y). This reasoning is correct.

The reconstruction states the resulting paired-loss inequality only on B, the event that the crossing support contains an additive triple. Every such triple is excluded from every Q_z because its three frequencies sum to zero whereas three dot products equal to one sum to one. Thus B is a subset of the candidate's bad-support event, and the stated inequality is sufficient. In fact the reconstruction's preceding zero-loss implication also yields the candidate's paired-loss estimate on the entire bad-support event by contraposition and integrality. The range-identity and zero-loss presentations are therefore compatible forms of the same loss mechanism; this difference alone would not justify a failed comparison.

## 3. Direct verification of the common probability ingredients

In the parallel case both proofs use the additive triple {a,b,a+b} for two parallel frequency edges a,b. The shared crossing indicator is a nonzero form in original vertex bits. The third edge is loopless, so its form is nonzero. If the forms coincide, the triple crosses with probability 1/2; otherwise two distinct nonzero binary linear forms are independent, giving probability 1/4. The reconstruction's endpoint-by-endpoint conditional proof gives exactly the same result, including the case where the third edge shares one endpoint. No local-plane independence is involved.

In the simple case, a set of three distinct edges is either a graph triangle or a forest. Three edge-incidence forms are independent for a forest, as leaf removal shows. Equivalently, choosing the root bit in each tree component determines the only two alternating colorings of that component. In either presentation a three-edge forest has all-crossing probability 1/8 under the original product law, including every bit outside the forest as an unrestricted coordinate.

For a forest F, conditioning on its all-crossing event fixes the alternating bipartition within each component, with an independent fair flip for each component. A pair of vertices is therefore forced to differ precisely when it lies in opposite parts of the same component. Pairs in the same part never differ, and pairs in separate components differ with conditional probability 1/2. Isolated vertices count as independent singleton components.

The count of forced pairs is at most four: a four-vertex tree has bipartition sizes 1+3 or 2+2, giving three or four pairs; a two-edge component plus a one-edge component gives three pairs; three separate edges also give three. This exhaustive classification is correct. Simple-graph injectivity turns the pair bound into a bound on graph edges.

Two distinct forest all-crossing events of probability 1/8 have intersection probability at most 1/16. The candidate proves this by the dimensions of affine subspaces. The reconstruction proves it by choosing an edge whose crossing is not forced by the first event, with conditional probability zero or 1/2. Both arguments are valid on the full original bit cube. Thus the common final union estimate is 1/8+1/8-1/16=3/16.

## 4. The central mechanism divergence

The candidate and reconstruction do not merely differ in notation at the simple-graph existence step.

### Candidate's two-forest argument

The candidate defines B_0=0 and each B_a as the weight-two endpoint-incidence vector, then d(a,b)=B_a+B_b+B_(a+b). Zero defect is equivalent to a graph triangle. If all frequency-triangle defects vanished, the map a -> B_a would be additive and injective. Independent frequencies a,b give three edges forming a triangle; a frequency c outside their span would give a fourth distinct edge meeting every side of that triangle. No such edge exists. This correctly proves the existence of one nonzero-defect triangle.

The candidate next uses the specific cancellation identity

    d(a,b)=d(a,c)+d(b,a+c)+d(a+b,c).

All terms cancel as asserted. Taking c outside span{a,b} makes all three right-hand triangles valid and different from the original. At least one right-hand defect is nonzero, so there are two distinct forest additive triples. This identity is a substantive binary-addition step in the candidate's proof.

Finally the candidate proves that every pair of distinct forest additive triples has different all-crossing events. Equality of events would force their incidence spans to agree, and every edge in their union would be one of at most four forced pairs. Distinct additive triples share at most one frequency, because two frequencies determine the third; their union has at least five distinct edges in a simple graph. This is a contradiction. The proof of the incidence-span description is sound: in each tree, paths generate every vector with even parity on that component, and no vector in the span has coordinates outside the forest's vertex set.

The comparator has checked these candidate hard steps directly. That checking does not make them proof-blindly reconstructed.

### Reconstruction's alternate existence argument

The reconstruction neither defines d nor establishes the additive-map contradiction or the cancellation identity. Instead it counts 35 additive triples and proves that a simple graph with fifteen edges has at most 30 ordinary triangles. The graph bound is correct: every nonempty subgraph has a vertex of degree at most five, since minimum degree six would force at least seven vertices and at least 21 edges. Removing vertices in that order assigns each triangle to its earliest removed vertex, giving at most sum binom(d,2) <= 2 sum d = 30 triangles. Consequently at least five additive triples are forests.

The reconstruction then observes that at most four distinct three-edge subsets can be formed from at most four forced edges. Therefore five forest additive triples cannot all have the same all-crossing event, and some pair has distinct events. This is also correct. It does not reproduce the candidate's stronger assertion that every pair of distinct forest additive triples has distinct events; the reconstruction has no need to establish that assertion.

Thus the candidate gets two forests from additive incidence defects and proves distinctness for that pair through the additive-triple intersection property. The reconstruction gets at least five forests from an edge-count estimate and only then obtains distinctness from a bound on the number of subsets sharing an event. This is a new internal sufficiency argument, with a new specialized graph estimate and a different use of the number of forest triples.

## 5. Accepted brief, dependencies, and required cadence

The accepted brief says only, "Use the class graph. Use binary frequency addition." Both proofs obey these broad hints. Both also share the larger architecture: complementary loss, an additive triple in a random class cut, a parallel/simple split, forest cut events, and a union bound. There is no changed external dependency or changed claim.

Nevertheless the comparison assignment expressly requires more than equal conclusions and directs that a changed mechanism be treated as a new candidate requiring its own cadence. The broad brief does not identify the additive-defect/cocycle hard step, and the reconstruction uses an alternate counting mechanism in its place. Under that strict instruction, broad architectural agreement is insufficient to certify that candidate step as independently reconstructed. This comparison therefore does not issue an exact-mechanism pass for CANDIDATE_PROOF_v1.

The immutable reconstruction may be retained as a correct alternate candidate proof. A coordinator can place that proof under its own versioned cadence, or arrange a further authorized proof-blind reconstruction whose brief actually identifies the candidate's incidence-defect mechanism. This report does not revise any existing brief, audit, proof, status, or root record; it only identifies what has and has not been established for the exact two versions compared here.

## 6. Final scope and limitations

Mathematical correctness: no error found in either authorized proof after checking every specialized step and the original-law coverage.

Claim, hypotheses, quantifiers, original bits, rows, restrictions, and output: exact agreement.

Broad brief compliance: yes.

Candidate hard steps checked directly by this comparator: yes.

Candidate's central simple-graph mechanism reproduced in the proof-blind reconstruction: no; it is replaced by the new counting argument described above.

Exact-mechanism gate for CANDIDATE_PROOF_v1: not satisfied by this reconstruction under the assignment's strict rule. The reconstruction remains an alternate candidate proof requiring its own cadence.

No executable mathematics, web access, child agents, other verdicts, source archives, route artifacts, or root records were used. Reading the reconstruction's input manifest confirms what it declares; it is not an independent forensic proof of that agent's complete read history. This same-family comparison is not cross-family independent review. No promotion or full S-0001 resolution follows from this artifact.
