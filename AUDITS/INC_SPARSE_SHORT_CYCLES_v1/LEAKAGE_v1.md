# Leakage check — `INC-SPARSE-SHORT-CYCLES-001` v1

Verdict: **PASS** for the exact candidate, claim contract, and pre-audit brief identified below. This is a protocol verdict only. The mathematical claim remains **candidate**; no correctness verdict or status advancement is made.

## Exact version binding

- Candidate: `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CANDIDATE_PROOF_v1.md`, SHA256 `2dc592192e409f861e8b710cb9a1efe156912b4a3a2b5632b916703bbd917869`.
- Contract: `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/CLAIM_CONTRACT_v1.md`, SHA256 `9a9f85084125db86167d205fbb7dd27941bd531fa7e8c3b618cb8353e5d9bc43`.
- Brief: `CANDIDATES/INC_SPARSE_SHORT_CYCLES_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `26dbf5538af35b93844d1e09032fec70f18951e417062ec22e16023efce47dc3`.
- Full read manifest: `AUDITS/INC_SPARSE_SHORT_CYCLES_v1/LEAKAGE_INPUT_MANIFEST_v1.md`.

The three supplied expected hashes match the hashes of the actual bytes read.

## Boundary checks and evidence

1. **Contract boundary: PASS.** The contract specifies the graph class, component-count constraint, label bijection, independent fair vertex bits, definitions of \(D(e)\) and \(Q_z\), universal probability conclusion, edge-case conventions, required proof output, and absence of promoted dependencies. These are the final theorem's objects, hypotheses, probability law, quantifiers, output, and definitional conventions. It contains no intermediate inequality, auxiliary lemma, counting identity, algorithm, or derivation roadmap. The mention of a possible doubled endpoint pair is an explicit scope clarification of the endpoint-pair hypothesis. The empty-set convention explains the event's meaning.

2. **Hint count and sentence form: PASS.** There are exactly two mechanism hints, each one sentence: “Consider graph triangles and cycle-space dimension.” and “Consider incidence with frequency hyperplanes.” The surrounding prose only requests reconstruction of the exact contract and declares no promoted dependencies.

3. **Hint content: PASS.** The hints name mathematical objects and broad mechanisms. Neither asserts a fact about those objects. Neither states an unpromoted intermediate claim, an ordered derivation step, a case split, a calculation or equation, or a witness value. Neither reproduces or paraphrases a proof assertion. Shared terms such as cycle-space dimension and hyperplane incidence are definition/mechanism names allowed by the boundary, rather than leaked mathematical conclusions. The order of these two topical bullets does not prescribe an ordered derivation.

4. **Candidate-to-brief comparison: PASS.** The brief omits the candidate's auxiliary bounds, identities, graph-case analysis, constants arising inside the proof, and final combination calculation. Its only mathematical conclusion is accessed through the allowed exact claim contract. Thus a reconstruction agent receiving the contract and this brief would receive the theorem to prove and two broad mechanism hints, without the candidate's intervening assertions or derivation.

5. **Dependency disclosure: PASS.** Candidate, contract, and brief consistently declare no promoted dependencies. This check records their input contract; it does not audit whether the proof is correct or self-contained.

No mathematical computation, correctness audit, reconstruction, or promotion was attempted. This verdict applies only to the exact bytes above; any edit requires a new version-bound check.
