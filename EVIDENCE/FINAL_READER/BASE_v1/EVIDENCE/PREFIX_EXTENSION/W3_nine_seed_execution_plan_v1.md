# W3 nine-seed extension execution plan v1 — registration required

Status: proposed, not executed. Root must read the complete named source, runner and this plan, then register the exact mode before any compilation or mathematical evaluation. Existing evidence and failed attempts must not be overwritten.

## Exact proposed files and first run

- Mathematical source: `EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_extension_v1.cpp`.
- Runner and exact count reconciler: `EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_runner_v1.py`.
- This plan: `EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_execution_plan_v1.md`.

Recommended first registered command, from the repository root:

`python3 EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_runner_v1.py --mode high_pilot`

This is a **bounded throughput pilot**, covering only terminal C>=10. It is not represented as a completed theorem unless the entire specified domain actually finishes with all exact counts reconciled. The permitted but separately registerable modes are `pilot` (all classes, pilot caps), `high_pilot` (C>=10, pilot caps), `high` (C>=10, full caps), and `full` (all classes, full caps). Mode selection changes only the explicit final-class domain and operational caps. Registering one mode does not authorize another.

Each mode creates a distinct fresh directory `EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_<mode>_v1`; creation fails if it already exists. Files there are `extension`, `compile.log`, `output.jsonl`, `math.log`, `summary.json`, `certificate.json`, and `runner_error.log` when relevant. The certificate binds the source, runner, plan, exact commands, binary, all output digests, statuses and elapsed times. Source stdin is closed; no inline mathematical stdin is used.

## Fixed mathematical contract

The nine ordered seeds are embedded at frequencies 1,...,7, H={a:a_4=0}, and their literal tuples, actual class-renaming maps and direct original-score numerators are emitted. N7's displayed names are not in first-appearance order, so source canonicalizes **only class names**, with its original tuple and explicit renaming retained. The other ordered endpoint information, including 31 and 42, is preserved.

For each seed, every proper extension of `K_r disjoint 8K_2` is represented by the first-appearance token scan over frequencies 8,...,15. The second endpoint's fresh label is updated if the first endpoint was fresh. This produces all u(u-1) old-old choices, 2u one-fresh choices, and the unique two-fresh choice. Every new class can be reused later. No graph quotient, independent edge bits, component gauge, sharp-plane exclusion or local-class merge is used.

The actual paired-bit representation has 2^(u-1) entries and evaluates both assignments in each complement pair. It never asserts equal complementary losses. A ternary digit is inactive, active with tail demand zero, or active with tail demand one. At each of **all 3^15=14,348,907** ternary words, the precomputation evaluates mismatch costs at **all sixteen** rows, including zero. Complementary demands have row cost active_count minus the old row cost. The stored value is therefore `min_cost+active_count-max_cost`, exactly the sum of the two minima. The total row domain is 229,582,512 cases. The source emits the domain, row count and table sum; none is inferred from a six-class table.

At each visited pair boundary the source exactly computes D=sum of all 2^u original-bit losses. A node is safe iff `16D>=9*2^u`, with equality included. A safe node charges all its descendant partitions by exact final class count. An unsafe depth-eight leaf charges one and contributes to the smallest full residual tuple. All others have every canonical child. This proves coverage if the traversal completes; operational limits never stand in for that completion.

All token occurrences share their actual original class coordinates. Pair-table initialization has a separate original S-0001 score check for each seed. These direct checks enumerate all 2^r original assignments and all sixteen rows. They require seed loss 7/32 for M1–M6, 14/64 for N3,N7, and 30/128 for U.

## Exact raw branching cost before pruning

For r=5,6,7 and j=0,...,8, define

`N_j(r,C)=F_j(r,C)`,

where `F_0(u,C)=1[u=C]` and

`F_m(u,C)=u(u-1)F_(m-1)(u,C)+2uF_(m-1)(u+1,C)+F_(m-1)(u+2,C)`.

Thus the exact raw node count for one seed is `sum_j sum_C N_j(r,C)` and its exact raw paired lookup work is `sum_j sum_C N_j(r,C) 2^(C-1)`. Pattern work is below three times this lookup work: a child needs two n_child updates, and class expansion costs at most 3 n_child/4. These expressions specify the complete cost, not a guessed search-size proxy. Their exact integer values and every depth/class vector will be calculated and saved by the **registered** runner; no recurrence has been evaluated in advance outside that run.

Every actual parent has at most r+14<=21 classes, hence at most 21*20+42+1=463 children. Nine unrestricted raw trees have fewer than `10*463^8<2^76` nodes. The paired lookup cost is bounded by 2^22 times that count, hence less than 2^98. This is not remotely a feasible raw search; completion depends on mathematically valid prefix pruning and remains uncertain before measurement. The root catalogue seeds have initial losses 7/32 or 15/64, so their required extra loss is 11/32 or 21/64; their root cannot be claimed safe.

All counts deciding coverage use unsigned 128-bit arithmetic. Even the auxiliary recurrence entries for arbitrary u<=23 stay below 512^8=2^72 because their array-truncated branch sum is at most 506. Thus recurrence terms and additions, per-seed accounts and nine-seed aggregate are well below 2^128. The runner independently computes the count via the chromatic polynomial

