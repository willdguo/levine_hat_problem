# Rank-three score-above-five catalogue — candidate proof v2

Mathematical status: **candidate**. This is a self-contained computational proof package assembled from the immutable, same-family W4/W5 evidence identified in `INPUT_MANIFEST_v2.md`. Every mathematical reduction needed by that evidence is proved here. The finite exclusions and tuple comparisons are supplied by the exact, digest-bound sources and completed outputs, not by an assertion that W4 or W5 has been promoted. Their pre-existing statuses are unchanged. No mathematical program was executed during this assembly. Independent reconstruction, hostile audit, cross-family review and promotion have not been supplied by this package. No rank-four upper bound is asserted.

## 1. Objects, actions and the precise conclusion

Write F=F_2^3 and identify its vectors with integers 0,...,7 in low-bit-first order. Vector addition is bitwise XOR, and a dot x is the parity of the bits of a&x. Frequencies are a=1,...,7, constants are b in {0,1}, and rows are every x=0,...,7, including zero. A partition rho of the fourteen distinct tokens (a,b) is represented by a class map c(a,b) onto C nonempty classes. A class receives one independent fair bit e_v, shared by every token in that class. Put

    f_e(x) = sum_(a=1,...,7; b=0,1) e_(c(a,b)) (a dot x+b mod 2),
    A3(rho) = 2^(-C) sum_(e in {0,1}^C) max_(x in F) f_e(x).

The affine value in parentheses is an integer zero or one. Separation means c(a,0) != c(a,1) for every a. Every separated partition has 2<=C<=14. No restriction is placed on identifications across different frequencies. Classes of size one, parallel graph edges, disconnected graphs and all original class-bit assignments are admitted.

An ordered pair uv in the tables means literally (c(a,0),c(a,1))=(u,v). The fourteen-token scan is (1,0),(1,1),...,(7,0),(7,1). Canonicalization replaces class symbols by 0,1,... in their first appearance in that scan. It changes only names. Consequently two canonical tuples are equal exactly when the original token partitions are equal up to class renaming.

For a seven-bit mask q, bit a-1 is q_a. Reversal sends c(a,b) to c(a,b+q_a). A linear map M in GL(3,2) transports the resulting class at (a,b) to (Ma,b). Thus their combined action is

    c'(Ma,b)=c(a,b+q_a).

The constant b is retained by linear frequency transport; its only change in this formula is the explicitly specified endpoint mask. All additions of constants are modulo two. Define

    H={q : XOR_(a:q_a=1) a=0}
      ={0,7,25,30,42,45,51,52,75,76,82,85,97,102,120,127}.

Equivalence in the theorem means class renaming together with these GL transports and masks in H, applied to the entire partition. The score preservation and completeness of these action sets are proved in Section 3.

**Theorem LHC-1.** For every separated partition rho of F\{0} times F_2, the condition 5<A3(rho)<81/16 holds if and only if rho is equivalent to exactly one of the following nine ordered seeds. In fact every separated partition with A3>5 belongs either to one of these nine orbits or to the five sharp orbits specified below; no other score above five occurs.

| Seed | Ordered endpoint pairs at frequencies 1,...,7 | C,k,beta | A3 | Distinct canonical tuples in orbit | Saved orbit |
|---|---|---|---|---:|---:|
| M1 | (01,01,02,03,04,31,41) | 5,1,3 | 161/32 | 1344 | 6 |
| M2 | (01,01,02,03,13,43,23) | 5,1,3 | 161/32 | 2688 | 7 |
| M3 | (01,01,02,03,31,41,04) | 5,1,3 | 161/32 | 1344 | 8 |
| M4 | (01,01,23,02,12,13,42) | 5,1,3 | 161/32 | 2688 | 9 |
| M5 | (01,02,03,04,12,24,34) | 5,1,3 | 161/32 | 2688 | 10 |
| M6 | (01,02,12,03,13,24,04) | 5,1,3 | 161/32 | 2688 | 12 |
| N3 | (01,02,03,04,14,24,35) | 6,1,2 | 161/32 | 1344 | 11 |
| N7 | (01,02,35,04,14,24,03) | 6,1,2 | 161/32 | 1344 | 13 |
| U | (01,02,12,03,14,15,06) | 7,1,1 | 321/64 | 1344 | 14 |

