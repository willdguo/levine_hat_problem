# Claim contract — LOCAL_DEFICIT_OBSTRUCTION v1

Status: **self-audited candidate**, not promoted. This immutable contract fixes one explicit auxiliary counterexample. It does not assert a refutation of S-0001, a minimum class count, an optimal local-score sum, or closure of the LOCAL_STRUCTURE route.

## Fixed objects and conventions

Use the low-bit-first identification of integers0,...,15 with F2^4. For a,x in that space let a dot x be the parity of the set bits in a&x. Tokens are the thirty distinct labelled pairs `(a,b)`, with1<=a<=15 and b in{0,1}. Their affine functions are `L_(a,b)(x)=(a dot x)+b mod2`, interpreted as integers0 or1. Include every row x=0,...,15.

Fix exactly six nonempty token classes0,...,5 by the following ordered pairs at a=1,...,15:

`(c(a,0),c(a,1)) = (05,42,12,15,10,15,45,04,01,02,53,43,13,23,05)`.

Digits in each pair are ordered. Equal digits at different frequencies denote the same global class. Every class receives one independent fair bit e_c. This determines one set partition pi and no family of partitions.

For every nonzero z, `H_z={a:a dot z=0}`. The restriction intersects the existing global classes with `(H_z minus0) x F2` and deletes empty intersections without splitting or merging surviving classes. Its score A3 is the expected maximum over all linear functionals on H_z, equivalently any linear identification of H_z with F2^3. A local restriction is sharp exactly when its score is81/16; none-sharp means all fifteen scores differ from81/16.

## Claims fixed for verification

1. The displayed pi is all separated, has exactly six nonempty global classes, and induces the prescribed actual restrictions on every H_z.
2. In the exact order z=1,...,15, its local-score vector is

   `(5,79/16,161/32,161/32,161/32,5,161/32,79/16,5,79/16,161/32,5,5,161/32,5)`.

   Thus every one of its fifteen restrictions is nonsharp.
3. Its local-score sum is exactly75. Consequently

   `sum_z A3(pi|H_z)=75>2397/32`,

   with strict excess3/32. Equivalently `sum_z(161/32-A3(pi|H_z))=15/32<9/16`, with shortfall3/32.
4. Its literal global score is `A4(pi)=335/32`, strictly below171/16 by7/32.

Items1–3 refute only the universal auxiliary assertion that every all-separated none-sharp partition has local-score sum at most2397/32. Item4 fixes the actual global value and excludes treating this partition as an S-0001 counterexample.

## Proof boundary and exact evidence

The proof must follow directly from the token-score definition, the one fixed partition and a complete finite calculation over the64 shared global assignments. It may use elementary linear algebra to identify the rank-three row domain. It does not assume the W3/W4/W5 local classifications, a rank-three numerical gap theorem, or any unpromoted route lemma. Full original bit identities and all rows must be retained.

The self-contained proof is CANDIDATE_PROOF_v1.md. It includes the fixed partition, exact recurrence, all64 states of the fifteen local maxima and the global maximum, and all rational consequences. The byte-identical recorded source, plan, JSON payload, table, execution record and log are copied into this package's EVIDENCE directory. ARTIFACTS_SHA256_v1.txt binds the exact artifact paths and bytes. The original certificate's key bindings are:

| Copied file | SHA256 |
|---|---|
| EVIDENCE/W6_counterexample_certificate_v1.py | 6f20562cf8abc7772577fd70c28482211496347319aa299c2901f9b95f4bdced |
| EVIDENCE/W6_counterexample_plan_v1.md | 63f42568c13eda177626e37ad9822bf44167ef7c2fc7571af49e5de45a809a64 |
| EVIDENCE/W6_counterexample_payload_v1.json | d499e75c6d19bf6ec5bc07ff17241d5d61900f68f958334cfbedb6c21ca70a65 |
| EVIDENCE/W6_counterexample_table_v1.md | f2f0c880cb414fdff82899c8baec3a5661b81e0dded9e3adfd96fb384b79e93c |
| EVIDENCE/W6_counterexample_run_v1.log | cda52f5c28409f35bd37f54de6e91ed835036c19d4336cc5adde3d9c0e7126cc |

The source's prior execution was individually registered before it ran and its output remains unchanged. No mathematical execution or search is performed to assemble this package. File copying and SHA256 binding are administrative operations only. Prior same-author checks remain self-audited; root will separately arrange leakage review and the required full verification cadence.

## Nonclaims and immutability

No assertion is made that six classes are minimal, that75 is the maximal local sum, that this is the only counterexample, or that any global upper bound has been proved. No classification of all global partitions is asserted. Any correction requires a new version; these files and the copied evidence must not be silently rewritten after freezing.
