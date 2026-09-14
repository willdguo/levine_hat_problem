# CUT-ENVELOPE-OBSTRUCTION-001 — hostile audit v1

Date: 2026-09-11. Review type: fresh isolated proof-only hostile audit. This report is written once; corrections, if needed, require another version. No promotion is performed.

## Exact verdict

**PASS for the exact claim in CLAIM_CONTRACT_v1.md: no mathematical defect found.** The endpoint list defines a valid four-class all-separated partition; every one of its fifteen actual induced rank-three restrictions is excluded from the literal S-0001 sharp catalog; and the stated envelope has exact expectation 13/2, exceeding 51/8 by 1/8. This proves an obstruction to precisely the named auxiliary bound on the none-sharp all-separated domain.

This verdict does not assert an actual A_4 value, a violation or proof of the target A_4 <= 171/16, optimality, minimality, a universal upper bound, or a game-value consequence. It is a same-family hostile review, not cross-family independent review and not a promotion. AC-016 is outside the permitted input scope, as specified below.

## Input boundary and hashes

The immediate input manifest was saved before reading input contents as `AUDITS/CUT_ENVELOPE_OBSTRUCTION_v1/HOSTILE_v1_INPUT_MANIFEST.md`. Allowed inputs only:

| Input | SHA-256 |
| --- | --- |
| STATEMENT.md, fixed S-0001 | e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020 |
| CANDIDATES/CUT_ENVELOPE_OBSTRUCTION_v1/CANDIDATE_PROOF_v1.md | 9f30ca832b0052dc3ed26520a18c773001994686841941c8c0e394b225c4f59a |
| CANDIDATES/CUT_ENVELOPE_OBSTRUCTION_v1/CLAIM_CONTRACT_v1.md | 9f98df4934480512ce513075de838cf2fa75e01adc19da2b3751f8c9ab8de1ab |
| AUDIT_CHECKLIST.md, through revision AC-0006 | ae30dc2e44e3915163d1381d9079c5a91416bdb84f21943c471be93a95cbee20 |

All four hashes were checked again after mathematical review and were unchanged. Promoted dependencies: none. The S-0001 catalog equivalence is accepted as a fixed statement premise; its external sources were not consulted. The brief, reconstruction, other audits, registries, searches, source documents, and author discussions were not read. The proof's provenance sentence was not treated as mathematical evidence. No web, executable mathematics, or subagents were used. Tools performed only input reading, hashing, and output file handling. No clarification was requested from the author.

Line references below refer to the frozen candidate proof.

## Partition and quantifier checks

The contract and proof endpoint lists agree exactly:

    10,02,12,03,13,23,01,23,10,02,21,03,31,23,01.

There are fifteen ordered pairs, assigning b=0 and b=1 once each for every nonzero frequency. Each pair has distinct endpoints. The four class sizes are respectively 8, 8, 7, 7; they total thirty and are all nonzero. Thus the token, partition, class-count, and complementary separation assertions in line 9 hold literally. Cross-frequency coincidences are the stated inherited classes.

Relative to ascending class order, the reversed frequencies are exactly 1, 9, 11, 13. In the decomposition a=u+8t, the two occurrences for u=1,...,7 have unordered edges 01,02,12,03,13,23,01, and frequency 8 has edge 23. Endpoint orientations have not been discarded in the nonsharpness review.

For the fifteen hyperplanes, a three-dimensional subspace avoiding 8 projects isomorphically onto F_2^3 under a -> u. It is consequently the graph t=ell(u) of exactly one linear functional ell. There are eight such functionals. A three-dimensional subspace containing 8 is the full inverse image of a two-dimensional subspace K of F_2^3. The seven listed K exhaust these subspaces: each nonzero pair of different vectors spans one, and each three-element nonzero set accounts for six ordered pairs. This proves the 8+7 coverage, not merely a check of fifteen chosen sections.

Every graph plane has the T0 unordered edge multigraph and hence all four classes. The containing-8 planes have the actual inherited edges listed below and likewise all four classes. Empty-class deletion does not change these labels; no class splitting or merging is used.

## Exact envelope calculation