Here k and beta are defined in Section 2. The disjoint nine-orbit union contains 17472 canonical tuples: 16128 at 161/32 and 1344 at 321/64. The strict ordering is 5<321/64<161/32<81/16. Since sharpness in S-0001 means score 81/16 literally, this also classifies every nonsharp separated partition above five, without requiring a prior nonsharp gap theorem.

The five additional orbits have score 81/16 and the following ordered representatives:

| Saved orbit | Ordered representative | C,k,beta | Literal numerator / 2^C | Orbit size |
|---:|---|---|---|---:|
| 1 | (01,01,02,03,13,13,03) | 4,1,4 | 81/16 | 672 |
| 2 | (01,01,23,02,12,13,03) | 4,1,4 | 81/16 | 1344 |
| 3 | (01,01,23,04,14,14,04) | 5,2,4 | 162/32 | 112 |
| 4 | (01,02,03,04,14,24,34) | 5,1,3 | 162/32 | 448 |
| 5 | (01,02,03,04,14,24,54) | 6,1,2 | 324/64 | 1344 |

These contain 3920 tuples. Notice the last representative's final pair is 54. The unswapped S-0001 template T4 has final pair 45 and requires the stated parity condition. The combined all-score>5 catalogue therefore contains 21392 canonical tuples in fourteen disjoint orbits. Frequency labels and constants are fixed when counting; the number is not a count modulo GL.

## 2. Complete graph domain and the exact naming quotient

Associate to rho the seven-edge graph with one vertex per nonempty class and edge a joining c(a,0),c(a,1). Forgetting endpoint order gives a loopless graph with distinguished edge labels 1,...,7, possible parallel edges, and no isolated vertices. Conversely such a graph together with one endpoint orientation at every edge gives a separated partition. Therefore graph enumeration followed by all orientations covers exactly the required objects up to vertex renaming.

Let k be its number of connected components and beta=7-C+k. A spanning tree in each component uses C-k edges. The remaining beta edges show beta>=0, including for parallel edges. Every component has at least two vertices, so k<=C/2. If beta>=3, then C-k<=4 and C<=2(C-k)<=8. This proves the W4 eight-class cap before it is imposed. W5 uses the full fourteen-class cap and retains beta<=2 only at leaves. Their two branches are disjoint and exhaustive. No intermediate class count decreases in the recursion, so the cap in the high branch cannot discard a graph ending with C<=8.

At depth m, existing vertex names are 0,...,C-1. To add edge m+1, the recursion chooses exactly one of: an unordered pair of distinct existing vertices; an existing vertex and the new vertex C; or the two new vertices C,C+1. To place any graph in this recursion, order its vertices by the first incident frequency. At most two vertices first appear at any one edge. If just one appears, its order is forced; if two appear, the sole ambiguity is their exchange. The two-vertex birth pairs are disjoint.

Any isomorphism preserving every edge label preserves the first incident frequency of each vertex. Hence, between two recursion representatives, it fixes a singleton birth and can only exchange the two members of a common birth pair. Conversely each such exchange is a vertex renaming. Comparing the complete seven unordered pairs lexicographically under all subsets of birth exchanges, and retaining the least vector, therefore removes precisely class-renaming duplicates. If several exchanges fix that vector, the recursion still generates that same vector only once: its sequence of choices is determined by the vector. This argument permits two-vertex components with parallel edges and graph automorphisms. It assumes neither connectedness nor a trivial automorphism group. A digest, degree sequence or other graph invariant is never used to decide equality.

There are at most four birth pairs in W4 and seven in W5. The source compares all 2^r exchanges for the actual r (the identity is already the candidate). No frequency permutation is taken at this stage. In particular, an ordering of the seven edges by graph appearance cannot replace the actual frequency order.

