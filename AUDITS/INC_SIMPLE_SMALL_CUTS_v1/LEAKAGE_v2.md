# Leakage verdict — `INC-SIMPLE-SMALL-CUTS-001`, version 2

Protocol verdict: **PASS**.

This is a leakage-boundary verdict only. Every mathematical assertion in the candidate and contract retains status **candidate**; this record gives no mathematical correctness verdict and effects no promotion.

## Exact version binding

- Candidate: `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/CANDIDATE_PROOF_v1.md`, SHA256 `ed727f4f42e71aaa2a67bf7178db3e456b18d7431ece510bddbf36f2fa26cc87`.
- Contract: `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/CLAIM_CONTRACT_v1.md`, SHA256 `2c7ede950af17f4ee45ed3fdb3bb1058cc1fdf340bd5e52fc24a8cf763d2b503`.
- Brief: `CANDIDATES/INC_SIMPLE_SMALL_CUTS_v1/PREAUDIT_BRIEF_v2.md`, SHA256 `5178efbf7e38d0a6092fa69a3a23c4b4298461f5b00645931e582d8f8dc38d65`.
- Fixed statement: `STATEMENT.md`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- Complete inputs and scope: `LEAKAGE_INPUT_MANIFEST_v2.md` in this audit directory.

## Contract boundary

The contract states the final theorem, its objects, its hypotheses, its universal quantifiers, the original probability law, the empty-support convention, and its three required probability lower bounds. It declares no promoted dependencies. Its final sentence limits the claimed output to those bounds. These are claim-contract contents, rather than instructions revealing how to prove them.

The contract does not introduce the candidate's covered-cut count, cycle-rank bounding function, rank-four hyperplane count, exceptional-component count, isolated-vertex incidence estimate, small-cut multiplicity subtraction, or numerical intermediate bounds. Its equations define the contracted objects or state the final outputs; they are not intermediate derivation hints.

## Brief boundary

There is exactly one one-sentence strategy hint:

> Consider graphic ranks of hyperplane subgraphs, small cuts, complete four-vertex subgraphs, and cycle rank.

This sentence names mathematical definitions and objects only. It asserts no relation between them, no bound, and no lemma. The list contains no ordering connective or instruction to derive one quantity from another. Its appearance in a single list is not an ordered derivation. It supplies no calculation, equation, witness value, or case split.

The candidate uses these named objects in its proof sections, but the brief does not quote or paraphrase any of the candidate's assertions, numerical estimates, arguments, or conclusions beyond its incorporation of the exact final claim contract. Shared definition names are within the explicitly permitted hint scope. In particular, the brief does not state the candidate's cycle-rank table, graph decomposition, classification of rank-four hyperplane subgraphs, incidence inequality, collision exclusions, or probability conversion argument.

The remaining brief text identifies the exact contract, declares the absence of promoted dependencies, and requires a complete reconstruction from authorized inputs. None supplies an additional mathematical hint.

## Disposition

`PREAUDIT_BRIEF_v2.md` passes the prescribed leakage boundary for the exact candidate and contract above and may serve as the brief supplied to a proof-blind reconstruction role. This verdict is version-specific; it does not approve another brief or any modified candidate or contract.
