# Four observed hats on a mixed physical triangle

**Theorem.** Fix any three distinct physical input hats \(X_0,X_1,X_2\) and any fourth hat \(u\). Suppose \(g\) on the six mixed head words may inspect these four signs and choose *any* physical output. Its continuation when the head is monochrome may inspect the entire input. Against any unrestricted opposing selector,
\[
            W(f,g)\le w=\mathbb E R_g\le 3/8+U/16,
            \qquad U=4V_2-1.
\]
Consequently, if \(U>2/5\), this class has a fixed gap to the unrestricted supremum.

Let \(n\) be the number of distinct labels on the twelve mixed input states, which all have probability \(1/16\). Label partitions suffice for the upper. Write \(h_0,h_1,h_2,h_u\) for the mixed physical scores in units of \(1/16\), so \(h_i(y)=\sum_s s_i y_{g(s)}\) for the twelve four-sign words \(s\). All other mixed scores vanish. Subtract the common monochrome head contribution \(m(y)=\mathbb E[1_{M_X} X_0 y_{g(X)}]\). Each outside adjusted monochrome score has magnitude at most \(1/4\). The true expected maximum equals the expected half-range by global output-sign reversal.

If \(n\le3\), condition on all \(n\) labels agreeing. This event has probability \(r=2^{1-n}\). Every mixed score then vanishes by antipodal input symmetry; collapsing the equal output labels and monochromatic input heads gives conditional expectation at most \(U/4\). On the complement, each half-range is at most \(1/2\), since for every distinct pair \(\mathbb E|X_i-X_j|=1\). The total is at most \((1-r)/2+rU/4\le3/8+U/16\).

For \(n\ge4\), put \(H=\max_{i<3} h_i\), \(L=\min_{i<3}h_i\). First use the unrestricted upper \(16w\le\mathbb E\max(H,4,h_u+4)\). For two sharper estimates, as in ONE_BIT.md sample two physical labels \(b,c\) from the output distributions conditional on \((M_X,u,X_0)=(1,+1,-1),(1,-1,+1)\) respectively. Then the adjusted monochrome contribution at \(u\) equals the average of \(a=2(y_b-y_c)\) in the chosen units. Convexity gives the two bounds
\[
\begin{aligned}
 16w&\le\max_{b,c}\mathbb E\max(H,4,h_u+a),\\
 32w&\le\max_{b,c}\mathbb E\max(H-L,4+\max(H,-L),4+|h_u|,H-h_u-a,h_u+a-L).
\end{aligned}
\]
The second display bounds the full range. The terms correspond to two heads, one head and an inactive outside hat, a pair of outside hats possibly containing \(u\), and a head with \(u\), respectively. For any two distinct outside hats the unadjusted difference of their monochrome scores is at most \(1/4\) in magnitude, since the pair remains independent fair conditional on \(M_X\). In both comparisons the maximum is over the \(n\) mixed labels and two fresh labels, permitting equality.

Two already proved reductions apply at any \(n\). When the output classes for the three directed quarters are disjoint for some cyclic order of the input head, apply ONE_BIT.md. When three distinct representatives of these quarters match at least eleven of the twelve mixed inputs, the unconditional one-sided mixed mismatch is at most \(1/16\) and the published physical triangle repair applies. The labels and their chosen representatives do not have to coincide across different input templates.

arbitrary.cpp enumerates all restricted-growth strings of length twelve. Each string has mixed states in lexicographic sign order, with \(u\) last. The counts settled successively are 88,574 by \(n\le3\), 4,075,283 by the first bound, 45,882 by the sharpened maximum, 90 by the two preceding reductions and 3,702 by the range bound. Of the original 4,213,597 partitions this leaves 66. Permuting the three input heads and simultaneously reversing all input signs preserves the comparison. The reversal negates all coordinate scores upon precomposing the rule with it, leaving the half-range unchanged. Renaming outputs by their order of first occurrence therefore groups the 66 into the seven orbits recorded in arbitrary_receipt.txt.

## Joint monochrome scores on the seven remaining orbits

Choose one fresh input sign \(v\) distinct from the head and \(u\). Condition all input hats other than these four on their signs divided by \(v\). This leaves five independent fair signs, the three heads, \(u\) and \(v\). The original response range is convex in the score vector, so it is an upper bound to condition first, compute the optimal response there, and average. Every remaining physical input action now equals either \(v\) or \(-v\); we allow both. This step suffices for countably many hats by their product law, or by the published finite-cylinder reduction.

For fixed input ratios the continuation is specified by eight actual physical output labels on the monochrome words. Pair the eight words by simultaneous reversal. With \(s=u/X_0\) and \(t=v/X_0\), write \(d_{st}\) for the negative of the difference between the two selected \(Y\) signs in that pair, taken in the order \(X_0=+1,-1\). Calling \(d_{--},d_{-+},d_{+-},d_{++}\) respectively \(a,b,c,d\), the adjusted contributions at \(u,v,-v\) in score units are
\[
              a+b,\qquad a+c,\qquad b+d.
\]
Indeed each monochrome word has mass \(1/32\), and only pairs with the opposite relative sign enter the difference from the common head score. The conditional expected optimum is bounded by
\[
    \frac1{16}\mathbb E\max(H,h_u+a+b,a+c,b+d). \tag{1}
\]
The dropped common head shift integrates to zero. Every \(d_{st}\) is a difference of actual physical output signs. Preserving this fact simultaneously for all four pairs is essential in these exceptional templates.

The second stage of arbitrary.cpp maximizes (1) over all eight monochrome choices. Each of the eight positions may use any of the original \(n\) labels, any previously seen new label or the next unused new label. For efficiency, precompute (1) for four ordered differences among the original \(n\) signs and two choices \(z,-z\) of one additional sign. When a candidate has \(k\) fresh physical labels, average this table exactly over \(2^k\) assignments of signs to their ratios against an independent fair \(z\). The resulting \(k\) signs are independent fair and independent of the \(n\) old ones. Ratios are averaged for each fixed choice of the eight actual labels before maximizing. The exact maxima are \(51/128\) on six orbits and \(25/64\) on the orbit aabcaadcdbdc. They are all less than \(2/5\). This completes the proof.

Compile and run the two standalone checks from this directory with assertions enabled.

    c++ -std=c++17 -O3 one_bit.cpp -o /tmp/one-bit-check
    /tmp/one-bit-check
    c++ -std=c++17 -O3 arbitrary.cpp -o /tmp/arbitrary-head-check
    /tmp/arbitrary-head-check

Every ordinary unrestricted strategy with the same mixed score matrix as an average of the twelve-word templates also satisfies the displayed Bellman comparison. The monochrome continuation is held fixed in each term. MOMENT_OBSTRUCTION.md gives a test and an explicit obstruction to this type of extension. Passing all single-chart anchor constraints does not presently supply the needed representation for an arbitrary optimizing selector.
