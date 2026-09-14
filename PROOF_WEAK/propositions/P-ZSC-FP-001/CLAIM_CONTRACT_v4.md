# Claim contract — R-ZEROSHARP-COMP intrinsic fixed-plane classification v4

**Status: candidate.** This supersedes candidate v3 for reconstruction and downstream use. V3's
hostile audit passed, but its contract unnecessarily included claims about a large auxiliary
interface file that a proof-blind reconstruction is not permitted to see. V4 removes that
extrinsic object and states only the intrinsic fixed-plane theorem needed by the terminal proof.
No numerical claim about the intrinsic domain, sharp catalog, loss census, orbit frontier, or
serialized frontier is weakened.

## Objects and conventions

Let `X` be the set of tuples `w=(w_0,...,w_13)` of nonnegative integers satisfying

- `w_0=0` and `w_j<=1+max_{i<j}w_i` for every `j>0`;
- labels are thus in restricted-growth first-occurrence order; and
- `w_{2i}!=w_{2i+1}` for `i=0,...,6`.

Write `c(w)=1+max_i w_i`. Frequency `a in {1,...,7}` is its nonzero low-three-bit vector in
`F_2^3`. For `z in F_2^{c(w)}` and `x in F_2^4`, the fourth coordinate of `x` is unused. Row `x`
selects endpoint zero when `a.x=1`, otherwise endpoint one. Define

`L_D(w,z)=min_x sum_{a=1}^7(max(z_{w_{2a-2}},z_{w_{2a-1}})-selected(a,x))`

and `rho_U(w)=2^{-c(w)} sum_z L_D(w,z)`. All sixteen rows, including zero and both fourth-bit
choices, are included.

Let effective `G7` be the 1,344 distinct token permutations

`(a,b) -> (M a, b+a.t)`, with `M in GL(3,2)` and `t in F_2^3`,

followed by RGS relabeling. Vectors are columns in the low-bit-first basis.

Define the sharp catalog `S` from these five ordered class-pair templates:

1. `01,01,23,02,12,13,03`;
2. `01,01,02,03,13,13,03`;
3. `01,01,23,04,14,14,04`;
4. `01,02,03,04,14,24,34`;
5. `01,02,03,04,14,24,45`.

For `q in {0,...,127}`, bit `a-1` swaps the endpoints of edge `a`. Templates 1--3 admit exactly
`parity(q&75)=parity(q&51)=0`; template 4 admits exactly
`parity(q&75)=parity(q&45)=parity(q&30)=0`; template 5 admits exactly
`parity(q&75)=1` and `parity(q&45)=parity(q&30)=0`. Apply every admitted orientation and every
`M in GL(3,2)`, then RGS-canonicalize; `S` is the union.

## Exact intrinsic claim

1. `|X|=65,766,991`. Its complete active-class histogram is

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

2. On all 16,384 endpoint masks, the literal loss table equals the direct cut-disagreement table
   mask by mask. The opposite-polarity table at a mask equals the direct table at its fourteen-bit
   complement. Each table has value histogram `0:10776, 1:5432, 2:168, 3:8`, and their
   unnormalized Walsh transforms obey the induced complement-sign identity at every mask.

3. The five sharp-template image sets are pairwise disjoint and have sizes
   `1,344, 672, 112, 448, 1,344`, totaling 3,920. Every `w in S` has `rho_U(w)=3/16`. Their exact
   effective-`G7` orbit table is:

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

4. The complete intrinsic sharp-membership/loss census is

   | `w in S` | `rho_U<9/16` | `rho_U=9/16` | `rho_U>9/16` |
   |---:|---:|---:|---:|
   | 0 | 65,615,083 | 124,124 | 23,864 |
   | 1 | 3,920 | 0 | 0 |

   In particular,
   `F={w in X\S:rho_U(w)<9/16}` has exactly 65,615,083 words in exactly 53,186 effective-`G7`
   orbits.

5. The canonical artifact for `F` is evidence-archive member
   `frontier/safe_zero_sharp_frontier_v5.txt`. It uses LF newlines. Its first three lines are
   `R_ZEROSHARP_COMP_SAFE_ZERO_SHARP_FRONTIER_V5`, then
   `semantics=one numeric-lexicographic effective-G7 representative of every separated nonsharp fixed-plane relation with exact local loss below 9/16`, then
   `columns:canonical classes loss orbit_size`. Every data record contains fourteen
   comma-separated decimal labels, class count, reduced dyadic loss, and full orbit size, in strict
   numeric tuple order. Its final line is
   `summary:representatives=53186 relations=65615083`, and its SHA-256 is
   `146707f005df3d598e53d608257cd7b805eceec7f0ed5c0fe4e4953b55b0dff6`.

## Exact candidate constituents and verification obligations

Candidate v4 consists of this contract, the v4 candidate proof, and the following reused immutable
evidence objects:

- `R-ZEROSHARP-COMP-fixed-plane-classification_v3_evidence.tar`, 5,068,800 bytes, SHA-256
  `398fc130c784fb9be822184ceef2bf77c61545cf1d7c5e5ef8c8138fbd0c2c63`;
- `R-ZEROSHARP-COMP-fixed-plane-classification_v3_evidence_manifest.json`, SHA-256
  `51549e42b282637563584df1e477e6e94ece958cda8b0abbdddd4d4db5085f24`.

The archive's interface file and interface-membership fields are internal acceleration evidence,
not objects or premises of this contract. A verifier may inspect them when checking the producing
proof, but a blind reconstruction can and should enumerate the intrinsic sets directly from the
definitions above.

A verifier must authenticate all 26 archive members before use. Required outputs are complete
rank/domain and class coverage; both mask-table identities; all template and sharp-orbit counts;
the intrinsic two-by-three census; exact `F` orbit decomposition; the complete frontier bytes and
digest; correct-polarity and threshold checks; integer-width bounds; and source/output/certificate
identities.

All arithmetic is exact. Quantifiers include disconnected endpoint graphs, repeated or oppositely
oriented class pairs, every active-class count 2 through 14, both endpoint polarities, all sixteen
rows, and equality at `9/16` as a separate bucket. Orbit sizes are coverage counts, never objective
weights. Canonical order is numeric tuple order, not decimal string order.

## Dependencies and nonclaims

There is no promoted mathematical dependency. `STATEMENT.md` supplies only the ambient problem
definitions. This candidate proves a seven-frequency intrinsic classification only. It does not
claim the depth-eight transition, terminal eight-pair completion, selected-one theorem, universal
`A_4(Pi)<=171/16` bound, or `V_2` consequence.