The reduction r=(e_1+e_0,e_2+e_0,e_3+e_0) preserves the original bit law: for each r the two preimages are obtained by independently choosing e_0 and then setting e_i=e_0+r_i. No local-plane independence is introduced.

The ordinary u=1,...,6 incidence vectors are u; the u=7 edge has incidence vector 1; and frequency 8 has vector 6. Thus the cut rule in line 13 follows directly from the endpoint list. For any nonzero z, the equation a dot z=1 has eight solutions in F_2^4, all nonzero. Therefore R(D)<=8 for every D; z=0 contributes zero and has not been omitted.

If r_2=r_3, the u=7 replacement leaves the ordinary cut unchanged and 8 is absent. This gives empty cut at r=0 and the full affine eight-set Q_(r,0) at r=1,6,7. If r_2 differs from r_3 and r_1=1, namely r=3,5, the ordinary affine eight-set remains present and the two u=7 frequencies and frequency 8 are added. In both cases R=8 follows from the matching lower bound and the universal eight-point upper bound.

For r=2,4, the cut consists of three complete pairs {u,u+8} and frequency 8. For all eight z with 8 dot z=0, frequency 8 is missed and at most six paired points can be captured; z=(r,0) captures all six. For all eight z with 8 dot z=1, exactly one point of each pair is captured together with 8, giving four. Hence the maximum over all sixteen z is exactly six.

The resulting values are:

| r | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| R(D_e) | 0 | 8 | 6 | 8 | 6 | 8 | 8 | 8 |

Among the sixteen original assignments, two give zero, ten give eight, and four give six. The expectation is (2*0+10*8+4*6)/16 = 104/16 = 13/2 = 52/8 > 51/8. The calculation is exact and concerns the envelope defined in contract line 7, not the original A_4 score. Lines 13–23 satisfy the full bit-assignment and row-difference quantifiers.

## Nonsharpness of all eight graph planes

The template-to-u map in lines 27–31 sends j=1,...,7 to 1,7,6,2,3,5,4. Its basis images 1,7,2 are independent, and their sums give all other displayed images. The full map into a graph plane is j -> f(j)+8ell(f(j)), also linear. Under this map the unordered T0 endpoints match every actual endpoint pair without changing class names.

The actual orientation function is q(u)=1_(u=1)+ell(u)(1_(u=3)+1_(u=5)). Mask 75 has support {1,2,4,7}, which maps to {1,7,2,4}. Only u=1 contributes on this image, so its parity is one for every ell. This excludes the displayed representation, but exclusion of one representation alone would be insufficient. The proof addresses that possible failure as follows.

The T0 unordered multigraph has a unique doubled edge 01 and otherwise contains the five single edges 23,02,12,13,03. Every class automorphism must preserve the sets {0,1} and {2,3}. There are at most four such automorphisms. The kernel of the action on classes is trivial: fixing classes fixes each single-edge frequency 3,4,5,6,7, which span F_2^3 (in particular 4+5=1 and 4+6=2). There is therefore no extra linear permutation silently swapping only the two doubled frequencies.

Both class-swap generators have the stated linear realizations. Swapping 0 and 1 fixes 1,2,3 and interchanges 4 with 5 and 6 with 7. Swapping 2 and 3 fixes 1,2,3 and interchanges 4 with 7 and 5 with 6. Their images of basis 1,2,4 generate exactly the displayed permutations, so all frequencies are covered.

Write S_1={1,2,4,7} and S_2={1,2,5,6}, the mask 75 and mask 51 supports. The first generator exchanges S_1 and S_2 and adds orientation flips only at 1,2, whose parity on each support is even. The second preserves both supports and adds a flip only at 3, outside both. Thus these generators, and their compositions, preserve simultaneous satisfaction of both constraints. Any alternative representation of this same unordered labeled graph differs from the supplied representation by such a frequency/class automorphism. Consequently no alternative representation can repair the failed constraint.

T1 has only four distinct edges, whereas T0 has six. T2 and T3 have five classes, and T4 has six; this restriction has four. Those templates cannot supply an alternative sharp representation. The eight graph planes are therefore all nonsharp by the literal catalog, including orientation and linear-frequency transport. No appeal to the catalog cardinality is made.

