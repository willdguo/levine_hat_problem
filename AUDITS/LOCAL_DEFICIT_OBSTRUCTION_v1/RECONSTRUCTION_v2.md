# Independent reconstruction — LOCAL_DEFICIT_OBSTRUCTION v1, argument v2

Status: **candidate**. This is an independent reconstruction of the fixed claim contract, not a verdict on the unseen candidate proof. The reconstructing agent used only the inputs recorded in `RECONSTRUCTION_INPUT_MANIFEST_v1.md`, authored its own direct enumerator and runner, and executed them only after parent review and registration. No mathematical dependency was promoted or assumed. Same-family reconstruction does not establish the separately reserved independently audited label. Later audit stages and comparison remain root's responsibility; this artifact does not preempt them.

## Exact partition and hypotheses

For a=1,...,15 the ordered class pairs are

`(05,42,12,15,10,15,45,04,01,02,53,43,13,23,05)`.

Thus the thirty distinct tokens are assigned exactly once. Every pair has different entries, proving all separation. Every class 0,...,5 occurs and no other label occurs: at a=1 classes 0 and 5 occur, at a=2 classes 4 and 2 occur, at a=3 class 1 occurs, and at a=11 class 3 occurs. Hence the partition has exactly six nonempty classes. Original class labels are preserved throughout.

Put p(t)=parity of the set bits of t. For integers e=0,...,63 set e_c to bit c of e, using c=0,...,5. These are exactly the 64 assignments to the six independent fair global bits. For x=0,...,15 define the integer

    S_F(e,x) = sum over a in F and b in {0,1}
               e_(c(a,b)) * ((p(a & x)+b) modulo 2).

This is the literal token score from S-0001. Set G(e)=max over all sixteen x of S_{1,...,15}(e,x). For z=1,...,15 let F_z={a in {1,...,15}:p(a & z)=0}, and set M_z(e)=max over all sixteen x of S_{F_z}(e,x). Neither complementary tokens nor correlated local appearances are assigned new random bits.

## Why the local computation is exactly A_3

For nonzero z the map a -> a dot z is a nonzero linear functional on F_2^4, so its kernel H_z has dimension three and exactly seven nonzero frequencies. The dot product on F_2^4 is nondegenerate: a nonzero vector has a coordinate whose dot product with the corresponding coordinate vector is 1. Therefore the annihilator of H_z has dimension one and equals the span of z. Consequently x -> (a -> a dot x on H_z) has kernel {0,z}, rank three, and surjects onto all eight linear functionals on H_z. The sixteen original x rows include every local row exactly twice, with x and x xor z producing the same row. In particular x=0 is retained. Maximizing over these sixteen rows is exactly the required rank-three maximum under any linear identification.

If C_z original classes survive in H_z, each assignment to those classes occurs 2^(6-C_z) times among e=0,...,63. A score is independent of the absent bits. Thus

    A_3(pi|H_z) = (1/64) * sum_(e=0)^63 M_z(e),
    A_4(pi)     = (1/64) * sum_(e=0)^63 G(e).

This uses the original global bits; it asserts no independence between different restrictions. Intersecting each class with the listed frequencies is precisely the prescribed restriction, deleting only empty intersections. The following table explicitly lists every frequency set and the surviving original classes.

| z | Nonzero frequencies in H_z | Surviving original classes | Sum of 64 maxima | A_3 |
|---|---|---|---|---|
| 1 | 2,4,6,8,10,12,14 | 0,1,2,3,4,5 | 320 | 5 |
| 2 | 1,4,5,8,9,12,13 | 0,1,3,4,5 | 316 | 79/16 |
| 3 | 3,4,7,8,11,12,15 | 0,1,2,3,4,5 | 322 | 161/32 |
| 4 | 1,2,3,8,9,10,11 | 0,1,2,3,4,5 | 322 | 161/32 |
| 5 | 2,5,7,8,10,13,15 | 0,1,2,3,4,5 | 322 | 161/32 |
| 6 | 1,6,7,8,9,14,15 | 0,1,2,3,4,5 | 320 | 5 |
| 7 | 3,5,6,8,11,13,14 | 0,1,2,3,4,5 | 322 | 161/32 |
| 8 | 1,2,3,4,5,6,7 | 0,1,2,4,5 | 316 | 79/16 |
| 9 | 2,4,6,9,11,13,15 | 0,1,2,3,4,5 | 320 | 5 |
| 10 | 1,4,5,10,11,14,15 | 0,1,2,3,5 | 316 | 79/16 |
| 11 | 3,4,7,9,10,13,14 | 0,1,2,3,4,5 | 322 | 161/32 |
| 12 | 1,2,3,12,13,14,15 | 0,1,2,3,4,5 | 320 | 5 |
| 13 | 2,5,7,9,11,12,14 | 0,1,2,3,4,5 | 320 | 5 |
| 14 | 1,6,7,10,11,12,13 | 0,1,2,3,4,5 | 322 | 161/32 |
| 15 | 3,5,6,9,10,12,15 | 0,1,2,3,4,5 | 320 | 5 |

