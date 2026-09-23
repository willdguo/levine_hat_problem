# Publication transcription fidelity review: local catalogue and nine seeds, version 1

**Verdict: PASS for the exact manuscript hashes below.** No mathematical transcription defect was found. The manuscript preserves the complete arguments and contracted domains of the two original proof versions, rather than merely reproducing their conclusions.

This is a publication fidelity review, not a new proof, replay, promotion, or cross-family mathematical audit. The assignment supplies the already promoted and human-audited status of the source results; this review does not independently re-establish that provenance. Historical `candidate` wording in immutable original files and `promotion: false` in a historical execution certificate remain historical records. Their omission from the theorem statements in the publication is not treated as a new status advance by this reviewer.

## Exact manuscript and original inputs

All paths are relative to the repository root. Both complete manuscript sections and both complete original proof/contract pairs were read. The final hashes of the manuscript sections remained equal to their assigned hashes.

| Input | SHA256 | Inspection |
|---|---|---|
| `PROOF/sections/catalogue.tex` | `66a429a1a85b05bfa97c42aac3e6542c8ae274110c6468c452cea8bd237406f2` | Full text |
| `PROOF/sections/seeds.tex` | `cf98d45162873a576e9b13974a936a354cf7de7dd1d96239b3281991df95dc2b` | Full text |
| `PROOF/main.tex` | `3e56a1a36656b6d1f77a9fb6beea384c5e985425a717b19633ee6c58e3f20558` | Full text; document context and inclusion order only |
| `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CANDIDATE_PROOF_v2.md` | `22d1ae4df759c3b3bb7737e48cda0d9b5638e5b079a53525586a7e2d590194a6` | Full text |
| `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md` | `1558f7385cdbc4ad7ffb22f9d45f7aee27b554150805d20664ee9e576095333a` | Full text |
| `CANDIDATES/NINE_SEED_EXTENSION_v1/CANDIDATE_PROOF_v1.md` | `0a9dcdf1415d17d8ec2c263279bb16c0d0ecdd98ed8c4539cc7885b6870cafff` | Full text |
| `CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md` | `e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c` | Full text |

## Additional actual inputs

The following supplement inputs were read only as indicated. A complete byte hash is not a claim of manual mathematical inspection of every record.

| Input | SHA256 | Inspection |
|---|---|---|
| `PROOF/reproducibility/provenance/INVENTORY.json` | `54088564719be13dab8ad5a773c2c4c9446ef1661ca72aea170a799b3d22ef4e` | Full text; source/output identities and preservation semantics |
| `PROOF/reproducibility/SHA256SUMS.txt` | `9f97a93a98f66c1f44305a1fa04c8a88af7d3b1651e74d3afcba60017298d0ec` | Line count and byte hash only |
| `PROOF/reproducibility/references/local/W4_high_cycle_summary_v2.json` | `e3f810a82a60c333f4ed10125768a6116e687f8c2976d6dc4097a9c38a112ee7` | Full text |
| `PROOF/reproducibility/references/local/W5_low_cycle_summary_v1.json` | `ae0edbf88b1bc733b409ad853e238550951acb0a8f0bd315eba62de314d63de2` | Full text |
| `PROOF/reproducibility/references/local/W4_high_cycle_certificate_v2.json` | `20dc65a254561947f7ddb023d866d851345132d1a7379213293b3151a5fd4325` | Full text |
| `PROOF/reproducibility/references/local/W5_low_cycle_certificate_v1.json` | `d3316f5212c7709f17cc6e67badb9d0d74e9d18cd16b02c88672e63e32b98b0d` | Full text |
| `PROOF/reproducibility/references/local/W5_complete_local_orbits_certificate_v1.json` | `d27926cea9fe9d1fb03f72b27b8728b78e70445654c98fc9ba5ba05b9e172089` | Full text |
| `PROOF/reproducibility/references/local/W5_complete_local_orbit_summary_v1.json` | `7f46139a1c9900dab38d5eed0242393530fdaaf715f4c0d46966bde194610478` | Line count and byte hash only |
| `PROOF/reproducibility/references/local/W5_complete_local_orbit_members_v1.jsonl` | `58afa559539bd12474763ed55289f9ae37c42b7daf0fbba6dde0b25e63a84fde` | Full byte hash and literal line `20074` only |
| `PROOF/reproducibility/references/nine/certificate.json` | `215a6a454150cbfa24b5f05d1789eea8ac9011161170c7704bdfc3bac4375806` | Full text |
| `PROOF/reproducibility/references/nine/summary.json` | `a6f4da1007ab3fdfdf61eec352105a2e79bca923b452b943b9e4e726e03907a7` | Line count and byte hash only |
| `PROOF/reproducibility/references/nine/output.jsonl` | `277f58bca69ce57d02ed61ce4828d31f437df366ff070241e26e1761460ed4f9` | Byte hash only |

