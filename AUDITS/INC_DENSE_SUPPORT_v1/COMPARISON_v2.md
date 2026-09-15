# Exact comparison — version 2

Claim identifier: `INC-DENSE-SUPPORT-001`, version `1`.

**Verdict: PASS for the exact candidate and reconstruction versions identified below.** The reconstruction is mathematically complete for the exact contract, and it independently implements the same frequency-triangle, original-bit affine-event, and even-cut mechanisms. Its two local changes of derivation are explicitly compared below. They establish the same needed statements on the same objects and introduce neither a different dependency nor a replacement claim. This comparison does not advance any claim's status. All mathematical assertions in this record retain **candidate** status. No outside-family review is claimed.

## Serialization-only record history

This record replaces the presentation of `COMPARISON_v1.md`; it does not change the mathematical argument, verdict, seven mathematical inputs, candidate version, or reconstruction version. Before delivery, inspection found that the command-string layer had stripped the inline LaTeX delimiter backslashes in the first comparison record. Version 2 restores those delimiters and adds this history note. The first record and its manifest remain intact. Their SHA256 values are `f750a34ab29c0e88cc67de4e07358eb385324af95a0722633a0080bec8109f66` and `3ff1a3d1d21601e64f3b9b648e5ca4f4e03bef30f3f1ef7f6b7c42626c79ff1a`, respectively. The root confirmed the new immutable output names without supplying mathematical input.

## Frozen input binding

The comparator read only the following seven pre-existing files. All seven actual hashes matched the assigned hashes.

1. `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
2. `CANDIDATES/INC_DENSE_SUPPORT_v1/CANDIDATE_PROOF_v1.md`, SHA256 `4b7f88426b99c7dc0806f2f6f9d9a67185fade10ac2f41891a26509595bc948c`.
3. `CANDIDATES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md`, SHA256 `3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90`.
4. `CANDIDATES/INC_DENSE_SUPPORT_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `d59f2780d15dd34f458e440d282685865efcfe1738bcca0681480ab77d319f43`.
5. `CANDIDATES/INC_DENSE_SUPPORT_v1/INPUT_MANIFEST_v1.md`, SHA256 `9c3cb43ff694bfab13d8635bda46a66d66dd8566fb96a4ec9527b105872ea9d0`.
6. `AUDITS/INC_DENSE_SUPPORT_v1/RECONSTRUCTION_v1.md`, SHA256 `539904c5c092f0894d52901a3db37f250dba62ebd2b3e252ad35b357dddb10f3`.
7. `AUDITS/INC_DENSE_SUPPORT_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md`, SHA256 `fb86e5b5dc70e04698c0b7d58ac26d861178f140ee97e75b2140115c65d55438`.

There are no promoted dependencies. The supplied brief is the accepted brief identified by the assignment; this comparator did not inspect a leakage verdict, hostile-audit record, checklist, search record, source document, or embedded reference. This record makes no representation about the content or result of those unobserved checks.

## Contract and object correspondence

| Contract item | Candidate and reconstruction correspondence | Finding |
| --- | --- | --- |
| Frequency space | Both use \(V=\mathbb F_2^4\), all fifteen nonzero vectors, and every bijection of these vectors with the fifteen distinct edge occurrences. | Exact match. No special frequency labelling is selected. |
| Graph domain | Both assume a finite connected loopless multigraph \(G\) on its original vertex set \(U\), with exactly fifteen edges. | Exact match. Parallel occurrences are distinct labelled edges. |
| Vertex and multiplicity parameters | Both use \(C=\lvert U\rvert\). Candidate edge forms \(u_a\) coincide precisely on a common unordered endpoint pair; reconstruction forms \(t_p\) are indexed by those pairs. Both \(m\)'s count represented endpoint pairs. | Exact match via \(u_a=t_{p(a)}\). |
| Original probability | Each original vertex has an independent uniform binary bit. Affine-event probabilities are computed in \(\mathbb F_2^U\). When cuts are counted, complements are their two original preimages. | Exact match; neither proof replaces the random law by independent edge bits. |
| Support | Both include exactly those frequency labels whose endpoints have unequal bits. | Exact match, including each parallel occurrence separately. |
| Good and bad events | In each argument goodness means containment in at least one \(Q_z\), with \(z\ne0\); badness is failure for every such \(z\). | Exact match, including that the empty support is good. |
| Scope condition | Both cover \(m\le13\) or \(C\le6\). The first case allows every vertex count permitted by the graph assumptions; the residual case exhausts \(C\le6,m\ge14\). | Exact match; the disjunction is not replaced by a conjunction. |
| Excluded extra assumptions | Neither uses token scores, local scores, sharpness, orientations, special degree conditions, or any further labelling restriction. | Exact match. Degree and graph-form facts used later are derived from the residual case. |
| Quantifier ranges | Graph, multiplicities, label bijection, original assignments, and potential witnesses \(z\) remain arbitrary within the contract. The graph-vertex names used in the two exceptional graph forms are names of arbitrary vertices. | Exact match. Vertex renaming does not change frequency values or their dot products. |
| Required output | Both give an analytic proof of \(\Pr(D_e\text{ is bad})\ge3/8\) throughout that domain. | Exact match. Neither proves or claims the whole campaign target. |
| Dependencies | Both prove their elementary ingredients internally and name no promoted dependencies or external mathematical premises. | Exact match. The author's broader source exposure is not invoked as a premise. |

