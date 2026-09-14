# Immutable comparison record v1 — R-ZEROSHARP-COMP fixed-plane classification v4

## Verdict

**PASS**, bound exactly to comparison input manifest v1 at SHA-256
`0c99b0c6208167953cf344cecb1dc4ab57e48c90683d26b4d7a30a552c49b9d7`.

The blind reconstruction is mathematically correct, establishes exactly the v4 intrinsic claim,
implements the accepted brief's paired-RGS/class-subspace/effective-affine mechanism, uses no
different mathematical dependency, and neither weakens, enlarges, bypasses, nor changes the claim.

## Exact version binding and evidence authentication

The input manifest was authenticated before any other authorized file was read.  All eight named
inputs matched it:

| object | SHA-256 |
|---|---|
| `STATEMENT.md` | `003661cd7388c94f24d147cd5a99529a3ba0f87212bb331dec77c74d7678b5b7` |
| v4 contract | `a158e0c2f67ef18cbffdff7b60b2601af815472b9df6328b456b2156aa352c1b` |
| v4 candidate proof | `f1bad7dcd831f1840c5cde932387d8211714752063f4aa6bf67dba7e97b6b616` |
| accepted reconstruction brief v1 | `038d8e39f11b4a5ab2a3b86ad0d2a604848258ba3e1b97444a2047ac1abd7b68` |
| candidate evidence archive | `398fc130c784fb9be822184ceef2bf77c61545cf1d7c5e5ef8c8138fbd0c2c63` |
| candidate evidence manifest | `51549e42b282637563584df1e477e6e94ece958cda8b0abbdddd4d4db5085f24` |
| blind reconstruction v1 | `c3327039fdff6671d1a450c8ab6cd35231ef535c9d01e6b237298f39e072c4a0` |
| reconstruction evidence manifest | `6416d7e7e2180c5a533031d0d8deeae8b2dc6ab87b0d96c10d1eff73866f53ad` |

All 26 candidate archive members matched the constituent manifest in pathname order, byte count,
and SHA-256.  The 5,068,800-byte archive and every member also matched the declared deterministic
tar metadata.  Every reconstruction artifact hash-listed in its constituent manifest authenticated.
No unauthorized candidate, hostile/leakage record, shared ledger, route, search transcript, PDF, or
other source was inspected.  No shared ledger was modified.

## Hypotheses, objects, and conventions mapping

| contract/candidate datum | reconstruction mapping | result |
|---|---|---|
| `X` consists of length-14 nonnegative RGS words, `w_0=0`, new labels at most one above the prior maximum, and `w_{2i}!=w_{2i+1}` for all seven pairs | Section 1 and `valid`/DFS impose exactly these conditions; the odd-position recurrence forbids exactly the preceding endpoint and forces the first pair to `(0,1)` | exact |
| `c(w)=1+max w_i`, with all labels active and no empty class | RGS first occurrence is used explicitly; class assignments range over every bit of every occurring label | exact |
| frequencies are nonzero low-three-bit vectors `a=1,...,7`; vectors use the low-bit-first column basis | group construction maps the three basis columns independently and evaluates `parity(a&x)` | exact |
| fourth coordinate unused; all sixteen rows, including zero, participate | the checker evaluates all eight low-three-bit rows and the proof identifies the unused fourth bit as an exact twofold duplication, hence all sixteen and row zero | exact |
| row selects endpoint zero for `a.x=1`, endpoint one otherwise | literal kernel is exactly `sel=y?z0:z1`; the cut target `1-z1` equals `z0` on a differing edge | exact |
| `L_D` is the minimum of `max(z0,z1)-selected` and `rho_U` is the uniform average over all `2^c` class assignments | literal table is minimized rowwise and `loss_sum` expands every class assignment to its fourteen-bit mask | exact |
| effective `G7` has `(a,b)->(Ma,b+a.t)`, 168 matrices times eight translations, then RGS relabeling | `make_group` constructs 168 ordered bases and 1,344 distinct destination permutations with endpoint bit `b xor parity(a&t)`; `act` canonicalizes labels | exact |
| the five templates and all five parity admission predicates define `S` | the five flattened templates, masks `75,51,45,30`, required parities, all 128 orientations, and every one of the 168 matrices agree term for term | exact |
| endpoint complementarity is not collapsed | endpoints remain fourteen distinct token positions; only equality within each relation pair is forbidden | exact |
| all arithmetic and comparisons exact | mathematical branches use integers only; losses are dyadic; no floating-point value enters a loss or threshold decision | exact |

