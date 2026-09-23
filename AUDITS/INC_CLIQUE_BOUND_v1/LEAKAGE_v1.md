# Leakage check — `INC-CLIQUE-BOUND-001`, version 1

Protocol verdict: **PASS** for the exact candidate, claim contract, and reconstruction brief versions identified below. This is a leakage and claim-contract check only. It neither validates the mathematics nor advances any mathematical claim beyond **candidate**.

## Exact inputs

- `STATEMENT.md`, version `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/INC_CLIQUE_BOUND_v1/CANDIDATE_PROOF_v1.md`, SHA256 `443547080c7a59ad6e9e827b7dcbd5d0ff3db6e80e373e338e8aaaffbc7b35e4`.
- `CANDIDATES/INC_CLIQUE_BOUND_v1/CLAIM_CONTRACT_v1.md`, SHA256 `44b4606f6b77bf33ffcdcff8d94e8d7938d95651386173a2b262ab18c350484a`.
- `CANDIDATES/INC_CLIQUE_BOUND_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `3b217ef01343d8e7f2fa2fbc786d1b394ad46d1b2f0e4edf2ea828ae80f679ae`.

All four observed hashes equal the assignment's pinned hashes. The corresponding input manifest is `LEAKAGE_INPUT_MANIFEST_v1.md`.

## Contract comparison

The contract identifies the exact candidate file and quantifies every finite connected simple undirected graph with exactly \(15\) edges and \(C\in\{7,8,9\}\) vertices. Its clique convention counts four-element vertex subsets once, with no ordered-copy multiplicity. Its three required conclusions are exactly the three conclusions stated in the candidate's theorem: respectively \(k_4(G)\le9\), \(k_4(G)\le6\), and \(k_4(G)\le5\). The candidate's theorem and the contract agree on graph identity, connectedness, simplicity, edge count, vertex counts, universal quantification, and clique counting. The contract requires a complete proof of all three bounds and names no promoted dependency, matching the candidate's declared dependency scope.

The contract supplies only the requested theorem and conventions. It does not include the candidate's transfer construction, residual graph, auxiliary estimates, induction, or clique-intersection argument. The brief's displayed inequalities repeat the final claim contract, so they are legitimate target specification rather than intermediate proof hints.

## Brief boundary check

The brief has one expressly identified vocabulary hint: “neighbor-transfer graph compressions, universal vertices, and triangles.” This is one sentence naming a graph-operation vocabulary and two graph notions. It states no property of those operations or objects, no monotonicity assertion, no existence or termination claim, and no auxiliary numerical bound. It supplies no ordered derivation, case split, calculation, witness value, or intermediate equation. These definition names are allowed; their occurrence in the candidate does not by itself convey a proof assertion.

The remainder of the brief is its exact final claim, counting conventions, dependency declaration, and reconstruction input restrictions. None states or paraphrases an unpromoted intermediate assertion from the candidate. The single hint is below the maximum of three one-sentence hints.

The brief therefore passes the specified leakage boundary. No mathematical correctness verdict is made here. In particular, neither the neighbor-transfer argument nor any numerical estimate has been audited or reconstructed by this check.

## Scope and exposure

Only the four pinned substantive input files above were read. No route, other candidate, source reference, registry, prior audit, web source, other agent content, or unlisted file was inspected. No mathematical computation was performed. Administrative Python was used solely for reading, hashing, staging, literal-text inspection, and exclusive creation of these records. The parent assignment and platform instructions supplied procedural requirements, not additional mathematical evidence.
