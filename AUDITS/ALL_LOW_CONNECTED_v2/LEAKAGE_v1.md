# Leakage review — ALL-LOW-CONNECTED-001 v2 / LEAKAGE_v1

**Version-bound verdict: PASS.** This is a leakage-only result. The mathematical claim remains **candidate**; no mathematical correctness, completeness, reconstruction success, or promotion is asserted.

## Exact reviewed version

The exclusive input inventory and raw-byte hashes are recorded in `LEAKAGE_INPUT_MANIFEST_v1.md`. All four supplied hashes matched on initial inspection and immediately before these records were created:

- S-0001, `STATEMENT.md`: `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATE_PROOF.md`: `4a9b70648345085be76b7f06aa24d7ca2d5dfc8a1e3e21b6cc641d1d668c0d59`.
- `CLAIM_CONTRACT.md`: `35ec42693af94e92d57e9aaf91cb5f151723d25d17bddc8c3170f5bab647ed2f`.
- `RECONSTRUCTION_BRIEF.md`: `53e8108fb54e46e998b54a5842ac4ac6071b95d4b56276c4a81e41019b446932`.

The three candidate filenames above are relative to `CANDIDATES/ALL_LOW_CONNECTED_v2/`. Line references below use one-based physical lines of these exact inputs.

## Contract: permitted content only — PASS

- Lines 3 and 5 state candidate status and declare that there are no promoted dependencies; they supply no proof premise or roadmap.
- Lines 9 and 11 give the quantified original partition, class-count and separation hypotheses, the class graph's identity, and connectedness. The graph definition is required to interpret an express hypothesis rather than an auxiliary method instruction.
- Lines 13–18 define the original random bits, score function, expectation, integer interpretation, and complete row domain. The displayed equations on lines 15–16 are definitions of the claimed objects, not intermediate calculations or a proposed proof step.
- Line 20 defines the induced local objects, their scoring law and row domain, and the hypothesis on all fifteen local scores. It does not state a relation from which the target is to be derived.
- Line 22 supplies the universally quantified required conclusion.
- Lines 26 and 28 delimit the quantified scope and excluded cases, and expressly identify the claim as restricted within S-0001. They do not prescribe case analysis or add an auxiliary lemma. This is consistent with the distinction between the full target and a restricted claim in S-0001 lines 34–40 and 59, without judging whether the restricted theorem is true.

No covert extra roadmap, unpromoted dependency, intermediate claim, proof-specific auxiliary quantity, proof case partition, witness value, or derivation instruction was found in the contract. Its numerical bounds are express hypotheses or the required conclusion.

## Brief: at most three single-sentence strategy hints — PASS

There are exactly three numbered hints, each one sentence, on lines 5, 6, and 7. Apart from its title, the only other content is the status statement on line 3.

- Line 5: “Represent the original shared class bits using the graph defined by the complementary token pairs.” This names the original bits and the graph already defined in contract lines 11 and 13. It asserts no property of a graph representation or intermediate consequence.
- Line 6: “Compare global and local optima while preserving the original probability law.” This is a general strategy direction using objects and laws already specified in contract lines 13–20. It gives no comparison formula, construction of a loss, transformation, sequence of deductions, or quantitative relation.
- Line 7: “Retain the exact arithmetic of the score expectation.” This is a general precision direction about the expectation in contract line 16. It supplies no integrality assertion, denominator, rounding rule, arithmetic calculation, or threshold.

Compared against the candidate proof, these sentences do not quote or paraphrase a proof passage or transmit its intermediate claims or derivation steps. They remain generic strategy hints expressed through contract-defined objects. No hint states an unpromoted result, case split, calculation/equation, witness value, or proof-specific construction. The brief does not use its status or title to add a fourth hint.

## Procedure and limits

The review read only the four authorized inputs and did not follow their references or consult any other file, audit, prior version, registry, conversation, or external source. The candidate proof was inspected solely to compare information content; its mathematics was not judged. No mathematical execution or child delegation occurred.

This record and its input manifest were created as new files with exclusive-create semantics and made read-only. Any change to an input hash requires a new version-bound leakage check; this PASS cannot be carried over to changed bytes. Status remains **candidate**.