The affine-invariance argument is also polarity-correct: after applying `(M,t)`, the row bijection
`x'=M^{-T}(x+t)` matches the transformed endpoint selection.  Comparator-side checking additionally
verified direct mask loss under every one of `1,344*16,384` action/mask pairs.

## Numbered-output mapping

### 1. Complete domain and class histogram

The candidate's pair recurrence and the reconstruction's position recurrence are equivalent
decompositions of the same separated RGS tree.  Both give `|X|=65,766,991`.  The reconstruction
enumerated and covered exactly 65,766,991 ranks, with the complete histogram

`2:64, 3:46592, 4:1446368, 5:9196992, 6:20447056, 7:20453376, 8:10564304,`
`9:3047520, 10:511392, 11:50400, 12:2842, 13:84, 14:1`.

This matches every contract cell and proves coverage of every active-class count 2 through 14.

### 2. Mask, polarity, histogram, and Walsh identities

For all 16,384 masks, the reconstruction independently formed the literal and direct
cut-disagreement tables and found equality mask by mask.  It formed the opposite-polarity table and
verified `loss_opp(z)=loss_direct(~z & (2^14-1))` mask by mask.  Each table has the complete value
histogram `0:10776, 1:5432, 2:168, 3:8`.

For the unnormalized transform, complement substitution gives and the checker verifies at every
frequency mask

`W_opp(s)=(-1)^popcount(s) W_direct(s)`.

The largest observed coefficient magnitude is 5,792, within the stated elementary bound 114,688.
The comparator-only verifier rebuilt all tables and transforms independently and obtained the same
identities and histogram.

### 3. Sharp templates, loss, and effective orbits

The five image sets are pairwise disjoint and have sizes
`1,344, 672, 112, 448, 1,344`, totaling `|S|=3,920`.  Exact class-state evaluation gives
`rho_U=3/16` for every sharp member.  The reconstruction's numeric canonical representatives,
class counts, and orbit sizes match all eight contract rows exactly:

| representative | classes | orbit size |
|---|---:|---:|
| `0,1,0,1,0,2,0,3,1,3,1,3,0,3` | 4 | 336 |
| `0,1,0,1,2,0,0,3,1,3,1,3,0,3` | 4 | 336 |
| `0,1,0,1,2,3,0,2,1,2,1,3,0,3` | 4 | 1,344 |
| `0,1,0,1,2,3,0,4,1,4,1,4,0,4` | 5 | 112 |
| `0,1,0,2,0,3,0,4,1,4,2,4,3,4` | 5 | 224 |
| `0,1,0,2,0,3,0,4,1,4,2,4,5,4` | 6 | 672 |
| `0,1,0,2,1,2,0,3,1,3,4,0,4,1` | 5 | 224 |
| `0,1,0,2,1,2,0,3,1,3,4,0,5,1` | 6 | 672 |

Their sizes sum to 3,920.  Both the exhaustive replay and the comparator-only implementation checked
sharp closure and every sharp loss.

### 4. Six-cell census and `F` orbit decomposition

The reconstruction's complete effective-orbit traversal marked every domain rank and used the
proved loss invariance to count distinct images only as coverage.  Its exact census is

| `w in S` | `<9/16` | `=9/16` | `>9/16` |
|---:|---:|---:|---:|
| 0 | 65,615,083 | 124,124 | 23,864 |
| 1 | 3,920 | 0 | 0 |