## Complete finite calculation

The following table lists every M_z(e) and G(e), in increasing order of e. Column z means the actual H_z, not a relabelled class configuration. Each entry is obtained by the displayed literal sum and a maximum over all sixteen rows. The accompanying `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruction_rows_v2.json` records all sixteen row scores behind every entry, including the zero row, as well as every restricted token triple (a,b,c). The independent source `reconstruct_direct_v2.py` implements the sum directly, without a recurrence, optimization, lookup table, class merging, row omission, or imported mathematical evidence.

| e | M_1 | M_2 | M_3 | M_4 | M_5 | M_6 | M_7 | M_8 | M_9 | M_10 | M_11 | M_12 | M_13 | M_14 | M_15 | G |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | 2 | 3 | 2 | 3 | 4 | 3 | 2 | 2 | 2 | 4 | 2 | 2 | 2 | 2 | 4 | 5 |
| 2 | 2 | 4 | 2 | 2 | 2 | 2 | 3 | 3 | 4 | 2 | 4 | 2 | 2 | 2 | 3 | 5 |
| 3 | 4 | 6 | 4 | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 4 | 2 | 4 | 6 | 10 |
| 4 | 3 | 0 | 1 | 3 | 2 | 1 | 2 | 2 | 1 | 2 | 3 | 3 | 2 | 1 | 2 | 4 |
| 5 | 4 | 3 | 3 | 5 | 5 | 4 | 4 | 3 | 3 | 4 | 4 | 4 | 4 | 2 | 5 | 8 |
| 6 | 5 | 4 | 2 | 4 | 4 | 3 | 5 | 5 | 5 | 4 | 6 | 4 | 4 | 3 | 5 | 9 |
| 7 | 5 | 6 | 4 | 6 | 6 | 5 | 5 | 6 | 6 | 5 | 6 | 5 | 4 | 4 | 6 | 11 |
| 8 | 2 | 2 | 2 | 1 | 1 | 1 | 3 | 0 | 2 | 2 | 2 | 3 | 3 | 3 | 1 | 4 |
| 9 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 2 | 4 | 6 | 4 | 4 | 4 | 4 | 4 | 8 |
| 10 | 4 | 4 | 4 | 3 | 2 | 3 | 5 | 3 | 5 | 3 | 5 | 4 | 4 | 4 | 4 | 8 |
| 11 | 6 | 7 | 6 | 6 | 5 | 6 | 7 | 5 | 6 | 7 | 6 | 6 | 5 | 6 | 7 | 13 |
| 12 | 4 | 2 | 3 | 4 | 3 | 1 | 4 | 2 | 3 | 3 | 4 | 5 | 4 | 4 | 3 | 7 |
| 13 | 5 | 4 | 4 | 5 | 5 | 4 | 5 | 3 | 4 | 6 | 5 | 5 | 5 | 4 | 5 | 9 |
| 14 | 5 | 4 | 4 | 5 | 4 | 3 | 6 | 5 | 6 | 5 | 6 | 5 | 5 | 4 | 5 | 10 |
| 15 | 7 | 7 | 6 | 7 | 6 | 6 | 7 | 6 | 7 | 7 | 6 | 7 | 6 | 6 | 7 | 14 |
| 16 | 3 | 2 | 3 | 2 | 3 | 2 | 1 | 2 | 1 | 0 | 1 | 2 | 3 | 2 | 1 | 4 |
| 17 | 4 | 5 | 4 | 5 | 6 | 5 | 2 | 4 | 3 | 4 | 3 | 4 | 5 | 4 | 5 | 9 |
| 18 | 4 | 6 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 2 | 4 | 4 | 4 | 4 | 4 | 8 |
| 19 | 5 | 6 | 5 | 5 | 6 | 5 | 5 | 5 | 5 | 5 | 5 | 4 | 5 | 4 | 6 | 10 |
| 20 | 5 | 2 | 4 | 4 | 4 | 3 | 3 | 3 | 1 | 2 | 4 | 4 | 4 | 3 | 3 | 7 |
| 21 | 5 | 5 | 5 | 6 | 6 | 5 | 4 | 5 | 3 | 4 | 4 | 5 | 5 | 4 | 6 | 10 |
| 22 | 7 | 6 | 5 | 5 | 6 | 5 | 6 | 6 | 5 | 4 | 7 | 5 | 6 | 5 | 6 | 12 |
| 23 | 7 | 6 | 6 | 6 | 7 | 6 | 6 | 6 | 6 | 5 | 7 | 6 | 6 | 5 | 7 | 13 |
| 24 | 4 | 3 | 4 | 3 | 4 | 3 | 4 | 2 | 3 | 2 | 3 | 4 | 5 | 4 | 1 | 7 |
| 25 | 5 | 6 | 5 | 6 | 7 | 6 | 5 | 4 | 5 | 6 | 5 | 6 | 7 | 6 | 5 | 12 |
| 26 | 5 | 6 | 5 | 4 | 4 | 4 | 5 | 4 | 5 | 3 | 5 | 5 | 5 | 5 | 4 | 9 |
| 27 | 6 | 7 | 6 | 6 | 7 | 6 | 7 | 5 | 6 | 7 | 6 | 6 | 7 | 6 | 7 | 13 |
| 28 | 5 | 3 | 5 | 5 | 4 | 3 | 5 | 3 | 3 | 3 | 4 | 5 | 5 | 4 | 3 | 8 |
| 29 | 5 | 6 | 6 | 7 | 7 | 6 | 6 | 5 | 5 | 6 | 6 | 7 | 7 | 6 | 6 | 13 |
| 30 | 7 | 6 | 6 | 6 | 6 | 5 | 7 | 6 | 6 | 5 | 7 | 5 | 7 | 6 | 6 | 13 |
| 31 | 7 | 7 | 7 | 7 | 7 | 6 | 7 | 6 | 7 | 7 | 7 | 7 | 7 | 6 | 7 | 14 |
| 32 | 2 | 2 | 3 | 2 | 2 | 4 | 2 | 4 | 3 | 3 | 2 | 2 | 2 | 4 | 2 | 5 |
| 33 | 4 | 5 | 5 | 5 | 5 | 6 | 4 | 5 | 5 | 6 | 4 | 2 | 4 | 5 | 5 | 10 |
| 34 | 2 | 5 | 5 | 4 | 4 | 5 | 5 | 6 | 6 | 5 | 5 | 4 | 4 | 5 | 5 | 10 |
| 35 | 4 | 6 | 5 | 5 | 6 | 6 | 5 | 6 | 6 | 6 | 6 | 4 | 4 | 6 | 6 | 11 |
| 36 | 4 | 2 | 4 | 4 | 4 | 4 | 4 | 6 | 4 | 4 | 4 | 4 | 4 | 4 | 4 | 8 |
| 37 | 6 | 5 | 6 | 7 | 6 | 7 | 6 | 7 | 6 | 7 | 6 | 5 | 6 | 5 | 6 | 13 |
| 38 | 5 | 5 | 5 | 5 | 4 | 5 | 5 | 6 | 6 | 5 | 6 | 5 | 4 | 5 | 5 | 10 |
| 39 | 6 | 6 | 6 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 6 | 6 | 6 | 6 | 14 |
| 40 | 4 | 4 | 5 | 2 | 3 | 5 | 4 | 4 | 5 | 5 | 4 | 5 | 4 | 6 | 3 | 9 |
| 41 | 4 | 5 | 5 | 5 | 5 | 6 | 5 | 5 | 5 | 6 | 4 | 5 | 5 | 6 | 5 | 10 |
| 42 | 4 | 5 | 5 | 4 | 4 | 6 | 6 | 6 | 6 | 6 | 6 | 5 | 5 | 6 | 5 | 11 |
| 43 | 6 | 7 | 7 | 6 | 6 | 7 | 7 | 6 | 6 | 7 | 7 | 6 | 6 | 7 | 7 | 14 |
| 44 | 6 | 4 | 6 | 5 | 5 | 5 | 5 | 6 | 6 | 6 | 6 | 7 | 5 | 7 | 5 | 12 |
| 45 | 6 | 5 | 6 | 7 | 6 | 7 | 6 | 7 | 6 | 7 | 6 | 7 | 6 | 7 | 6 | 13 |
| 46 | 6 | 5 | 6 | 6 | 5 | 6 | 6 | 6 | 7 | 6 | 7 | 7 | 6 | 7 | 6 | 13 |
| 47 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 15 |
| 48 | 4 | 3 | 5 | 4 | 4 | 5 | 3 | 4 | 4 | 3 | 2 | 4 | 4 | 5 | 3 | 8 |
| 49 | 5 | 6 | 6 | 5 | 6 | 6 | 4 | 5 | 5 | 6 | 4 | 4 | 5 | 6 | 6 | 11 |
| 50 | 5 | 7 | 7 | 6 | 6 | 6 | 6 | 7 | 7 | 5 | 5 | 6 | 6 | 6 | 6 | 13 |
| 51 | 6 | 7 | 7 | 7 | 7 | 6 | 6 | 7 | 7 | 6 | 6 | 6 | 6 | 7 | 7 | 14 |
| 52 | 5 | 3 | 5 | 5 | 5 | 5 | 4 | 6 | 4 | 4 | 4 | 5 | 5 | 5 | 4 | 9 |
| 53 | 7 | 6 | 7 | 7 | 6 | 7 | 6 | 7 | 6 | 7 | 6 | 6 | 7 | 6 | 7 | 14 |
| 54 | 7 | 7 | 7 | 6 | 6 | 6 | 6 | 7 | 7 | 5 | 7 | 6 | 6 | 6 | 6 | 13 |
| 55 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 15 |
| 56 | 5 | 5 | 6 | 4 | 4 | 6 | 5 | 4 | 5 | 5 | 4 | 5 | 5 | 6 | 3 | 10 |
| 57 | 6 | 6 | 6 | 6 | 7 | 7 | 6 | 5 | 6 | 6 | 5 | 6 | 7 | 7 | 6 | 13 |
| 58 | 6 | 7 | 7 | 6 | 6 | 7 | 7 | 7 | 7 | 6 | 6 | 7 | 7 | 6 | 6 | 14 |
| 59 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 15 |
| 60 | 7 | 5 | 7 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 6 | 7 | 5 | 7 | 5 | 13 |
| 61 | 7 | 6 | 7 | 7 | 7 | 7 | 7 | 7 | 6 | 7 | 6 | 7 | 7 | 7 | 7 | 14 |
| 62 | 7 | 7 | 7 | 7 | 6 | 7 | 7 | 7 | 7 | 6 | 7 | 7 | 7 | 7 | 6 | 14 |
| 63 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 15 |
| Sum | 320 | 316 | 322 | 322 | 322 | 320 | 322 | 316 | 320 | 316 | 322 | 320 | 320 | 322 | 320 | 670 |

