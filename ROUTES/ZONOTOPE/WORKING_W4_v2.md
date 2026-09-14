# ZONOTOPE W4 derivation — v2

Status: **self-audited** for the complete proof below; same-family analytic check only. No mathematical computation ran. This adds a dense pair-saturation mechanism and does not close every five-class case.

## 1. Triangle constraint for saturated pair cuts

For a five-class all-separated partition, let `h(a)` be the five-bit incidence vector of the actual endpoints of frequency a, so its weight is exactly two. Suppose the pair cuts ij, jk, ki all have half-range eight. Choose their nonzero maximizing row differences `w_ij,w_jk,w_ki`. Equality in the eight-term row-difference bound says that `a dot w_st=1` forces the edge at a to cross pair cut st, equivalently `h_s(a)+h_t(a)=1` in F2. All three equations cannot hold simultaneously. Therefore no a has all three dot products equal to one.

For three nonzero binary linear forms, absence of output 111 implies their sum is zero. Indeed, if the forms are independent the output map is surjective. If they span dimension one they are identical and 111 occurs. If they span dimension two and any two coincide, their two distinct values can both be one, again yielding 111. The sole remaining case has three distinct forms in a two-dimensional space, whose sum is zero. Hence every saturated triangle obeys

    w_ij+w_jk+w_ki=0.                                      (T)

## 2. Nine saturated cuts: common vertex coordinates

Assume all pair cuts except possibly 12 are saturated. Equation (T) permits vectors u_i such that `w_ij=u_i+u_j` for every saturated edge: set u_3=0 and u_i=w_i3 for i=1,2,4,5. Triangles through3 verify every available edge not incident to3; the already chosen edges are automatic. Translate all u_i by u_1 so u_1=0. Nonzero saturated differences imply that u_3,u_4,u_5 and u_1,u_2 are pairwise distinct except possibly u_1=u_2.

For a frequency a let v(a) be the five bits a dot u_i, considered modulo complement. Let H=K5 minus12. Every edge of H crossing the v bipartition also crosses the actual endpoint incidence vector h(a). If v has a singleton part at any vertex among3,4,5, its active edges are a star of degree four. The equations force h to have weight one or four, a contradiction. Thus those three singleton patterns never occur.

If v has a singleton part at1 or2, the three active star edges force the actual endpoints to be exactly1,2. If v has a two-vertex part, its active graph is K2,3 with at most one edge deleted and is connected. The crossing equations force h to be v or its complement; exactly its two-vertex part is the actual edge. The zero pattern has no restrictions. These statements exhaust the quotient's sixteen patterns.

## 3. Repeated and distinct coordinate cases

If u_1=u_2, then the three other u values are distinct and nonzero, so their span has rank at least two. They cannot be independent: independence would supply a frequency with singleton pattern3. Therefore the rank is two and `u_3+u_4+u_5=0`. Every nonzero v pattern has a two-vertex part among3,4,5 and its actual edge remains wholly outside12. Thus Q_12 is supported only on the three nonzero frequencies in the kernel of the rank-two map. Every nonzero row functional on that two-dimensional kernel selects two frequencies; the row-difference identity gives

    r_12<=2.                                               (R)

If u_1 differs from u_2, all five u values are distinct, so their differences span rank at least three. Rank four would make the v map onto the full four-dimensional complement quotient and produce forbidden singleton patterns. Thus its rank is three. The image is a hyperplane in that quotient. Its nonzero defining functional is represented by an even-weight vector t in F2^5. Avoidance of singleton patterns3,4,5 forces `t_3=t_4=t_5=1`; evenness forces `t_1+t_2=1`. After exchanging1,2, take t_1=0,t_2=1. The image therefore contains exactly one singleton pattern, namely1, and each image pattern has two frequency preimages.

Let a_0 be the nonzero kernel frequency. There are four image patterns on which `v_1+v_2=1`: the singleton1 pattern and three patterns whose actual edges cross cut12. The singleton pattern's edge is12 and does not cross. All other nonzero patterns have noncrossing actual edges. Hence the Fourier support of Q_12 is exactly three two-element cosets of <a_0>, plus possibly a_0 itself. For any row difference w, if `a_0 dot w=1`, exactly one member of each two-element coset is active and at most the kernel frequency is also active, giving a bound four. If `a_0 dot w=0`, at most all six nonkernel support frequencies are active and the kernel frequency is inactive. Consequently

    r_12<=6.                                               (D)

This argument never uses endpoint orientations; discarding them is a valid upper bound.

## 4. Universal pair-sum bound and defect scope

Ten saturated pair cuts would in particular satisfy the preceding nine-cut hypothesis and contradict `r_12<=6`. If exactly nine are saturated, the pair sum is at most `9*8+6=78`. If at most eight are saturated, integrality gives at most `8*8+2*7=78`. Therefore every all-separated five-class partition satisfies

    P=sum_(i<j)r_ij<=78.

For `D=30-S`, this proves `P<=72+D` whenever D>=6. In particular it newly handles D=6 and7. It does not handle D=1,...,5 or larger class counts, and is not a resolution of S-0001. A useful next strengthening is to study eight saturated pair cuts, whose missing two edges are either adjacent or disjoint, and to exploit their jointly bounded omitted ranges rather than count saturated cuts alone.
