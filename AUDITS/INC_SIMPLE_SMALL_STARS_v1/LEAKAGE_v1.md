# Leakage check — `INC_SIMPLE_SMALL_STARS_v1`, version 1

Verdict: **PASS** for the information boundary only. This is neither a mathematical-correctness verdict nor a promotion.

Exact candidate: `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/CANDIDATE_PROOF_v1.md`, SHA256 `7be9b2eac16792999c682cd65e77a18b68a44e01fa4f0cb7696887f3e487b0da`.

Exact claim contract: `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/CLAIM_CONTRACT_v1.md`, SHA256 `a1220f614d7e11146e983256f13ce53e42d00f388a3e3501e3c9ffb0a6ce4f04`.

Exact reconstruction brief: `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `99987e2775c7caf7b690f9766feb51fc1984b27fafecd6fb91f4f319ebfd1f1d`.

Fixed statement: `STATEMENT.md`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.

## Boundary evidence

The contract states only the quantified graph and label objects, the random vertex bits, the definitions of \(D_\varepsilon\), \(Q_z\), and \(p(G,\ell)\), the three required conclusions, and the relevant conventions. Its bounds for \(C\in\{7,8,9\}\) are the theorem's required outputs, not auxiliary estimates or witnesses. Its statement that no token-score conclusion is required clarifies the claim's scope. It supplies no intermediate lemma, derivation, case analysis beyond the theorem's own parameter-dependent outputs, or proof calculation.

The brief incorporates this exact contract and says there are no promoted dependencies. It supplies exactly one one-sentence strategy hint:

> Consider singleton-vertex cuts, hyperplane ranks, isolated-vertex incidences, and cycle rank.

This sentence names mathematical objects and notions only. It asserts no relation or bound among them, specifies no order of derivation, and includes no calculation, equation, case split, witness value, or unpromoted intermediate assertion. Comparison with the candidate shows that the brief does not transmit the candidate's incidence inequalities, multiplicity-subtraction assertion, rank classification, clique bounds, degree estimates, or terminal-graph enumeration. Its named notions remain within the expressly permitted definition-level strategy boundary.

No promoted dependency needs to be screened. All three supplied candidate-bundle hashes match the assignment exactly. The actual input manifest is `LEAKAGE_INPUT_MANIFEST_v1.md` in this directory.

## Scope and isolation

This checker opened only the four mathematical input files listed above. It followed no references and read no other candidate, route, audit, source, or registry artifact. No web search, child agent, mathematical computation, or inventory was used. The verdict applies only to these exact bytes; it does not validate the candidate's mathematical argument.