For raw recursion counts g(m,C), with g(0,0)=1 and all impossible indices zero, the three choices give the exact recurrence

    g(m+1,C)=binom(C,2)g(m,C)+(C-1)g(m,C-1)+g(m,C-2).

The three terms respectively create zero, one and two vertices. At depth six the counts for C=2,...,12 are

    1,242,4423,19248,32482,26196,11373,2800,395,30,1.

At depth seven, before cycle or naming filters, the counts are:

| C | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Raw leaves | 1 | 728 | 27265 | 210414 | 587893 | 764256 | 534298 | 217980 | 54348 | 8400 | 791 | 42 | 1 |

The total is 2406417; the truncation through C=8 has total 2124855. These arrays are asserted by the sources; W5's runner also asserts its full array and total. W5 increments the raw count before computing its beta filter. Its C=14 leaf, seven disjoint edges, is actually counted. These count checks are corroboration of the structurally proved coverage, not a substitute for that proof.

## 3. Score-preserving actions and orientation coverage

Class renaming permutes the independent class-bit assignments and preserves A3. Under linear transport a->Ma with b unchanged, the new affine expression is (Ma) dot x+b=a dot (M^T x)+b; M^T permutes all eight rows. Thus GL transport preserves each assignment's maximum. More generally a row substitution x->Nx+t changes the old affine coefficients to (N^T a,b+a dot t); this records explicitly the needed action on constants under an affine row change.

For t in F, set E(t)_a=a dot t. Reversal at E(t) has

    f_new,e(x)=f_old,e(x+t),

by substituting the old constant b+E(t)_a in the token sum. It therefore preserves the score for each assignment. The masks E(t) form a three-dimensional code E, since the three coordinate frequencies recover t. Its generators are E(1)=85, E(2)=102 and E(4)=120.

There is also a component-specific symmetry needed during enumeration. Consider one component and an edge with ordered endpoint classes u,v; write L=a dot x. Reversal contributes e_v L+e_u(1-L). Complementing both endpoint class bits in the original contribution gives (1-e_u)L+(1-e_v)(1-L). The difference is e_u+e_v-1, independent of x. Sum this identity over the component. Complementing all its class bits is a bijection of the whole fair assignment cube, and the sum of these differences has expectation zero. Taking the maximum over rows before averaging therefore proves that reversing every edge of that component preserves A3. The other components' contributions are unchanged. This treats their original shared bits exactly; it never fixes a root bit during original scoring.

Let J=127, the reversal of all seven edges. It is the sum of all component-edge indicator masks. Every nonzero E(t) has weight four: a nonzero linear functional on F takes value one on four vectors, all nonzero. The XOR of this affine four-set is zero. One direct verification is that each coordinate's sum on the set is either 0, 4, or 2 according to whether the coordinate functional is zero, equals t, or is independent of t; each count is even. Also XOR_(a=1)^7 a=0, so J has frequency XOR zero. The frequency-XOR map F_2^7->F has rank three, since frequencies 1,2,4 are a basis; its kernel has dimension four. E is inside that kernel, while the odd-weight J is outside the even-weight E. Hence

    H=ker(frequency-XOR)=E+span{J},  |H|=16.

This proves the sixteen-mask list in Section 1 and its universal score preservation in rank three. No arbitrary endpoint swap or arbitrary frequency permutation is inferred. The source forms H as the span of 85,102,120,127 and also checks its equality to the frequency-XOR condition for every mask 0,...,127.

For a particular graph G, let K_G be the binary span of E(1),E(2),E(4) and every component-edge mask. All its generators preserve A3 by the preceding arguments, so every member does. It contains H, since the component masks sum to J, and has size between 16 and 128. Its translation action on all 128 orientation masks partitions them into cosets. Each coset has a unique least integer. Testing q=0,...,127 and retaining q precisely when no q XOR g is smaller, for g in K_G, scores exactly one representative per coset, at most eight. Expanding a recorded independent basis by adjoining g+span whenever g is outside the current span constructs the entire group with no omissions or duplicates; the usual two disjoint cosets prove this inductively. Thus a record's basis recovers every orientation omitted from its coset.

