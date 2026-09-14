# Leakage verdict — R-WALSH-sle14 v1 / reconstruction brief v1

Audit target: `R-WALSH-sle14_v1` against
`R-WALSH-sle14_reconstruction-brief_v1` under the boundary fixed by the authorized input
manifest.

## Observed-input binding

Every authorized input was observed at the following SHA-256 digest, and every digest matched the
manifest exactly.

| Input | Observed SHA-256 |
|---|---|
| `AUDITS/R-WALSH-sle14_v1_brief-v1_leakage_input_manifest_v1.md` | `7ee1ac46dccd9a72fcc7053a7f24e1273d2b11fde6aa833059e50e822f7a78d4` |
| `STATEMENT.md` | `003661cd7388c94f24d147cd5a99529a3ba0f87212bb331dec77c74d7678b5b7` |
| `CANDIDATES/R-WALSH-sle14_contract_v1.md` | `fa89b80d718cf9c0a4401e5c0b031740e8a2838459ecd3a1b13d6d75cb9ee0fd` |
| `CANDIDATES/R-WALSH-sle14_v1.md` | `b08a81ec5d0c1a13cb853856ab3d65b86457ecef98410d9e183f0e0cdee97402` |
| `CANDIDATES/R-WALSH-sle14_reconstruction-brief_v1.md` | `d848457e5840aaf4bdae51c6bcafd3235a86cc553021c72a691acae4535bd55c` |

## Boundary comparison

The reconstruction brief repeats only material licensed by the exact statement and claim contract.
Its two one-sentence hints restate, respectively, the contract's requirement to preserve original
global class-bit identities under restriction and its requirements for exhaustive case boundaries
and justified finite-domain completeness. They do not disclose candidate-unique content.

No unpromoted intermediate claim, ordered derivation, case-specific calculation, equation,
witness, certificate value, proof architecture, or candidate-unique paraphrase appears in the
brief.

## Verdict

PASS

Identified leaks: none.
