# DIRECT_COUNT_UNIVERSAL_BOUND_v2: leakage audit v1

Date: 2026-10-08 UTC.
Verdict: **PASS**.

This is a fresh, exact-version leakage check of CONTRACT_v2.md and BRIEF_v2.md against the authorized PROOF_v1.md, frozen baseline S0001, and the six exact adjacent premise statements. The verdict applies only to the bytes identified below. Any altered contract, brief, proof, or premise requires a new check. This report is write-once, frozen on delivery, and must not be edited; corrections belong in a new version.

## Scope and decision rule

The checked reconstruction packet must state its theorem self-containedly, admit only the six named statements with their retained domains and limitations, and supply at most three one-sentence hints. It must not transmit unpromoted intermediate claims as assumed material, an ordered derivation, case splits, calculations, witnesses, or a paraphrase of the proof. Genuine theorem outputs and the definitions needed to state those outputs are permitted. Renaming proof guidance as a requested output would not make it permissible.

Only the ten files in the input manifest below were opened. No author material, addendum, other version, route, audit, registry, team/history/listing content, or recursively referenced source was opened. References to such material inside the permitted files were not followed. The candidate proof was read as the authorized comparison source for leakage, not as input authorized for an independent reconstruction. No mathematical execution, web access, source replay, promotion, hostile mathematical audit, or reconstruction was performed. Tools were used only for administrative reading, line numbering, hashing, report creation, and a read-only filesystem freeze.

## Evidence and findings

### 1. Exact version and premise boundary: PASS

All three supplied candidate hashes match, and all six adjacent premise hashes match the exact hashes in CONTRACT_v2.md lines 9-14. STATEMENT.md identifies itself as frozen S0001 at lines 1-5; its byte hash is included below.

CONTRACT_v2.md lines 7-16 limit admitted mathematics to six exact statements, preserve original domains and inherited limitations, restrict inherited E4 to its all-separated upper conclusion, and exclude any extra proof, internal lemma, root-note claim, or W9 claim as a premise. The historical candidate headers inside admitted statements are not silently rewritten. This audit uses the admission authorization stated in the assignment and packet; it does not independently establish promotion status or replay dependency closures. The referenced descendants in UB006 and HRP are not additional inputs to this check.

### 2. Self-contained theorem statement: PASS

CONTRACT_v2.md lines 20-42 define the dimension parameters, deterministic envelope, finite-minimum coefficients, old coefficient, and combined coefficient. Lines 44-54 define the set statistics, original finite multigraph/vertex-bit model, range defect, and the evaluation domain. Lines 56-62 define complete partitions, their random variables, all-partition suprema, and separation, while distinguishing the two uses of B notation. Lines 64-69 explicitly specify the full deterministic measurable-strategy game, unrestricted coordinate dependence and ranges, no attainment assumption, and null-set convention.

Lines 73-111 then state the complete requested conclusions: well-definedness and signs; the pointwise inequality and envelope inequality; the expectation and dimension-five/six bounds; all-partition recurrences; convergence and the series ceiling; and the finite and infinite universal comparisons. Every new quantity needed for those conclusions is specified within the contract. The definitions of the four U expressions are at lines 101-104. No missing conclusion is delegated to the proof or to an unprovided root note. The retained six-statement premise boundary is explicit rather than an instruction to inspect other sources.

The game conventions agree with the frozen scope at STATEMENT.md lines 28-36. CONTRACT_v2.md line 113 expressly excludes an exact-target proof or refutation, the 7/20 universal bound, and a lower-bound witness. Consequently the packet does not present its weaker universal bound as completion of S0001.

### 3. Brief hint budget and content: PASS

BRIEF_v2.md line 3 states zero hints, and inspection confirms zero mathematical hints. Line 5 asks for independent establishment or refutation of the complete theorem from the six exact statements and the frozen conventions. It supplies no intermediate assertion, suggested operation, ordering of proof steps, case split, calculation, witness, or mathematical shortcut. Line 7 excludes outside mathematical material and records scope and version discipline. The procedural instructions and source exclusions are not mathematical hints. The budget of at most three one-sentence hints is therefore met without using any of the allowance.

### 4. No disguised proof guidance in the contract: PASS