All six cells sum to 65,766,991.  Equality is tested by a separate integer branch and is not put in
either strict bucket.  Therefore the reconstructed
`F={w in X\S:rho_U(w)<9/16}` has exactly 65,615,083 relations in exactly 53,186 effective-`G7`
orbits, matching the candidate.  The reconstruction also reports 53,383 whole-domain orbits; this
is consistent auxiliary information and changes no contract claim.

### 5. Canonical serialized frontier

The reconstructed frontier is byte-for-byte identical to authenticated candidate-archive member
`frontier/safe_zero_sharp_frontier_v5.txt` and to the fresh comparator replay.  All three have
SHA-256 `146707f005df3d598e53d608257cd7b805eceec7f0ed5c0fe4e4953b55b0dff6`.

The artifact has 2,169,344 bytes and 53,190 LF-terminated lines: the contract's exact identifier,
semantics line, and columns line; 53,186 records; and final line
`summary:representatives=53186 relations=65615083`.  Every record has fourteen comma-separated
decimal RGS labels, the exact class count, a reduced dyadic loss, and full distinct-image orbit size.
The records are in strict numeric tuple order, not decimal-string order.  Comparator-only parsing
and recomputation checked every record's RGS/separation validity, nonsharp status, exact reduced
loss, strict `<9/16` threshold, and total orbit-size sum 65,615,083.

## Edge cases, quantified coverage, and safety

The reconstruction does not impose graph connectivity or any uncontracted structural condition.
Its traversal therefore includes disconnected endpoint graphs, repeated class pairs, oppositely
oriented repetitions, and every class count from 2 through 14.  It retains both endpoint polarities,
row zero, both fourth-bit copies, all class assignments, and a separate equality bucket.

Labels through thirteen fit `uint8_t` and the four-bit tuple encoding; endpoint/class masks fit 14
bits; 65,766,991 ranks and all census/orbit counters fit `uint64_t`; a mask loss is at most seven;
loss numerators are at most `7*2^14=114,688`; threshold cross-products are far below 64-bit limits;
and Walsh accumulators use signed 64-bit values.  The observed maximum orbit-size/assignment-count
product is 2,752,512.  No overflow, ordering, polarity, or endpoint edge case changes a decision.

## Mechanism, dependencies, scope, and nonclaims

The accepted brief required reconstruction of exactly the v4 contract with no promoted mathematical
dependency and suggested paired RGS, exact class-subspace loss, and the effective affine action.
The reconstruction uses exactly those three intrinsic mechanisms.  Its direct full-orbit traversal
does not rely on the candidate's auxiliary interface acceleration; this is not a claim bypass, but
an intrinsic enumeration from the contract definitions explicitly permitted by the v4 contract and
brief.  It introduces no alternate lemma, interface premise, or promoted result.

`STATEMENT.md` remains ambient context only.  The reconstruction proves only the seven-frequency
intrinsic classification.  It expressly disclaims the depth-eight transition, terminal completion,
universal `A_4` bound, and `V_2` consequence; its conclusion also incorporates all other contract
exclusions, and it nowhere asserts the selected-one theorem.  Thus all five contract nonclaims—the
depth-eight transition, terminal eight-pair completion, selected-one theorem, universal
`A_4(Pi)<=171/16`, and `V_2` consequence—remain nonclaims.

## Fresh replay evidence

Comparator-only evidence is preserved under
`AUDITS/R-ZEROSHARP-COMP-fixed-plane-classification_v4_comparison_v1_evidence/`.
Its certificate is `comparison_certificate_v1.sha256`, SHA-256
`0be0be80b4dd71f3480e921c81adf66dada7c0b6243ee9bff2ceb9642995adde`.

The authenticated reconstruction source rebuilt without diagnostics and exited zero on a fresh
complete run.  All substantive result fields matched its preserved output, and its frontier matched
the candidate and reconstruction bytes exactly.  The independently authored comparator verifier
also exited zero after the mask/action/sharp/frontier checks detailed above.

No discrepancy remains.  The exact comparison verdict is **PASS**.
