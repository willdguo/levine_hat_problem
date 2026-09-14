# Exact comparison — `NINE-SEED-EXTENSION-001` v1

## Verdict

**PASS.** This verdict is bound exactly to the candidate, reconstruction, manifests, and evidence hashes listed below. The frozen reconstruction is mathematically correct, proves the same nine universal fixed-seed inequalities as the candidate, covers every contracted final class count, and implements the mechanism permitted by the accepted pre-audit brief. It does not change the claim, bypass a disputed obligation, or introduce a promoted dependency. This comparison grants no status beyond the cadence consequence assigned by the root, and it does not prove the campaign-wide statement `S-0001`.

## Exact inputs

The comparator read only the assigned files and the exact evidence sources and outputs named by their manifests.

| Role | Path | SHA256 |
|---|---|---|
| Fixed statement | `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| Claim contract | `CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md` | `e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c` |
| Accepted brief | `CANDIDATES/NINE_SEED_EXTENSION_v1/PREAUDIT_BRIEF_v1.md` | `afa691ba7aff41fc85abf81b4957f2966762e3f6b398939dade27edb300f0792` |
| Candidate proof | `CANDIDATES/NINE_SEED_EXTENSION_v1/CANDIDATE_PROOF_v1.md` | `0a9dcdf1415d17d8ec2c263279bb16c0d0ecdd98ed8c4539cc7885b6870cafff` |
| Candidate manifest | `CANDIDATES/NINE_SEED_EXTENSION_v1/INPUT_MANIFEST_v1.md` | `d96f64f1455cc903eb9619539f38debeee9382e436524f426e90d5d129501927` |
| Reconstruction | `AUDITS/NINE_SEED_EXTENSION_v1/RECONSTRUCTION_v1.md` | `8ad008e2113232c6e36854eadac0e4944740db0ce0a0e62e4ae1b3d5ae2c9b79` |
| Reconstruction derivation | `AUDITS/NINE_SEED_EXTENSION_v1/RECON_DERIVATION_v1.md` | `d69e0dce3322a8f228794031885ea800643ea285e8342a2aa9e7bd04ac06b43a` |
| Reconstruction coverage argument | `AUDITS/NINE_SEED_EXTENSION_v1/RECON_COVERAGE_ARGUMENT_v1.md` | `daa5c4cace7ffb9e000d2ec2f5576dd7fdba4da6792e929ec30246e934215e66` |
| Reconstruction input manifest | `AUDITS/NINE_SEED_EXTENSION_v1/RECON_INPUT_MANIFEST_v1.md` | `9c5fc036592baa027bc1a12871ed00ea019a4d4eec22422029345a518fb9c94d` |
| Reconstruction freeze manifest | `AUDITS/NINE_SEED_EXTENSION_v1/RECON_FREEZE_MANIFEST_v1.md` | `78b76503e28bb277fec3f4f992eebff9cd444712e1967d4cca001f0eaf8377db` |

All operative candidate evidence hashes agree with `INPUT_MANIFEST_v1.md`, including source `5cb3905dec6f8e00df0e4debd82eaf93f4be28600c5859acb063351c23a3d6d8`, output `277f58bca69ce57d02ed61ce4828d31f437df366ff070241e26e1761460ed4f9`, summary `a6f4da1007ab3fdfdf61eec352105a2e79bca923b452b943b9e4e726e03907a7`, and certificate `215a6a454150cbfa24b5f05d1789eea8ac9011161170c7704bdfc3bac4375806`. All reconstruction source, binary, log, runner, plan, and coverage-check hashes agree with `RECON_FREEZE_MANIFEST_v1.md`. In particular the two reconstruction source copies are byte-identical at SHA256 `3cf4110520c7f4ffac0fa17f1f2a1297a2c2d6fe872290c566f2add35381e78a`.

## Mathematical correctness of the reconstruction

### Score and deficit

For a retained frequency, the quantity called \(F_S(e)\) in the reconstruction is exactly the candidate's mismatch deficit \(\delta_S(e)\). If the endpoint bits agree, that frequency contributes no loss; if they differ, it contributes one precisely when the single row fails the active endpoint's parity demand. Therefore

\[
A_S=\frac{3|S|}{4}-\mathbb E F_S,
\]

and at all fifteen frequencies the contracted inequality is equivalent to \(\mathbb E F_{\mathrm{full}}\geq 9/16\). The reconstruction correctly uses all sixteen rows, including zero, and uses the actual shared class bits rather than independent frequency bits.

The monotonicity step is valid pointwise: adding frequencies adds a nonnegative loss to each row's loss total, so the minimum over the same sixteen rows cannot decrease. Averaging over genuinely new independent class bits preserves the old-bit marginal. Hence a certified partial prefix discharges every descendant without an independence or component-additivity assumption.

### Exact pruning arithmetic

Complementing every present class bit sends each row score \(T_S(e,x)\) to \(N-T_S(e,x)\). Pairing assignments therefore gives

\[
\mathbb E F_S=\frac N4-\frac{R_{\mathrm{sum}}}{2\cdot 2^{C-1}},
\]

so the reconstruction test

\[
8R_{\mathrm{sum}}\leq (4N-9)2^{C-1}
\]

is exactly equivalent to the threshold, with equality accepted. Inspection of `recon_search_v3.cpp` confirms that its Gray-code loop enumerates all \(2^{C-1}\) representatives, updates the contribution of the uniquely changed actual class, and takes the maximum and minimum over rows \(0,\ldots,15\). The stated integer bounds are sufficient: class count never exceeds \(23\), the representative count never exceeds \(2^{22}\), and the count bound \(23^{16}<2^{80}<2^{128}\) prevents overflow in every coverage total.

### Extension coverage and symmetry

The restricted-growth traversal is a bijection: the nine seed classes remain distinguished by their nonempty seed intersections, while every class absent from the seed is named at its first outside-token occurrence. At each outside frequency the traversal excludes exactly equality of the two endpoints and permits every other old/new choice. Thus it includes arbitrary reuse, growth of seed classes, singleton births, disconnected class graphs, parallel edges, and all other unrestricted identifications.

The sole reconstruction symmetry is sound. Translation by \((0,0,0,1)\) fixes token functions at frequencies \(1,\ldots,7\) and swaps the two token functions at every frequency \(8,\ldots,15\). At the first outside pair, old-old and old-new branches consequently occur in score-preserving pairs and receive weight two; the two-new branch maps to itself after canonical renaming and receives weight one. The source condition `u>v` and its factor expression implement exactly those cases. No later quotient is taken.

The recurrence coefficients \(C(C-1)\), \(2C\), and \(1\) correspond respectively to old-old, one-new, and two-new endpoint choices. The independently derived inclusion-exclusion formula

\[
D(r,k)=\frac1{k!}\sum_{j=0}^k(-1)^j\binom{k}{j}
\bigl((r+k-j)(r+k-j-1)\bigr)^8
\]

counts the same extensions with exactly \(k\) new classes. Division by \(k!\) is valid because all new class names occur and the renaming action is free; seed classes remain distinguished and are not divided out. The boundaries \(k=0\) and \(k=16\) are included.

## Exact claim mapping

| Contract field | Candidate | Reconstruction | Comparator finding |
|---|---|---|---|
| Ambient objects | Thirty labelled tokens over \(\mathbb F_2^4\), actual shared fair class bits | Same | Exact match |
| Rows | All \(16\), including zero | All \(16\), including zero | Exact match |
| Separation | Both endpoints distinct for every frequency | Same and enforced in seed plus traversal | Exact match |
| Fixed restriction | Literal (H=\{a:a_4=0\}\), frequencies (1,ldots,7) | Same | Exact match |
| Seeds | `M1`, `M2`, `M3`, `M4`, `M5`, `M6`, `N3`, `N7`, `U`, with literal orientation | Same nine source arrays | Exact match, including noncanonical displayed names for `N7` |
| Seed class counts | \(5,5,5,5,5,5,6,6,7\) | Same | Exact match |
| Final class counts | \(5\!:\!21\), \(6\!:\!22\), and \(7\!:\!23\) as applicable | Seventeen rows per seed over exactly those ranges | Exact match |
| Required output | Nine universal inequalities \(A_4(\pi)\leq171/16\) | Same nine conclusions | Exact match |
| Excluded dependencies | No catalogue completeness, other-plane hypothesis, selected-sharp theorem, or global reduction | None used | Exact match |

The reconstruction's literal-input checker compares the contract tuples to its executable source and reports all nine oriented seeds. Its nine immutable search logs each report `COMPLETE_BOUND`; across all \(9\cdot17=153\) seed/class-count entries, total equals discharged and unresolved and bad counts are zero. The separate closed-form checker reports `INDEPENDENT_COVERAGE_PASS entries=153 seeds=9`. A comparator-side parser additionally matched all 153 reconstruction totals and discharged counts to the candidate's corresponding total and safe counts exactly.

## Candidate/reconstruction mechanism comparison

Both arguments follow the accepted brief's mechanism:

1. they work directly with labelled partitions and original shared fair class bits;
2. they derive the same monotone expected-deficit certificate at threshold \(9/16\);
3. they canonically account for every permitted old-class reuse and class birth;
4. they establish complete finite coverage separately for every final class count; and
5. they treat source correctness, execution completion, arithmetic bounds, row conventions, and coverage accounting as separate obligations.

The implementations are genuinely distinct but compatible. The candidate evaluates paired deficits with a complete ternary geometry table and traverses every canonical branch without symmetry. The reconstruction evaluates the equivalent score range directly in Gray order and uses one proved first-pair symmetry. This is not a mechanism change relative to the generic accepted brief and does not bypass any candidate obligation. Their independent complete outputs agree on every contracted total.

## Final version-bound determination

No mismatch was found in hypotheses, quantified objects, seed equality relations, endpoint orientations, class-count ranges, boundary cases, score normalization, or required outputs. No mathematical defect was found in the reconstruction's pruning test, row action, canonical traversal, symmetry weights, recurrence, independent inclusion-exclusion check, or conclusion. Accordingly, the exact frozen reconstruction **passes comparison** against exact candidate version `NINE-SEED-EXTENSION-001 v1`.
