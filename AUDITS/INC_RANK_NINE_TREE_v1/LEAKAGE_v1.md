# Leakage verdict — `INC_RANK_NINE_TREE_v1`

Verdict: **PASS** for the exact candidate, contract, and reconstruction brief versions identified in `LEAKAGE_INPUT_MANIFEST_v1.md`.

This is a protocol verdict only. The mathematical claim remains **candidate**; this record neither audits its truth nor advances its status.

## Version binding

Candidate: `CANDIDATES/INC_RANK_NINE_TREE_v1/CANDIDATE_PROOF_v1.md`, SHA256 `10421ea89200c83585e2493cc1718730f865dfec97e0088f2ec6ba57187cf163`.

Contract: `CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md`, SHA256 `9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe`.

Brief: `CANDIDATES/INC_RANK_NINE_TREE_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `2297352d19951e4db385aca08548351c8a9614eb563bfaeb6abff2b408fc7420`.

Fixed statement: `STATEMENT.md`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.

## Contract boundary

The contract supplies the final graph and labelling hypotheses, the uniformly random vertex bits, the definitions of \(D_\varepsilon\) and \(Q_z\), the final probability inequality, the empty-set convention, universal scope, and required proof output. It explicitly declares no promoted dependencies. These identify the exact target claim and its objects. The final bound is part of that claim, rather than an intermediate calculation or witness. The contract contains no auxiliary counting lemma, tree-existence lemma, ordered derivation, case split, or proof roadmap.

## Brief boundary

The brief has exactly one strategy-hint sentence: “Consider spanning trees, basis exchange, and compatible frequency subsets.”

This sentence names general mathematical tools and an object type. It makes no assertion about a spanning tree, no assertion about a compatible-subset count, and no assertion about how these objects imply the target bound. The word “compatible” names a property of frequency subsets in the stated containment setting; it does not disclose an unpromoted intermediate theorem. The three nouns are an unordered list, with no sequencing language or derivation instruction.

The hint contains no equation, calculated value, witness value, case split, quotation of a proof passage, or paraphrase of a substantive proof claim. It does not state either auxiliary lemma or any numerical enumeration from the candidate. Its remaining text consists only of input-isolation instructions, the contract reference, absence of promoted dependencies, and the required complete output. These are protocol instructions, not additional hints.

## Accepted reconstruction input bundle

The accepted bundle is exactly `STATEMENT.md`, `CANDIDATES/INC_RANK_NINE_TREE_v1/CLAIM_CONTRACT_v1.md`, and `CANDIDATES/INC_RANK_NINE_TREE_v1/PREAUDIT_BRIEF_v1.md`, at the hashes above. No other input is licensed by this verdict.
