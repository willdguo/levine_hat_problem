# CUT-ENVELOPE-OBSTRUCTION-001 — exact comparison v2

Comparator: `/root/compare_cut_envelope_v2`.

Verdict: **PASS for the exact contracted auxiliary obstruction.** The frozen reconstruction is mathematically correct, concerns exactly the frozen endpoint partition and the sixteen original class-bit assignments, proves all fifteen actual restrictions nonsharp, and implements the accepted brief and the candidate's substantive proof mechanism. Its additional tables and template-automorphism details close out the same hard steps; they do not replace the claim with a different one. No mathematical defect or unmatched obligation was found.

This is a same-family comparison record. The claim remains **candidate**. This record does not promote any result, confer independently audited status, compute the original A4 score, or resolve S-0001's target.

## 1. Frozen inputs and input boundary

Only the comparison assignment and its exact allowlisted files were read. The actual SHA-256 values obtained from the files are:

| Input | Actual SHA-256 |
| --- | --- |
| `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/CUT_ENVELOPE_OBSTRUCTION_v2/CLAIM_CONTRACT_v2.md` | `6d0c207b9b6ab22e117d8a2830626d004feec768e570328d4ad47963faa91227` |
| `CANDIDATES/CUT_ENVELOPE_OBSTRUCTION_v2/CANDIDATE_PROOF_v2.md` | `c7775e69ca5d977c4de007e2b9c85c7f5eba98ec2a450befec3bc50c859b5ca1` |
| `CANDIDATES/CUT_ENVELOPE_OBSTRUCTION_v2/PREAUDIT_BRIEF_v2.md` | `7b55f09bb8c9f7836c4b3cca7103a637569cdd4dc7642882265d937be1b41670` |
| `AUDITS/CUT_ENVELOPE_OBSTRUCTION_v2/RECONSTRUCTION_v2.md` | `087941bf48c3bb8f7370751290bffbdc14ad682c4ad67f1695600f95fd1c4d2d` |
| `AUDITS/CUT_ENVELOPE_OBSTRUCTION_v2/RECONSTRUCTION_INPUT_MANIFEST_v2.md` | `f4695ebb504054535608389d66e6a51c56be8b8cf0fa7f88a164661bdd3b5881` |
| `AUDITS/CUT_ENVELOPE_OBSTRUCTION_v2/COMPARISON_INPUT_MANIFEST_v2.md` | `bc012363fe61af49007dc0ff4c53732f38ea6323a28dd5e8a5e9c3c2518c14bb` |

All five hashes prescribed by the comparison assignment match. The reconstruction's three declared mathematical-input hashes also match their actual files and its input manifest.

No other audit, prior version, registry, search material, source archive, producing transcript, or reconstruction working file was read. In particular, the reconstruction's mention of a working file was not treated as permission to read it. No web, child agent, executable mathematical calculation, or mathematical checking program was used. The computations below were checked by proof and direct inspection; file reading, writing and SHA-256 hashing were the only tool operations.

The comparison verdict is bound to the exact versions above. This completed record is immutable; any correction requires a separately named artifact.

## 2. Claim, hypotheses and output alignment

