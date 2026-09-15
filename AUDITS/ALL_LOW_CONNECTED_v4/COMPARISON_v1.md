# Exact comparison — ALL-LOW-CONNECTED-001 version 4

Record version: `COMPARISON_v1`. Verdict: **PASS — exact validating reconstruction**.

The assembled theorem retains status **candidate** pending the root's entire verification cadence. This record neither promotes it nor verifies the full fixed campaign target.

## Version binding and review scope

This comparison concerns only `CANDIDATES/ALL_LOW_CONNECTED_v4/CANDIDATE_PROOF_v4.md`, SHA256 `25502d50a68e872745844647bec830ba08ebe950ead0f06830108865d9627a33`, against `AUDITS/ALL_LOW_CONNECTED_v4/RECONSTRUCTION_v1.md`, SHA256 `0ce6f1b2bfb7e6a18c29e1ff5269ef211be04ec752931ff26e57eef4a3e45084`, for `CLAIM_CONTRACT_v4.md`, SHA256 `3eb97fd9d65e898da60d6193bb429edd2b76cdbf548852d98b52b8c0e7923f45`, and `PREAUDIT_BRIEF_v4.md`, SHA256 `62f449a434e6a832b40c5934213ee4294e7272a5ce6feef37543acba6d47c009`.

The eight exact inputs, their hashes, and isolation limits are recorded in `COMPARISON_INPUT_MANIFEST_v1.md`. The six external statements were accepted at their supplied **promoted** status and inspected in their authorized statement-only bundle; their source proofs and promotion records were not read. No earlier verdict was used. Every newly supplied mathematical step in the reconstruction was checked directly below.

## Exact contract and object correspondence

- Both arguments universally quantify the same partition of the thirty labelled tokens in \((\mathbb F_2^4\setminus\{0\})\times\mathbb F_2\) into nonempty original classes. Both require complementary tokens at each frequency to have distinct classes and require the resulting original class multigraph to be connected. Neither inserts restrictions on class sizes, endpoint orientation, label placement, or multiplicities.
- Both use the same fifteen original edges, one for each nonzero frequency, with independent uniform bits on all original vertices. Reconstruction notation \(D_e,B(e),p\) agrees exactly with candidate notation \(D(e),\mathcal B,p\). The event is universally quantified over all nonzero \(z\); the empty support is outside that event. In `D5`, excluding zero from \(Q_z\) does not change it because \(0\cdot z=0\).
- Both global scores sum the same integer token values. Their probability laws contain every original assignment, and their extrema contain all sixteen rows including zero. Reconstruction notation \([t]_2\) is the candidate's integer interpretation of a binary value, not a changed score.
- Both impose the contract's actual local inequality \(A(H_z)\le5\) for every nonzero \(z\). They intersect original classes and delete empty intersections without splitting or merging. The reconstruction's \(F_{H,e}(\lambda)\) equals the candidate's \(f_{H,e}(x)\) when \(\lambda(a)=a\cdot x\). The restriction map is onto \(H^*\), so their local extrema and ranges are identical. The marginal distribution on surviving original class names is precisely the contract's independent uniform local-bit distribution. No independence between different restrictions is needed.
- The required output in both arguments is exactly \(A_4(\pi)\le171/16\) for this entire connected all-separated, all-local-score-at-most-five domain. Neither argument supplies or requires a sharpness-catalog implication, disconnected reduction, matching lower bound, or infinite-game conclusion. Those are outside this contract. The candidate derives \(2\le C\le16\); reconstruction does not need this auxiliary upper bound because its cases cover all integer class counts without imposing an additional hypothesis.

## Dependency correspondence and exhaustive coverage

Every dependency below is used at the exact version and source-contract identity in `PROMOTED_DEPENDENCIES_v4.md`; both arguments use all six and no additional external premise. The original graph is finite, connected, loopless, and has exactly fifteen separately labelled edges. Every vertex is incident to an edge because every class contains a token. Thus all general graph and labeling hypotheses are established on the original object.

