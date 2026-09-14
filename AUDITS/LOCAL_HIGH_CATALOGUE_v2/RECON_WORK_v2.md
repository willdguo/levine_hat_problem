# Reconstruction work v2

Candidate; continuation of immutable RECON_WORK_v1.md. No mathematical run or compilation has yet occurred at this writing.

The enumerator source is enumerate_v1.cpp. Its initial unexecuted runner requested plain c++; root supplied only an operational correction selecting the system compiler via `/usr/bin/xcrun --sdk macosx clang++`. New runner/plan v2 preserve that change and fresh output names.

The independent verifier source verify_v1.cpp initially required each displayed seed to already be a restricted-growth tuple. That is too strict: N7's literal `(01,02,35,04,14,24,03)` encounters label 5 before label 4. The definitions allow arbitrary class names, so this is a source-input normalization defect, not a counterexample or altered theorem. Before any execution, verify_v2.cpp corrects `from_pairs` to canonicalize class names by first appearance. All previous bytes remain preserved. The verifier runner/plan v3 refer to this corrected source and fresh output names, while consuming this reconstruction's representatives_v2.csv.

The independent coverage argument remains as in v1: each validated recorded orbit is a subset of the exact separated domain; unique minima imply pairwise disjoint full group orbits; the equality of total cardinality with the independent inclusion-exclusion count for every C establishes exhaustive coverage. This certificate does not assume that the generator's prefix pruning was implemented correctly. Original-objective score checks use two implementations and include every catalogue member directly. No counts or catalogue conclusions have yet been established.
