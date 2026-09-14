# Leakage check — LOCAL_DEFICIT_OBSTRUCTION v1

Verdict: **PASS** for the exact input versions identified below.

Review type: fresh, proof-aware leakage check of the frozen reconstruction brief against the fixed statement, candidate proof, and immutable claim contract. This is not a mathematical audit, an independent reconstruction, or a promotion decision.

## Evidence

- PREAUDIT_BRIEF_v1.md contains exactly three numbered hints, each consisting of one sentence. Its heading carries only the package identity and version.
- Hint 1 identifies the fixed definition and contract as the starting materials. It supplies no intermediate mathematical assertion or calculation.
- Hint 2 is a generic instruction to preserve the original objects and domain under restriction. These conventions are already imposed by S-0001 and the contract; the hint does not disclose how the proof establishes the restriction formula or computes any value.
- Hint 3 is a generic instruction to distinguish the auxiliary assertion from the original target. Their distinct scopes are already explicit in S-0001 and the contract; the hint gives no witness, result value, or derivation.
- The brief discloses no unpromoted intermediate assertion, ordered derivation steps, case split, calculation, equation, witness value, certificate entry, or proof-specific quotation or paraphrase. Numbering enumerates three general safeguards rather than a sequence of proof steps.

These observations establish compliance with the requested maximum of three one-sentence generic hints. The verdict is confined to leakage from this exact brief, not correctness of any mathematical claim or adequacy of later reconstruction.

## Exact input bindings

| Allowed input | SHA256 |
|---|---|
| `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CANDIDATE_PROOF_v1.md` | `a087181773faf62559d34dd5baa4e745b4098ce74a82ca38a89fc3b3eea5f4fa` |
| `CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CLAIM_CONTRACT_v1.md` | `4362161e81bedcfad6da1d79db8d514be982bdca7adcec4eaf3440afc4dbf30f` |
| `CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/PREAUDIT_BRIEF_v1.md` | `c912ba2448b7a1099b54d50e68d9977d0427c3382ddb3e3358b74054bec75deb` |

The same four bindings are recorded in LEAKAGE_INPUT_MANIFEST_v1.json. All four files were checked again against these hashes before this report was written. No other candidate, evidence, audit, route, or root record was read. References within the allowed files were not followed. No web access, child agent, mathematical program, or mathematical calculation was used.

## Separate status-language observation

The candidate proof and claim contract use the opening status phrase “self-audited candidate.” S-0001 requires exactly one status for each mathematical claim, and both “candidate” and “self-audited” are listed statuses. This combined wording is therefore ambiguous as a status designation, even though the proof later says that all claims remain self-audited and the contract explicitly denies promotion. This observation is separate from the leakage verdict. The frozen inputs were not edited, and this review confers no mathematical status or promotion.

## Immutability and scope

This report and its input manifest are new, version-bound records. A changed brief, candidate, contract, or fixed statement requires a fresh version-bound review; this PASS must not be transferred to changed bytes.