For completeness the entire numerical algorithm is: for every e from 0 through 63, for every x from 0 through 15, and for every allowed a and both b values, add bit c(a,b) of e exactly when (p(a & x)+b) modulo 2 is 1; then take the largest of the sixteen sums. The frequency condition p(a & z)=0 is applied only in the local columns. This fully specifies each row score by at most thirty additions and each table entry by the maximum of sixteen row scores; it covers all finite states without a symmetry reduction. The last line is the sum of the 64 entries in each column.

## Rational consequences and exact scope

Dividing the fifteen local column sums by 64 gives exactly

    (5,79/16,161/32,161/32,161/32,5,161/32,
     79/16,5,79/16,161/32,5,5,161/32,5).

There are six entries 5=160/32, three entries 79/16=158/32, and six entries 161/32. Each differs from 81/16=162/32. The stipulated definition of sharpness therefore proves that all fifteen actual restrictions are nonsharp, without any use of the sharp catalog or of a rank-three gap theorem.

The local sum is

    6*(160/32) + 3*(158/32) + 6*(161/32)
      = 2400/32 = 75 = 2397/32 + 3/32.

Equivalently, its total deficit from 161/32 is

    15*(161/32) - 75 = 15/32 = 9/16 - 3/32.

Thus this all-separated none-sharp partition contradicts the stated universal auxiliary local-sum upper bound 2397/32 (and its equivalent deficit lower bound 9/16). This conclusion concerns that auxiliary assertion alone.

The global column sums to 670, so

    A_4(pi) = 670/64 = 335/32 = 171/16 - 7/32.

Its global score is strictly below the S-0001 threshold. Consequently this partition is not a counterexample to S-0001. No assertion is made about minimality of six classes, maximality of the local sum, uniqueness, classification of partitions, closure of a route, or a global upper bound for other partitions.

## Reproduction and provenance

The independent source, runner and pre-execution plan are `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruct_direct_v2.py`, `run_reconstruct_v2.py`, and `RUN_PLAN_v2.md`. The runner saves `reconstruction_run_v2.log` and `reconstruction_execution_v2.json`; its receipt binds source and plan hashes, timing, timeout and exit status. Version 1 source, runner and plan were preserved without execution; version 2 changes only the authoritative status to candidate and uses distinct evidence output names, following an administrative parent review. The mathematical enumeration is unchanged. The proof is based on the complete finite computation and the elementary domain and averaging arguments above. The candidate proof and its evidence remain unseen. No cross-family review is claimed.