| Obligation | Candidate location/mechanism | Reconstruction location/mechanism | Comparison result |
| --- | --- | --- | --- |
| The exact labelled thirty-token partition | Opening endpoint list and distinct endpoint check | Section 2 repeats the list and gives each class explicitly | Identical ordered token assignments; checked in Section 3 below |
| Four nonempty classes and all separation | Opening paragraph | Section 2, class sizes 8,8,7,7 | Exact hypothesis satisfied, without imposing additional conditions |
| All fifteen actual induced restrictions | Two plane sections, split by whether frequency 8 is present | Section 4, split by the fourth normal coordinate | Same exhaustive 8+7 split; actual frequencies mapped in Section 5 below |
| Literal S-0001 sharp catalog, including all transports and class renamings | T0 automorphism argument and T1 doubled-edge parity invariant | Section 3 automorphism arguments and Section 4 applications | Same obstruction; no preferred-coordinate membership assumption |
| Original fair class bits | Relative vector `(e1+e0,e2+e0,e3+e0)` | Section 5 complementary pairs of original four-bit assignments | Bijection between the eight cases; no local resampling |
| Exact D for every assignment | Common paired-edge description and exceptional labels 7,8 | Section 5 cut table `D(S,delta)` | All sixteen original assignments and all frequencies match |
| Maximum over every row-difference vector | Fourth-coordinate split, universal support bound 8, special cuts with value 6 | Section 5 exact formulas for `(r,0)` and `(r,1)`, plus full table | Same maximum R; zero and all fifteen nonzero vectors included |
| Exact expectation and strict comparison | `(5*8+2*6)/8=13/2>51/8` | Section 5 original-assignment average `52/8=13/2>51/8` | Same distribution and exact strict excess 1/8 |
| Dependency boundary | No promoted dependencies, only fixed definitions/catalog | Sections 1 and 7 give the same boundary and prove special identities | No changed or hidden mathematical dependency in the argument |
| Required conclusion and limitations | Last paragraph refutes only the named auxiliary assertion | Section 6 explicitly states the same limitation | No A4 value, target refutation, universal A4 bound or minimality claim |

The contract is an exact claim about one specified partition, followed by the logical consequence that this witness disproves a universal auxiliary bound. Neither proof changes that to a theorem about a restricted class of assignments or planes. Neither claims that the envelope expectation is the original A4 score.

The accepted brief says to use the labelled frequency/class data and the literal sharp catalog. The reconstruction does precisely that. It also supplies the requested actual input manifest and dependency inventory. The hard parts of the candidate are independently supplied in the reconstruction: exhaustive catalog representation control, all actual hyperplanes, and the original-bit/all-row maximum.

## 3. Exact endpoint and token check

In low-bit-first frequency order, all three mathematical artifacts use

`10,02,12,03,13,23,01,23,10,02,21,03,31,23,01`.

Parsing every ordered pair gives the following complete token-to-class map:

| Frequency a | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Class of `(a,0)` | 1 | 0 | 1 | 0 | 1 | 2 | 0 | 2 | 1 | 0 | 2 | 0 | 3 | 2 | 0 |
| Class of `(a,1)` | 0 | 2 | 2 | 3 | 3 | 3 | 1 | 3 | 0 | 2 | 1 | 3 | 1 | 3 | 1 |

The entries in the two rows differ in every column. This both assigns each of the thirty distinct tokens exactly once and separates every complementary pair. The occurrences of class labels 0,1,2,3 total respectively 8,8,7,7. Each of the reconstruction's four explicit class lists agrees with these entries; none contains a duplicate or misses a token.

For `a=u+8h`, `u=1,...,7`, the common unordered edges at the two fourth-bit values are

`01,02,12,03,13,23,01`.

The extra frequency 8 has edge 23. Relative to ascending class order, the reversed frequencies are exactly 1,9,11,13. Thus the candidate's reversal description and the reconstruction's statement that paired endpoint orders differ only for low labels 3 and 5 are equivalent: low label 1 is reversed at both fourth-bit values, low labels 3 and 5 only at the high value. This check matters for both T0 and T1 orientation obstructions.

## 4. Catalog and representation checks

The accepted catalog has T2, T3, T4 on respectively five, five, six nonempty classes. Restriction of this four-class partition cannot produce those class counts, even after class canonicalization. T0 and T1 each have four classes but different unordered graphs:

- T0 is K4 with edge 01 doubled: six distinct edges, multiplicities `2,1,1,1,1,1`, degree multiset `4,4,3,3`.
- T1 has doubled edges 01,03,13 and singleton edge 02: four distinct edges, multiplicities `2,2,2,1`, degree multiset `5,4,4,1`.