An isomorphism used to reach a canonical unordered graph may reverse some edge orders. That simply changes the orientation mask; the coset loop still covers it. Vertex automorphisms may identify two oriented tuples, but set canonicalization later removes such duplicates. Extra component reversals in disconnected graphs are used only in the graph-specific enumeration and expansion; the final nine-orbit assertion uses the universal group H only.

All 168 invertible linear maps are generated by ordered images of the coordinate basis: seven choices for the first nonzero vector, six choices outside its one-dimensional span for the second, and four outside the resulting plane for the third. These yield every invertible map exactly once. The source checks their images are permutations of 0,...,7 and all 168 maps are distinct. Under a frequency transport the XOR of the moved selected frequencies is M times the old XOR; thus GL normalizes H. Compositions of the allowed operations are therefore still a single GL transport and a single mask in H, with a class renaming. Enumerating 168*16 transforms of a full tuple and canonicalizing classes gives its full equivalence orbit, not just a subset generated to an arbitrary depth.

## 4. Safe upper filter, with all constants and component gauges accounted for

For a class subset S, let f_S be the row function using its indicator bits, and R(S)=max_x f_S(x)-min_x f_S(x). Exactly one of the two affine tokens at each frequency has value one on each row. Thus

    f_(S complement)(x)=7-f_S(x).

Complementation is a bijection on all class subsets. It follows that E(max f_S)+E(min f_S)=7, and therefore

    A3=7/2+(1/2) E R(S).

Let delta(S) be the seven-bit mask of edges with exactly one endpoint in S. An edge with both endpoints selected contributes one on every row; an edge with neither selected contributes zero. A crossing edge contributes a dot x+b for its actual selected endpoint constant b. Define, for every frequency mask A,

    r0(A)=max_(s subset A) [max_(x=0,...,7) popcount((s XOR E(x))&A)
                            -min_(x=0,...,7) popcount((s XOR E(x))&A)].

The mask s lists precisely the selected constants b on the crossing edges. This is a definition by exhaustive finite sums and maxima, including A empty, all constants and the zero row. Therefore R(S)<=r0(delta(S)) for every actual assignment, with no orientation hypothesis. Each source computes this definition by iterating A=0,...,127, all submasks s of A, and all eight rows. The update s=(s-1)&A lists all submasks down to zero, with zero included and the loop terminated immediately afterward. No imported numerical table is used.

The map delta:F_2^C->F_2^7 is linear. Its kernel consists exactly of class indicators constant on each connected component: equality of bits propagates along every edge, and the converse is immediate. The k component indicators form a basis of that kernel. Consequently the cut space has dimension d=C-k, and every cut has 2^k preimages. Uniform original class bits induce uniform cuts. Fixing one vertex bit to zero in each component selects one representative of every kernel coset: complement just those components whose root bit is one. Hence this root gauge enumerates each cut once, and only in the upper-bound calculation it gives

    A3 <= 7/2 + sum_(A in cut space) r0(A)/(2*2^d).

Discarding a graph when sum r0<=3*2^d therefore discards only partitions with A3<=5. This is the only numerical upper-bound filter. The enlarged choices of constants in r0 are used solely in an upper-bound direction. Neither root fixing nor an independently chosen endpoint orientation is carried over into the exact original score.

In W4, d<=4; in W5, 5<=d<=7. The sources use all non-root vertices as the d free bits, construct every one of the 2^d cuts, and sum the corresponding integer r0. This argument is valid with parallel edges, disconnected graphs, singleton token classes and arbitrary endpoint orders. No forest, bipartite, triangle, theta, diamond or prior numerical gap lemma is needed: a graph either passes this filter or is excluded by the proved inequality.

## 5. Exact original-score calculation and implementation domains

