# LOCAL_HIGH_CATALOGUE_v1 — leakage verdict v1

**VERDICT: FAIL.** This is an exact-version leakage verdict for the four inputs below. The preaudit brief alone passes its format and generic-content checks; the reconstruction package fails because the claim contract discloses candidate-specific proof structure and intermediate numerical results beyond the exact claim and required final outputs.

## Exact input binding

| Input | Observed SHA-256 |
|---|---|
| `STATEMENT.md` (S-0001) | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/LOCAL_HIGH_CATALOGUE_v1/CANDIDATE_PROOF_v1.md` | `73725a3051e48d15ca30c663cb0ad0397345eca05798e253ce272c857c5a9b08` |
| `CANDIDATES/LOCAL_HIGH_CATALOGUE_v1/CLAIM_CONTRACT_v1.md` | `e739313d6e4966f43021a5ea6ef87551311015ab06363bfae4b4982abd521ceb` |
| `CANDIDATES/LOCAL_HIGH_CATALOGUE_v1/PREAUDIT_BRIEF_v1.md` | `90f3993b0dc82316eccb24905a5fec7c93a6534e44b2138f0e50355918f11118` |

All four observed hashes match the supplied hashes. The immediate input manifest is `LEAKAGE_INPUT_MANIFEST_v1.md` in this directory. This verdict is immutable for these versions; editing or replacing an input requires a new version and fresh check and does not revise this FAIL.

## Brief assessment: PASS in isolation

`PREAUDIT_BRIEF_v1.md` lines 5–7 contain exactly three hints, each a single sentence:

1. “Use a finite exhaustive reconstruction with fully justified symmetry reductions.”
2. “Check the original objective directly while retaining the complete labelled objects.”
3. “Validate every exclusion and every certificate boundary independently.”

These are generic strategies. The brief contains no intermediate mathematical assertion, ordered derivation, case split, calculation or equation, witness value, or candidate-specific quotation or paraphrase. Its title and status line add no proof content.

## Dispositive leakage in the claim contract

**1. A candidate-specific case split and proof route.** `CLAIM_CONTRACT_v1.md` line 64 defines the component/cycle parameter by `beta=7-C+k`, then explicitly names the `beta>=3/beta<=2` branches. The same paragraph directs attention to “raw recursion coverage,” the graph-isomorphism quotient, endpoint-orientation reductions, and “disconnected component gauges.” This conveys a particular reconstruction route rather than merely stating the classified objects, equivalence relation, desired catalogue, or universal completeness obligation.

The corresponding candidate passage is `CANDIDATE_PROOF_v1.md` line 59, which defines that same parameter, derives a bound in the high branch, and identifies W4 and W5 as the two exhaustive branches. Candidate lines 61–65 supply the recursion/quotient route; lines 93 and 101–103 develop the component-dependent orientation reductions. The contract's conditional wording (“A proof using …”) does not remove the disclosure of the actual candidate's case split and mechanisms. No judgment about the correctness of these arguments is made here.

**2. Candidate-specific intermediate numerical results.** `CLAIM_CONTRACT_v1.md` line 68 states that the existing evidence comprises “1001 high-cycle records, 336 low-cycle records.” These are the candidate's intermediate classifier-output counts, not the final orbit sizes or full catalogue cardinalities in the submitted theorem. Candidate line 171 supplies the high-branch 1001-record count; line 203 supplies the low-branch 336-record count; line 209 uses both as inputs to the orbit stage. Their inclusion gives a proof-blind reconstructor expected intermediate results from the candidate.

The final nine seeds, their exact scores, final orbit sizes, stronger fourteen-orbit classification, and equality with the S-0001 sharp catalogue are treated as the submitted claim, rather than as leakage merely because they are explicit or numerical. Similarly, the contract may specify the format of retained outputs. That allowance does not authorize exposing the candidate's branch-specific internal counts or its proof route. The contract itself states at lines 72–74 that no promoted auxiliary dependency is assumed, so these disclosures have no stated promoted-premise exception.

## Scope and disposition

Only the four authorized input files were read. No reference was followed; no evidence file, input manifest, route/root record, other proof, or other audit was read. No web access, child agent, mathematical program, mathematical reconstruction, or mathematical correctness audit was used. Hashing, text reading, and creation of the two requested audit artifacts were the only content-processing operations.

This FAIL is a leakage result only. It neither refutes LHC-1 nor changes any mathematical status, and it confers no promotion or independent-audit status. The present contract/brief combination cannot receive a leakage PASS for a proof-blind reconstruction under the supplied rule. The failure remains attached to LOCAL_HIGH_CATALOGUE_v1.
