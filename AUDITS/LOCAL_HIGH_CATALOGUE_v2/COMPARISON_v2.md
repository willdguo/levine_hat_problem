# Exact comparison v2 — `LOCAL_HIGH_CATALOGUE_v2`

Verdict date: 2026-09-14. Comparator status: fresh same-family comparator. This record compares exactly `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CANDIDATE_PROOF_v2.md` (SHA256 `22d1ae4df759c3b3bb7737e48cda0d9b5638e5b079a53525586a7e2d590194a6`) with `AUDITS/LOCAL_HIGH_CATALOGUE_v2/RECONSTRUCTION_v1.md` (SHA256 `dd6b4f082115520ae8470dddbc7c5307d4e7c0f2e5bdcff8581312ab69c83969`) under claim contract v2 (SHA256 `1558f7385cdbc4ad7ffb22f9d45f7aee27b554150805d20664ee9e576095333a`). Promoted dependencies: **none**.

## Verdict

**PASS.** The reconstruction is mathematically correct on the supplied finite evidence, proves exactly claim **LHC-1**, and supplies every required retained object. It neither changes the claim nor introduces a dependency. It implements the preaudit brief's central mechanism: exhaustive finite generation with proved symmetry reductions, direct evaluation of the original objective, and an independent full-domain certificate. Its restricted-growth-string enumeration is intentionally algorithmically different from the candidate's graph/cycle split and safe upper filter. That is not a change of the brief's mechanism: it is a stronger direct implementation of the same exhaustive-certificate strategy, and it independently validates every candidate exclusion by proving complete coverage of the entire separated domain rather than assuming the candidate filter. No disputed mathematical step is evaded by an unproved assertion.

This verdict is version-bound and confers neither promotion nor outside-family independence.

## Input boundary and integrity

I read only the assignment-authorized bundle. I did not read `COMPARISON_v1.md`, hostile or leakage records, the checklist, route materials, `REGISTRY.md`, `FAILED.md`, `PROVED.md`, work drafts, plans excluded by the assignment, or any unlisted source. I used no web, child agent, or outside mathematical help.

The command

```text
sha256sum STATEMENT.md CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/{CLAIM_CONTRACT_v2.md,PREAUDIT_BRIEF_v2.md,CANDIDATE_PROOF_v2.md,INPUT_MANIFEST_v2.md} AUDITS/LOCAL_HIGH_CATALOGUE_v2/{RECONSTRUCTION_v1.md,RECON_INPUT_MANIFEST_v1.md,RECON_EVIDENCE_MANIFEST_v1.md,COMPARISON_ASSIGNMENT_v1.md,COMPARISON_INPUT_MANIFEST_v1.md} <the evidence paths literally listed in COMPARISON_ASSIGNMENT_v1.md>
```

was an administrative hash check only. All assignment-listed inputs matched the expected hashes recorded in `COMPARISON_INPUT_MANIFEST_v1.md`. The manifest itself, which is the prior comparator's administrative record rather than an assignment-bound expected-hash entry, had actual SHA256 `8c73f55abbe10b865934cc74baf07620ec6de7dd152e3f87e69afd9fbe1b5384` at this comparison.

I also read the allowed sources, completed summaries, and logs as text. I performed no new mathematical execution or compilation. The retained completed logs report successful enumeration of `27329` representatives and successful verification of a domain of `65766991` partitions, `14` high orbits, and `21392` high members.

## Mathematical correctness of the reconstruction

### 1. Action and probability law

The reconstruction uses precisely the original class-bit law: one independent uniform bit per class, shared by all tokens of that class, all (2^C) assignments, and the maximum over all eight rows including zero. Its weight formula

\[
w_{v,x}=\sum_{(a,b)\in v}(a\mathbin\cdot x+b \bmod 2)
\]

gives the original score term exactly, so the subset recurrence is an identity rather than a relaxation. Empty assignment and (C=14) are included. Exact integer numerators and power-of-two denominators are used, with bounds excluding overflow.

For the endpoint action, both arguments use

\[
c'(Ma,b)=c(a,b+q_a).
\]

The reconstruction correctly proves that evaluation masks (q(t)_a=a\cdot t) translate the row and that the all-edge mask (J=127) preserves the expectation by the complement bijection. It proves (H=\ker(q\mapsto\bigoplus_{q_a=1}a)=\{q(t)+jJ\}), hence obtains exactly the contract's sixteen masks. Linear transport permutes rows by (M^T), and class renaming permutes assignment coordinates. Thus the stated entire-partition action, and no larger unstated action, preserves (A_3).

