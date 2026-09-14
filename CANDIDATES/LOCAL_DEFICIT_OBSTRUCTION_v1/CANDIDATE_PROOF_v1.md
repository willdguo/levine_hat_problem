# An exact counterexample to the2397/32 local-score auxiliary bound

Version1, immutable after freezing. Status: **self-audited candidate**. This proof concerns one explicit partition; it does not refute the original171/16 global bound.

## 1. Original score and fixed partition

Identify integers0,...,15 with their four low-bit-first binary coordinates. Write `ell_a(x)=parity(a&x)`. The thirty tokens are `(a,b)` for1<=a<=15 and b in{0,1}, with original affine values `L_(a,0)(x)=ell_a(x)` and `L_(a,1)(x)=1-ell_a(x)`. All sixteen rows, including zero, are included.

Define the six-class partition pi by the following complete ordered endpoint table. Equal class labels in different rows denote one shared original class.

| a | c(a,0) | c(a,1) |
|---:|---:|---:|
| 1 | 0 | 5 |
| 2 | 4 | 2 |
| 3 | 1 | 2 |
| 4 | 1 | 5 |
| 5 | 1 | 0 |
| 6 | 1 | 5 |
| 7 | 4 | 5 |
| 8 | 0 | 4 |
| 9 | 0 | 1 |
| 10 | 0 | 2 |
| 11 | 5 | 3 |
| 12 | 4 | 3 |
| 13 | 1 | 3 |
| 14 | 2 | 3 |
| 15 | 0 | 5 |

Every one of0,...,5 occurs, so all six classes are nonempty. Each row has distinct entries, so every complementary pair is separated. The table assigns exactly one class to every labelled token, so it defines a valid global set partition without any gluing assumption.

For each assignment m in{0,...,63}, let `e_c(m)=floor(m/2^c) mod2`. These64 equally likely assignments are exactly the six independent fair original class bits. For any frequency subset F define

`S_F(m,x)=sum_(a in F) [e_(c(a,0))(m)*ell_a(x)+e_(c(a,1))(m)*(1-ell_a(x))]`,

`M_F(m)=max_(0<=x<16) S_F(m,x)`.

With G={1,...,15}, the original global definition gives

`A4(pi)=(1/64) sum_(m=0,...,63) M_G(m)`.

## 2. Actual rank-three restrictions and their row domains

For z=1,...,15 let `F_z={a in G:parity(a&z)=0}`. These are the following fifteen frequency sets:

| z | F_z |
|---:|---|
| 1 | 2,4,6,8,10,12,14 |
| 2 | 1,4,5,8,9,12,13 |
| 3 | 3,4,7,8,11,12,15 |
| 4 | 1,2,3,8,9,10,11 |
| 5 | 2,5,7,8,10,13,15 |
| 6 | 1,6,7,8,9,14,15 |
| 7 | 3,5,6,8,11,13,14 |
| 8 | 1,2,3,4,5,6,7 |
| 9 | 2,4,6,9,11,13,15 |
| 10 | 1,4,5,10,11,14,15 |
| 11 | 3,4,7,9,10,13,14 |
| 12 | 1,2,3,12,13,14,15 |
| 13 | 2,5,7,9,11,12,14 |
| 14 | 1,6,7,10,11,12,13 |
| 15 | 3,5,6,9,10,12,15 |

The standard dot product on F2^4 is nondegenerate. The annihilator of the three-dimensional subspace H_z=z-perp is span{z}. Hence the map from x in F2^4 to the functional `(a -> a dot x)` on H_z has kernel{0,z} and image all eight functionals on H_z. It follows that maximizing the restricted original token score over all sixteen x gives exactly the rank-three maximum under any linear identification of H_z with F2^3; each of its eight rows occurs twice.

Restriction retains the original class identities. Its class count is five for z=2,8,10, whose absent classes are respectively2,3,4, and six on every other plane. If a class is absent, its fair bit never enters the restricted score, and summing over it simply doubles each assignment of the surviving bits. Thus in every case the literal local definition is

`A3(pi|H_z)=(1/64) sum_(m=0,...,63) M_(F_z)(m)`.

No independence between different local restrictions is asserted or used. Because every local relation is induced from the one endpoint table, the actual relations on every shared six-token overlap agree automatically.

## 3. Exact recurrence for every entry of the finite certificate

The following recurrence and the two preceding explicit tables determine every certificate entry using only integer additions and comparisons. For each F, c in{0,...,5}, and x in{0,...,15}, form the original class weight

`w_(F,c)(x)=sum_(a in F) [1_(c(a,0)=c)*ell_a(x)+1_(c(a,1)=c)*(1-ell_a(x))]`.

Initialize `S_F(0,x)=0` for all sixteen x. For m>0, let i be its least set-bit position and let r=m-2^i. Then

`S_F(m,x)=S_F(r,x)+w_(F,i)(x)`.

This recurrence holds because e_i changes from0 to1 while every other original class bit remains unchanged. Since r<m, induction computes each row score for all64 states exactly once. Take the maximum of the sixteen resulting integers to obtain M_F(m). There are sixteen choices of F in the certificate: the fifteen explicit F_z and G. Thus the entire calculation has64 states per domain and all sixteen rows per state; no pruning, symmetry quotient, floating-point arithmetic, random choice or external classification enters the certificate.

For example, m=0 selects no class and yields the all-zero first row. For m=63 every class is selected; each complementary frequency pair contributes exactly1 at every x. This yields7 in each local column and15 in the global column, as in the last state below. These two checks also fix the assignment and endpoint conventions of the table.

## 4. Complete64-state maximum table

Each row below uses the same original global assignment m, with bit c controlling class c. Column z is M_(F_z)(m). The last column is M_G(m). Every value is an integer maximum over all sixteen rows as given by the recurrence.

| m | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | Global |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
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

## 5. Exact score consequences

Divide each column sum by64, as established from the original score in Sections1–2. In order z=1,...,15 this gives

`(5,79/16,161/32,161/32,161/32,5,161/32,79/16,5,79/16,161/32,5,5,161/32,5)`.

On denominator64 the sharp score81/16 has numerator324. Each of the fifteen local column sums is320,316 or322, never324. Therefore every restriction is nonsharp. Their exact sum is

`[6*322+6*320+3*316]/64=4800/64=75`.

Because `75-2397/32=3/32>0`, this one all-separated none-sharp partition refutes the claimed universal auxiliary bound. Its total deficit relative to161/32 is

`15*(161/32)-75=15/32`,

which is smaller than9/16 by3/32.

The global column gives

`A4(pi)=670/64=335/32`.

Since `171/16-335/32=7/32>0`, the witness satisfies the proposed original global bound. Nothing here refutes S-0001.

## 6. Evidence boundary and status

The proof is the explicit original partition, rank-three restriction argument, exact recurrence and complete finite table above. It has no W5-orbit, local-classification, numerical-gap or unpromoted auxiliary-lemma dependency. The bit-complement range identity in the earlier certificate is optional corroboration and is not a premise of this proof.

The package also retains byte-identical copies of the individually registered original certificate source, its execution plan, the full JSON payload with every maximum and range, the standalone64-state table, the execution record and the log. Their exact bytes are bound in ARTIFACTS_SHA256_v1.txt. These preserved records document the existing calculation; no search or mathematical program was run again to assemble this candidate.

All claims remain self-audited. A later independent verifier must reconstruct the exact finite values and check the fixed contract without treating this author's execution record as an independent proof endorsement. No minimum class count, maximal local sum, classification of global partitions, original-target refutation or promotion is asserted.
