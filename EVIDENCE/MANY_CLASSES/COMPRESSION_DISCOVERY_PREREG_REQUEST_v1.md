# Compression discovery preregistration request v1

Status: **proposed, not authorized, not executed**. This packet was written administratively. No source compilation, mathematical execution, syntax execution, or discovered output has occurred. Root preregistration is required before running the named runner.

## Scope

Search for one all-separated none-sharp rank-four partition with exactly ten classes such that every permitted class merge strictly decreases A4. Such an output would refute only the existential weak compression mechanism, not S-0001 unless its score also exceeded 171/16. No exhaustive coverage claim is intended.

The source evaluates all class-bit assignments and all sixteen rows with integer arithmetic. For every examined partition it calculates the exact score and every merge of nonadjacent classes. A proposed improving discovery record additionally checks all fifteen hyperplanes using inherited class identities and exact equality to 81/16, under the admitted S-0001 catalog equivalence. Every mathematical output uses integer numerators and powers-of-two denominators. Floating point is used only for elapsed wall time.

## Named files

* Source: `EVIDENCE/MANY_CLASSES/compression_search_v1.cpp`.
* Runner: `EVIDENCE/MANY_CLASSES/run_compression_search_v1.py`.
* Compiled artifact: `EVIDENCE/MANY_CLASSES/compression_search_v1.bin`.
* Full log: `EVIDENCE/MANY_CLASSES/compression_search_v1.log`.
* Machine-readable result: `EVIDENCE/MANY_CLASSES/compression_search_v1.result.json`.
* This immutable request: `EVIDENCE/MANY_CLASSES/COMPRESSION_DISCOVERY_PREREG_REQUEST_v1.md`.

Invocation after root registration: run `/usr/bin/python3` with the named runner path. The runner compiles the named source with `/usr/bin/clang++ -O2 -std=c++17`, then executes only that compiled program. No network, unrelated file inputs, inline stdin program, environment inspection, or external solver is used.

## Bound and selection procedure

Deterministic seed 314159265358979. Exactly C=10 is searched. At most 64 restarts, each with at most 75 mutations, plus initial evaluations; the search stops early at the first admissible strict-loss witness. Random initial partitions arise by permissible merges from all-singleton partitions down to ten classes. Mutations move one token or swap two token labels, preserving ten nonempty classes and all separation.

The objective is the minimum exact score drop over every permitted merge, then the original exact score as a tiebreaker. A bounded random-walk acceptance rule accepts an otherwise worsening mutation with probability 1/16. Initial and intermediate search states may be sharp, but stored improving records must be none-sharp; the final returned object is independently re-evaluated for all fifteen local scores and has every permitted-merge score recorded. Failure to find a witness is inconclusive.

The analytically derived pi10 checks precede discovery: exact score 10682/1024, 37 permitted merges, sixteen zero drops and twenty-one drops 38/1024, plus all nonsharp restrictions. The pi11 score and nonsharp restrictions are also checked. A mismatch aborts without search. These checks validate agreement with this worker's own derived formulas; they are not independent verification.

Expected compile time: 2-10 seconds. Expected discovery time: 20-120 seconds, machine dependent. Internal discovery wall limit: 120 seconds, checked between complete candidate evaluations. Runner compilation timeout: 60 seconds. Runner executable timeout: 180 seconds. Overall worst-case runner duration approximately 240 seconds. Root may lower these limits by requesting a revised packet before execution.

## Output and evidentiary limits

The result retains one best admissible object, its complete thirty-token class list, exact original score, all fifteen local scores, and exact scores of every permitted merge. It records seed, evaluations, completed restarts, time-limit status, and whether every permitted merge strictly loses. The root must review the exact named source and hashes before registration. Any witness requires a separate frozen claim contract and audit; this run earns at most verifier-backed arithmetic for the recorded object and no independent credit.