## Nonsharpness of all seven planes containing 8

The following table uses actual inherited edges. A superscript denotes multiplicity, and the separate 23 edge is the contribution of frequency 8.

| K minus zero | Actual edge multiset | Catalog exclusion |
| --- | --- | --- |
| {1,2,3} | 01^2, 02^2, 12^2, 23 | T1-type graph; doubled-edge parities 0,0,1 |
| {1,4,5} | 01^2, 03^2, 13^2, 23 | T1-type graph; doubled-edge parities 0,0,1 |
| {1,6,7} | 01^4, 23^3 | Multiplicity at least three |
| {2,4,6} | 02^2, 03^2, 23^3 | Multiplicity at least three |
| {2,5,7} | 02^2, 13^2, 01^2, 23 | Four-cycle, distinct from T0 and T1 |
| {3,4,7} | 12^2, 03^2, 01^2, 23 | Four-cycle, distinct from T0 and T1 |
| {3,5,6} | 12^2, 13^2, 23^3 | Multiplicity at least three |

Every row uses all four original classes. The {1,6,7} restriction is disconnected, and is nevertheless covered by multiplicity; connectedness is not assumed. No catalog template has an edge of multiplicity three or more. A four-cycle has four distinct edges with all simple degrees two; T0 has six distinct edges, while T1 has a triangle and a pendant edge. T2, including its disconnected graph, cannot match a four-class partition, and neither can T3 or T4.

For the two T1-type rows, the doubled frequency groups of T1 are G_1={1,2}, G_2={4,7}, and G_3={5,6}. Its two mask conditions are p(G_1)+p(G_2)=0 and p(G_1)+p(G_3)=0, so all three doubled-edge reversal parities must agree. This is a necessary condition for every representation: a class relabeling changes endpoint reference order simultaneously at both occurrences of an edge and so leaves that group's parity unchanged; a frequency transport only permutes doubled-edge groups. No assertion that an unlabeled graph isomorphism is automatically linear is needed.

For {1,2,3}, frequencies 1 and 9 are both reversed, neither 2 nor 10 is reversed, and exactly 11 of the pair 3,11 is reversed. For {1,4,5}, frequencies 1 and 9 are both reversed, neither 4 nor 12 is reversed, and exactly 13 of the pair 5,13 is reversed. The group parities are therefore 0,0,1 in both cases. They violate the necessary condition under every possible T1 representation. The other four templates cannot match these graphs and class counts. Lines 37–47 therefore establish all seven remaining nonsharp restrictions.

## Complete checklist disposition through AC-0006

PASS means the applicable requirement is met by the exact contracted argument. NOT APPLICABLE means no claim or proof step of that kind occurs; it does not certify another route. OUTSIDE SCOPE means the allowed input boundary prevents assessment.

