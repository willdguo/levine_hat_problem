# Leakage check: R-WALSH-SELECTED-ONE-001 v2, reconstruction brief v3

## Verdict

**PASS — exact version-bound verdict for candidate version 2 and pre-audit reconstruction brief version 3.**

`PREAUDIT_RECONSTRUCTION_BRIEF_v3.md` contains the exact v2 claim contract, an administrative input-boundary notice, and a reconstruction-hints section whose entire content is `None.` It discloses no strategy hint and no unpromoted intermediate claim, derivation, case split, calculation or equation, witness value, or paraphrase of the candidate proof.

This verdict applies only to the exact bytes identified in the input manifest below. It does not apply to any earlier or later candidate, contract, brief, statement, or promoted-dependency version.

## Input manifest and hash verification

The following authorized inputs were read, and their SHA-256 digests were verified before comparison:

| Input | Verified SHA-256 |
|---|---|
| `STATEMENT.md` | `003661cd7388c94f24d147cd5a99529a3ba0f87212bb331dec77c74d7678b5b7` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/CLAIM_CONTRACT_v2.md` | `204c995ab0846d23a963f394ea5bf810592f2fd1e651944b29f3fd4ad5b6e191` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/CANDIDATE_PROOF_v2.md` | `b156cc8c6f636d5317abab10b192195da3676d290ae6976d8824bd8e6a8dbb84` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/PREAUDIT_RECONSTRUCTION_BRIEF_v3.md` | `f56f265830d2a332516029d9019419200d47b51beedea154bfbf4d0077d3a98a` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/PROMOTED_DEPENDENCIES_v2.md` | `0f72a1249f4da61b46d29293a58ce52620463aaa9ad749c57344056e3d722d77` |

No registry, failed/proved ledger, other candidate, prior audit, search transcript, or evidence artifact was inspected. No ledger was edited.

## Comparison evidence

1. The material beginning with `# Exact claim contract: R-WALSH-SELECTED-ONE-001, version 2` and ending immediately before `## Reconstruction hints` is byte-for-byte identical to the complete `CLAIM_CONTRACT_v2.md` (8,405 bytes, including its terminal newline).
2. Outside that embedded contract, the brief contains only:
   - its title and version identifier;
   - an administrative input-boundary notice identifying the permitted reconstruction inputs and forbidding candidate/evidence/audit/ledger inputs; and
   - the heading `## Reconstruction hints` followed by `None.`
3. The administrative notice accurately states that the promoted-dependency list is empty, as confirmed by the supplied `PROMOTED_DEPENDENCIES_v2.md`; it supplies no mathematical fact beyond the authorized dependency boundary.
4. The noncontract portion contains no mathematical equation, numerical certificate value, proof step, local/global case split, recurrence, symmetry reduction, completion count, partial-loss argument, search procedure, witness, or description of how the candidate proof establishes the contracted theorem.
5. Direct comparison with `CANDIDATE_PROOF_v2.md` found no candidate-proof disclosure or paraphrase in the noncontract portion. All substantive mathematical content present in the brief belongs to the exact embedded claim contract itself.
6. The hint count is zero. It is therefore within the allowance of at most three one-sentence strategy hints.

## Leakage-rule conclusion

The exact brief v3 satisfies the stated leakage rule. Its only substantive mathematical payload is the exact claim contract; it adds zero strategy hints and reveals none of the prohibited proof content.
