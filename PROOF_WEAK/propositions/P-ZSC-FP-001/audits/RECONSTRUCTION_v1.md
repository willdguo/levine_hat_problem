# Independent reconstruction — R-ZEROSHARP-COMP fixed-plane classification v4

## Scope, manifest, and dependency statement

This is a proof-blind reconstruction of exactly the intrinsic v4 contract.  Before reading, I
authenticated the only three permitted inputs:

| input | SHA-256 |
|---|---|
| `STATEMENT.md` | `003661cd7388c94f24d147cd5a99529a3ba0f87212bb331dec77c74d7678b5b7` |
| `CANDIDATES/R-ZEROSHARP-COMP-fixed-plane-classification_v4_contract.md` | `a158e0c2f67ef18cbffdff7b60b2601af815472b9df6328b456b2156aa352c1b` |
| `CANDIDATES/R-ZEROSHARP-COMP-fixed-plane-classification_v4_reconstruction_brief_v1.md` | `038d8e39f11b4a5ab2a3b86ad0d2a604848258ba3e1b97444a2047ac1abd7b68` |

No candidate proof, earlier audit, archive, interface file, ledger, route, PDF, transcript, or other
mathematical source was inspected.  There is no promoted mathematical dependency.  `STATEMENT.md`
provides ambient definitions only.  The argument below proves the seven-frequency intrinsic claim;
it does not assert a depth-eight transition, terminal completion, the universal `A_4` bound, or the
`V_2` consequence.

The exhaustive checker is `reconstruct_v1.cpp` in the adjacent evidence directory.  Its versioned
runtime/memory plan preceded all substantive computation.  All decisions in the checker are integer
decisions; there is no floating-point mathematical comparison.

## 1. Intrinsic domain and its exact rank

For a partial RGS whose next position is `p` and whose current maximum label is `m`, let
`D(p,m)` be the number of valid completions through position 13.  Put `D(14,m)=1`.  At an even
position `p>0`, all `m+1` existing labels and the one new label are allowed, so

`D(p,m)=(m+1)D(p+1,m)+D(p+1,m+1)`.

At an odd position, the label at `p-1` is forbidden.  Exactly `m` existing labels and the new label
remain, so

`D(p,m)=mD(p+1,m)+D(p+1,m+1)`.

The domain cardinality is therefore `D(1,0)`.  Iterating candidates in increasing label order gives
at the same time a bijective numeric-lexicographic rank: before choosing a label, add the completion
counts for every smaller allowed label.  The checker evaluates this recurrence, enumerates every
leaf, ranks every transformed orbit member, and uses a 65,766,991-bit coverage vector.  It obtains

`D(1,0) = enumerated leaves = marked ranks = 65,766,991`.

RGS first occurrence guarantees that every label `0,...,c-1` is active; no empty class is hidden.
Tallying the exhaustive leaves by `1+max(w)` gives:

| `c(w)` | words |
|---:|---:|
| 2 | 64 |
| 3 | 46,592 |
| 4 | 1,446,368 |
| 5 | 9,196,992 |
| 6 | 20,447,056 |
| 7 | 20,453,376 |
| 8 | 10,564,304 |
| 9 | 3,047,520 |
| 10 | 511,392 |
| 11 | 50,400 |
| 12 | 2,842 |
| 13 | 84 |
| 14 | 1 |

Their sum is 65,766,991.  This also proves complete class-count coverage from 2 through 14.

## 2. The two mask identities and exact loss evaluation

Write an endpoint mask as bits `(z_{a,0},z_{a,1})`, `a=1,...,7`.  For a row with low three bits
`x`, put `y_a=a dot x`.  The literal row loss on edge `a` is

`(z_{a,0} OR z_{a,1}) - (y_a ? z_{a,0} : z_{a,1})`.

If the two endpoint bits agree this is zero.  If they differ, set `t_a=1-z_{a,1}`.  Direct
inspection of the two possible oriented cuts shows that the same summand is the disagreement
indicator `[y_a != t_a]`.  Minimizing both expressions over all eight low-three-bit rows proves the
literal/direct identity.  The unused fourth coordinate duplicates each row, so this is exactly the
minimum over all sixteen required rows, including zero.

For opposite endpoint polarity the selected endpoint is reversed.  On agreeing bits the summand is
again zero; on a cut, reversing the selection at mask `z` is the same disagreement as ordinary
selection at the bitwise fourteen-bit complement `~z`.  Hence

`loss_opp(z)=loss_direct((~z) & (2^14-1))`.

The checker constructs the three tables from these separate formulas and verifies both equalities
at every one of the 16,384 masks.  Both tables have histogram

`0:10776, 1:5432, 2:168, 3:8`.

For the unnormalized Walsh transform
`W_f(s)=sum_z (-1)^(s dot z) f(z)`, substituting `u=~z` in the complement equality yields

`W_opp(s)=(-1)^popcount(s) W_direct(s)`.

An exact in-place integer Walsh transform verifies this induced identity at all 16,384 frequency
masks.  The largest observed absolute coefficient is 5,792 (the elementary bound used by the
implementation is 16,384 times 7, namely 114,688).

For a relation `w` with `c` classes and a class assignment `z in F_2^c`, the checker expands `z` to
the fourteen endpoint bits prescribed by `w` and looks up the direct table.  Thus it computes the
integer

`N(w)=sum_{z in F_2^c} loss_direct(expand_w(z))`,

and exactly `rho_U(w)=N(w)/2^c`.  Reduction cancels powers of two only.  The three census branches
use the integer comparisons `16N < 9*2^c`, equality, and `>`.

## 3. Effective affine group, sharp catalog, and sharp orbits