For a retained unordered graph, its sorted edge endpoints and orientation q yield the ordered fourteen-token tuple. The constant with affine value one on row x is exactly b=1 XOR parity(a&x). Define a per-class row weight

    w(v,x)=number of frequencies a with c(a,1 XOR parity(a&x))=v.

For any class subset S, sum_(v in S) w(v,x)=f_S(x) directly from the token definition. The subset routine initializes D(empty,x)=0 and, taking any v in S, computes

    D(S,x)=D(S\{v},x)+w(v,x).

Induction on |S| gives D(S,x)=f_S(x). Summing max_x D(S,x) for all nonempty S gives the original numerator N, since the omitted empty assignment contributes zero. The denominator is exactly 2^C. Every row, including zero, is considered. A record is emitted if and only if N>5*2^C.

For every emitted record, a second routine loops over all assignments S, every row x, and all fourteen tokens, evaluating

    sum_(a,b) ((S >> c(a,b))&1) * (parity(a&x) XOR b).

It sums the row maxima and asserts equality to N. This routine includes the empty assignment literally and does not use the per-class weights or subset recurrence. It corroborates each original numerator, but is part of the same authored evidence and is not an independent audit. The W5 orbit program separately recomputes a literal original numerator for every final orbit representative.

All mathematical comparisons here use integers or exact rational fractions. At any row there are seven affine values equal to one, so 0<=f_S(x)<=7. A full numerator is at most 7*2^14=114688. Thus the signed integer arithmetic used for row weights, subset scores and numerators cannot overflow; masks and shifts involve at most fourteen class bits or seven frequency bits. Recursion and inventory counters use unsigned 64-bit integers and are far below their capacity. `ctz` is called only on nonempty S. In the submask loop, subtraction occurs only with positive s because zero terminates before the update.

W4's vertex, permutation and weight arrays have eight class entries and its assignment array has 256 rows, valid by the proved C<=8 bound. W5's corresponding arrays have fourteen class entries and 16384 assignment rows. Both have eight score columns for the row domain. W4 and W5 class-count arrays have respectively nine and fifteen entries, including index zero. Edge and orientation arrays of length seven or 128 belong to frequency domains, not class domains. `tokens_for` always has fourteen entries in both branches. Every endpoint refers to an already introduced vertex or the one/two vertices introduced at that recursion step. All recursion depths are 0,...,7. Hence the domain arguments cover the actual C=14 case rather than relying on a smaller assignment array.

## 6. Completed finite inventories and emitted records

The two exact sources named in Section 8 implement Sections 2–5. Their digest-bound completed summaries record the following high-cycle canonical inventory:

| C | k | Number of canonical graphs with beta>=3 |
|---:|---:|---:|
| 2 | 1 | 1 |
| 3 | 1 | 364 |
| 4 | 1 | 11284 |
| 4 | 2 | 63 |
| 5 | 1 | 70700 |
| 5 | 2 | 2303 |
| 6 | 2 | 22750 |
| 6 | 3 | 301 |
| 7 | 3 | 3500 |
| 8 | 4 | 350 |

There are 111616 high-cycle graphs. The safe filter retains 63 with C=4, 2499 with C=5, and 511 with C=6, and none at other class counts. Exactly 22512 orientation representatives are evaluated. The complete 1001-record output has 1001 successful literal-token numerator rechecks:

| C,k,beta | Records at 161/32 | Records at 81/16 |
|---|---:|---:|
| 4,1,4 | 0 | 126 |
| 5,1,3 | 840 | 28 |
| 5,2,4 | 0 | 7 |

The low-cycle canonical inventory is:

| C | beta=0 | beta=1 | beta=2 |
|---:|---:|---:|---:|
| 2–5 | 0 | 0 | 0 |
| 6 | 0 | 0 | 147000 |
| 7 | 0 | 118716 | 67242 |
| 8 | 32768 | 71708 | 14385 |
| 9 | 24843 | 20132 | 1820 |
| 10 | 8701 | 3360 | 140 |
| 11 | 1820 | 350 | 0 |
| 12 | 245 | 21 | 0 |
| 13 | 21 | 0 | 0 |
| 14 | 1 | 0 | 0 |
| Total | 68399 | 214287 | 230587 |

