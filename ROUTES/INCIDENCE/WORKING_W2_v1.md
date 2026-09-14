# INCIDENCE W2 candidate working record — v1

Status: candidate. This is a live working record, not a theorem or campaign resolution.

Objective: decide the stronger universal expectation assertion `E Delta >= 21/32` on the all-separated none-sharp family, or give an exact admissible counterexample; alternatively establish or refute the circuit sufficient criterion in the actual small-deficit regime `D<21/32`.

Inherited identities reconstructed from sevenfold incidence:

`E Delta = sum_H A_3(pi|H)-7 A_4(pi)` and `D+E Delta=2415/32-7 A_4(pi)`.

The external admitted rank-three gap supplies `D>=0` under the target hypotheses. No strengthening or audit promotion of inherited W1 certificates is intended. Pair weights alone cannot repair the inherited triple obstruction.

Initial paper direction: describe two-class orientations through Walsh spectral ranges, then inspect whether low expectation can arise from class cuts with compatible demands. No executable mathematical computation is authorized or executed yet.

## Saved new candidate lemma: six-class complete-graph family

Take vertex labels `v_0=0, v_1=1, v_2=2, v_3=4, v_4=8, v_5=15` in low-bit-first F2^4. Label the edge `ij` of K6 by frequency `a=v_i+v_j`. These are the fifteen distinct nonzero frequencies: edges from 0 give the four weight-one vectors and the weight-four vector; pairs among the four basis vectors give the six weight-two vectors; edges from 15 to a basis vector give the four weight-three vectors. Assign the two tokens at a to endpoint classes i and j in either orientation. Every resulting partition is all separated and has six classes.

For a nonzero z, the six vertex bits `v_i dot z` have exactly two or four ones: if z has weight w in {1,2,3,4}, the number is `w+(w mod 2)`, namely 2,2,4,4. Thus frequency membership in H_z is equality of the endpoint bits and the induced class graph is disjoint `K2 union K4`. Every sharp template T0,...,T4 has connected class graph, and class renaming, endpoint swaps, and frequency permutations preserve graph connectedness. Therefore all fifteen restrictions are nonsharp for every orientation. This is a new fully admissible family, independent of any numerical local score.

Every nontrivial class cut in K6 has size `s(6-s)` in {5,8,9}. A size-five cut is a vertex star. The xor of its edge frequency labels is `v_i` summed five times plus all other v_j, equal to `sum_j v_j=0` because the six labels sum to zero. Any four star frequencies are independent: translation from v_i to 0 identifies the other five vertices as a 5-circuit, because there is no zero xor of a proper nonempty even subset of the six vertex labels (distinct pair sums prove this for subsets of size two or four). Hence exactly the six stars are frequency-circuit cut supports. They have odd size, each has rho=1/2, and q=6-1=5. The inherited W1 feature is therefore `B_circ=6*7*(1/2)/32=21/32` throughout this family. Consequently this family cannot violate the circuit sufficient criterion, although its full expected loss and local deficits remain informative.

## Named pending computation, not yet executed

Saved source `EVIDENCE/INCIDENCE/singletons_w2_v1.cpp`, plan `PLAN_singletons_w2_v1.md`, and timeout runner `run_singletons_w2_v1.py`. Root registration requested. This tests the stronger expectation assertion on the exact singleton partition by a 3^15 weighted coefficient sum. It is a broad-family test only: no claim that singletons have small D. No computation will run before root confirms registration.

## Direct reconstruction of the new expectation theorem

For each vertex i in K6, examine the two assignments with i alone active or i alone inactive. Both have precisely the five star frequencies nonconstant; their desired right-hand sides are complements, so the sum of the five right-hand sides changes parity. Exactly one of these two assignments has inconsistent desired equations on the star 5-circuit. In that assignment the global nonconstant maximum is four. Every hyperplane meets the star in a proper subset, which is independent, so its local nonconstant maximum is the number of star frequencies it contains. Their sum is `7*5=35`. Constant terms cancel by sevenfold incidence. Thus Delta is `35-7*4=7`.

The selected bad assignments for the six different vertices are distinct: every selected assignment has weight one or five, and different vertices give different singleton supports or different singleton complements. Each has probability 1/64. Hence `E Delta >= 6*7/64=21/32` for every orientation. This reconstructs the numerical family bound without taking inherited IP-3 as a proof premise. Nonsharpness plus the admitted external rank-three gap gives the S-0001 upper bound for this whole K6 family.

The same direct statement extends to any six-class all-separated partition for which the incident frequency set at each class is a 5-circuit. The six single-active/single-inactive witness assignments still prove the expectation inequality, even with parallel graph edges or disconnected components. Nonsharpness must then be separately checked to conclude S-0001. K6 supplies an explicit admissible instance for every orientation.

## Saved local-score dichotomy

For each induced K4 plus K2, put p_1,...,p_4 for the K4 vertex evaluations. The isolated edge evaluates to q=p_1+p_2+p_3+p_4 since all six vertex labels sum to zero. All p patterns modulo common complementation occur, since the four vertices are affinely independent. Average first over the two isolated-edge class bits. When s of the four clique bits are active, the expected local maximum is 3/4 for s=0, 27/4 for s=4, 7/2 for each s=1 pattern, and 13/2 for each s=3 pattern. For s=2, the crossing K2,2 desires have a cycle parity r. If r=0 the expected score is 11/2; if r=1 it is 19/4. In the former case changing q from its fully satisfied value costs at least two crossing edges, so the isolated edge cannot justify it. In the latter case a single crossing failure permits either q, giving the isolated edge's expected maximum 3/4.

Among the three complementary 2+2 splits, the xor of their cycle parities is always one: every orientation bit appears twice, and the transitive base has parities (0,1,0). Hence the number m of the six s=2 patterns with r=0 is 0 or 4. Averaging all sixteen clique-bit patterns yields `A3=19/4+3m/64`, namely `19/4` or `79/16`. This also supplies numerical nonsharpness without catalog dependence. If h planes take the first value, `D=(45+6h)/32 >=45/32`; thus the entire K6 family lies outside the small-deficit region. With transitive global orientation h=0 and every one of the fifteen local scores is exactly79/16.

Combining the local bound with the direct expectation theorem gives `7 A4 <= 15*(79/16)-21/32=2349/32`. As A4 is an integer multiple of1/64, this improves to `A4<=671/64`, a family theorem only.

## Registered singleton computation completed

Root confirmed advance registration of the exact v1 source, plan, and runner. Only then the named runner was executed. Compilation and execution succeeded, with compile30s/run120s timeouts; reported execution time0.151579s. Logs and exact output were read. Results:

`A3_each=2507/512`, `A4=41887943/4194304`, `E Delta=14844559/4194304`, `D=1035/512`.

Leaf/weight totals were2187/16384 for rank3 and14348907/1073741824 for rank4. The weighted maximum numerators were45760 and5340499456. This admissible singleton partition satisfies the stronger expectation inequality and has D>21/32, so it neither refutes the auxiliary bound nor tests the genuinely small-deficit region. No broader executable search or extra mathematical source was used.