| Domain | Exact dependency and conclusion | Correspondence and checks |
|---|---|---|
| \(m\le13\) or \(C\le6\) | `D5`: \(p\ge3/8\) | Both use the original connected graph with its actual endpoint-pair count and original bits. Arbitrary multiplicities are covered. |
| \(m=14\) | `D1`: \(p\ge3/8\) | Exactly fifteen edges and fourteen represented pairs; no extra vertex-count or score condition. Applying this after `D5` only removes cases already covered. |
| \(m=15\), \(C\in\{7,8,9\}\) | `D2` and `D6` | Fifteen represented pairs among fifteen edges makes the graph simple. In both premises \(K\) counts the same unordered four-element complete vertex subsets. The respective substitutions give \(p\ge32/64,53/128,110/256\), all at least \(3/8\). No extra hypothesis on \(K\) is inserted. |
| \(m=15\), \(C=10\) | `D3`: \(p\ge201/512\ge3/8\) | Exactly ten vertices and at least fourteen pairs hold; its arbitrary bijection and bit law are the original ones. |
| \(m=15\), \(C\ge11\) | `D4`: \(p\ge13/32\ge3/8\) | No isolated vertices, at least fourteen pairs, and \(\kappa=1\), hence \(C-\kappa\ge10\), are explicitly satisfied. |

There are at most fifteen represented pairs. Outside the first row, \(m\in\{14,15\}\) and \(C\ge7\); the remaining rows cover every possibility. All support events agree, including the original unconditioned assignment law and empty-support convention. There is no graph alteration or transfer of a local-score hypothesis. Therefore both arguments obtain the identical uniform bound \(p\ge3/8\).

## Direct check of the reconstruction and the candidate mechanism

At each frequency the complementary token functions sum to one. Original-bit complementation consequently gives \(f_{\bar e}=15-f_e\) and \(F_{H,\bar e}=7-F_{H,e}\). It preserves the uniform law. Taking extrema and expectations correctly yields \(\mathbb E R=2A_4(\pi)-15\) and \(\mathbb E R_H=2A(H)-7\le3\). Absent local classes have no effect on these identities.

The fifteen nonzero normal vectors specify fifteen distinct hyperplanes: two nonzero binary functionals with the same kernel take value one on the same complement and hence are identical. Each nonzero frequency lies in exactly seven hyperplanes, since its orthogonality equation has eight normal solutions including zero. The reconstruction's incidence identity therefore counts every original token contribution seven times. Extending a basis of \(H\) to one of \(V\) and using the nondegenerate standard dot product proves that every local functional is attained by an ambient row.

The local character expansion has the correct sign and factor: its coefficient at \(\chi_a\) is \((e_{c(a,1)}-e_{c(a,0)})/2\). Nonzero characters have zero mean by translation by a functional taking value one at their frequency; their products are characters at the binary sum. Consequently distinct frequency characters are orthogonal, even when original endpoint classes repeat. A crossing frequency in \(H\) gives a nonzero Fourier coefficient, hence a nonconstant integer-valued local score and \(R_H\ge1\). This supplies the nonconstancy step explicitly without a compatibility assumption.

Choose distinct maximizing and minimizing ambient rows. They are necessarily distinct for positive global range; if the global score is constant, any two distinct rows work. With \(z=x_++x_-\ne0\), every local range minus the difference at these two rows is nonnegative, and the incidence identity makes their sum \(\sum_H R_H-7R\). On \(H_z\), the row functionals coincide, so that summand equals \(R_{H_z}\). If the support event holds, some crossing frequency lies outside \(Q_z\), hence inside \(H_z\); the preceding character argument gives a summand of at least one. This proves exactly the candidate's pointwise inequality \(\sum_H R_H\ge7R+\mathbf1_B\), including zero global range and empty support. No negative row difference is incorrectly treated as a range.

Taking expectations uses linearity, not independence of local restrictions. The fifteen local bounds give \(\sum_H\mathbb E R_H\le45\). With \(p\ge3/8\), both arguments conclude \(7\mathbb E R\le45-3/8=357/8\), so \(\mathbb E R\le51/8\) and \(A_4(\pi)\le15/2+51/16=171/16\). All inequalities have the required direction and the arithmetic is exact.

The brief's two definition hints are implemented by original-bit complementation and score ranges. Beyond those definitions, both arguments use the same dependency coverage, character-based unit incidence loss, and expectation assembly. The reconstruction presents the range argument before the support bound, whereas the candidate gives the support bound first; this reordering changes no dependency, quantified object, hypothesis, or inference. It does not bypass a candidate step or substitute another mechanism.

## Verdict and limits

**PASS.** The reconstruction is a complete mathematically valid argument for the exact contract, conditional only on the six exact supplied promoted statements. It validates the candidate's mechanism and required output, with no changed claim, missing original assignments, altered objects, circular target-strength premise, or different dependency. No alternate candidate is required by this comparison. The read input manifests agree with this binding: the reconstruction records only the fixed statement, exact contract, accepted brief, and theorem-only dependency bundle; linked author history was not opened or used as evidence.

This is one same-family comparison record. It is not a hostile audit, a leakage verdict, a promotion, or an outside-family audit.