`F_8(r,C) = (1/C!) sum_(q=0,...,C) (-1)^(C-q) binom(C,q) (q)_r [q(q-1)]^8`

using Python's arbitrary-precision integers. No signed-128 bound for this alternating formula is presumed. It separately computes a forward recurrence and checks formula, source totals, safe+unsafe+pending, each seed and every C=0,...,23. This is independently expressed arithmetic within the same authored run, not an independent mathematical audit.

## Separate C>=10 scheduling analysis

The high modes target exactly the final class interval 10<=C<=r+16. They omit a prefix only if its maximum possible final class count is below ten, that is `u+2(8-j)<10`. Such a prefix has **no** descendants in the stated target; it does not get a score certificate. At safe nodes, only final-class entries at least ten are charged. The runner zeros all lower entries of the independently computed count and reconciles every retained class exactly through23.

Before loss pruning, the exact retained-node count at depth j is

`sum_(u:u+2(8-j)>=10) N_j(r,u)`.

The runner saves these raw feasible-depth counts as well as unrestricted counts. This restriction cannot prune before depth six for r=5, before depth seven for r=6 or7; at the leaf it removes C<=9. Thus it does not automatically eliminate the major early branching cost. It may be materially cheaper if many low-class unsafe prefixes survive deeply, but no speed factor is claimed without measurement. The high pilot directly measures that restricted traversal. A successful high run proves the nine fixed-seed statements **only for C>=10**, leaving their C<=9 extensions and the all-low-local branch unresolved. The full nine-seed goal remains the intended endpoint.

## Memory, integer and operation limits

There are exactly three search workers, each owning one 2^22-entry uint32 pattern array, or 16,777,216 bytes. Geometry is one shared 14,348,907-byte byte table; recurrence is 9*24*24*16=82,944 bytes; all endpoint arrays have thirty entries, class weights twenty-three, and class-count vectors twenty-four. The principal payload is below 65 MiB, with a declared conservative process memory budget of 128 MiB plus runtime libraries. The runner requests a 2-GiB address-space ceiling where the OS supports it, but does not rely on macOS enforcing it. No extra worker or hidden archive state is allocated.

Ternary codes are below3^15<2^24 and fit uint32. u<=23, so all original masks and 1u shifts stay within 32 bits; paired indices go through 2^22-1. Row costs are at most fifteen and table values at most fifteen, fitting unsigned bytes. Exact loss and original-score numerators are bounded by `15*2^23`, and all threshold products use uint64. Telemetry counters are uint64 with caps checked **before** charging operations.

| Mode | Node cap per seed | Pair lookups per seed | Pattern updates per seed | Internal global wall limit | Outer mathematical timeout |
|---|---:|---:|---:|---:|---:|
| pilot / high_pilot | 1,000,000 | 1,000,000,000 | 5,000,000,000 | 90 seconds | 120 seconds |
| full / high | 1,000,000,000 | 2,000,000,000,000 | 8,000,000,000,000 | 1500 seconds | 1560 seconds |

Compilation is separately limited to120 seconds. Source checks elapsed time at least once per4096 node entries. Geometry runs first under the outer timeout. The source schedules all nine seeds across its three workers; the global wall limit is shared, not restarted per seed. Progress and completed seed records flush immediately. A 128-MiB file-size ceiling applies to mathematical output.

Estimated initial pilot wall time is 5–120 seconds, including a few seconds for full geometry. This is an operational estimate, not historical measured throughput. The full run is provisionally bounded at 1560 seconds, but should be registered only after interpreting pilot telemetry. A cap may stop a seed before all nodes are accounted. Its already certified disjoint safe/unsafe counts remain valid; pending is exactly independently counted total minus those completed subtrees. A cap/timeout/failure is inconclusive and preserved with no completed verdict. A hard timeout can leave fewer than nine summaries, in which case reconciliation fails closed and the runner preserves every available line.

## Residual and exact completion interface

Every completed seed reports all depth-node/safe/equality counts, class-node counts, actual maximum bit domain visited, and safe/unsafe/pending/total arrays through C=23. A completed domain requires zero pending for every seed/class. Zero unsafe in all completed domains yields the corresponding scoped verdict; the high verdict literally says C_GE_10.

If unsafe leaves exist, source retains the lexicographically smallest actual thirty-token class tuple for each seed. Direct literal S-0001 scoring recomputes its global numerator on all original assignments and sixteen rows, checks `A4=45/4-D/2^C`, and evaluates all fifteen local scores after deleting absent classes. The residual includes all thirty tokens, C, loss sum, score sum, all fifteen actual local class counts and numerators, and the number of sharp-score restrictions. The runner compares the nine minima by tuple and seed ordinal. This is the exact global smallest residual **only when all nine scoped traversals finish**; partial runs label it observed-only. No residual case is discarded due to another sharp plane.

A completed zero-unsafe nine-seed full verdict proves only the fixed-seed extension implication at self-audited status. Symmetry transport and W5 catalogue completeness are additional dependencies for the every-high-local none-sharp implication. The all-fifteen-local-scores<=5 branch stays separately unresolved. Nothing here authorizes promotion, a final S-0001 success claim, blind-verifier contact or another route's contents.
