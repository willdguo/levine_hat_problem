# Simultaneous cuts attached to the high-deficit penalty

This optional model row is independent of the canonical third-target matrices. It assumes the fixed physical anchor and the orientation normalization of ../middle_third/POINTWISE_ORIENTATION.md. It is a local identity on each particular four-point exterior translate and the corresponding three kernel quotient positions. Formal positions are counted with multiplicity. Let \(k\) be the number of high exterior positions, and write \(H_{\rm raw}=\sum_{\rm high}(M-Q)\) for their total raw high deficit. Give the kernel, exterior low, and exterior high positions arbitrary nonnegative weights \(r,l,a\), respectively. We give a bound for \(rR+lL+a(A-H_{\rm raw})\). The coefficient of the raw deficit matters because the graph-native modes explicitly retain it as twice their unsigned column.

The pointwise orientation estimate gives \(-s\le2\Pr(\text{row cut})\) on every literal and \(q-s\le4\Pr(\text{both cuts})\). Thus the claimed weighted cost is at most \([3r+(4-k)l]d\) plus the expectation of twice the weighted kernel and low row cuts and four times the weighted high simultaneous cuts. Each quotient position here uses the mean over its two lifts.

On the opposite hat input let \(D\in\{0,1\}\) indicate whether the two physical anchor-endpoint hats differ, and \(U\in\{0,1\}\) indicate whether the selected row edge cuts the anchor direction. The bit \(D\) is fair and \(\Pr(U\ne D)=\delta=(1-M)/2\). On every high the two assigned edges connect one third hat to the two anchor endpoints. Put \(b=4-k\),
\[
 C_k=\max\{bl+ka,\ 2r+2l+(a-l)h\},\qquad
 h=\begin{cases}\min(2,k)&a\ge l,\\\max(0,k-2)&a<l.\end{cases}
\]
If \(D=1,U=1\), all row cuts have pair mean one half and at most one lift per high is simultaneously cut. The cut contribution is therefore at most \(V_{11}=3r+bl+2ak\). If \(D=1,U=0\), the two column cuts per high are opposite and the two row cuts equal. Its contribution is then bounded by \(V_{10}=2C_k\), using the same formal seven-position character count as in POINTWISE_ORIENTATION.md.

If \(D=0\), the two column cuts at each high are identical. Let \(j\) be the number of highs at which they are one. Conditioned on \(D=0\), the relative signs of distinct third hats against the common anchor endpoint are independent fair signs. Therefore \(j\) has the law of \(\sum_i c_iZ_i\), where the \(Z_i\) are independent fair bits and the \(c_i\)'s are the multiplicities of the distinct third hats. On \(U=1\) the cut contribution is \(V_{01}(j)=3r+bl+2aj\). On \(U=0\), the row functional descends to the three-dimensional quotient. If zero on the kernel it cuts either no points or all exterior points; otherwise it cuts two kernel and two exterior positions. Hence the contribution is at most
\[
 V_{00}(j)=\max\{2bl+4aj,\ 4r+\operatorname{top}_2(\underbrace{4a,\ldots,4a}_{j},\underbrace{2l,\ldots,2l}_{b},\underbrace{0,\ldots,0}_{k-j})\},
\]
where \(\operatorname{top}_2\) is the sum of the two largest entries of this four-entry list.

For each rational \(z\ge0\), first subtract the charge \(z1_{U\ne D}\), and maximize over the two choices of \(U\) pointwise, without any independence assumption on the actual row. Then restore its mean \(z\delta\). The result is the linear local inequality
\[
\begin{split}
 rR+lL+a(A-H_{\rm raw}) \le{}&[3r+bl]d +z\delta +
 \tfrac12\max\{V_{11},V_{10}-z\}\\
 &+\tfrac12\max_{c\vdash k}\mathbb E_{Z}\max\{V_{00}(\textstyle\sum_i c_iZ_i),V_{01}(\textstyle\sum_i c_iZ_i)-z\}.
\end{split}
\]
Here the integer partition \(c\vdash k\) is the complete list of positive third-label multiplicities, including the empty partition at \(k=0\). Taking the maximum is valid for every fixed assignment, whether third labels coincide or not. For fixed \(k,r,l,a,z\) the right side is affine in the actual \(M\); its larger value at the two slab endpoints is a uniform bound. Multiplying by the group-count mass gives a native local row. If unsigned columns are absent, one may instead charge the left-hand side as \(rR+lL+aA\) by adding \(ak(3n/2-1)\) to the upper coefficient on \(M\le n\). No bound or computation in the delegated receipt set presently uses this lemma.

In graph-native mode the four-high case admits a further split already represented by native mass \(F\). Use four representatives from a linear section and let \(\Gamma\) be the sum of their four actual assigned physical edges, as in main's r27-pair-graph-moments.tex. Then \(F\) is the four-high mass for which \(\Gamma\ne0\); it is the failed-square coordinate immediately before the five component-charge columns. When \(D=U=1\), simultaneously aligning all four row and column cuts requires even parity of the four representative column bits, since a linear row has even sum on these four positions. If the parity is odd the high contribution loses at least \(2a\). For an even-multiplicity third partition, \(\Gamma\) is zero or the anchor edge. On a failed square it must be the anchor edge, making the parity odd on all of \(D=1\). If the partition has any odd multiplicity, then \(\Gamma\) has a nonzero third coordinate, so parity is a fair bit even conditional on \(D=1\); the square is always failed. Thus for each fixed partition the \(D=1\) cost term uses \(\max(V_{11}-2a,V_{10}-z)\) on the odd fraction and \(\max(V_{11},V_{10}-z)\) on the even fraction. For an unfailed square only even-multiplicity partitions are admissible and parity is always even. Maximize over admissible partitions separately for each class. If the two resulting uniform upper coefficients are \(C_0,C_1\), the uniform row for the group-count mass has right side \(C_0P_4+(C_1-C_0)F\), irrespective of the sign of \(C_1-C_0\). Separate charges \(z\) are allowed because the anchor rejection probability applies on every fixed square. This uses exactly the native \(F\) defined for the linear section, not an arbitrary choice of four unrelated representatives.