Here k=C+beta-7. The low-cycle filter receives 2100942 raw leaves and 513273 canonical graphs. It retains 19432 graphs, with exact (C,k) counts (6,1):5544, (7,1):7203, (7,2):1302, (8,2):4165, (8,3):70, (9,3):1015, (10,4):126 and (11,5):7. No forest passes. It evaluates 127547 orientation representatives and emits exactly:

| C,k,beta | Score | Records |
|---|---|---:|
| 6,1,2 | 81/16 | 84 |
| 6,1,2 | 161/32 | 168 |
| 7,1,1 | 321/64 | 84 |

All 336 emitted records receive successful literal-token rechecks. Counts here are orientation representative records, not necessarily the number of distinct full tuples. In particular, disconnected graph symmetries must be expanded before counting tuples.

For any original separated partition, Section 2 brings its graph to a canonical enumerated graph in exactly one beta branch. If that graph is filtered out, Section 4 proves its score at most five. Otherwise Section 3 brings its orientation into an explicitly scored coset representative, without changing the score. Section 5 computes its exact score and emits it whenever it exceeds five. Expanding that record's whole K_G and canonicalizing class names recovers the original fixed-frequency partition. Conversely all emitted tuples are separated partitions and all expansions preserve their recorded score. This proves that the finite outputs represent the entire score-above-five universe; there is no unexamined graph, orientation, class count or interval between five and the displayed scores.

## 7. Complete orbit validation and seed attainment

The W5 complete-orbit source reads precisely the two classifier witness payloads, first asserting their SHA256 values and record counts 1001 and 336. For each record it checks fourteen tokens, separation, contiguous class labels, 2<=C<=14, its actual component count and beta, its branch, its denominator 2^C and score>5. It expands the recorded orientation basis. It asserts H is contained in every group; for every W5 record it additionally asserts connectedness and equality K_G=H. The group used for W4 disconnected records is expanded in full.

The exact expanded high and low sets contain 16016 and 5376 canonical tuples. The source asserts their disjointness. It also asserts that different recorded scores never share a tuple. Let V_s denote their union at exact score s. By Section 6 these are precisely all score-above-five partitions at the respective scores.

For the least remaining tuple in V_s, the source constructs its complete orbit using every map and mask in Section 3. It asserts that the least tuple in that orbit equals the chosen representative and that the orbit lies both in V_s and in the remaining set, then deletes it. Since the identity is among the actions, at least the chosen tuple is removed. Since the transformations form the complete action group, two orbits either coincide or are disjoint; the inclusion in the remaining set explicitly verifies the latter for each new orbit. This process therefore terminates in an exact orbit partition of V_s. Identity is decided by complete fourteen-entry tuples. Python sets may use hashes for lookup but compare tuples for equality, so a hash collision does not identify distinct partitions.

Every chosen representative receives a literal original score computation as in Section 5, and its exact fraction is asserted equal to s. The source assigns every original record ID (prefixed W4 or W5) to the unique orbit containing its canonical tuple; it asserts no repeated ID and final equality with all 1337 IDs. Every full orbit member is saved, and the sum of orbit sizes is asserted equal to the full universe size. The completed result is exactly the fourteen orbits in Section 1, with total scores and sizes

    81/16:3920, 161/32:16128, 321/64:1344.

The M1–M6 and N3,N7 literal seeds are separately included in the orbit source and canonicalized before membership tests. It asserts at most one such name per orbit and that all eight names occur, preserving N3 and N7 as different orbits. The six M seeds' literal numerator is 161 with denominator 32, and the N representatives' numerator is 322 with denominator 64. The least representative of saved orbit 13 is (01,02,12,03,13,45,05); the named N7 is identified by the full tuple membership test, not an asserted degree match.