Both use the sharp constraints

`P=q1+q2+q4+q7=0`, `Q=q1+q2+q5+q6=0`.

These are precisely masks 75 and 51 because their nonzero bit positions, numbered by frequency, are `{1,2,4,7}` and `{1,2,5,6}`. No numerical mask or orientation convention changed.

### T0: exhaustive alignment invariance

The unique doubled edge forces any class automorphism to preserve `{0,1}` and `{2,3}`. Its only possibilities are generated by `(0 1)` and `(2 3)`. For any chosen class permutation the five single-edge frequencies have forced images, and they span the frequency space, so at most one linear frequency map can implement it. The reconstruction's alternative uniqueness proof, using the sums of crossing-edge frequencies to force 1, then 3 and 2, is also valid.

Both generators are linear. On the basis `1,2,4`, the first has images `1,2,5` and the second `1,2,7`; taking XORs gives exactly their displayed exchanges. The first exchanges frequency pairs `4↔5`, `6↔7` and reverses the two 01 endpoints at frequencies 1 and 2. Those two added reversal bits cancel in both parities, so `(P,Q)` becomes `(Q,P)`. The second exchanges `4↔7`, `5↔6` and reverses only frequency 3, absent from both masks; `(P,Q)` stays unchanged. Thus zero/nonzero constraint status is invariant under every possible T0 alignment.

The candidate and reconstruction prove the same invariance. Since any two linear frequency/class alignments compose to one of these automorphisms, checking a failed parity in the displayed alignment really excludes all GL(3,2) transports and class renamings, including canonicalized names.

### T1: the same doubled-pair obstruction

Write the doubled frequency groups as `A={1,2}`, `B={4,7}`, `C={5,6}`. If their reversal sums are `a,b,c`, then `P=a+b`, `Q=a+c`. Hence sharpness requires all three sums equal.

The candidate correctly proves this necessary condition invariant under any transport: a class renaming reverses either both occurrences of a doubled edge or neither, so it does not change their sum, and a frequency transport only permutes doubled groups or their members. Unequal sums cannot become equal.

The reconstruction proves the same condition through an exhaustive, more detailed automorphism calculation. Class 0 has unique degree 5 and class 2 unique degree 1; the only possible nontrivial class automorphism exchanges 1 and 3. With classes fixed, linearity on the basis `1,3,4` permits exactly the four maps

`1 -> 1+alpha*3`, `3 -> 3`, `4 -> 4+beta*3`.

These maps are invertible and swap members within A, B, C according to `alpha`, `beta`, `alpha+beta`, respectively. They preserve all three pair sums. The class exchange is implemented by `1↔4`, `2↔7`, with 3,5,6 fixed; XOR on the same basis verifies its linearity. It swaps A and B and reverses both C endpoints, giving `(P,Q)->(P,P+Q)`. This preserves simultaneous vanishing. The four fixed-class maps and their four compositions with that exchange exhaust every possible alignment.

The reconstruction therefore has neither weakened nor changed the T1 mechanism. Its explicit alignment parities below are the candidate's unequal doubled-edge parities in another order.

## 5. Every actual hyperplane restriction

Write a normal as `(r,w)`, where r is its low three bits. When `w=1`, its hyperplane is exactly the graph `h=r dot u`; there are eight such normals. When `w=0`, nonzero r has a two-dimensional low-frequency kernel and the plane is that kernel times F2; there are seven such normals. These cases account for every nonzero normal and hence all fifteen H_z.

The following table makes the correspondence explicit. Frequencies listed are exactly `H_z` with zero removed. The P,Q values refer to the displayed alignments in the reconstruction, whose invariance was checked above.

