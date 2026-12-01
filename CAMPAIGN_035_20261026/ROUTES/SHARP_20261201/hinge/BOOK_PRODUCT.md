# Compensation on products of large book cosets

Consider the maximizing rank-three raw anchor of the 28 November physical-extension paper at Git commit \(\mathtt{5e7b1d9b}\). Write \(B(y)=\sum_{v\in H}R_g(yTv)\), \(H=\mathbb F_2^3\) in anchor coordinates, and \(C=727/224\). The following comparison addresses the case that every member of \(G=\{B>L\}\) is a book extension with its fixed physical interior. It needs no density cap from the older affine sampler. At the published \(L=323/100\) the family and anchor-type hypothesis is already part of that paper. At the smaller cutoff \(L=155/48\) the inequality here applies to a common book family; an unrestricted numerical theorem at that cutoff additionally needs an exhaustive common-family reduction and the corresponding non-book comparisons.

**Claim.** For \(155/48\le L\le323/100\) under the stated book hypothesis, \(\mathbb E B\le L\).

It suffices to establish the pair inequality at the lower cutoff \(L_0=155/48\) for every possible pair of physical books on the same oriented anchor, without assuming that the game already classifies all cosets at \(L_0\). Write \(\Delta_0=C-L_0\), \(d_y=C-B(y)\). For \(y,y'\in G\) we prove
\[
 B(yy')\le L_0-\Delta_0+\tfrac12(d_y+d_{y'}). \tag{1}
\]
Indeed \(d_y+d_{y'}<2\Delta_0\) and \(B(y)\le C\) by the book price. The conclusion for a higher cutoff follows by the same averaging with a weaker pair inequality.

**Physical coordinates of the product.** In the standard book representation let \(c=6,\ K=\{0,1,4,5,8,9,12,13\}\); two hubs are 0,1, and the seven leaves, labeled 2 through 8, correspond in order to \(K\setminus\{0\}\). Position \(c\) joins the two hubs; the ordered edges at \(t,t+c\), for \(0\ne t\in K\), go respectively from hub 1 and hub 0 to the same leaf. Write
\[
 F_x(r)=\sum_{v\ne0,c} A_v(x)(-1)^{r\cdot v},\qquad
 d_x(r)=\max_s F_x(s)-F_x(r).
\]
For every actual large book the seven equally weighted leaf exteriors in the cited paper imply \(\mathbb E_X d_X(r_y(X))\le(7/4)d_y\) for its actual output frequency. This is an upper bound on the **unconditioned** mean loss, with the physical selector unchanged.

Normalize the first chart and align the second on the seven fixed interior positions as in the book paper. We spell out the orientation convention that is used here. The oriented leaf positions in a book point from a hub to its leaf. On the interior the vertices of degree at least three identify the hubs (in the star only its known hub is identified). An additional global reversal and Walsh reorientation between the two chart descriptions therefore has to fix at least six interior edge orientations. A nonconstant character on the interior is negative four times, hence the relative global reversal is positive and the relative Walsh change is trivial on \(H\). A common original reversal is absorbed by changing \(X\) to \(-X\) in all expectations. A common Walsh shift on the original anchor can be absorbed in both decoded frequencies; the remaining factor at a product witness is a fixed sign for that position, which is harmless since a directed witness may be reversed. With these conventions the frequencies \(r=r_y(X),s=r_{y'}(X)\) restrict to the same old frequency on \(H\), and so \(s=r\) or \(r+a\), where \(a\) is the anchor normal.

Each actual fourth hat sign is \((-1)^{b+r\cdot e}\), or \((-1)^{b'+s\cdot e'}\), for fixed \(e,e'\notin H\) and possible fixed bits \(b,b'\). The two lifts differ by a vector of \(H\). Translating the exterior by \(T(e+e')\) and simultaneously reversing all signs when necessary leaves \(B\) unchanged. At the eight positions of \(B(yy')\) the resulting sign of the selected hat can therefore be written
\[
                 (-1)^{r\cdot v}\cdot
                 \begin{cases}+1&s=r,\\ -1&s=r+a,\end{cases}
                 \qquad v\in H .
\]
Any fixed Walsh phase depending only on \(v\) is absorbed by flipping that position's witness. At a zero range any distinct pair may be used for the finite rule, including unused hats. The old frequency including the possible common normalization shift is left free in the verifier, which relaxes the actual game.

There are three normal representatives. For \(a=3\) the two hubs and all seven leaves are common; for \(a=2\) the seven leaves and hub 1 are common, and the other hub can coincide or differ. For \(a=1\) the two hubs and the three leaves of \(K\cap H\) are common. Their positions identify both hubs and align the three fixed leaves. The four remaining slots can have an arbitrary partial injection between charts, with new leaves distinct from the reference vertices. In the verifier these four slots have leaf labels \(2,4,6,8\). When a translation of the four slots by \(H\cap K\) makes at least three agree, one can use the representatives for zero or one changed leaf. This translation fixes \(H\) pointwise and \(c\); its action on \(K\) adds a fixed vector of \(K\cap H\) according to the nonzero exterior functional. The affine permutations on the four positions induced by the symmetries of \(K\cap H\) and its translates are transitive on the missing slot, so a single replacement can be placed at the last slot. A simultaneous relabeling of the old basis permutes the eight product positions and does not change their sum. All other partial injections are directly included; no three-chart or pairwise-compatibility theorem is needed.

**Finite inequality.** For each quoted physical-overlap type set \(x,x'\) to the corresponding nine head words on their actual shared signs and define
\[
 D_X(r,s)=d_x(r)+d_{x'}(s),\qquad
 t_0=\tfrac72\Delta_0 .
\]
Provided \(r,s\) are the actual decoders, \(\mathbb E D_X\le(7/4)(d_y+d_{y'})<t_0\). If already \(\mathbb E\min_{s|H=r|H}D_X(r,s)\ge t_0\), this pair cannot occur. Otherwise the verifier checks the following. For any eight ordered physical test pairs \(A'_v\), there exists a nonnegative total price \(\lambda\ge1/2\), possibly paid separately on disjoint groups of positions, such that the priced upper for the eight signs at actual shared decoder loss \(t_0\) is at most \(L_0\). On a group \(I\) the rigorous priced upper is
\[
 \mathbb E_X\max_{r,s:\,s=r\ {\rm or}\ r+a}
 \left[\sum_{v\in I} A'_v(X)(-1)^{r\cdot v}
         (-1)^{1_{s\ne r}}-\lambda_I D_X(r,s)\right]
 +\lambda_I t_0 .
\]
All expectations use independent, unconditional physical signs; the choice of the prices depends only on the prescribed ordered pairs, not on their signs. The actual objective, after the verified upper at budget \(t_0\), is consequently bounded by
\[
 L_0-\lambda\left(t_0-\tfrac74(d_y+d_{y'})\right)
 \le L_0-\Delta_0+\tfrac12(d_y+d_{y'}),
\]
where the last step uses \(\lambda\ge2/7\). Choosing true score witnesses proves (1).

[physical_book_check.py](physical_book_check.py) prices a singleton or any tested prefix at \(k/4\), with \(k\in\{2,3,4,6,8,12,16,24,32,64,128\}\). Once old frequencies are fixed modulo \(a\), the two representatives can be jointly minimized in loss separately at each possible product sign, leaving eight restrictions and two sign choices. Any unassigned suffix is upper bounded by the sum of its largest individual priced caps. A passing prefix therefore certifies every physical completion. When adding an edge the checker tries every ordered pair of known vertices, an old and a new vertex in either order, or two ordered new vertices. Fresh labels are named in order of appearance, and their independent signs are integrated explicitly. At the final position it computes the joint price for every remaining endpoint possibility. All inequalities are integer comparisons after a common positive scaling; the branch-order and the number of checked prefixes have no role in validity.

The default check verifies five representative cases. The second command covers the remaining partial injections, including every allowed two-slot overlap at \(155/48\).

    python3 -B physical_book_check.py
    python3 -B physical_book_check.py --extra

The [standard transcript](product_standard.jsonl) records five passes. The [partial-overlap transcript](product_overlaps.jsonl) records 189 cases, of which 165 are incompatible with the two cost budgets and the remaining 24 pass the product check. The other twenty of the 209 partial injections have an alignment agreeing on three or four slots and are covered by the standard run. A common lower price was required for each actual witness tuple, not just an independently optimized conditional value at every physical input. In the scaled calculation the fourfold score entries have magnitude at most 32, the summed two-book loss is at most 56, and the largest integer price is 128. These operations fit in signed 16-bit integers, word sums use signed 64-bit integers, and the final rational comparison is scaled exactly. At this cutoff the leaf caps are far below the signed 64-bit bound after scaling (even a bound of \(32+128\cdot56\) before division by four suffices).

**Averaging.** Let \(\rho=\Pr(G)>0\); at \(\rho=0\) the result is immediate. For independent \(y,y'\) uniform in \(G\) their product law has density at most \(1/\rho\) relative to the original finite group law, by counting the admissible first factors. Applying (1) and \((x)_+\ge x\),
\[
 \mathbb E(L-B)_+\ \ge\ \rho\,\mathbb E_{G,G}(L-B(yy'))_+
 \ \ge\ \rho\,(L-L_0+\Delta_0)-\mathbb E[1_G d_y]
 \ \ge\ \mathbb E(B-L)_+ .
\]
The last step uses \(L-L_0+\Delta_0\ge C-L\). This is the claimed ordinary-coset payment. For reference the one-anchor proof at \(L=323/100\) in the original paper paid only \(31\Delta/32\) before this comparison.

## Sharp cutoff for a common book family

The same pair inequality (1) holds at \(L_0=16/5\), with \(\Delta_0=C-16/5=51/1120\) and \(t_0=51/320\). Thus \(\mathbb EB\le16/5\) whenever all cosets with \(B>16/5\) are books on the same physical anchor. If several families occur, the pair estimate and the averaging still pay the book excess using ordinary-coset deficits. Paying several different families out of the same deficits requires a separate estimate.

For the exact check, a group consisting of any two adjacent suffix positions is bounded by maximizing the joint priced cap over their two physical ordered pairs. At each tuple we may take the smaller of the joint price and the sum of the two singleton prices. To calculate the largest such upper bound we iterate over endpoints in decreasing singleton-cap order, discarding a tuple only when its available upper bound is no greater than one already recorded. Disjoint two-position groups have separate prices. The total price in every branch is at least \(1/2\), as before.

Here is the symmetry that reduces the normal-1 case to ten checks. Put \(D=K\cap H=\{0,4,8,12\}\), \(e=1\), and write a chart's exterior slots as \(e+i\), \(i\in D\). Let \(A\in\operatorname{GL}(D)\), and in the two charts independently choose \(b_1,b_2\in D\). Act on chart \(k\) by the linear map which agrees with \(A\) on \(D\), fixes the hub position 6, and sends \(e\) to \(e+b_k\). Its restriction to \(H=D\oplus\langle6\rangle\) is the same map \(T\) in both charts. The three fixed leaves are permuted identically; the two exterior slot sets move by \(i\mapsto Ai+b_k\). Physical sharing is therefore preserved when the shared and fresh hats are relabeled according to this slot change. Both loss functions are unchanged after applying the induced dual maps to their frequencies.

To check the product sign, let \(q\) be the common old frequency. In the transformed charts the sign from the two new bits acquires \((-1)^{q(b_1+b_2)}\), and at an old position \(v\) its character is \((-1)^{q(Tv)}\). Thus the product positions are permuted by \(v\mapsto Tv+b_1+b_2\). This preserves the eight-position sum, including the possibility that position zero moves. No conditional sign changes occur at the test pairs. The group on common-label pairs \((i,j)\) is exactly the action used by the checker, \((i,j)\mapsto(Ai+b_1,Aj+b_2)\). The six permutations of the three nonzero elements of \(D\) are its six linear automorphisms, and unnamed fresh labels within a chart are interchangeable.

    python3 -B physical_book_check.py --cutoff 16/5 --pair-suffix
    python3 -B overlap_orbits.py --cutoff 16/5

The [five standard checks](target_product_standard.jsonl) pass. The [ten normal-1 checks](target_product_orbits.jsonl) have orbit sizes \(1,16,24,16,4,48,12,48,32,8\), summing to 209. The last orbit has minimum mean shared-frequency loss \(3/16>51/320\), and each other orbit passes the pair inequality. The [orbit checker](overlap_orbits.py) explicitly lists every partial injection before grouping. The averaging above with \(L=L_0\) proves the stated common-book conclusion.

In fact the book excess costs at most half the available ordinary deficit. Require every individual price to be at least \(4/7\), so the grouped total has the same lower bound. The [standard cases](target_half_budget_standard.jsonl) and [all overlap orbits](target_half_budget_orbits.jsonl) still pass; append `--min-price 4/7` to each preceding command. Since \(t_0-\mathbb E D_X\ge(7/4)((B(y)-L)+(B(z)-L))\), each pair of high books now satisfies
\[
 L-B(yz)\ge (B(y)-L)+(B(z)-L).
\]
Apply the product density argument to just the subset \(G_{\rm book}\) of high cosets belonging to this common family. This gives \(\mathbb E(L-B)_+\ge 2\,\mathbb E[1_{G_{\rm book}}(B-L)]\) even if other kinds of high cosets occur at the same anchor.
