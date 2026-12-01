# Balancing the two colors at an equivalent anchor

Use the notation of the neighboring `orientation/MATCHED_PAIR.md` for a maximum anchor \((a,e)\), \(e=\{i,j\}\), of coefficient \(M\ge17/20\). Form the graph whose edges are the physical row choices \(r(y)\) with positive probability. For each connected component \(C\), let \(d_C=\alpha_0(C)-\alpha_1(C)\) be its contribution to the difference of the two even-endpoint agreement masses. Flipping the anchor bits on a whole component leaves \(a\cdot r(y)\) unchanged for every input, since each row edge has both endpoints in a single component. The physical maximum at edge \(e\), its coefficient and its agreement event therefore remain valid. Within that component the flip reverses \(d_C\).

If \(\max_C|d_C|\le\epsilon\), successively choose the flip that minimizes the absolute running signed sum. Inductively this absolute sum never exceeds \(\epsilon\). The total even agreement mass satisfies \(\alpha_0+\alpha_1\ge1/2-\delta=M/2\). Thus the resulting equivalent maximum anchor \(a'\) has \(\beta=\min(\alpha_0,\alpha_1)\ge M/4-\epsilon/2\). It cannot be the zero direction because \(M>0\). Recompute the containing exterior, its relative high density \(p\), and its third-hat collision mass \(\nu\) for \(a'\); those quantities need not be preserved.

If the dense branch at this new anchor has \(p\le3/4\), then the orientation inequality gives
\[
  2S\le 2-M+p(3M/4-1/2+\epsilon/2)+\sqrt{\nu/8}.
\]
The coefficient of \(p\) is nonnegative for \(M\ge17/20\), and the right side decreases with \(M\) when \(p\le3/4\). In particular, \(\epsilon\le1/500\) and \(\nu\le1/16000\) imply
\[
 2S\le401/320+3/4000+1/\sqrt{128000}<2(1571/2500).
\]
The final margin before the square root is \(117/40000\), whose square is larger than \(1/128000\). This gives a conditional dense-chart exclusion. Equivalently, above the proposed signed score, either one row component has imbalance larger than \(1/500\), or the balanced equivalent anchor must have a higher density or a more concentrated third-hat distribution. No bound on the original anchor's density or third-label masses is transferred to a different anchor. If its new high set is sparse the separate archived sparse comparison covers it at this threshold.