| Normal z | Actual nonzero frequencies of H_z | Nonsharp certificate |
| --- | --- | --- |
| 1 | 2,4,6,8,10,12,14 | Only classes 0,2,3; also edge 23 has multiplicity 3 |
| 2 | 1,4,5,8,9,12,13 | T1 graph; `(P,Q)=(1,0)` |
| 3 | 3,4,7,8,11,12,15 | Four support edges and degree multiset `4,4,3,3`, excluding both T0 and T1 |
| 4 | 1,2,3,8,9,10,11 | T1 graph; `(P,Q)=(1,0)` |
| 5 | 2,5,7,8,10,13,15 | Four support edges and degree multiset `4,4,3,3`, excluding both T0 and T1 |
| 6 | 1,6,7,8,9,14,15 | Edges `01^4,23^3`, excluding every template |
| 7 | 3,5,6,8,11,13,14 | Only classes 1,2,3; also edge 23 has multiplicity 3 |
| 8 | 1,2,3,4,5,6,7 | T0 graph; `(P,Q)=(1,1)` |
| 9 | 2,4,6,9,11,13,15 | T0 graph; `(P,Q)=(1,1)` |
| 10 | 1,4,5,10,11,14,15 | T0 graph; `(P,Q)=(1,0)` |
| 11 | 3,4,7,9,10,13,14 | T0 graph; `(P,Q)=(1,0)` |
| 12 | 1,2,3,12,13,14,15 | T0 graph; `(P,Q)=(1,0)` |
| 13 | 2,5,7,9,11,12,14 | T0 graph; `(P,Q)=(1,0)` |
| 14 | 1,6,7,10,11,12,13 | T0 graph; `(P,Q)=(1,1)` |
| 15 | 3,5,6,9,10,12,15 | T0 graph; `(P,Q)=(1,1)` |

For the eight graph planes the frequency map from T0 to low labels is identically

`(1,2,3,4,5,6,7) -> (1,7,6,2,3,5,4)`.

The basis images `1,7,2` are independent: 2 is outside `{0,1,7,6}`, and their XORs give all four remaining displayed images. Every unordered edge agrees with T0. The full plane map then sends low u to `(u,r dot u)`, which is a linear isomorphism. It retains the constant token b, so it does not accidentally change a restriction into a different partition.

The reversal vector is `(1,0,0,0,r dot 3,r dot 5,0)`, yielding `P=1` and `Q=1+r dot 6`. This gives all eight values in the table. It is exactly the candidate's obstruction on the image `{1,7,2,4}` of the first constraint set. T0 alignment invariance excludes every other representation; its graph and class count exclude all other templates.

For the seven planes containing 8, the low triples in normal order 1 through 7 are

`{2,4,6}, {1,4,5}, {3,4,7}, {1,2,3}, {2,5,7}, {1,6,7}, {3,5,6}`.

Each is the set of nonzero vectors killed by its indicated low normal. Each selected low frequency contributes both original frequencies, and 8 contributes edge 23. This is exactly the candidate's seven triples, now assigned to their actual normal labels. The immediate graph exclusions agree: the three triples containing 6 have edge 23 at least three times, and the two remaining four-cycle graphs have the wrong support/degree combination. Classes absent at normals 1 and 7 are deleted; none is retained artificially. All other planes retain all four original classes. No surviving class is split or distinct classes merged.

For the two T1 cases the reconstruction's linear maps and swap vectors were checked directly:

| Normal | T1 class images of 0,1,2,3 | T1 frequency images of 1,...,7 | Swap vector q |
| --- | --- | --- | --- |
| 2 | 3,0,2,1 | 4,12,8,5,1,9,13 | `(1,1,1,1,1,1,0)` |
| 4 | 2,0,3,1 | 2,10,8,3,1,9,11 | `(1,1,0,1,1,1,0)` |

For normal 2 the basis images `4,12,5` are independent, and for normal 4 the basis images `2,10,3` are independent. In either case all displayed images follow by XOR. They lie in the stated plane. Comparing the original ordered endpoint list with the class-map images of each T1 edge gives exactly the seven q entries displayed. Both yield `P=1,Q=0`.

