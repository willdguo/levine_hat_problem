# Leakage record — INC-SINGLE-DOUBLE-001 version 1

Verdict: **PASS** for the exact candidate, contract, and reconstruction brief listed below. This is a protocol verdict only; the mathematical claim remains **candidate**.

## Exact bound inputs

- Fixed statement: `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- Candidate: `CANDIDATES/INC_SINGLE_DOUBLE_v1/CANDIDATE_PROOF_v1.md`, SHA256 `945e880c50b54dd0282c3fd4ccd495684d4f760c110153528bf1f9befc5a0d0c`.
- Contract: `CANDIDATES/INC_SINGLE_DOUBLE_v1/CLAIM_CONTRACT_v1.md`, SHA256 `db8b812b82ed0ef3aaa729de83ab932e9cdfae1abb70af40335f32c6d771b178`.
- Brief: `CANDIDATES/INC_SINGLE_DOUBLE_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `ab5c3d8a9c4628679853c1e7293341a606833594766b45ef57e810a9f08a4f24`.

All four file hashes match the assignment. Promoted dependencies: none.

## Contract boundary

The contract states the graph and labelling hypotheses, the original independent vertex-bit law, the definitions of \(D(e)\) and \(Q_z\), the universal probability lower bound, the empty-support convention, and the required complete analytic output. Its exclusions clarify the theorem's scope without introducing a proof premise. These are theorem objects, hypotheses, quantifiers, conventions, and outputs. The contract does not disclose an intermediate rank bound, a branch selection, a count of covering normals, a joint-probability estimate, or an ordered derivation.

The candidate's opening theorem has the same graph conditions, label set, probability law, event, and conclusion as the contract. This scope comparison is not a mathematical correctness audit and makes no claim that the auxiliary theorem resolves the fixed main target.

## Brief boundary

The brief has exactly three numbered hints, each consisting of one sentence:

1. A definition of the edge vector attached to an unordered vertex pair.
2. The definition of a subspace annihilator.
3. The definition of quotient-space identification.

All three are permitted definitional hints. None asserts an unpromoted intermediate mathematical result. The brief contains no calculation, equation, witness value, case split, conditioning choice, numerical auxiliary bound, or ordered proof derivation. Although the named definitions also occur in the candidate, the hints convey only those definitions; they do not paraphrase the candidate's substantive argument.

The brief's contract pointer and declaration of no promoted dependencies add no strategy content beyond the permitted claim contract.

## Outcome and limits

The exact brief version passes the leakage boundary and may be supplied, with its exact contract and permitted fixed statement, to a fresh proof-blind reconstruction context. No change to the files is requested. This record neither audits the mathematical proof nor advances the claim's status. Full inputs and administrative operations are recorded in `LEAKAGE_INPUT_MANIFEST_v1.md`.