### 2. Exhaustive domain coverage

The reconstruction's restricted-growth strings are in bijection with canonically named partitions of the fourteen labelled tokens. Rejecting equality at each consecutive endpoint pair imposes exactly separation and no other condition. Consequently all class counts (2\leq C\leq14), disconnected class graphs, parallel frequency edges, singleton classes, and arbitrary cross-frequency identifications remain in the domain.

The partial orbit pruning is valid: a transformed canonical prefix is used only until the first transformed source position not yet assigned. Before that point all class first occurrences relevant to the comparison are already determined. A strictly smaller known prefix can never be repaired by an extension. At a leaf every one of the (168\cdot16=2688) actions is tested, so every orbit minimum survives and every nonminimum leaf is rejected.

More importantly, the verifier does not trust that pruning for completeness. It independently constructs the (168) invertible linear maps and the (16) masks, expands and validates each recorded full orbit, checks its minimum, and checks distinct minima. Distinct minima imply disjoint orbits because intersecting group orbits coincide and hence have the same minimum. The inclusion-exclusion identity

\[
D_C=\sum_{j=0}^7(-1)^j\binom7j S(14-j,C)
\]

correctly counts separated (C)-class partitions: choosing (j) forbidden equal-endpoint events contracts (j) disjoint labelled pairs. The verified orbit-size sums equal (D_C) separately for every (C=0,\ldots,14), totaling (65{,}766{,}991). A disjoint subset of the finite domain with the same cardinality is the domain. This is a complete certificate for all exclusions and boundaries and does not rely on the candidate's upper filter.

### 3. Independent exact scoring and high classification

The enumerator scores by Gray-code updates. The verifier independently reconstructs token contributions and scores by ordinary subset dynamic programming. The recurrence follows directly by removing one selected class. It checks the exact reduced fraction for every one of the (27{,}329) orbit representatives. Thus every full-domain orbit has an exact original score, not merely an upper bound or a seed-transferred score.

The verifier separately constructs the fourteen displayed seeds, directly scores each, constructs its full orbit, checks the required orbit size, and rejects overlap. Each above-five representative is required to have one of those exact seed minima with the same score and size; all fourteen seed minima must occur. Full domain coverage and score invariance then prove both implications and exclude every other score above five. This establishes, rather than assumes, that there is no score above (81/16).

The literal sharp catalogue is generated independently from the five exact templates and their template-specific parity predicates. Each generated set is compared as a complete sorted tuple set to the corresponding sharp seed orbit. Pairwise disjointness, sizes (1344,672,112,448,1344), and total (3920) are checked. The ending `45` of literal `T4` and ending `54` of the sharp orbit representative remain correctly distinguished.

Finally, the verifier directly recomputes the original score of every member of the fourteen high orbits and emits `catalogue_v3.csv`. Therefore the retained member requirement is met tuple-by-tuple, not inferred from totals.

## Complete contract mapping