| Item | Disposition and evidence |
| --- | --- |
| AC-001 | PASS. The envelope, one partition's A_4 value, and the optimum are kept distinct; only the auxiliary assertion is refuted. |
| AC-002 | PASS within the fixed-witness scope. All thirty labeled tokens, four nonempty classes, sixteen original bit assignments, and sixteen row-difference vectors including zero are covered. No all-class-count universal theorem is claimed. |
| AC-003 | PASS. Original class bits remain shared; r has exactly two preimages per value. Local restrictions are never sampled independently. |
| AC-004 | PASS. The eight graph planes and seven inverse-image planes exhaust all fifteen actual restrictions, retaining all four inherited classes. |
| AC-005 | PASS. Literal masks, endpoint orientations, linear transports, and all alternative T0 representations are checked; T1 exclusion uses an invariant necessary condition. |
| AC-006 | PASS. Every displayed ordered pair has distinct endpoints; cross-frequency class coincidences are preserved. |
| AC-007 | PASS for the witness. Parallel edges are explicit, and the disconnected {1,6,7} restriction is covered. Every local class survives. Claims about arbitrary singleton or high-degree configurations are absent. |
| AC-008 | PASS. The expectation uses exact statewise maxima; R<=8 has the correct direction, and the two R=6 cases have separate matching upper and lower bounds. |
| AC-009 | NOT APPLICABLE. No incidence averaging or local 161/32 bound is used. |
| AC-010 | PASS. T0 frequency permutations are linear and include orientation corrections; the complete class-automorphism group is covered. Bit complement reduction has exact preimage counts. |
| AC-011 | PASS. Direct witness verification establishes the auxiliary failure without an unproved compatibility reformulation or the target. |
| AC-012 | PASS. The expectation and strict comparison are rational; coverage of all states, vectors, and planes is proved symbolically. No computational search or floating-point evidence is used. |
| AC-013 | PASS as a scope check. Validity and all nonsharp conditions are proved, but a target-score violation is explicitly not claimed. |
| AC-014 | NOT APPLICABLE. No optimum equality or infinite-game consequence is drawn. |
| AC-015 | PASS. Exact candidate and contract versions are hash-frozen; the only mathematical premise outside the proof is the allowed S-0001 catalog/definitions. No stronger status is conferred. |
| AC-016 | OUTSIDE SCOPE. The reconstruction brief is expressly excluded from allowed inputs. Its length, hints, and potential encoded witness cannot be assessed here. This audit does not certify that procedural item. |
| AC-017 | NOT APPLICABLE to maximizing-row incompatibility claims, which are absent. The relevant zero-cut states and every other original bit state are covered in the envelope table. |
| AC-018 | NOT APPLICABLE. No deficit-plus-incidence-slack argument is used. |
| AC-019 | NOT APPLICABLE. No activation-space enumerator is used; actual frequency placement enters the paired-point proof explicitly. |
| AC-020 | NOT APPLICABLE. No polynomial averaging or exponent extraction occurs; the maximum is determined before averaging each state type. |
| AC-021 | PASS. The reversed frequencies 1,9,11,13 are retained and are essential to both T0 and T1 exclusions. |
| AC-022 | NOT APPLICABLE. This is one exact counterexample to an auxiliary universal assertion, not a universal forbidden-pattern structural theorem. |
| AC-023 | PASS. The full original independent fair class-bit law is used; no replacement by pairwise moments occurs. |
| AC-024 | NOT APPLICABLE. No class coarsening or monotonicity claim occurs. |
| AC-025 | NOT APPLICABLE. No Fourier-width normalization or conversion of envelope expectation into A_4 is asserted. |
| AC-026 | NOT APPLICABLE. No inference of a common maximizer from pairwise intersections occurs. |
| AC-027 | NOT APPLICABLE. No circuit-packing weights or transversal optimum is used. |
| AC-028 | PASS for the relevant exact-partition concern. One globally specified endpoint list defines every class; no patch gluing or assumed transitivity is used. |
| AC-029 | NOT APPLICABLE. Endpoint reversal parities are computed directly on fixed frequency groups; no quadratic class-selection identity is inferred from basis checks. Basis checks here concern explicitly linear frequency maps only. |
| AC-030 | NOT APPLICABLE. No component averaging or sharp-leaf reduction occurs. |
| AC-031 | PASS for the relevant orientation and count concerns. No saturation sum is invoked; r preimages and the actual endpoint orientations are checked directly. |
| AC-032 | NOT APPLICABLE. Containment of one affine eight-set proves R=8; uniqueness of such a set or its normal is neither needed nor asserted. |
| AC-033 | PASS. T2 is not assumed connected; it is excluded where needed by its five-class count. The disconnected actual local graph is separately excluded by multiplicity. |
| AC-034 | PASS. The T0 transport acts linearly on every actual frequency and preserves the listed endpoints after the explicit flips. T1 graph matching is used only to impose a representation-invariant necessary parity condition. |
| AC-035 | NOT APPLICABLE. No prescribed means, cell masses, affine contraction, or common-output realization is used. |

## Defects, repairs, and audit limits

No blocking mathematical defect or repair requirement was identified for the exact contract. In particular, the argument does not stop at unordered graph matching, does not certify just selected planes, and does not turn an envelope inequality into a claim about the original score.

The reconstruction-brief check, proof-blind reconstruction, exact reconstruction comparison, cross-family review, and promotion requirements are not certified by this report. Those are outside this isolated hostile mathematical audit. The candidate's and contract's status fields remain unchanged.
