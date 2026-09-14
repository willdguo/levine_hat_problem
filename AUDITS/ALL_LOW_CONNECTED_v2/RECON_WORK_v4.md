# Independent reconstruction work v4 — ALL-LOW-CONNECTED-001 v2

Status: candidate, incomplete for the full contract. The subcases C<=5 and C>=14 now have complete arguments, the latter depending on the explicitly recorded finite local enumeration. The remaining gap is C=6,...,13. This is not a verdict about any unseen proof and does not confer promotion.

## Exact computational dependency

The once-authorized source `EVIDENCE/ALL_LOW_RECON_v2/local_spectrum_v1.cpp` (SHA256 `6df9015b012dfe413416412fb940e397396be1b55be93a58bf48605f059edbed`) completed under its named runner and plan. Compilation took about 0.679 seconds and execution about 17.374 seconds; both returned zero without timeout. The output `local_spectrum_v1_execute.stdout` has SHA256 `1a537e0d3581a9d4bb32e5fc651343f1a35d2f71380c5a91045a8fecf29beedc`; the run record has SHA256 `265aaf30cf2878ca45870d664295d9baa04ee4175078ea70bed73170c24021d9`.

The source enumerates restricted-growth strings of length fourteen beginning with class zero. At position p, the permitted class values are precisely 0 through the current class count, with the last value introducing one new class. By induction this is a bijection with all canonicalized partitions. At odd positions the immediately preceding class is excluded, enforcing exactly the complementary-token separation requirement, with no additional pruning. Thus every separated labelled partition is considered exactly once. The completed output reports 65,766,991 partitions.

For each partition the source constructs all eight integer row weights of every class by the stated dot-product parity formula. It runs through every binary class assignment using the binary reflected Gray-code bijection. Each step changes precisely one class, and the eight scores are updated by adding or subtracting that class's exact row weights. The omitted zero assignment has maximum zero. The integer sum of maxima is divided by 2^C by scaling it to denominator 2^14; no floating-point mathematical arithmetic is used. For the seven unordered graph edges, disjoint-set merges count precisely the graphic rank r, since a merge adds one to the size of a spanning forest and an edge within an existing component does not.

The exact r=7 output rows are:

| Surviving classes | Partitions | Maximum score numerator with denominator 16384 |
| --- | --- | --- |
| 8 | 4194304 | 81344 |
| 9 | 2104256 | 81344 |
| 10 | 438592 | 80704 |
| 11 | 47600 | 80704 |
| 12 | 2800 | 80384 |
| 13 | 84 | 80224 |
| 14 | 1 | 80224 |

A seven-edge graph is a forest exactly when its graphic rank is seven. Hence the exhaustive result proves the local computational lemma

    A(H) <= 81344/16384 = 1271/256

for every separated local partition whose class graph is a forest, including disconnected forests, arbitrary orientations, and all surviving class counts. Its deficit from 5 is at least 9/256. This finite lemma and the code/run evidence are the only new mathematical dependency of the argument below.

## Global connected graphs with at least fourteen classes

For completeness, a connected graph with fifteen edges and C vertices has binary cycle-space dimension 16-C. Choose a spanning tree. Each edge outside the tree determines its unique fundamental cycle; these cycles are independent because each contains its own non-tree edge and no other non-tree edge. They span every even-degree edge subset by eliminating all its non-tree edges. The remaining even-degree subset of a tree is empty, as deleting leaves proves inductively. This proves the dimension assertion even with parallel edges, since the graph is loopless and the same tree argument applies.

For C>=14 the dimension is at most two, so there are at most three nonzero cycle-space vectors. Each has at least two edges: a singleton edge is not even-degree in a loopless graph. Two different edges carry distinct nonzero frequencies, which are linearly independent over F2. The frequency span of every nonzero cycle vector therefore has dimension at least two.

A subspace of frequency dimension r is contained in exactly 2^(4-r)-1 of the fifteen hyperplanes: its annihilator in the z-variable has dimension 4-r, and the nonzero annihilator vectors label exactly the containing hyperplanes. Thus each nonzero cycle vector is supported in at most three hyperplanes. A restriction graph is cyclic only if its cycle space contains a nonzero vector, which is also a nonzero global cycle-space vector supported on that hyperplane. Taking a union bound, at most nine of the fifteen restriction graphs are cyclic. At least six are forests.

Use the contract's A(H)<=5 for every plane and the computed forest bound for any six forest planes. Then

    sum_H A(H) <= 75 - 6*(9/256) = 75 - 27/128.

The pointwise incidence inequality proved in v1 now yields

    A4 <= (75 - 27/128)/7 = 9573/896
       < 9576/896 = 171/16.

This proves the contract when C=14,15,16, with the recorded exhaustive local lemma as its explicit finite dependency. For C<=5 the integer-lattice argument in v2 proves A4<=171/16 without computation. No argument in this version covers C=6,...,13, and the full reconstruction remains incomplete.
