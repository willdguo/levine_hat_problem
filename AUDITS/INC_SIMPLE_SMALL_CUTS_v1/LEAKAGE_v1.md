# Leakage check — `INC-SIMPLE-SMALL-CUTS-001`, version 1

Verdict: **FAIL** for `PREAUDIT_BRIEF_v1.md`, SHA256 `7eb82f90b1c9cff57eaf99bc0c994d3ed5dfc6d5011421d9e351f780a7f00186`, against the exact candidate and contract identified below. This is a reconstruction-input protocol verdict only, not a mathematical audit or a status advancement.

## Exact inputs and hash verification

- `STATEMENT.md`: SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/CANDIDATE_PROOF_v1.md`: SHA256 `ed727f4f42e71aaa2a67bf7178db3e456b18d7431ece510bddbf36f2fa26cc87`.
- `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/CLAIM_CONTRACT_v1.md`: SHA256 `2c7ede950af17f4ee45ed3fdb3bb1058cc1fdf340bd5e52fc24a8cf763d2b503`.
- `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/PREAUDIT_BRIEF_v1.md`: SHA256 `7eb82f90b1c9cff57eaf99bc0c994d3ed5dfc6d5011421d9e351f780a7f00186`.

The three assignment-supplied hashes agree with the actual files. The statement hash was measured when the inputs were read. No promoted dependency was named.

## Boundary checks

The contract passes the leakage boundary: it states the graph and labelling hypotheses, quantified objects, original independent vertex-bit probability law, empty-support convention, three final probability bounds, and required output. It provides no intermediate lemma or derivation roadmap. Its explicit exclusion of a token-score or full-target conclusion is a scope clarification.

The brief contains exactly one strategy-hint sentence. The portions naming graphic ranks of hyperplane subgraphs and small cuts name definitions or general subject matter. The sentence contains no displayed equation, numerical bound, witness, ordered derivation, or case split.

However, the final portion, “complete four-vertex subgraphs controlled by cycle rank,” communicates an unpromoted intermediate relationship. In the candidate section titled “Complete four-vertex subgraphs and cycle rank,” the author introduces a table-valued function and proves the intermediate bound \(k_4(J)\le F(\beta(J))\), then applies it to the theorem's graphs. The brief relays that bound's qualitative content: cycle rank controls the number of complete four-vertex subgraphs. This goes beyond naming the definitions of complete subgraphs and cycle rank and paraphrases an unpromoted proof ingredient. No promoted dependency authorizes that ingredient.

The prefix “A mechanism may use” does not remove the disclosed relationship. The prohibited disclosure is qualitative and supplies neither its table nor its proof, but the stated boundary excludes unpromoted intermediate claims and their paraphrases without an exception for qualitative versions.

## Required protocol disposition

Do not use this exact brief as accepted reconstruction input. Freeze a new brief version that removes the relationship assertion; a hint that merely names the relevant definitions can be checked afresh against the same candidate and contract. The present failure binds only the exact brief version and hashes above. No judgment about mathematical correctness, candidate promotion, or resolution of the fixed target is made.

The complete input accounting is in `LEAKAGE_INPUT_MANIFEST_v1.md` in this audit directory.