The brief reproduces the contract and adds only the three named definitions. Its frequency-triangle hint appears in reconstruction Sections 1, 2, and 5.2; its original-space affine-event hint appears in Sections 1 and 2; its even-cardinality-cut hint appears in Section 4. Actual proof correspondence goes substantially beyond this vocabulary, as checked next.

## Complete reconstruction check and step mapping

### Original bits and elementary obstructions

Both proofs correctly identify different endpoint-pair forms with different nonzero binary linear forms: their coordinate supports are the two endpoints. Two distinct nonzero binary forms are linearly independent. More generally, simultaneous linear equations of consistent rank \(r\) on the original uniform assignment space have probability \(2^{-r}\), because their fibers are cosets of the common kernel.

Each nonzero frequency functional has eight ones, so a support of at least nine labels is bad. For a frequency triangle, summing three prescribed evaluations equal to one contradicts its zero frequency sum. No independence between these three cut indicators is needed.

The candidate derives the connected cut-map kernel by paths. The reconstruction uses the same kernel in Sections 3 and 4. This assertion is valid: equal cut words imply that the difference assignment has equal bits across each edge; connectedness makes it constant. The two constants are precisely the kernel. Consequently the thirty-two complementary pairs in the six-vertex case each have probability \(2/64=1/32\), and different complementary pairs give different cut words. The reconstruction's concluding use of “assignments” refers to these complementary assignment classes, already defined in Section 3, and does not introduce thirty-two original independent assignments.

The candidate's optional dual-evaluation paragraph is not needed by the contract or subsequent proof. Its omission from the reconstruction does not remove a premise: both proofs calculate all probabilities on the original vertex space.

### Repeated endpoint pairs

Both proofs associate to a repeated endpoint pair carrying labels \(a,b\) the bad triangle event for \(a,b,a+b\). If the third form is the repeated form, this event has probability \(1/2\); otherwise it has probability \(1/4\).

The candidate proves that different codimension-two events have union probability at least \(3/8\), then characterizes the forms constantly one on a single event. The reconstruction proves the equivalent required assertion directly for different unordered form pairs. When their span has dimension at least three, their intersection has probability at most \(1/8\), or is empty. When their span has dimension two, distinct pairs jointly contain all three nonzero forms, whose sum is zero, so simultaneous value one is impossible. Thus different unordered form pairs cannot create an unexamined coincident event. This supplies, rather than assumes, the candidate's event-identity step.

Both arguments therefore reach the same forced configuration if the triangle-event union does not already suffice: only two form classes can repeat, and the sum of any two different labels in either class lies in the other. The candidate excludes three labels in a class by the resulting probability-\(1/2\) triangle in the other class. The reconstruction excludes it by applying the reverse sum rule: for distinct \(a,b,c\), the two labels \(a+b,a+c\) in the other class would require \(b+c\) back in the first class, although it already lies in the other. These are valid uses of the same forced sum rules. Finally, both exclude two doubled classes through exactly the contradiction that \(a+b+d\in\{a,b\}\) forces \(d\in\{a,b\}\). All labels used here are nonzero and distinct where required, and classes are disjoint.

The reconstruction explicitly uses the excess \(15-m\ge2\), so its exclusion of the forced configuration proves the whole \(m\le13\) case. The candidate's contrapositive reaches \(m\ge14\) under a bad probability below \(3/8\). These are the same claim and same triangle-event mechanism, with no additional structural assumption.

### Residual graphs with at most six vertices

Both arguments derive \(C=6\) from \(m\ge14\) and \(m\le\binom C2\). At fifteen represented pairs every pair of vertices occurs once, giving \(K_6\). At fourteen represented pairs, exactly one pair is absent and exactly one of the fourteen others is doubled, because there are fifteen edge occurrences. No other multiplicity pattern remains.

The reconstruction's cut counts exhaust the thirty-two states: one empty state, six singleton states, fifteen two-vertex states, and ten balanced states. Subsets of different stated sizes cannot become equal complementary classes except for the explicitly paired balanced subsets. For \(K_6\), crossing-edge counts are \(\lvert T\rvert(6-\lvert T\rvert)\). The residual graph count adds the doubled-pair crossing indicator and subtracts the missing-pair indicator, exactly as in candidate equation (11).

### Complete graph and the parity obstruction

The candidate's even-cut space \(B\) is the reconstruction's \(\mathcal E\); their frequency spaces \(S\) and \(\mathcal S\) are identical under the given frequency coordinates. Both dimensions are four. All nonzero even cuts have eight labels, and good ones are precisely the nonzero intersection words. Intersection dimension at most three therefore gives at least eight bad even cuts, in addition to ten balanced cuts. The count is \(18/32\), stronger than required.

