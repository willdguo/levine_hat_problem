# Compression discovery preregistration request v2

Status: **proposed, not registered, not executed**. This supersedes v1 only as a request; v1 is preserved unchanged. Root requested a status correction and a receipt-producing versioned runner. The mathematical C++ source is unchanged. No compilation, mathematical execution, or syntax execution has occurred.

## Exact scope and source

Search for one all-separated none-sharp rank-four partition with exactly ten classes such that every permitted merge strictly decreases A4. Such an output would refute only the weak existential compression mechanism unless its original score also exceeded 171/16. No exhaustive coverage claim over partitions is intended.

Mathematical source: `EVIDENCE/MANY_CLASSES/compression_search_v1.cpp`, SHA-256 `0a122e158bd1fc6b0940b423baaf4ea727d9defd6808f0e0f311c007164ad9ea`. Its root-reviewed mathematical content is unchanged from request v1.

Every candidate and permitted merge is evaluated by summing maxima over all independent class-bit assignments and all sixteen original rows, with integer arithmetic. Improving stored records are additionally checked on every hyperplane using inherited class identities and exact comparison with 81/16 under S-0001's catalog equivalence. Scores and differences are recorded as integer numerators and powers-of-two denominators. Floating point is used only to measure elapsed wall time.

## Named runner, command, and output artifacts

* Runner: `EVIDENCE/MANY_CLASSES/run_compression_search_v2.py`.
* Registration request: `EVIDENCE/MANY_CLASSES/COMPRESSION_DISCOVERY_PREREG_REQUEST_v2.md`.
* Compiled artifact: `EVIDENCE/MANY_CLASSES/compression_search_v2.bin`.
* Full log: `EVIDENCE/MANY_CLASSES/compression_search_v2.log`.
* Machine-readable result: `EVIDENCE/MANY_CLASSES/compression_search_v2.result.json`.
* Execution receipt: `EVIDENCE/MANY_CLASSES/compression_search_v2.receipt.json`.

After root preregistration, invoke `/usr/bin/python3` with the named runner path. The runner compiles only the named source with `/usr/bin/clang++ -O2 -std=c++17`, then executes that compiled program with the named result path. It records the actual source, runner, and plan SHA-256 hashes before execution; verifies the fixed source hash; and writes a receipt containing compile and executable exit codes, timeout flags, individual and overall elapsed times, UTC start/end times, final status, result digest on success, and the closed log's SHA-256 digest. Exceptions and timeouts produce a failure receipt and are re-raised. No network, unrelated inputs, external solver, inline stdin program, or environment inspection is used.

## Discovery bound and sampling

Deterministic seed 314159265358979; only C=10. At most 64 restarts with 75 mutations each, plus initial evaluations. Stop at the first admissible all-strict-loss witness. Initial partitions arise from random permissible merging of singleton classes down to ten; mutations move one token or swap two labels while retaining ten nonempty classes and all separation.

The objective maximizes the minimum exact drop over all permitted merges, then the original score. An otherwise worsening move is accepted with probability 1/16. Intermediate search states may be sharp; improving stored records must be none-sharp. The final result records and re-evaluates the saved object's exact original score, every local score, and every permissible-merge score. Failure to find a witness is inconclusive.

Before discovery, the source checks this worker's analytic pi10 and pi11 formulas: pi10 has numerator 10682 at denominator 1024; its 37 permissible merges comprise sixteen zero drops and twenty-one drops 38/1024; pi11 has numerator 21204 at denominator 2048; and all thirty local restrictions of those two partitions are nonsharp. A mismatch aborts before discovery. These comparisons are same-author checks and do not confer independent verification.

## Runtime and evidentiary ceiling

Expected compilation: 2-10 seconds; timeout 60 seconds. Expected discovery: 20-120 seconds; internal discovery limit 120 seconds checked between complete candidate evaluations; executable timeout 180 seconds. Overall runner limit is approximately 240 seconds. The external task can poll the running process in short intervals to keep communication responsive.

The receipt and result preserve the exact bounded scope, runtime outcome, best retained admissible thirty-token witness, all fifteen local scores, and every permitted-merge score. Same-author discovery and calculation earn **at most self-audited status**. They do not earn verifier-backed, promoted, or independently audited status without the full required cadence. No independent-wave credit is claimed.
