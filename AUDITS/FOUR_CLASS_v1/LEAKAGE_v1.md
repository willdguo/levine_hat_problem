# FOUR-CLASS-001 leakage audit v1

Verdict: **PASS**, bound exclusively to the four input versions identified by SHA-256 below.

This is a fresh text-only leakage review of the claim contract and reconstruction brief against the candidate proof. It is not a mathematical audit, proof endorsement, or promotion. No mathematical computation was executed.

## Applied boundary

The authorized reconstruction package may state the exact claim and fixed definitions and name promoted dependencies. It may contain at most three one-sentence strategy hints, restricted to naming definitions or promoted results. It may not disclose unpromoted intermediate claims, derivation steps, case splits, equations or calculations, witness values, or quotations/paraphrases of the candidate argument. The statement of the theorem being reconstructed is the contract itself, rather than an intermediate strategy disclosure.

## Evidence and findings

- `CLAIM_CONTRACT_v1.md`, paragraph beginning “Status”: names the fixed S-0001 definitions and marks the claim candidate.
- `CLAIM_CONTRACT_v1.md`, paragraph beginning “For every partition”: states only the universally quantified four-class target, its separation hypothesis, and its included scope. The numerical target is part of the exact contract. The paragraph supplies no intermediate estimate or witness.
- `CLAIM_CONTRACT_v1.md`, paragraph beginning “Required output”: specifies proof obligations and limits the result to a supporting special-class theorem; it supplies no proof step.
- `CLAIM_CONTRACT_v1.md`, final paragraph: declares no promoted dependencies and imposes general justification requirements. Its references to range inequalities, equality cases, and compatibility assertions do not state any such result or characterize an equality case.
- `PREAUDIT_BRIEF_v1.md`, line 3: identifies the contract, S-0001 definitions, and absence of promoted dependencies.
- `PREAUDIT_BRIEF_v1.md`, line 5: contains exactly one strategy hint, consisting of one sentence: “Use affine characters and ranges associated with subsets of the four partition classes.” This names mathematical objects/definitions only. It gives no range formula, subset selection, intermediate bound, equality condition, proof sequence, or compatibility conclusion. It does not reproduce or paraphrase an argument from the candidate.
- `PREAUDIT_BRIEF_v1.md`, line 7: provides reconstruction and input-isolation instructions, without mathematical strategy content.
- Direct textual comparison with `CANDIDATE_PROOF_v1.md` found no disclosure of its unpromoted intermediate results, calculations, case splits, constructions, or derivations in the contract/brief. The common target statement and the permitted naming of character/range objects do not carry those intermediate contents.

The hint count is one, below the limit of three. No forbidden leakage was found. PASS applies to the exact bytes below; a changed contract, brief, candidate, or fixed statement requires a new version-bound review.

## Full actual input manifest

Workspace root: `/Users/williamguo/Documents/codex/Levine Hat Problem`.

| Actual file input | Scope exposed to reviewer | SHA-256 of file bytes |
| --- | --- | --- |
| `STATEMENT.md` | S-0001, lines 1–61; this section is the entire supplied file | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/FOUR_CLASS_v1/CANDIDATE_PROOF_v1.md` | Entire file; comparator only, not an authorized reconstruction input | `98c80e8596b3eeea3256faa57a33d1b684fcb7ff6edfc663200955bdd011ad2a` |
| `CANDIDATES/FOUR_CLASS_v1/CLAIM_CONTRACT_v1.md` | Entire file | `d582c78554b07e9017e67e38d0f3ad798c68ce655de9feb6343c15f72575a045` |
| `CANDIDATES/FOUR_CLASS_v1/PREAUDIT_BRIEF_v1.md` | Entire file | `b12739e6be59f4692df380cca6a8bbfac709e57984bbfad51c330c2ec04aebba` |

The SHA-256 of the exposed S-0001 section is also `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.

Other actual inputs: the parent delegation specifying the leakage boundary, permitted files, output path, and prohibitions; the conversation's system/developer instructions and environment metadata. No additional mathematical artifact or external source was read. No search, route, registry, prior audit, or other candidate version was read. No subagent was used.

## Immutability

This audit is created once using exclusive file creation at `AUDITS/FOUR_CLASS_v1/LEAKAGE_v1.md`. It must not be edited in place; any correction or later input version requires a separately named audit artifact.