When the two spaces coincide, both arguments prove the same essential statement: every singleton cut is bad because no even cut can contain its support. The candidate evaluates parity on the five edges incident to a vertex and obtains zero sum of their frequency labels. The reconstruction instead supposes a singleton support lies in an even cut and observes that their binary sum would have weight \(8-5=3\), impossible for the odd-cut coset, whose weights are five and nine.

This is a local change of derivation within the same even-cut parity mechanism, not an alternative graph mechanism or a bypass of the necessary singleton statement. The precise bridge can be checked analytically. For a singleton word \(d\) at vertex \(i\) and an even cut \(q=\delta(e)\),

\[
\langle d,q\rangle=\sum_{j\ne i}(e_i+e_j)=4e_i+\sum_j e_j=0
\]

in \(\mathbb F_2\). If \(d\subseteq q\), the left side is five modulo two, a contradiction. Equivalently, the reconstruction's odd-cut weight spectrum forces the intersection with a nonzero even cut to have size two or four, since \(\lvert d+q\rvert=13-2\lvert d\cap q\rvert\in\{5,9\}\); it cannot have size five. These are two certificates of the same obstruction on the same singleton and even-cut objects. The candidate's stronger intermediate frequency-sum identity also follows from the displayed parity identity by ranging over every \(z\in V\), exactly as its proof states. Its validity is not inferred merely from the reconstruction's final probability bound.

Both versions consequently obtain six bad singleton cuts and ten bad balanced cuts in the coincident-space case. The reconstruction covers both intersection alternatives fully.

### Missing and doubled pairs

Both versions divide distinct missing and doubled endpoint pairs into the exhaustive alternatives of disjointness and one common endpoint. In the disjoint case they identify the same four two-vertex cuts with nine edges and exactly two balanced cuts below nine edges. The other eight balanced cuts are bad, providing twelve distinct states.

In the adjacent case they identify the same four nine-edge two-vertex cuts and exactly three balanced cuts below nine edges. The other seven balanced cuts yield eleven bad states. They then use the two duplicate labels \(a,b\), the third label \(a+b\), and an additional cut crossing both its endpoint pair and the doubled pair. This is the same last required triangle witness in both arguments.

The candidate certifies a witness by noting that the six assignment vectors for

\[
\{1\},\ \{2\},\ \{1,4\},\ \{1,5\},\ \{1,6\},\ \{2,3\}
\]

span the original vertex space. The reconstruction chooses a member of this very same test family by the endpoint pair \(h\) of \(a+b\). It cannot be the doubled pair, which already has exactly its two labels. If \(h\) meets that pair, the singleton at a common endpoint crosses both pairs. If \(h=\{3,k\}\) with \(k\in\{4,5,6\}\), the subset \(\{2,3\}\) works. For \(h=\{k,\ell\}\subseteq\{4,5,6\}\), the subset \(\{1,k\}\) works. These alternatives exhaust every possible endpoint pair. In the latter two cases both missing and doubled pairs cross, giving exactly eight edges. In the singleton case the degree is at most six, derived from the graph form.

Thus the reconstruction establishes the exact needed existential witness within the candidate's explicit test family. The candidate's spanning assertion is also directly valid: the first two vectors give the first two coordinate vectors, the next three recover coordinates four through six, and the last recovers coordinate three. Its stronger assertion for arbitrary nonzero linear forms is an internal sufficient certificate; the contract's actual third-label form is an endpoint-pair form, fully covered by the reconstruction. This does not narrow the contracted domain or replace the final witness mechanism. The witness has at most eight edges and therefore is outside the eleven previously counted states, each of which has more than eight. No double counting occurs.

## Manifest and isolation correspondence

The author manifest reports exposure to the statement and an identified route draft, as well as the assignment's provenance summary; it explicitly distinguishes this exposure from the proof's dependency-free analytic argument. The comparator did not retrieve that draft or any reference inside it. Nothing in the candidate requires the draft as an unproved premise.

The reconstruction manifest names exactly the statement, contract, and brief as its mathematical inputs, with matching hashes. It records no candidate, audit, route, source, mathematical computation, or other mathematical-agent input. Its described outputs and proof match this isolated input bundle. The comparator has no evidence of undisclosed leakage in these two manifests, and does not replace the separate leakage-check requirement by this observation.

## Final version-bound finding

The reconstruction proves every contracted case under the exact original-bit probability, with all graph forms and label placements covered. Its affine-event, repeated-class, even-cut, cut-size, and final triangle-witness steps map to the candidate's actual argument. The two main local derivation differences were checked at their precise quantified objects and conclusions; neither changes the claim, the prescribed mechanism, or the empty dependency list. No mismatched case, substituted theorem, unproved compatibility assertion, or circular invocation of the campaign conjecture was found.

**PASS**, bound only to the seven exact versions above. This record supplies the comparison verdict only. It does not confer verifier-backed, promoted, or independently audited status and does not certify completion of any unobserved verification stage.
