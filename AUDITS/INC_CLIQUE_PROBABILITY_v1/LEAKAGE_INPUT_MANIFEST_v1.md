# Actual input manifest — leakage check for `INC-CLIQUE-PROBABILITY-001`, version 1

Role: fresh isolated leakage checker. Output record: `AUDITS/INC_CLIQUE_PROBABILITY_v1/LEAKAGE_v1.md`.

## Substantive inputs actually read

1. `STATEMENT.md`, full contents, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
2. `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CANDIDATE_PROOF_v1.md`, full contents, SHA256 `012f7a44d8402201d55f7d22b7b27ceccf04f104313437ffcb8aece16ed1cb06`.
3. `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md`, full contents, SHA256 `d8e13c0d5316e4ac96a85ee460c2631b77d647aff134787ae35ce29a503cc49f`.
4. `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/PREAUDIT_BRIEF_v1.md`, full contents, SHA256 `d9b68517aa1a0fb6b434f11b471ef0bb10161df07a488b99f7801ae8e9d40ce1`.

Each hash was computed directly from the bytes read and matched the assignment.

## Procedural and administrative exposure

The checker received the task assignment, its explicit allowlist and supplied hashes, and the session's general operating and campaign instructions. No other mathematical search-agent discussion or deliverable was supplied or read.

An administrative working-directory command returned `/Users/williamguo/Documents/codex/Levine Hat Problem`. An initial administrative read/hash command using `python` failed before executing because that executable name was unavailable. The successful read/hash command used `python3` and read precisely the four files listed above.

The checker staged the two output texts in tool-session memory, displayed and inspected their literal text, and then created the final files exclusively. Output-file administrative existence and integrity checks, if any, expose no additional substantive input.

## Exclusions

No source references named by the fixed statement or candidate were opened. In particular, the candidate's author input manifest was not read. No registry, route artifacts, failed-route records, other candidate versions, other audit records, or audit checklist were read. No web search, child agent, agent inventory, mathematical computation, or git mutation was used.

## Status scope

The output is a version-bound leakage verdict only. All mathematical assertions of the candidate and contract retain status **candidate**.
