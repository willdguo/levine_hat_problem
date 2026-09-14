# CUT-ENVELOPE-OBSTRUCTION-001: independent reconstruction v1

Status: candidate; complete proof-blind reconstruction, not promotion or an independent-family audit. This file is the first final reconstruction and is not to be revised in place.

## Actual inputs and independence record

The only mathematical inputs read were these three authorized files:

| Input | SHA-256 |
| --- | --- |
| `STATEMENT.md`, beginning at its S-0001 heading | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/CUT_ENVELOPE_OBSTRUCTION_v1/CLAIM_CONTRACT_v1.md` | `9f98df4934480512ce513075de838cf2fa75e01adc19da2b3751f8c9ab8de1ab` |
| `CANDIDATES/CUT_ENVELOPE_OBSTRUCTION_v1/PREAUDIT_BRIEF_v1.md` | `9736ac50b193d0b3ac417883457eed56f69dd2fdf6699f06ab5ded0b873d91ef` |

The task delegation supplied the reading restrictions and requested outputs, but no additional mathematical argument. No candidate proof, prior audit, registry, route or search material, source archive, other conversation, or external source was read. No subagent was used. All mathematical calculations below were derived by hand; tools performed only file/text/directory handling and hashing. The initial input record was saved before derivation as `RECONSTRUCTION_INPUTS_v1.md`, and an early partial argument as `RECONSTRUCTION_WORKING_v1.md`, both in this directory. No mathematical input was acquired after that record.

Dependencies are only the exact S-0001 objects and its literal sharp catalog, plus elementary parity and counting arguments proved below. In particular, no rank-three estimate, actual A4 computation, target theorem, or separately promoted proposition is used. The needed catalog invariance and two necessary signatures are proved here.

## Claim reconstructed

Take the ordered endpoint classes at the fifteen frequencies to be

    10,02,12,03,13,23,01,23,10,02,21,03,31,23,01.

This specifies a valid four-class all-separated partition. Every one of its fifteen rank-three restrictions is nonsharp. With the original four independent fair class bits and the contract's cut set D_e,

    E R(D_e) = 13/2 > 51/8.

Only the auxiliary cut-envelope assertion is thereby disproved; no assertion about an original-score violation or the target bound is made.

## 1. Exact partition and useful form of its edges

An ordered pair ij at a means that token (a,0) is in class i and token (a,1) is in class j. The following lists every token by its class and second coordinate:

| Class | Frequencies a with (a,0) in the class | Frequencies a with (a,1) in the class | Size |
| --- | --- | --- | --- |
| 0 | 2,4,7,10,12,15 | 1,9 | 8 |
| 1 | 1,3,5,9 | 7,11,13,15 | 8 |
| 2 | 6,8,11,14 | 2,3,10 | 7 |
| 3 | 13 | 4,5,6,8,12,14 | 7 |

In each of the two frequency columns, every frequency 1 through 15 occurs exactly once. Thus each of the thirty labelled tokens has exactly one class, with no omission or overlap. All four sizes are positive. At every frequency the two displayed endpoint labels differ, so the partition is all separated.

Use binary frequency labels and write a=(t,h), meaning a=t+8h with t in F_2^3 and h in F_2. Frequency zero is excluded. Regard the ordered endpoints as an arrow from the class of (a,0) to the class of (a,1). The complete useful grouping is

| t | Arrow at t | Arrow at t+8 |
| --- | --- | --- |
| 1 | 1 to 0 | 1 to 0 |
| 2 | 0 to 2 | 0 to 2 |
| 3 | 1 to 2 | 2 to 1 |
| 4 | 0 to 3 | 0 to 3 |
| 5 | 1 to 3 | 3 to 1 |
| 6 | 2 to 3 | 2 to 3 |
| 7 | 0 to 1 | 0 to 1 |

The remaining frequency 8 has arrow 2 to 3. In particular, the unoriented edge at t and t+8 is identical.

## 2. Necessary signatures from the literal catalog

The directed class multigraph has the nonempty classes as vertices and one directed edge per frequency, directed from its b=0 class to its b=1 class. For a pair of parallel edges, define its disagreement bit r to be zero when their directions agree and one when their directions oppose. For T0, let v be either endpoint of the repeated edge, and let k_v be the parity of the number of the two edges from v to the two other vertices that point into v.

All properties in this paragraph are intrinsic to the directed multigraph. Renaming vertices preserves edge multiplicity, disagreement bits, and the number of arrows pointing into each corresponding vertex. A GL(3,2) frequency permutation merely permutes the edges and preserves the same information. Likewise, transporting a restriction by a linear identification phi:H -> F_2^3 sends the token (a,b) to (phi(a),b); the constant label b is unchanged. It therefore preserves the directed class multigraph. Consequently any necessary directed-graph property checked on the catalog templates with their permitted endpoint swaps holds for every canonicalized and transported catalog member. No enumeration of GL orbits is being assumed.

The first two templates have four nonempty classes. T2 and T3 have five, and T4 has six. Restrictions of a four-class partition cannot have more than four classes, so only T0 and T1 need to be considered.

For T0 the unoriented graph is K4 with edge 01 repeated. The two repeated edges are at frequencies 1 and 2. The two edges from vertex 0 to the other vertices are frequencies 4 and 7; those from vertex 1 are frequencies 5 and 6. In the displayed template both edges in each of these groups are directed out from the indicated vertex. Write q_j for the bit swapping endpoints at frequency j. Then

    r = q_1 + q_2,
    k_0 = q_4 + q_7,
    k_1 = q_5 + q_6                    (mod 2).

The set bits of mask 75 are {1,2,4,7}, and the set bits of mask 51 are {1,2,5,6}. The literal allowed-q conditions thus say

    r + k_0 = 0,     r + k_1 = 0.

Every T0 catalog member necessarily satisfies

    r = k_v for both endpoints v of its repeated edge.        (T0 signature)

For T1 the unoriented graph is a triangle on vertices 0,1,3 with each triangle edge repeated, together with the single leaf edge 02. The repeated pairs are at frequencies {1,2}, {4,7}, and {5,6}, respectively. In the displayed template the directions within each pair agree. Hence their disagreement bits are

    r_01=q_1+q_2,    r_03=q_4+q_7,    r_13=q_5+q_6.

The same two allowed-q conditions give

    r_01 = r_03 = r_13.                                      (T1 signature)

These are only necessary signatures, which is sufficient for exclusion. Their derivation also shows explicitly that every allowed swap vector is covered.

## 3. All fifteen hyperplanes are nonsharp

Write a nonzero hyperplane normal as z=(u,s). Its membership condition is

    t dot u + hs = 0.

This separates the fifteen normals into eight with s=1 and seven with s=0.

### The eight normals (u,1)

For each u in F_2^3, the hyperplane consists of a=(t,t dot u). Its nonzero frequencies correspond bijectively and linearly to t=1,...,7; frequency 8 is absent. The unoriented graph is thus K4 with edge 01 repeated, using the seven rows of the preceding arrow table. It has four classes and cannot have the T1 graph. Any sharp restriction in this group would have to be T0.

The repeated edge 01 occurs at t=1 and t=7, where the directions are 1 to 0 and 0 to 1 regardless of which copies are selected. Thus its disagreement bit is r=1. At vertex 0 the two edges to the other vertices are always 0 to 2 and 0 to 3, so k_0=0. This violates the T0 signature for every u. It proves nonsharpness for all eight normals, with no restriction on the possibly reversed arrows at t=3 and t=5.

### The seven normals (u,0), u nonzero

The hyperplane contains frequency 8 and both copies of precisely the three nonzero t in u-perp. The table gives all seven possibilities. An exponent denotes unoriented edge multiplicity.

| u | Nonzero t in u-perp | Unoriented class graph | Reason for nonsharpness |
| --- | --- | --- | --- |
| 1 | 2,4,6 | 02^2,03^2,23^3 | Only three classes |
| 2 | 1,4,5 | 01^2,03^2,13^2,23 | T1 signature fails, as checked below |
| 3 | 3,4,7 | 12^2,03^2,01^2,23 | Four distinct edges; repeated edges form a path |
| 4 | 1,2,3 | 01^2,02^2,12^2,23 | T1 signature fails, as checked below |
| 5 | 2,5,7 | 02^2,13^2,01^2,23 | Four distinct edges; repeated edges form a path |
| 6 | 1,6,7 | 01^4,23^3 | An edge has multiplicity four |
| 7 | 3,5,6 | 12^2,13^2,23^3 | Only three classes |

The low-frequency triples in this table follow directly by taking the dot product with u; each lists exactly the three nonzero vectors in the two-dimensional kernel. Both copies of each listed t belong, and 8 belongs because s=0. This accounts for every nonzero frequency in each restriction.

For u=1 or 7 there are only three nonempty local classes, so no template can occur. For u=6, neither T0 nor T1 has an edge of multiplicity four. For u=3 and 5, T0 is excluded because it has six distinct class edges, and T1 is excluded because its three doubled edges form a triangle, whereas the three doubled edges here form a path through all four vertices. These are graph invariants under every frequency permutation and class renaming.

For u=4, the doubled triangle is on vertices 0,1,2. The pair of 01 arrows is at frequencies 1 and 9, both directed 1 to 0, so r_01=0. The pair of 02 arrows is at 2 and 10, both directed 0 to 2, so r_02=0. The pair of 12 arrows is at 3 and 11, with opposite directions, so r_12=1. Their disagreement bits are not equal. Thus the T1 signature fails. Its unoriented graph cannot be T0, which has six distinct edges instead of four.

For u=2, the doubled triangle is on vertices 0,1,3. The pair of 01 arrows at 1 and 9 agrees, the pair of 03 arrows at 4 and 12 agrees, and the pair of 13 arrows at 5 and 13 opposes. The three disagreement bits are again 0,0,1. This also excludes T1, while its four distinct class edges exclude T0.

All fifteen restrictions are therefore outside the literal sharp catalog. By the fixed S-0001 sharpness definition they are all nonsharp. The deletion of absent local classes was explicitly respected in the two three-class cases; no local class was split or merged.

## 4. Exact cut envelopes for every original bit assignment and every row difference

Let S be the set of classes with bit one. Frequencies whose class edge crosses S form D_e. Complementing all four class bits leaves this set unchanged. The sixteen equally likely assignments therefore split into eight equally likely complementary pairs, represented by

    empty, {0}, {1}, {2}, {3}, {0,1}, {0,2}, {0,3}.

For each representative define F to be the low-frequency labels t=1,...,7 whose edge crosses the cut, and let delta be one if the edge 23 crosses and zero otherwise. The arrow table proves exactly, without regard to orientation, that

    D_e = {t, t+8 : t in F} union ({8} if delta=1).

For a row-difference vector z=(v,s), let n_F(v) be the number of t in F with t dot v=1. If s=0, both copies of t give the same dot product and 8 gives zero. If s=1, exactly one of t and t+8 gives dot product one, and 8 gives one. Thus for every one of the sixteen row-difference vectors,

    |{a in D_e : a dot (v,s)=1}| = 2 n_F(v)       when s=0,
                                = |F| + delta    when s=1.

In particular this includes z=0. It follows that

    R(D_e) = max(2 max_v n_F(v), |F|+delta).       (*).

Here is the full low-dimensional dot-product calculation underlying all maxima. For v=1,...,7 the sets of t with t dot v=1 are respectively

| v | Set of t |
| --- | --- |
| 1 | 1,3,5,7 |
| 2 | 2,3,6,7 |
| 3 | 1,2,5,6 |
| 4 | 4,5,6,7 |
| 5 | 1,3,4,6 |
| 6 | 2,3,4,5 |
| 7 | 1,2,4,7 |

For v=0 the set is empty. Each row follows by binary dot-product parity. Intersecting those explicit sets with F gives the following table; its eight-entry vector is in order v=0,1,...,7.

| S | F | delta | (n_F(0),...,n_F(7)) | |F|+delta | R(D_e) |
| --- | --- | --- | --- | --- | --- |
| empty | empty | 0 | (0,0,0,0,0,0,0,0) | 0 | 0 |
| {0} | 1,2,4,7 | 0 | (0,2,2,2,2,2,2,4) | 4 | 8 |
| {1} | 1,3,5,7 | 0 | (0,4,2,2,2,2,2,2) | 4 | 8 |
| {2} | 2,3,6 | 1 | (0,1,3,2,1,2,2,1) | 4 | 6 |
| {3} | 4,5,6 | 1 | (0,1,1,2,3,2,2,1) | 4 | 6 |
| {0,1} | 2,3,4,5 | 0 | (0,2,2,2,2,2,4,2) | 4 | 8 |
| {0,2} | 1,3,4,6,7 | 1 | (0,3,3,2,3,4,2,3) | 6 | 8 |
| {0,3} | 1,2,5,6,7 | 1 | (0,3,3,4,3,2,2,3) | 6 | 8 |

The cut sets F are obtained by testing each of the seven unoriented edges 01,02,12,03,13,23,01 against S. Thus they cover the original four bits without treating any restrictions as independent. The displayed vectors give the exact count for all eight s=0 vectors after multiplication by two; the adjacent column gives the exact count for all eight s=1 vectors. Consequently the table and (*) prove both the upper bounds and attainment for each R(D_e), covering every row-difference vector.

For explicit coverage of every bit assignment, writing bits in order e_0 e_1 e_2 e_3 gives

| Representative S | Two original assignments | R(D_e) for both |
| --- | --- | --- |
| empty | 0000,1111 | 0 |
| {0} | 1000,0111 | 8 |
| {1} | 0100,1011 | 8 |
| {2} | 0010,1101 | 6 |
| {3} | 0001,1110 | 6 |
| {0,1} | 1100,0011 | 8 |
| {0,2} | 1010,0101 | 8 |
| {0,3} | 1001,0110 | 8 |

Every assignment occurs exactly once in this table. Since every assignment has probability 1/16,

    E R(D_e)
      = (2/16)(0+8+8+6+6+8+8+8)
      = 52/8
      = 13/2.

The difference from 51/8 is exactly 1/8, which is positive.

## 5. Exact scope of the conclusion

The partition is valid, all separated, and none-sharp, and its cut envelope has expectation 13/2. It is therefore a counterexample to the universal auxiliary assertion E R(D_e)<=51/8 on that domain. This is the exact claim contract. The proof establishes no original A4 value, no violation or proof of the S-0001 target, no full target refutation, and no minimality result.
