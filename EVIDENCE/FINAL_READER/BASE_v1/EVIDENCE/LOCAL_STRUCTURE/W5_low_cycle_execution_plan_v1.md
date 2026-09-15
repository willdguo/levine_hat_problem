# W5 complete low-cycle execution plan v1

Status before execution: candidate, registration requested. No W5 mathematical run has executed.

## Exact command and artifacts

Command: `python3 EVIDENCE/LOCAL_STRUCTURE/W5_low_cycle_runner_v1.py` from the workspace root. The complete mathematical source is W5_low_cycle_classifier_v1.cpp; the runner compiles it with the explicit system compiler and SDK recorded in the runner, then executes W5_low_cycle_classifier_v1.bin with two path arguments. No inline stdin code is used. Compilation timeout: 120 seconds. Mathematical execution timeout: 600 seconds.

All named artifacts are under EVIDENCE/LOCAL_STRUCTURE. Outputs: W5_low_cycle_witnesses_v1.jsonl and W5_low_cycle_summary_v1.json. Log: W5_low_cycle_run_v1.log. Certificate: W5_low_cycle_certificate_v1.json, recording source, runner, plan, binary, outputs, and log SHA256 values, exact commands, timeouts, status, and timings. Existing artifacts are never overwritten. The runner records failures and exits nonzero.

## Scope and raw count proved before execution

The seven frequency edges are processed in fixed order, with no loops. All C<=14 are admitted, including all seven disjoint edges at C=14. At depth m the recursion introduces either zero, one, or two new vertices. Before any graph reduction, counts obey

`g(m+1,C)=binom(C,2)g(m,C)+(C-1)g(m,C-1)+g(m,C-2)`, with g(0,0)=1.

The manually derived depth-six counts at C=2,...,12 are

`1,242,4423,19248,32482,26196,11373,2800,395,30,1`.

Substituting gives the depth-seven counts at C=2,...,14:

`1,728,27265,210414,587893,764256,534298,217980,54348,8400,791,42,1`, totaling **2,406,417 raw leaves**. Both source and runner assert these counts on completion.

No truncation by cycle rank is applied before leaf counting. At each leaf, beta=7-C+k is computed exactly; only beta<=2 enters W5 classification. Every nonempty class is a vertex; disconnected graphs and parallel edges are allowed.

## Complete reductions and array domains

First-incidence vertex names cover every fixed-frequency graph. Their sole ambiguity is exchanging the two vertices born together at an edge; all at most seven such independent swaps (at most 128) are compared on complete edge tuples. This removes only actual class renamings and leaves one exact graph representative. No frequency quotient is applied in this pass.

The per-vertex disjoint-set, permutation and score-weight arrays have length 14; class-assignment subset scores have 16384=2^14 rows, with eight score columns. Graph-count arrays have length 15, indexed by actual C including C=14. The frequency arrays have length 7 or 128 because there are seven frequencies, and row arrays length 8 because there are eight rows; these are not class domains. Integer scores are at most 7*2^14=114688 and fit in signed 32 bits.

For each of 128 frequency subsets, the source computes r0 by all endpoint orientations and all eight rows. For every class assignment S, complementation gives f_(S complement)=7-f_S, hence A3=7/2+E range(f_S)/2. Uniform class bits induce uniform cuts, with kernel the component indicators. One root fixed in every component enumerates every cut once; d=C-k is 5,6,or7 in this low-cycle scope. Internal selected edges are row-constant. The safe upper bound is 7/2+sum r0/(2*2^d); only a bound <=5 permits exclusion. This is a bound, not an asserted actual score. Component gauges are restored in scoring.

The orientation group is spanned by row-translation masks and each component's full edge mask. Row translations preserve the maximum. For component reversal, reversed edge score minus the score with both endpoint class bits complemented is e_u+e_v-1, row-constant with mean zero. Complementing all bits in the component is a bijection. Thus every generator preserves expected score. The group contains the evaluation code and the odd all-seven mask, so has at least 16 members and at most eight cosets.

Every surviving orientation coset is scored by the original eight-row maximum for all 2^C class assignments. Each score>5 record gets a separate direct fourteen-token recheck, and stores its unreduced numerator/denominator, graph, orientation mask and basis, full fourteen-token tuple and seven labelled overlaps. Equality uses exact integers. No numerical gap theorem or W3 specialized exclusion is assumed.

## Runtime estimate before execution

W4's corresponding 2,124,855-leaf classifier completed in 0.517 seconds. W5 has only 13.3% more raw leaves, but many more accepted low-cycle graphs and up to 128 rather than 16 cuts, and larger assignment cubes. The crude uniform upper bounds are 2,406,417*127*7 elementary graph comparisons, 2,406,417*128*21 cut operations, and 2,406,417*8*16384*8 score-cell updates if every graph passed (the latter is deliberately loose and not a practical estimate). Graphs near C=14 are few and have large orientation groups; forests all fail the independently recomputed range filter. Observing the fixed-frequency counts, most graphs are C<=8, and the dependent-cycle filter should retain a small fraction. A practical conservative estimate is **5–180 seconds**, with the stated 600-second hard timeout. If the timeout is reached, the failure certificate is retained and any revised algorithm requires a new complete plan and registration; partial output is never declared complete.

## Planned interpretation

Inspect the exact histogram and all original-score outputs only after successful completion. Any orbit postprocessing will get its own complete source, runner, plan, count/runtime estimate, immutable output paths and advance registration. No emptiness or attainment is predicted as a theorem. The final combined local catalog will retain inherited self-audited statuses and will not imply global compatibility or the S-0001 bound.