| Contract item | Candidate v2 | Reconstruction v1 | Adjudication |
|---|---|---|---|
| Quantifier | Every separated partition | Every canonical restricted-growth string satisfying seven endpoint inequalities, with full orbit coverage | Exact match |
| Tokens and coordinates | ((a,b)), (a=1,\ldots,7), (b\in\mathbb F_2), low-bit-first | Same token positions and encoding | Exact match |
| Class range | (2\leq C\leq14) | Generated and independently certified for every (C), including boundary counts | Exact match |
| Separation | (c(a,0)\ne c(a,1)) only | Exactly the consecutive-pair inequality | No extra hypothesis |
| Edge cases | Shared classes, disconnected graphs, parallel edges, singletons allowed | No graph restriction; all canonical partitions generated | Covered |
| Probability law | Independent fair bits on classes, shared within class | Same, enumerated over all (2^C) subsets | Exact match |
| Rows | All (x\in\mathbb F_2^3), including zero | All integer encodings (0,\ldots,7) | Exact match |
| Canonicalization | First appearance in fourteen-token scan | Restricted-growth strings and explicit post-transform canonicalization | Exact match |
| Ordered endpoints | Never sorted in final tuple/action | Token order retains (b=0,1); seed parser preserves displayed order up to class names | Exact match |
| Linear/mask action | (c'(Ma,b)=c(a,b+q_a)) | Same transform, implemented by forward frequency placement | Exact match |
| Mask group | Literal sixteen-element (H) and XOR-kernel definition | Independently enumerated XOR kernel and proved (q(t)+\langle J\rangle) | Exact match |
| Score preservation | Required for all stated actions | Proved for row translations, (J), GL, and class names | Established |
| Nine strict-interval seeds | M1–M6, N3, N7, U | Same literal ordered pairs, scores, and sizes | Exact match |
| Strict interval | (5<A_3<81/16) iff one of nine orbits | Follows from exhaustive above-five classification and exact inequalities | Both directions established |
| Five sharp orbits | Five displayed representatives and sizes | S0–S4 are exactly those representatives and sizes | Exact match; only harmless ID ordering differs |
| Stronger universe | Exactly fourteen disjoint orbits above five | Exactly fourteen high minima among all (27329) domain orbits | Established |
| Score distribution | (3920,16128,1344) members at the three scores | Same exact histogram, direct member rescoring | Exact match |
| No score above (81/16) | Required | Exhaustive representative scoring proves it | Established |
| Literal sharp catalogue | Exact templates, parity masks, GL images | Complete set equality checked template-by-template | Established |
| Tuple retention | All (21392) distinct tuple/score/orbit records | `catalogue_v3.csv`, direct score per row and one seed-orbit ID | Established |
| Dependencies | None | None | Exact match |
| Scope | Rank-three local classification only | Explicitly no rank-four or campaign claim | Exact match |

## Exact identity of the two conclusions

The candidate's high set is the disjoint union of the full (H\rtimes GL(3,2)) orbits of the same fourteen literal seeds used by the reconstruction. The reconstruction verifier constructs those same fourteen orbits from the same ordered fourteen-token inputs under the same action and canonicalization. A group orbit is determined uniquely by its seed and action; hence the two retained mathematical sets agree member-for-member, not merely in their totals. Their score labels agree seed-by-seed, and both packages certify score constancy under the action. The reconstruction additionally directly rescores each of the (21{,}392) members. Its IDs `M1`–`M6`, `N3`, `N7`, `U`, `S0`–`S4` map to candidate saved orbits (6,7,8,9,10,12,11,13,14,2,1,3,4,5), respectively.

No direct newly executed file-diff was needed or authorized: exact member identity follows mathematically from equality of every seed and the complete action, while the supplied verifier's retained table provides each tuple, score, and orbit ID.

## Mechanism-agreement adjudication

The accepted brief has three requirements:

1. **Finite exhaustive reconstruction with justified symmetry reductions.** Both packages satisfy this. Candidate v2 enumerates edge-labelled class graphs in complementary cycle-rank branches and quotients graph-specific orientation symmetries; reconstruction v1 enumerates canonical partitions directly and quotients only the final universal group. The latter's independent inclusion-exclusion/orbit-size certificate proves exhaustive coverage.
2. **Direct original-objective checking while retaining complete labelled objects.** Both use the original class-bit maximum. Reconstruction v1 independently rescores all orbit representatives and every high member and retains the complete high catalogue.
3. **Independent validation of every exclusion and certificate boundary.** Candidate v2 analytically validates its graph split and safe filter. Reconstruction v1 validates all exclusions more directly by an independently derived full-domain cardinality matched class-by-class against disjoint expanded orbits.

The reconstruction does not reproduce the candidate's cycle-rank split or (r_0) upper filter. Those are internal optimizations absent from the brief, not part of claim LHC-1 and not a promoted dependency. Replacing them with full direct enumeration does not change the central exhaustive/symmetry/direct-score mechanism. It also does not bypass a disputed step: it eliminates reliance on those exclusions through a separate complete-domain proof. The conclusions, object identity, action, original law, and dependency set are unchanged. Therefore the algorithmic difference strengthens independence without triggering a new-candidate cadence.

## Final version-bound conclusion

For the exact versions and hashes at the head of this record, reconstruction v1 correctly reconstructs candidate proof v2's claim **LHC-1**, including every hypothesis, both classification directions, all exact scores and orbit sizes, pairwise disjointness, the score upper bound, literal sharp-catalogue equality, and the complete (21{,}392)-tuple retained output. **Comparison verdict: PASS.**
