# Independent reconstruction work v3

Status: candidate partial derivation; immutable. Same verified inputs and exclusions as INPUT_MANIFEST_v1.md. No mathematical execution has run.

Two improvements to WORK_v2 are established symbolically.

First, complementary class assignments have identical global half-range R, and R is an integer. Therefore E[R] has denominator dividing 2^(C-1). Incidence gives E[R]<=45/7, which rounds down to E[R]<=51/8 for C<=5.

For any loopless graph on the fifteen distinctly labelled frequency edges, the probability that its random cut support is not contained in any affine frequency hyperplane is at least 3/16. A parallel pair a,b makes the frequency line {a,b,a+b} a bipartite graph of rank at most 2, so all three edges are active with probability at least 1/4. If the graph is simple, at least two frequency lines fail to be graph triangles: otherwise every edge would belong to at least six graph triangles, forcing every vertex degree at least seven, at least eight vertices, and at least twenty-eight edges. Each nontriangle line is a forest with three edges, so its all-active event has probability 1/8. Two such events are distinct: if they coincided, their forest component partitions and bipartitions would coincide, and their union could have at most four distinct graph edges (the largest possible bipartite graph with forest rank three is K2,2). Distinct frequency lines have at least five distinct edges in their union. Two distinct affine subspaces of the same codimension three have intersection probability at most 1/16. Hence the union of the two events has probability at least 3/16. An active frequency line precludes containment in an affine frequency hyperplane.

The width-incidence defect therefore has expectation at least 3/16. Consequently E[R]<=717/112. When C=6, its denominator divides 32, and 717/112<205/32, so E[R]<=204/32=51/8. This establishes the target through C=6.

Second, put r=16-C, the dimension of the full graph cycle space. For each H, its cycle-space dimension is b_H=7-r_H. Every nonzero cycle-space vector contains at least two distinct frequency edges because the graph is loopless. Its frequency support therefore lies in at most three hyperplanes. Double-counting pairs consisting of a nonzero cycle vector and a hyperplane containing its support gives

    sum_H (2^(b_H)-1) <= 3(2^r-1).

Thus

    sum_H 2^(-r_H) <= (12+3*2^r)/128.

For C>=12, r<=4, this is at most 15/32. The probability of a non-affine cut is consequently at least 17/32, sufficient for the target. This establishes all C=12,...,16.

The exact remaining gap is the intermediate range C=7,...,11. The derivations above do not prove the required expectation bound there. A final reconstruction will state this limitation explicitly rather than purport to prove the full contract.