An invertible low-bit-first `3 x 3` binary matrix is determined by three linearly independent
column images.  There are `7*6*4=168` choices.  Combining each with the eight translations gives
1,344 token permutations.  The checker constructs every map

`(a,b) -> (Ma,b+a dot t)`,

checks all 1,344 permutations are distinct, applies them to endpoint positions, and then performs
RGS relabeling.

For each of the five contract templates, it exhausts all 128 orientation masks, admits a mask by
the stated parity equations, applies all 168 matrices, and canonicalizes.  The five resulting sets
are pairwise disjoint and have exact sizes

`1,344, 672, 112, 448, 1,344`,

so their union `S` has 3,920 relations.  Direct exact loss evaluation proves `16N=3*2^c` for every
member, hence `rho_U=3/16` throughout `S`.

Decomposing `S` under all 1,344 effective transformations gives exactly these eight orbits:

| numeric canonical representative | classes | orbit size |
|---|---:|---:|
| `0,1,0,1,0,2,0,3,1,3,1,3,0,3` | 4 | 336 |
| `0,1,0,1,2,0,0,3,1,3,1,3,0,3` | 4 | 336 |
| `0,1,0,1,2,3,0,2,1,2,1,3,0,3` | 4 | 1,344 |
| `0,1,0,1,2,3,0,4,1,4,1,4,0,4` | 5 | 112 |
| `0,1,0,2,0,3,0,4,1,4,2,4,3,4` | 5 | 224 |
| `0,1,0,2,0,3,0,4,1,4,2,4,5,4` | 6 | 672 |
| `0,1,0,2,1,2,0,3,1,3,4,0,4,1` | 5 | 224 |
| `0,1,0,2,1,2,0,3,1,3,4,0,5,1` | 6 | 672 |

The sizes sum to 3,920, and the program separately checks that every group image remains in `S`.

## 4. Complete six-cell census and orbit decomposition

The affine action preserves loss.  Indeed, after `a` is replaced by `Ma` and endpoint `b` by
`b+a dot t`, the invertible row change `x' = M^{-T}(x+t)` bijects the eight low-bit row patterns and
matches the endpoint swap.  Class-bit assignments are unaffected except for canonical renaming.
Consequently both sharp membership and the exact loss bucket can be counted orbitwise.

The numeric-lexicographic domain traversal encounters the least tuple of each not-yet-covered orbit.
For it, the checker generates all 1,344 images, removes duplicates, verifies the starting tuple is
the minimum, ranks every image by the recurrence in section 1, and marks it.  Orbits are equivalence
classes of a genuine explicitly enumerated group, so distinct traversals cannot overlap.  At the end
all 65,766,991 ranks are marked.  This proves completeness even when an orbit has a nontrivial
stabilizer; its weight is the number of distinct images, never an objective weight.

Exact evaluation of one representative and multiplication only for coverage gives the complete
census:

| `w in S` | `rho_U<9/16` | `rho_U=9/16` | `rho_U>9/16` |
|---:|---:|---:|---:|
| 0 | 65,615,083 | 124,124 | 23,864 |
| 1 | 3,920 | 0 | 0 |

The six cells sum to 65,766,991.  In particular,

`F={w in X\S : rho_U(w)<9/16}`

contains exactly 65,615,083 relations.  Its exhaustive orbit traversal contains exactly 53,186
effective-`G7` orbits.  (The whole domain contains 53,383 such orbits.)

## 5. Canonical serialized frontier

For every orbit of `F`, the checker emits its least numeric tuple.  Records are already in strict
numeric tuple order because the domain traversal is numeric-lexicographic.  A record has the exact
form

`w_0,w_1,...,w_13 classes reduced_dyadic_loss orbit_size`.

The file uses LF after every line, including the final summary.  Its first three lines are exactly

```text
R_ZEROSHARP_COMP_SAFE_ZERO_SHARP_FRONTIER_V5
semantics=one numeric-lexicographic effective-G7 representative of every separated nonsharp fixed-plane relation with exact local loss below 9/16
columns:canonical classes loss orbit_size
```

Its final line is exactly

```text
summary:representatives=53186 relations=65615083
```

The generated canonical file has SHA-256

`146707f005df3d598e53d608257cd7b805eceec7f0ed5c0fe4e4953b55b0dff6`,

exactly the contract digest.  It contains 53,190 lines and 2,169,344 bytes.  Two successful
exhaustive outputs were compared byte-for-byte and are identical.

## 6. Edge cases and arithmetic safety

The enumeration imposes only RGS order and inequality within each of the seven endpoint pairs.
Therefore it includes disconnected endpoint graphs, repeated class pairs, oppositely oriented
repetitions, and every active class count 2 through 14.  Endpoint complementarity is never collapsed.
The table checks both polarities; the row minimization includes row zero and both copies from the
unused fourth bit.  Equality at `9/16` has its own exact branch.  Classes that do not occur cannot
arise in an RGS, while every occurring label is represented in the class assignment average.

Domain, census, histogram, and orbit counters are unsigned 64-bit.  The domain is below `2^26`.
Walsh values are accumulated in signed 64-bit.  Endpoint and class masks have at most 14 bits.
The largest recorded product of a distinct orbit size with its assignment count is 2,752,512, far
below `2^63`.  No overflow-prone or floating-point threshold operation occurs.

## Conclusion

The reconstruction establishes all five numbered assertions of the v4 intrinsic contract: the
complete domain and class histogram; both pointwise mask identities, both histograms, and the Walsh
identity; the disjoint sharp catalog, sharp loss, and eight sharp orbits; the complete six-cell
census and exact `F` orbit count; and the canonical frontier's full serialization and digest.  It
uses no promoted mathematical dependency and makes none of the contract's expressly excluded
downstream claims.