The substantive assertions at CONTRACT_v2.md lines 73-111 are explicitly quantified theorem deliverables, not facts the reconstructor is told to assume. In particular the pointwise statement at lines 77-79 is an independent deterministic conclusion over every eligible set and real R_0; the envelope at line 81, graph expectation at line 83, and all-partition recurrences at lines 90-92 are separately stated conclusions for their specified domains. The numerical bounds at lines 84-86 and 96-111 are exact requested outputs and comparisons. Their formulas do not include worked arithmetic or instructions for obtaining them. The definitions at lines 33-42 specify the objects the theorem concerns; they do not furnish a derivation or an extremizing witness.

Comparison with the authorized proof makes the separation concrete. The contract and brief do not reproduce the index selection and well-definedness calculation in PROOF_v1.md lines 44-70; the case split in lines 76-90; the restricted-graph expectation derivation in lines 106-116; the partition-to-range identities and transfer steps in lines 130-164; the dimension-parity pairing and series calculation in lines 211-224; or the rank-five/six band calculations and rational arithmetic in lines 239-368. They also omit the proof's auxiliary odd-event argument at lines 94-96 and its actual graph/partition construction at lines 130-138. Thus the packet provides no ordered recipe for connecting the stated conclusions. Listing theorem components in a conventional progression is not itself a derivation: there is no instruction to infer one output from another and no explanatory bridge supplied as established mathematics.

The existing theorem interfaces, constants, and conclusions inside the six admitted statements are authorized premise content, not new leakage introduced by this packet. No unpromoted intermediate claim is imported through the brief or treated as a seventh premise. No proof paraphrase, case split, calculation, or witness was found in the reviewed reconstruction-facing contract and brief.

## What the verdict does and does not establish

PASS establishes only that this exact reconstruction-facing contract/brief pair meets the stated leakage and self-containment rules relative to the authorized inputs. It does not certify any mathematical conclusion, correctness of PROOF_v1.md, independent discoverability, premise validity, promotion eligibility, or success on V_2 = 7/20. Reading the proof for this leakage comparison does not make this checker an independent reconstructor.

## Complete input manifest

All paths below are relative to /workspace/scratch/460af07d77b1/levine_campaign. Hash algorithm: SHA-256. All ten hashes were rechecked immediately before this report was created.

- STATEMENT.md
  SHA-256: f3e191197964e23bf32a59d0d20f01d71f5692796cc6e6f40a347ce41b8e77e5
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PROOF_v1.md
  SHA-256: 4b8b330ecd891ddb4d3cd7c9e1511868e11b1049efec5aeb571fb9ad3381aa64
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/CONTRACT_v2.md
  SHA-256: 956f6fb7d84dd7ad11231420039173caaf8e57a623d7b48f0bff4648f46180cd
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/BRIEF_v2.md
  SHA-256: ec4af10b0d475240434b3b3d0107fbaa9637e64a4a5c1975c413b229093c6de8
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/ODI001_STATEMENT_v1.md
  SHA-256: 4e052dfea33a54e4cda677fa7f815e26c099c39c723f826df2c5214034465f25
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/UB006_STATEMENT_v1.md
  SHA-256: 408614b71fc72eacc0c66f8fa2823341a9d4acf95109b1da07206c8f01cae088
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/PMT_STATEMENT_v1.md
  SHA-256: 0ba9324a64d68ced98bea68cfd755b3410eb5f038a555761e798853cc8da18c2
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/QJD_STATEMENT_v1.md
  SHA-256: 7d74389882bb0a4cee113777514d37651b09fbbe72d1a8dbc9126ec3295ff2bd
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/R3S_STATEMENT_v1.md
  SHA-256: 5c97bb5a9dd0219ee1d3f6d1133f1b0486685415358ed8a5ab3aeb2691b3b84d
- CANDIDATES/DIRECT_COUNT_UNIVERSAL_BOUND_v2/PREMISES/HRP_STATEMENT_v2.md
  SHA-256: cd666012bb60c95dafffc490079219e9731e91bd34d0d509dd6b0b6997d958e8

## Freeze record

Created exclusively at AUDITS/DIRECT_COUNT_UNIVERSAL_BOUND_v2/LEAKAGE_v1.md without overwriting an existing report; filesystem write bits are removed at delivery. The delivery receipt reports this file's final SHA-256.
