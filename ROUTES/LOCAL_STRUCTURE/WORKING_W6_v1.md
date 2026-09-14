# W6 early mathematical proof

Status: self-audited; no computation has run.

## A proved quantitative special case

For every all-separated global partition whose class graph is bipartite,

`sum_H A3(pi|H) <= 75-15/128 = 9585/128 < 2397/32`,

with margin `3/128`. Nonsharpness follows from the proof and need not be separately assumed in this special case.

Indeed each induced local class graph is bipartite. For a local graph let d=C-k be its cut-space dimension; d<=7. The W4 paper proof gives `A3<=5-2^(-d)`, hence `A3<=5-1/128`. Summing gives the result. Here is its necessary bound without importing a computed classification: local crossing sets have maximal possible row range r0(A). Every complementary pair has total r0 at most six, and the empty/full pair has total four. In a bipartite graph the full edge set is a cut, so the 2^d cuts pair by complementation. Thus sum r0<=3*2^d-2. Complementing all original class bits gives the exact expected-range identity A3=7/2+(1/2)E R, and uniform bits give uniform cuts. This yields 5-2^(-d). Local restrictions may share global bits; linearity of expectation and individual bounds do not require independence.

For the pair-range statement: sizes 0/7 give 0+4; sizes 1/6 give at most1+4; sizes2/5 give at most2+4; for sizes3/4, a dependent triple has range2 and its complement range<=4. An independent triple has range3 and its complementary four-set contains a frequency line plus one outside its span, hence range<=3. Every case totals at most six.

## A weighted mixed-profile sufficient condition

Let B be the set of bipartite local restrictions, with dimensions d_H. Let u be the number of local U-family restrictions of score321/64, and let n be the number of other nonsharp non-bipartite restrictions with score at most5. The remaining restrictions are the eight 161/32 families, under the W5 self-audited completeness dependency. Then

`sum_H(161/32-A3) >= sum_(H in B)(1/32+2^(-d_H)) + u/64+n/32`.

Therefore the exact requested auxiliary bound holds whenever the right side is at least9/16. This is a valid sufficient mixed-profile criterion, not a claim that every global partition satisfies it. For B empty and all fifteen scores5, the criterion gives15/32 and falls short by3/32, so the unresolved arithmetic obstruction remains explicit.

## Planned actual-profile finite test

First consider a six-class global graph with classes at potentials0,1,2,4,8,15 in F2^4 and one edge for every unordered pair. Pairwise XORs are exactly the fifteen nonzero frequencies. Every hyperplane restricts this graph to K4 disjoint union K2: for each nonzero z the potential dots have counts4/2 or2/4. This can be checked symbolically by the Hamming weight of z: the six dots are0,z1,z2,z3,z4,z1+z2+z3+z4, which have weight2 or4. This explicit family permits every orientation and does not assume compatibility or independently chosen local bits. Its score profile might show the all-five obstruction is attainable; otherwise its exact maximum gives a bounded lemma.

A second bounded search over actual globally labelled partitions will permit all nine high families and arbitrary lower local scores through literal scoring. Any proposed mathematical execution needs saved full source, runner, finite counts, timeout, logs and advance root registration. A failed search is evidence only, not universal exclusion.