Saved orbit 14 has least representative (01,02,03,04,14,54,64) and original numerator 642 with denominator 128. The complete, digest-bound member file contains the exact displayed U tuple at line 20074:

    {"orbit":14,"score":"321/64","tokens":[0,1,0,2,1,2,0,3,1,4,1,5,0,6]}

Consequently U has score 642/128=321/64 by the proved orbit action and the literal representative score. This line was actually inspected during assembly. U was not one of the eight `named_nonsharp` entries in the orbit source: its identification uses this actual member line. No claim is made that the source itself separately asserted U's name. No supplementary analytic range table, parity penalty formula or W3 calculation is a premise of this attainment proof.

For completeness, the program separately generates the literal sharp catalogue from the five S-0001 templates

    T0=(01,01,23,02,12,13,03), T1=(01,01,02,03,13,13,03),
    T2=(01,01,23,04,14,14,04), T3=(01,02,03,04,14,24,34),
    T4=(01,02,03,04,14,24,45).

For T0,T1,T2 it accepts exactly q with par(q&75)=par(q&51)=0. For T3 it accepts exactly par(q&75)=par(q&45)=par(q&30)=0. For T4 it accepts exactly par(q&75)=1 and par(q&45)=par(q&30)=0. It applies these masks before GL transport and canonicalizes the actual tokens. These template-specific mask sets are the literal supplied catalogue definition; arbitrary members of those sets are not being asserted to preserve the score of the unswapped base. The source asserts that the five resulting tuple sets are pairwise disjoint, have union size 3920, and their union equals V_(81/16) exactly. Their respective output sizes are 1344,672,112,448,1344. Thus the stronger classification includes an exact comparison to S-0001's literal catalogue, while the requested strict-interval implication already follows without that comparison.

All line overlaps can be recovered without another equivalence choice: for each a<b<c with c=a XOR b, extract (c(a,0),c(a,1),c(b,0),c(b,1),c(c,0),c(c,1)) from the same tuple. The seven lines in sorted frequency order are (1,2,3),(1,4,5),(1,6,7),(2,4,6),(2,5,7),(3,4,7),(3,5,6). The source outputs exactly these extractions. A class symbol occurring in different overlaps remains the same local class; no overlap is renamed or reoriented independently. After transporting a full tuple, restriction means taking its actual tokens at the new frequencies. This establishes fixed-coordinate orbit and overlap coverage suitable for use as literal local objects.

## 8. Exact evidence chain and what its validation establishes

All paths in this section are relative to `EVIDENCE/LOCAL_STRUCTURE`, and all exact SHA256 values are recorded in the companion manifest. The proof-critical computations are:

| Stage | Complete source | Successful runner | Completed outputs |
|---|---|---|---|
| High-cycle classification | W4_high_cycle_classifier_v1.cpp | W4_high_cycle_runner_v2.py | W4_high_cycle_summary_v2.json; W4_high_cycle_witnesses_v2.jsonl |
| Low-cycle classification | W5_low_cycle_classifier_v1.cpp | W5_low_cycle_runner_v1.py | W5_low_cycle_summary_v1.json; W5_low_cycle_witnesses_v1.jsonl |
| Complete orbit decomposition | W5_complete_local_orbits_v1.py | W5_complete_local_orbits_runner_v1.py | W5_complete_local_orbit_summary_v1.json; W5_complete_local_orbit_members_v1.jsonl |

The three sources and three runners were read in full during assembly; their mathematical algorithms have been specified and justified in Sections 2–7. The two classifier programs' `main` functions perform range initialization, complete recursion and final raw-count/record assertions before writing `status:complete`. Their emitted records retain actual unordered edges, orientation q, group basis, numerator, denominator, fourteen tokens and seven overlaps. The runners require successful subprocess completion and completed summary status, count all witness records and compare the record count with the literal-recheck count. The W5 runner additionally checks every record's separation, class domain, beta branch, denominator and its expected whole raw-leaf array. These checks are corroboration; their purpose is not to infer graph completeness from a status string.

