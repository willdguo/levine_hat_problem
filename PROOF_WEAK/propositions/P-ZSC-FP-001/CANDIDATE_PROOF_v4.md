# Candidate proof — R-ZEROSHARP-COMP intrinsic fixed-plane classification v4

**Status: candidate.** The exact statement and object identities are in
`R-ZEROSHARP-COMP-fixed-plane-classification_v4_contract.md`. Candidate v3's auxiliary-interface
claims are deliberately absent; only the intrinsic theorem used downstream is proved here.

## Complete domain and exact loss

The first separated RGS pair is forced to `(0,1)`. From a prefix with `k` active classes the next
ordered separated pair has `k(k-1)` old/old choices, `2k` one-new choices, and one two-new choice.
Consequently

`D(r,k)=k(k-1)D(r-1,k)+2kD(r-1,k+1)+D(r-1,k+2)`, with `D(0,k)=1`.

Six remaining pairs give `D(6,2)=65,766,991` and the contract's full class histogram. The C++
source's lexicographic rank sums these exact descendant blocks; inverse rank subtracts them in the
same ordered-pair order. Its complete recursive traversal requires generated rank to equal the
sequential counter and independently reconciles the class histogram. Thus every `w in X` is
visited exactly once.

For a fourteen-bit endpoint mask `e`, a differing edge incurs literal loss exactly when
`(a.x)!=e_{a,0}`. Hence

`ell_D(e)=min_x sum_a [e_{a,0}!=e_{a,1}] [(a.x)!=e_{a,0}]`.

The source constructs the literal and cut-disagreement sides independently for all 16,384 masks,
constructs the opposite-polarity table with `e_{a,1}` in the final predicate, and checks the
complement identity. Their value histogram is `0:10776, 1:5432, 2:168, 3:8`.

For a relation `w`, its class-constant masks form a linear space `V_w` of dimension `c(w)`, so

`rho_U(w)=2^{-c(w)} sum_{e in V_w} ell_D(e)`.

An independent exact route uses the unnormalized Walsh transform
`hat ell(y)=sum_e(-1)^(e.y)ell_D(e)` and character orthogonality:

`rho_U(w)=2^{-14} sum_{y in V_w^perp} hat ell(y)`.

The implementation enumerates the smaller of the primal class space and the dual within-class
even-pair space, checks both routes on all sharp words, every generated nonsharp orbit
representative outside its acceleration set, and 1,024 deterministic ranks, and compares
`16*numerator` with `9*denominator` in unsigned 128-bit arithmetic. Equality is never placed in a
strict bucket.

## Effective action and sharp catalog

The 168 ordered bases of `F_2^3` and eight translations give 1,344 effective token actions. An
alternate construction from 21,504 four-dimensional actions gives the same set with kernel size
sixteen. Under `(a,b)->(Ma,b+a.t)`, the corresponding bijection of rows proves pointwise loss
invariance; the implementation additionally checks every effective action on every endpoint mask.

Literal generation of every admitted orientation and all 168 frequency maps gives five disjoint
template images of sizes `1344,672,112,448,1344`. Their union bitset has 3,920 members. Both exact
loss routes give `3/16` on each member. Complete effective-action expansion gives the eight
canonical representatives and orbit sizes in the contract, summing to 3,920.

## Intrinsic full-domain census

The decisive traversal is the complete rank-checked traversal of all 65,766,991 words. The program
uses a finite interface union only as an acceleration set. It does not trust that file's historical
omission sentence: it authenticates and parses the full bytes, expands every record under all
1,344 actions, rejects overlapping orbits, recomputes each representative's exact strict loss, and
proves loss invariance. It separately evaluates every sharp word. Every domain word outside those
two explicitly verified bitsets is evaluated by the exact primal-or-dual formula above.

The resulting four-way internal membership census, when summed over the auxiliary interface
coordinate, gives the intrinsic table

| `w in S` | `<9/16` | `=9/16` | `>9/16` |
|---:|---:|---:|---:|
| 0 | 65,615,083 | 124,124 | 23,864 |
| 1 | 3,920 | 0 | 0 |

whose six cells sum to `|X|`. Thus the intrinsic set `F` has exactly 65,615,083 words. No statement
about the auxiliary interface is needed for this conclusion.

For orbit completeness, every strict nonsharp member outside the acceleration union is decomposed
under all 1,344 actions; each image is required to stay strict, nonsharp, and outside that union,
each seed must be the numeric canonical minimum, and a complete bitset assignment reconciles all
members. Combining those disjoint orbits with the already expanded strict nonsharp acceleration
orbits yields 53,186 distinct canonical effective-`G7` orbits. A final complete-domain rescan proves
that no member of `F` is outside the combined orbit union. Orbit sizes sum to 65,615,083 and are not
used as loss weights.

## Canonical frontier and implementation safety

The frontier emitter authenticates the complete census reconciliation and both disjoint orbit
sources, parses each RGS and rational field strictly, removes precisely the sharp acceleration
orbits, rejects duplicates, sorts fourteen-integer tuples numerically, writes all 53,186 intrinsic
`F` representatives, and checks the 65,615,083 orbit-size sum. The complete archived bytes have
the contract's schema and SHA-256
`146707f005df3d598e53d608257cd7b805eceec7f0ed5c0fe4e4953b55b0dff6`.

The separately authored Python reconciliation does not import or execute the C++ source. It
rebuilds the RGS recurrence and histogram, all 168 linear maps and eight translations, the five
template images and eight sharp orbits, both full mask-loss tables, every sharp loss, numeric
ordering, and every intrinsic census/frontier arithmetic identity. It returns `PASS`.

All implementation ranges are explicit: labels at most thirteen fit `uint8_t`; token masks fit
`uint16_t`; ranks and all census counters fit `uint64_t`; a mask loss at most seven fits `uint8_t`;
each Walsh coefficient has absolute value at most `7*2^14=114,688`, and any dual sum has at most
`2^12` terms, so signed 64-bit arithmetic has wide margin; primal numerators are at most 114,688
with denominator at most `2^14`; and rational products use unsigned 128-bit arithmetic. Every
bitset access is bounds-checked. Numeric tuples, not their decimal strings, define all ordering.

## Evidence identity and reproducibility

The constituent deterministic archive contains 26 members with hashes and byte counts in the
constituent JSON manifest. It includes the full interface bytes used only for acceleration, C++
and independently authored Python sources, run records, complete census output/certificate,
complete orbit additions, preserved failed decimal-string reconciliation, passing numeric repair,
and the complete intrinsic frontier.

The archived C++ source has SHA-256
`efdb5534f140f04baa10357a244cf76396790ae63556b91b05e85a4c8899b691`. Compiling it with
`clang++ -std=c++20 -O3 -Wall -Wextra -pedantic` and running it on the archived acceleration input
reproduces the census output byte-for-byte at SHA-256
`ef227b65dbd75c60a9e52d25ad2bdb610dcf631fe92b6e6201202aa4ae32a323` and orbit additions at
SHA-256 `5dd950890a167696291fce4ddf521250ed416abbe6e42b365565e2822f3f5025`.
The certificate's mathematical fields reproduce exactly; only its final elapsed-time and peak-RSS
fields vary by machine. The independent reconciliation output is `PASS` at SHA-256
`c234c7cc46d2b830aee455204a5866543acaa98af8094875b65a78f9839c8476`.

These finite arguments establish exactly the intrinsic fixed-plane contract and no terminal or
universal conclusion.
