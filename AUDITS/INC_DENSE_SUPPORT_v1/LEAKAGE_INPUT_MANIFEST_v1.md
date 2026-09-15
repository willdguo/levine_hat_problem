# Leakage input manifest — immutable version 1

Role: isolated leakage checker for `INC-DENSE-SUPPORT-001`, version `1`.

Verdict record: `AUDITS/INC_DENSE_SUPPORT_v1/LEAKAGE_v1.md`.

## Exact file inputs

All four files were read in full. Their byte hashes were checked against the assignment both at intake and before this record was written.

| Input | Revision | SHA256 |
|---|---|---|
| `STATEMENT.md` | `S-0001` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/INC_DENSE_SUPPORT_v1/CANDIDATE_PROOF_v1.md` | `1` | `4b7f88426b99c7dc0806f2f6f9d9a67185fade10ac2f41891a26509595bc948c` |
| `CANDIDATES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md` | `1` | `3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90` |
| `CANDIDATES/INC_DENSE_SUPPORT_v1/PREAUDIT_BRIEF_v1.md` | `1` | `d59f2780d15dd34f458e440d282685865efcfe1738bcca0681480ab77d319f43` |

## Other task-specific exposure

The parent assignment is reproduced exactly below. Its SHA256 uses its UTF-8 message text, without a trailing newline: `7e49c373c45d65582c0246902820cf04cbaac39ced2de381e75e4a5bed2489fd`.

```text
Fresh isolated leakage checker only. Workspace /Users/williamguo/Documents/codex/Levine Hat Problem. Read ONLY STATEMENT.md S-0001 SHA e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020 and CANDIDATES/INC_DENSE_SUPPORT_v1/CANDIDATE_PROOF_v1.md SHA 4b7f88426b99c7dc0806f2f6f9d9a67185fade10ac2f41891a26509595bc948c; same-dir CLAIM_CONTRACT_v1.md SHA 3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90; PREAUDIT_BRIEF_v1.md SHA d59f2780d15dd34f458e440d282685865efcfe1738bcca0681480ab77d319f43. No promoteddependencies. Contract must contain only exact theoremobjects/hypotheses/quantifiers/outputs/dependencies, not proofroadmap. Brief at most3one-sentence hints allowed names/definitions/promotedresults; no unpromoted intermediateclaim, ordered derivation, case split, calculation/equation/witness or quotation/paraphrase fromcandidate. Return exact version-bound PASS/FAIL with evidence; no mathematicalaudit/statusadvance. No other files, references, inventories/list_agents, otheragentcontent, children, web or mathcomputation. Write exclusively AUDITS/INC_DENSE_SUPPORT_v1/LEAKAGE_v1.md and LEAKAGE_INPUT_MANIFEST_v1.md; exact everyactualinput/exposurehash. Use rawstrings and quotedheredocs, inspect literal LaTeX before frozenreturn; future correctionnewversiononly. /usr/bin/python3 available for admin; unversionedpython absent. No otherverdictinput.
```

The checker also had the ordinary platform, tool, and campaign instructions governing this isolated role; these supplied no additional live-route mathematical work. No inherited search discussion or other candidate/audit content was consulted. There were no further messages from other agents during the check.

## Tool exposure and output handling

The initial shell call returned the hashes and full text of exactly the four listed files. Administrative Python rechecked those same hashes and created only the two assigned output files. Subsequent verification reads only these newly authored output files to inspect their literal content and hashes. These output self-reads are not independent mathematical inputs.

Promoted dependency inputs: none.

Other filesystem inputs: none.

Reference retrieval, inventory inspection, web access, children, and mathematical computation: none.

All mathematical assertions remain **candidate**. This manifest and its paired verdict record are immutable; any correction requires a new version.