Both classifier runners compile the pinned source with the explicit system clang++ and SDK, C++17, optimization and warnings, with assertions retained (no NDEBUG), and then execute the resulting binary on the named witness and summary paths. Compilation has a 120-second timeout and mathematical execution a 600-second timeout. Existing binary, output, log or certificate paths cause refusal to overwrite. Successful certificates are `W4_high_cycle_certificate_v2.json` and `W5_low_cycle_certificate_v1.json`; their logs are `W4_high_cycle_run_v2.log` and `W5_low_cycle_run_v1.log`. The logs contain respectively `COMPLETE records=1001 evaluated=22512` and `COMPLETE records=336 evaluated=127547`. Actual SHA256 values of the sources, runners, summaries, witnesses and logs agree with their certificate fields and the permitted deliverables.

The W4 v2 certificate records source, runner, summary, witness and log digests, compile/run commands, complete status and timings. It does **not** record a plan digest or a binary digest. Its two plans are separately pinned by this manifest; no stronger binding is attributed to that certificate. The W5 classifier certificate additionally records the low-cycle plan digest and binary digest. This assembly did not inspect or reexecute either binary. The W5 binary digest remains an execution-record field rather than a freshly checked binary in this package. The completed high and low mathematical durations are 0.5171009998302907 and 1.8244478339329362 seconds; these are operational records and carry no mathematical implication.

The complete-orbit runner executes the digest-bound Python source under a 120-second timeout, requires successful exit and completed summary, and records source, runner, plan, summary, member and log digests. Its successful certificate is `W5_complete_local_orbits_certificate_v1.json`; its log is `W5_complete_local_orbits_run_v1.log`. The certificate's 14-orbit/21392-member counts and all its digest fields match the actual inspected summary, log and hashed artifacts. Its recorded duration is 0.4597670000512153 seconds. The source pins both input witness digests before processing, so its exact output chain links to the two classifier payloads. The complete-orbit summary independently includes the same full-member digest. There is no floating-point score comparison in these stages.

The first W4 attempt's compilation failure is disclosed in the allowed W4 deliverable and compiler-correction plan; that earlier attempt supplies no mathematical premise here. The successful retry used the unchanged mathematical source. Neither the earlier failed log nor unrelated W4 orbit postprocessing is needed or read for this combined proof. The plans' expected costs and historical advance registration are provenance, not a separate correctness theorem. Root's operational registration did not supply independent mathematical certification.

During assembly the complete witness and member files were hashed to confirm their actual locations and bytes. The two witness payloads were not manually inspected record by record or newly processed mathematically. The full member file was searched for the one literal U record, and selected complete-summary fields were read; not every saved ID/overlap was manually inspected. Their complete processing is the pre-existing named source/run evidence described above. This is an exact computational candidate proof with an explicit reproducibility and validation chain, not a claim of a fresh independent run. A reconstructing verifier must validate both program semantics and completed execution/output, including all reductions and exact tuple comparisons, before conferring a stronger status.

## 9. Closing the candidate theorem and limiting its scope

Sections 2–6 cover every separated rank-three partition through fourteen classes and every orientation, with the only exclusions justified by the exact safe inequality. Section 7 identifies the entire surviving universe as the fourteen disjoint full orbits and establishes their exact original scores and the nine required literal seed identifications. Section 3 proves every stated equivalence action preserves the score. Thus the listed seed orbits give all and only the partitions in the claimed strict interval, and the all-score>5 assertion also follows.

This package uses S-0001's definitions and literal sharp catalogue, and the specified original W4/W5 source/run payloads; it assumes no promoted auxiliary result. Inherited W3 specialized exclusions and range tables, the W5 supplementary analytic U derivation, and all rank-four or mixed-profile consequences are excluded. Local completeness alone does not establish a global compatibility assertion or the S-0001 upper bound. All conclusions in this document remain candidate until the required external checks are completed.