In the candidate's ascending-edge convention, the doubled-edge parities are `0,0,1` on edges `01,03,13` at normal 2 and on edges `01,02,12` at normal 4. In each reconstruction alignment the group order A,B,C is instead `03,13,01` or `02,12,01`, giving sums `0,1,0`. These are the same unequal parities, and both descriptions exclude sharpness under every possible T1 representation. No plane is certified merely from one unprotected coordinate choice.

## 6. Every original assignment and every row difference

To distinguish the candidate's cut parameter from a row parameter, call its relative-bit vector rho:

`rho=(e1+e0,e2+e0,e3+e0)`.

Choosing e0 freely gives exactly two original assignments for each rho. Equivalently, those assignments are complements, have the same D, and have total probability 1/8. There are no assumptions of independent cuts across planes.

The reconstruction's complete assignment table, with the candidate's rho column added, is:

| Original `(e0,e1,e2,e3)` assignments | Representative class cut C | rho | S | delta | R |
| --- | --- | --- | --- | --- | --- |
| 0000,1111 | empty | 0 | empty | 0 | 0 |
| 1000,0111 | {0} | 7 | 1,2,4,7 | 0 | 8 |
| 0100,1011 | {1} | 1 | 1,3,5,7 | 0 | 8 |
| 0010,1101 | {2} | 2 | 2,3,6 | 1 | 6 |
| 0001,1110 | {3} | 4 | 4,5,6 | 1 | 6 |
| 1100,0011 | {0,1} | 6 | 2,3,4,5 | 0 | 8 |
| 1010,0101 | {0,2} | 5 | 1,3,4,6,7 | 1 | 8 |
| 1001,0110 | {0,3} | 3 | 1,2,5,6,7 | 1 | 8 |

Here D contains both `u,u+8` for each u in S and contains frequency 8 exactly when delta=1. Every S follows from the crossing edges of the exact class list: labels 1 and 7 carry 01, 2 carries 02, 3 carries 12, 4 carries 03, 5 carries 13, and 6 and 8 carry 23. Endpoint order cannot change whether the two class bits differ. The assignment pairs exhaust the weight-0/4 pair, four weight-1/3 pairs and three weight-2 pairs, with no overlap.

The candidate's edge-incidence vectors relative to root class 0 are exactly low labels 1,...,6, with label 7 replaced by 1 and frequency 8 using 6. Thus its rho cuts are precisely the same rows. Its cases translate as follows:

- `rho=0`: empty D.
- Nonzero rho with equal second and third coordinates: `rho=1,6,7`; D is the full eight-point support of `(rho,0)`.
- Unequal second and third coordinates and first coordinate 1: `rho=3,5`; D contains the eight-point support of `(rho,0)`, plus both exceptional label-7 points and 8.
- The remaining values `rho=2,4`: D contains three complete low/high pairs and 8.

For a nonzero four-dimensional row vector its dot-product-one support has eight members: choose a coordinate where that vector is 1 and toggle that frequency coordinate to biject the dot-product-zero and dot-product-one sets. Zero is never in the latter. This justifies the candidate's universal upper bound 8. In its first two nonempty cases a displayed row attains 8. In its last two cases fourth-bit-zero rows can attain 6 and fourth-bit-one rows always attain 4. This proves the candidate's ordered-rho maxima `0,8,6,8,6,8,8,8`.

The reconstruction independently proves the exact count for every row. For row difference `z=(r,t)`, set `n_S(r)=|{u in S:u dot r=1}|`. If `t=0`, the two frequencies in each pair have equal dot products and 8 has dot product zero, giving `2 n_S(r)`. If `t=1`, each pair contributes exactly one and 8 contributes delta, giving `|S|+delta`. Consequently

`R=max(2 max_r n_S(r), |S|+delta)`.

This covers all sixteen row differences, including z=0, before any maximization. It is the R in the contract, not an A4 row objective.

