# Immutable hostile audit — ATTAINMENT-001 v1

## Exact verdict and scope

**PASS for the exact claim in `CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md`, SHA-256 `50d253cd7784156dd3dd011574faeedca964a39c52eb341ac753562954ad88a7`, using the candidate proof v1 at SHA-256 `c011e4822d8603b9132b59cb5a584e1c257a2ab3751648daded0545dc724e7df`.** I found no mathematical defect: the specified object is a partition of the thirty labelled S-0001 tokens into six nonempty classes, every complementary pair is separated, and its exact score is `171/16`.

This verdict applies only to that witness and those exact versions. It establishes the matching lower bound `A_4(P_4) >= 171/16`. It does not establish a universal upper bound, the none-sharp hypothesis for this witness, a target refutation, or the infinite-game conclusion. This audit does not promote any claim or resolve the target. It is a hostile proof audit, not a proof-blind reconstruction or a claim of cross-family independent review.

## Isolation and input manifest

The early input record was saved at `AUDITS/ATTAINMENT_v1/HOSTILE_v1_INPUT_RECORD.md` before mathematical audit conclusions. Authorized mathematical inputs, read in full, were exactly:

| Input | Version/scope | SHA-256 |
|---|---|---|
| `STATEMENT.md` | S-0001 | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/ATTAINMENT_v1/CANDIDATE_PROOF_v1.md` | ATTAINMENT-001 v1 | `c011e4822d8603b9132b59cb5a584e1c257a2ab3751648daded0545dc724e7df` |
| `CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md` | ATTAINMENT-001 contract v1 | `50d253cd7784156dd3dd011574faeedca964a39c52eb341ac753562954ad88a7` |
| `AUDIT_CHECKLIST.md` | Through AC-0006, AC-001 through AC-035 | `ae30dc2e44e3915163d1381d9079c5a91416bdb84f21943c471be93a95cbee20` |

Promoted dependencies: NONE. No other candidate, reconstruction brief, audit, route, source/archive, registry, or author's defense was read. A filename-only discovery listing revealed other filenames but no contents. No web, subagent, or executable mathematical computation was used. Tools were used only to locate/read text, hash files, and save these audit records. All calculations below are analytic/manual finite identities.

## Partition and orientation attack

Writing `(a,b)` for the actual labelled token, the six classes are:

- `C0 = {(1,1),(3,1)}`.
- `C1 = {(2,1),(3,0)}`.
- `C2 = {(1,0),(2,0)}`.
- `C3 = {(4,0),(5,1),(6,0),(7,1),(8,0),(9,1),(10,0),(11,1)}`.
- `C4 = {(8,1),(9,0),(10,1),(11,0),(12,1),(13,0),(14,1),(15,0)}`.
- `C5 = {(4,1),(5,0),(6,1),(7,0),(12,0),(13,1),(14,0),(15,1)}`.

Every frequency from 1 through 15 has exactly its two differently labelled endpoints in this list. Class sizes are `(2,2,2,8,8,8)`, summing to 30. This explicitly verifies nonemptiness, coverage, disjointness, and all fifteen separation tests. The disconnected class graph and repeated edges do not pose an excluded case: frequencies 1–3 form one component; 4–15 form the other, with parallel edges retained and their actual endpoint orientations used.

Let `s_i = epsilon_i` and `D_a = s_(c(a,0)) - s_(c(a,1))`. Directly from every ordered endpoint pair:

| Frequencies | Ordered coefficients `D_a` |
|---|---|
| 1,2,3 | `s2-s0, s2-s1, s1-s0` |
| 4,5,6,7 | `s3-s5, -(s3-s5), s3-s5, -(s3-s5)` |
| 8,9,10,11 | `s3-s4, -(s3-s4), s3-s4, -(s3-s4)` |
| 12,13,14,15 | `s5-s4, -(s5-s4), s5-s4, -(s5-s4)` |

In particular, no replacement by unordered graph data occurs.

## Normalization attack

For the independent uniform class signs `s_c=2e_c-1`, the original summand is

`e_c L_(a,b)(x) = (1+s_c)(1-(-1)^b chi_a(x))/4`.

Summing all thirty tokens, the constant contribution is `30/4=15/2`. The term independent of the class signs but containing a character cancels between `b=0` and `b=1` at each frequency. With `N(s)=sum_c n_c s_c` and `F_s(x)=sum_a D_a chi_a(x)`, this leaves the exact statewise identity

`score(x,e)=15/2+N(s)/4-F_s(x)/4`.

Therefore `max_x score(x,e)=15/2+N(s)/4-(min_x F_s(x))/4`. The row-independent term has expectation zero because each individual class sign has mean zero, regardless of the unequal class sizes. Sign reversal `s -> -s` is a bijection of the complete 64-state fair cube and gives `F_(-s)=-F_s`. Consequently `E min F_s = -E max F_s`, proving exactly

`A_4(pi)=15/2+(1/4) E max_x F_s(x)`.

There is no statewise replacement of `-min F` by `max F` without the expectation/sign-reversal argument, and no interchange of maximization and expectation. For the all-inactive state the original formula gives score 0 on every row; for the all-active state it gives score 15 on every row. These check both the baseline and class-size term.

## Coordinate and complete row attack

Low-bit-first labels mean `a dot x` uses the bits of `a` in positions 1 through 4 against `x=(u1,u2,v1,v2)`. Thus frequencies 1,2,3 have characters `(-1)^u1`, `(-1)^u2`, and `(-1)^(u1+u2)`. For `t` equal to 4,8,12, the four labels `t+k`, `0<=k<=3`, occupy a complete low-two-bit coset. There are no carries, and

`chi_(t+k)(u,v)=chi_k(u) chi_t(v)`.

Here `chi_4(v)=(-1)^v1`, `chi_8(v)=(-1)^v2`, and `chi_12(v)=(-1)^(v1+v2)`. The coefficient table gives the alternating pattern in the lowest bit, so its low-bit sum factors as

`sum_(k=0)^3 (-1)^(lowest_bit(k)) chi_k(u)`
`= (1-(-1)^u1)(1+(-1)^u2)`
`= 4` if `u=(1,0)`, and `0` otherwise.

This verifies the candidate's factor 4 and the exact location `u0=(1,0)`. No row translation or frequency transport is being performed, so no hidden affine-constant change is needed.

Set `a=s0, b=s1, c=s2` and `d=s3, e=s4, f=s5` in this paragraph only. Direct character substitution gives

`P(00)=2(c-a), P(10)=2(a-b), P(01)=0, P(11)=2(b-c)`,

and

`H(00)=2(d-e), H(10)=0, H(01)=2(e-f), H(11)=2(f-d)`.

Thus all sixteen row values, in columns `v=00,10,01,11`, are described exactly by:

| `u` | `v=00` | `v=10` | `v=01` | `v=11` |
|---|---|---|---|---|
| 00 | `P(00)` | `P(00)` | `P(00)` | `P(00)` |
| 10 | `P(10)+4H(00)` | `P(10)+4H(10)` | `P(10)+4H(01)` | `P(10)+4H(11)` |
| 01 | 0 | 0 | 0 | 0 |
| 11 | `P(11)` | `P(11)` | `P(11)` | `P(11)` |

The zero row is the upper-left entry, `P(00)`. None of the rows outside `u0` has been omitted or restricted.

## Complete class-state attack

The following tables verify the two character maxima without relying on an unproved distribution assertion. Row order in both numeric columns is `00,10,01,11`.

| `(s0,s1,s2)` | All four `P` values |
|---|---|
| `+++` | `(0,0,0,0)` |
| `++-` | `(-4,0,0,4)` |
| `+-+` | `(0,4,0,-4)` |
| `+--` | `(-4,4,0,0)` |
| `-++` | `(4,-4,0,0)` |
| `-+-` | `(0,-4,0,4)` |
| `--+` | `(4,0,0,-4)` |
| `---` | `(0,0,0,0)` |

| `(s3,s4,s5)` | All four `H` values |
|---|---|
| `+++` | `(0,0,0,0)` |
| `++-` | `(0,0,4,-4)` |
| `+-+` | `(4,0,-4,0)` |
| `+--` | `(4,0,0,-4)` |
| `-++` | `(-4,0,0,4)` |
| `-+-` | `(-4,0,4,0)` |
| `--+` | `(0,0,-4,4)` |
| `---` | `(0,0,0,0)` |

The Cartesian product of these two eight-row tables is exactly the full six-sign cube: every state occurs once and has probability `1/64`. The full sixteen-row table above then determines every row in every state.

If `H=0`, the global maximum is `max P`, equal to 0 for the two constant first triples and 4 for the other six. If `H` is nonzero, its maximum is 4; the maximum among `u=10` rows is `P(10)+16 >= 12`, whereas all other rows have value at most 4. The global maximum is therefore exactly `P(10)+16` for each of these states, with no unresolved competition between rows.

Among the eight first triples, `P(10)` equals `-4,0,4` with multiplicities `2,4,2`, respectively. Combining with the two constant and six nonconstant last triples gives the exhaustive statewise maximum distribution:

| `max_x F_s(x)` | Number of six-sign states |
|---|---:|
| 0 | 4 |
| 4 | 12 |
| 12 | 12 |
| 16 | 24 |
| 20 | 12 |

The multiplicities sum to 64. Consequently

`E max F = (4*0+12*4+12*12+24*16+12*20)/64 = 816/64 = 51/4`,

and

`A_4(pi)=15/2+51/16=171/16`.

The candidate's shorter independence argument is also valid: the two triples use disjoint sets of the six fully independent class signs; `E P(10)=E[2(s0-s1)]=0`; and the last-triple event therefore leaves that mean unchanged. This is independence of disjoint original class coordinates, not an assumption of independence between hyperplane restrictions.

All six states with precisely one active class are included in the Cartesian product. There is no state with precisely one active token in this particular partition because every class has size at least two. No argument assumes a positive loss in such states.

## Checklist disposition — AC-001 through AC-035

| Item | Disposition and evidence |
|---|---|
| AC-001 | PASS. The exact result concerns one specified partition and gives a lower bound on the unrestricted optimum. It makes no none-sharp refutation claim. |
| AC-002 | PASS within the claim's scope. All thirty tokens, exactly six nonempty classes, all 64 states and all sixteen rows including zero are explicitly accounted for above. No claim over other class counts is made. |
| AC-003 | PASS. A single sign per global class is retained at all its occurrences. Only independence of disjoint groups of original class signs is used. |
| AC-004 | NOT APPLICABLE. No hyperplane restriction or local class alteration is used or claimed. |
| AC-005 | NOT APPLICABLE. No sharp catalog membership, numerical sharpness conclusion, or catalog transport is used. |
| AC-006 | PASS. The explicit class list and fifteen ordered pairs separate both endpoints at every frequency; cross-frequency equalities are kept exactly. |
| AC-007 | PASS for this object. The two disconnected components, repeated edges, and degree-eight classes are used as supplied. No connectedness or simplicity assumption enters. Singleton and locally disappearing classes are not features needed by this witness claim. |
| AC-008 | PASS. The normalization uses a row-independent term and sign reversal only after expectation. The maximum in each state is proved by an explicit comparison over all rows before averaging. |
| AC-009 | NOT APPLICABLE. There is no incidence multiplicity or local-score bound. |
| AC-010 | PASS. Low-bit coordinates are checked on every frequency block with endpoint orientation retained. The only law symmetry, simultaneous reversal of all six signs, is an explicit bijection of all 64 states. No incomplete orbit quotient is used. |
| AC-011 | PASS. The proof supplies finite identities and complete statewise maxima. It assumes neither the target upper bound nor a target-strength compatibility lemma. |
| AC-012 | PASS. Exact integer/rational calculations and exhaustive analytic cube coverage establish the claimed value. The mentioned exploratory search is not used as evidence or a premise. |
| AC-013 | NOT APPLICABLE. This is an attainment/lower-bound witness, not a strict target refutation. |
| AC-014 | PASS for the required witness role. A valid matching-value partition is proved. The universal upper bound and game reduction must be supplied elsewhere before asserting their conclusions; no factor `1/30` is used or misused here. |
| AC-015 | PASS. The proof has no promoted dependencies and proves its specialized identities. This audit is tied to exact hashes and does not assign promotion or stronger dependency status. |
| AC-016 | NOT ASSESSED. The reconstruction brief was expressly excluded from this hostile auditor's authorized inputs. Its hint count and content require the separate permitted procedural review; this audit makes no claim about them. |
| AC-017 | PASS where relevant. Zero/full states are checked directly; all one-active-class states are covered; a one-active-token state is impossible for this witness. No universal positive maximizing-row incompatibility assertion is made. |
| AC-018 | NOT APPLICABLE. No deficit-plus-incidence-slack inequality is invoked. |
| AC-019 | NOT APPLICABLE. No activation-space weight enumerator replaces the coordinate-level row process. |
| AC-020 | PASS for the corresponding order-of-operations concern. Every global state is maximized before the 64 values are averaged; no polynomial or averaged-state substitution is used. |
| AC-021 | PASS. All actual `b` orientations are retained and their coefficient signs are checked in the fifteen-frequency table. |
| AC-022 | NOT APPLICABLE. No universal forbidden-pattern structural claim or coverage over arbitrary partitions is asserted. |
| AC-023 | PASS. The full independent six-class-sign law is used. The two eight-state tables, their Cartesian product, and their uniform masses make this explicit. |
| AC-024 | NOT APPLICABLE. No class merging, splitting, or coarsening is performed. |
| AC-025 | PASS. Direct token expansion verifies the baseline `15/2`, endpoint difference `D_a`, width coefficient `1/4`, coset multiplier 4, and final score `171/16`. |
| AC-026 | NOT APPLICABLE. No pairwise-to-global maximizing-row inference is used; all rows are compared directly in each state. |
| AC-027 | NOT APPLICABLE. No packing/transversal or static/state-dependent weight replacement is used. |
| AC-028 | NOT APPLICABLE. The construction is a direct global partition, not glued patches requiring a transitivity argument. |
| AC-029 | NOT APPLICABLE. No quadratic endpoint parity or kernel-basis inference is used. |
| AC-030 | NOT APPLICABLE. No component-averaging reduction or later sharpness claim is made. The disconnected components are evaluated with their original independent bits. |
| AC-031 | PASS for the relevant exact-maximum concern. The complete sign/row tables verify every asserted attained maximum and endpoint sign. Alternatively, the distinct nonzero frequencies in each two-dimensional block are linearly independent, so both required character signs are simultaneously attainable. No unsupported saturation of summed range bounds occurs. |
| AC-032 | NOT APPLICABLE. No affine-eight-set support uniqueness or row-difference classification is used. |
| AC-033 | NOT APPLICABLE. No sharp-template graph connectedness or graph-catalog exclusion is asserted. |
| AC-034 | PASS for coordinate fidelity; otherwise not applicable. The proof uses the original labels and checks all character products explicitly. It never identifies unlabelled graphs or merges presumed frequency orbits. |
| AC-035 | NOT APPLICABLE. No coefficient-feasibility, projected means, total variation, or output-cell realizability argument appears. |

## Final audit conclusion

The most vulnerable candidate steps—endpoint orientation in the cosets, the concentrating row `u0`, full-state independence, the comparison with all remaining rows, and the width normalization—survive direct checks. The exact version-bound claim is proved. There is no requested mathematical revision, no identified counterexample to the witness claim, and no reliance on executable verification. AC-016 remains outside this auditor's permitted inputs and is not silently certified. This completed audit is frozen as `HOSTILE_v1.md`; subsequent review or a changed candidate requires a new artifact/version.