An initial directory-name listing covered `PROOF/` and the two named candidate directories; it exposed filenames, not the contents of any additional document. No other agent discussion, search record, audit, mathematical source program, or manuscript section was read. No child agent was launched. Shell operations were limited to reads, line counts, hashes, and checking that this review path did not already exist. No mathematical computation or replay ran, and neither manuscript nor original proof was edited.

## Catalogue argument mapping and checks

The source is `LOCAL_HIGH_CATALOGUE_v2`; the publication theorem is labelled `core:catalogue`.

1. **Objects and quantifiers.** Original Section 1 and the contract match the publication's “Objects and the classification.” The fourteen labelled affine tokens, all eight rows including zero, one shared fair bit per nonempty class, all assignments, literal endpoint order, separation, and the entire class range \(2\le C\le14\) are preserved. Renaming by the full token scan is still the only class-name identification. The publication does not add a restriction on singleton classes, disconnected graphs, or repeated edges.

2. **Exact actions.** The full-partition formula \(c'(Ma,b)=c(a,b+q_a)\), the sixteen-element frequency-kernel mask set, the explicit constant change under affine row substitution, and the distinction between universal masks and graph-specific component reversals are retained. The proof of component reversal still complements shared class bits and removes a row-independent quantity only after averaging. The proof that \(\mathcal H=\mathcal E+\langle J\rangle\), the complete orientation-coset coverage, and the full \(168\cdot16\) action are preserved. No arbitrary frequency permutation or individual endpoint reversal has been introduced.

3. **Finite graph coverage.** Original Section 2 maps to “An exhaustive graph domain.” The class cap for the branch \(\beta\ge3\) is proved before use. The other branch still covers through fourteen classes. Vertex births, singleton and double-birth naming ambiguities, all birth-pair exchanges, and uniqueness even with automorphisms are retained. The raw recurrence, its depth-six vector, every depth-seven entry, and the totals \(2406417\) and \(2124855\) agree. The actual fourteen-class leaf is explicitly retained.

4. **Safe filter and exact scoring.** Original Sections 4–5 map to “A safe score filter” and the opening of “Exact scores and finite inventories.” The complementary-assignment range identity, maximization over all actual constant masks for an upper bound, cut-space kernel proof, equal cut fibers, and root gauge used only in the upper bound all survive. The threshold \(\sum r_0\le3\cdot2^d\) has the original direction and includes equality. Literal score evaluation retains all rows and assignments and the second token-loop check. The class domains, array sizes, integer bounds, and nonempty-subset conditions are preserved.

5. **Exhaustive outputs.** Every displayed entry in the high-cycle graph inventory, emitted-score inventory, low-cycle inventory, and survivor vector agrees with original Section 6. The totals \(111616\), \(22512\), \(1001\), \(2100942\), \(513273\), \(19432\), \(127547\), and \(336\) are unchanged. The publication retains the proof taking an arbitrary partition through exactly one graph branch, the safe filter, an evaluated orientation coset, and expansion of the whole \(K_G\). It does not infer coverage merely from a completed status or a count.

6. **Orbit classification and every seed.** Original Section 7 maps to “Orbit comparison and literal attainment.” Record validation, the full expansion including disconnected records, set disjointness, least-member orbit deletion, exact tuple equality, original record-ID reconciliation, and representative score re-evaluation are retained. All nine ordered seeds, their distinct names, class/component/cycle data, rational scores, and orbit sizes agree entry by entry. All five sharp representatives, including the final ordered pair \(54\), agree. The orbit totals \(3920\), \(16128\), \(1344\), the full \(21392\)-tuple universe, and its \(17472\)-tuple nonsharp part agree. The saved internal orbit identifiers remain in the retained member data even though the publication tables do not repeat every identifier column.

7. **Literal exceptions and overlaps.** The separate \(N_7\) membership test and its distinct least representative survive. The publication correctly distinguishes the eight-name check from the member-record argument for \(U\). The retained member file has the assigned original digest, and its actual line `20074` is the stated orbit-\(14\), score-\(321/64\) tuple \((0,1,0,2,1,2,0,3,1,4,1,5,0,6)\). All five sharp templates and every parity-mask equation agree, including the unswapped \(T_4\) pair \(45\) and its nonzero parity requirement. The publication explicitly avoids claiming that arbitrary allowed template masks preserve the unswapped template's score. All seven line triples and their shared-class restriction semantics are retained.

8. **Certificate meaning and scope.** Original Sections 8–9 are condensed into “Finite certificate and conclusion,” with source and output basenames resolved to the supplied directories. The publication still separates mathematical coverage from operational completion and does not claim a new execution. It does not upgrade the high-cycle certificate into a record of a binary or plan digest absent from that certificate. Supplement identities for the inspected summaries, certificates, and complete member data agree with the inventory. The rank-three theorem still has no rank-four compatibility premise.

## Nine-seed argument mapping and checks

The source is `NINE_SEED_EXTENSION_v1`; the publication theorem is labelled `core:seeds`.

1. **Literal theorem domain.** The fixed hyperplane, frequencies, induced equivalence relation, literal seed names and orientations, and every range \(r\le C\le r+16\) are preserved. The class counts still reach \(21\), \(22\), and \(23\) for the corresponding seeds. Restrictions may acquire outside members but prescribed seed classes never split or merge. No condition on other sharp hyperplanes is introduced. The publication explicitly says catalogue completeness is not a premise.

2. **Normalization and monotonicity.** Original Sections 1–2 map to “The exact loss and its monotonicity.” The tail demand is still \(e_{c(a,0)}\), the activity probability uses separation only, and pair activity is not assumed independent across frequencies. The exact identities \(A_S=3|S|/4-\mathbb E\delta_S\) and \(A_4=45/4-\mathbb E\delta_{\rm full}\), the full sixteen-row minimum, bit extension without merging born classes, and safe predicate \(16D(P)\ge9\cdot2^u\) are unchanged. The publication retains the single shared row for a whole prefix.

3. **Full-cube evaluation.** Original Section 3 maps to “Exact evaluation on the full assignment cube.” Global complementation pairs the two losses rather than identifying them; the table law remains \(\min_xc_x+k-\max_xc_x\). Every ternary word and every row is covered, and the table size \(14348907\), row-case count \(229582512\), and ancillary checksum \(59704376\) agree. The independent-bit array doubling and undo argument are retained. The full \(23\)-class allocation is distinguished from smaller evaluated-prefix maxima.

4. **Complete extension universe.** Original Section 4 maps to “Complete extension enumeration and terminal counts.” The conflict graph remains exactly \(K_r\sqcup8K_2\), with no extra cross-pair conflict. The three child counts \(u(u-1)\), \(2u\), and \(1\), their endpoint ordering, reuse of fresh classes, and the existence/uniqueness argument for canonical paths are preserved. This remains a bijective traversal without a graph-symmetry quotient.

5. **Recurrences and reconciliation.** Original Section 5 maps to the remainder of that subsection. Both the descendant recurrence and inclusion-exclusion formula agree exactly, including the falling factorial and division by \(C!\). The antichain of first safe prefixes, disjoint descendant charging, unsafe full leaves, and pending descendants are retained. Reconciliation is separately for every seed and final class count, using both total formulas, with \(\text{safe}+\text{unsafe}+\text{pending}=\text{total}\). Completion still requires all nine statuses, zero unsafe and pending counts, exact end-of-file handling, and no error record. “Independent” reconciliation here still means the separate count formulas; the text does not label it a new independent mathematical audit.

6. **Every displayed numerical entry.** Original Section 6 maps to “Completed finite certificate.” All nine evaluated-prefix counts, all nine visited-leaf counts, and all nine maximum-class entries agree. Every entry in the terminal-count table, for all displayed final counts and all three seed-class columns, agrees with the original table. Each column is explicitly applied separately to each applicable seed. The exact verdict and residual-marker labels are retained. Larger final classes are covered by descendant charges, not discarded at the observed prefix maxima.

7. **Checks, arithmetic and conclusion.** The seed-score/loss pairs \((161,7)/32\), \((322,14)/64\), and \((642,30)/128\) agree and remain internal corroboration rather than a local-catalogue premise. Original Section 7's integer domains, recurrence bounds, full-class allocation, worker memory, and operational caps are preserved. The publication's final inference still uses both the prefix-loss argument and the complete reconciled traversal. No finite pilot or sampled result has been substituted. Actual supplement hashes for the nine-seed certificate, summary, and output agree with the original proof's displayed hashes.

## Limit and disposition

There are no required corrections from this review. Its `PASS` applies only to the two exact section hashes named above and their transcription relationship to the named original versions. It does not independently certify the global manuscript, typesetting, every supplement record, source-code execution, human-audit provenance, or later edits. A later section change should be compared to these hashes and this record before extending the fidelity verdict.