The seven nonzero low-row supports, in low-row order 1 through 7, are

`{1,3,5,7}, {2,3,6,7}, {1,2,5,6}, {4,5,6,7}, {1,3,4,6}, {2,3,4,5}, {1,2,4,7}`.

Direct intersection with each S verifies every entry of the reconstruction's arithmetic table. For completeness, the checked all-row counts are recorded here; the last count column applies separately to each of the eight vectors `(r,1)`:

| C | `(0,0)` | `(1,0)` | `(2,0)` | `(3,0)` | `(4,0)` | `(5,0)` | `(6,0)` | `(7,0)` | Each `(r,1)` | Maximum |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| empty | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| {0} | 0 | 4 | 4 | 4 | 4 | 4 | 4 | 8 | 4 | 8 |
| {1} | 0 | 8 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 8 |
| {2} | 0 | 2 | 6 | 4 | 2 | 4 | 4 | 2 | 4 | 6 |
| {3} | 0 | 2 | 2 | 4 | 6 | 4 | 4 | 2 | 4 | 6 |
| {0,1} | 0 | 4 | 4 | 4 | 4 | 4 | 8 | 4 | 4 | 8 |
| {0,2} | 0 | 6 | 6 | 4 | 6 | 8 | 4 | 6 | 6 | 8 |
| {0,3} | 0 | 6 | 6 | 8 | 6 | 4 | 4 | 6 | 6 | 8 |

For example, the S for `{0,2}` meets the seven supports in sizes `3,3,2,3,4,2,3`, and the S for `{0,3}` meets them in sizes `3,3,4,3,2,2,3`. The three-element S rows have sizes `1,3,2,1,2,2,1` and `1,1,2,3,2,2,1`. The remaining nonempty four-element S rows are exactly one of the displayed supports, intersect that support in four points and every other support in two points. These facts certify every nonzero low-row column, rather than only the maximizing entries.

Both upper bounds and attainment are thus established for every assignment pair. The original-assignment average is

`(2/16)(0+8+8+6+6+8+8+8)=52/8=13/2`.

It exceeds `51/8` by exactly `1/8`, as claimed. Complement grouping changes neither the probability measure nor the maximization domain.

## 7. Mechanism, dependencies and final assessment

The two proofs have the same substantive structure despite a different presentation order and a different naming of the eight cuts:

1. They use the identical paired-frequency class graph and identical endpoint reversals.
2. They split the fifteen actual planes into eight graph planes and seven planes containing 8.
3. The eight graph planes fail the same T0 parity, protected against every catalog alignment by the same automorphism action.
4. Five remaining planes are excluded by the same class/multigraph invariants; the other two fail the same equal-doubled-parity necessity for T1. The reconstruction expands that invariant into an exhaustive alignment proof and supplies explicit isomorphisms.
5. The envelope maximum uses the same complete-pair geometry. The reconstruction's original-cut table is exactly the candidate's relative-bit table under the displayed bijection; its exact row formula expands, and agrees with, the candidate's case argument.

The sole accepted mathematical inputs are the exact contract object and S-0001 definitions/literal catalog. Elementary F2 linear algebra, the graph invariants, alignment actions, pair-count formula and elementary finite expectation are proved or directly checked in the displayed arguments. No promoted lemma, actual-score computation, catalog search, alternate template list, source theorem beyond the accepted catalog definition, or other dependency is introduced.

The resulting witness meets every domain hypothesis of the named auxiliary assertion and has envelope expectation 13/2. Therefore the auxiliary assertion `E R(D_e)<=51/8` throughout the none-sharp all-separated domain is false. That exact consequence is proved in both artifacts. It does not imply that this witness violates `A4<=171/16`, and neither artifact makes that inference.

No required contracted output is missing. No claim/mechanism mismatch or mathematical correction is required for these frozen versions. The comparison is complete; promotion and any broader route or target conclusion are outside this record.
