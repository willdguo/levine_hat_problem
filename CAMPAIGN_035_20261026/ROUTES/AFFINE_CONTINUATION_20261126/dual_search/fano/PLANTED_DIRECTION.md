# Coupling a maximizing direction to the price of a second Fano square

26 November 2026. Candidate extra inequalities. They are independent of the eight-case \(201/320\) pilot and its certificates.

Fix a maximizing two-high line \(\{b,c,h=b+c\}\), with total deficit \(\mathcal A\) and high-deficit sum \(U\). In the notation of [Projection](PROJECTION.md), the probabilities \(x_i\) and the masses \(Y_i,O_i\) can equivalently be defined using the high count of \((z,z+h)\) for a uniform exterior \(z\), its two high deficits and its two exterior low deficits. Put \(X(s)=\sum_{i=0}^2x_i s^i\), \(Y(s)=\sum_iY_i s^i\), \(O(s)=\sum_iO_i s^i\).

**A randomly based square at the fixed difference.** Draw a uniform exterior base \(z\) and an independent uniform direction \(v\in H\). Its four exterior positions are \(z,z+h,z+v,z+v+h\). Because \(z,z+v\) are independent uniform exterior points, the two pairs at difference \(h\) are independent and have the distributions above. Hence the count probabilities are the coefficients of \(X(s)^2\); count-weighted exterior high and low deficit expectations are the coefficients of \(2X(s)Y(s)\) and \(2X(s)O(s)\). The kernel total is \(D_h+D_v+D_{v+h}\), of mean \(\mathcal A-U+2R_*/3\). The proof uses independent exterior bases only at the specified fixed difference and remains valid when samples coincide.

Let \(B_{k,t}\) be **pointwise** lower bounds on \(tA+R+L\) for a seven-position Fano sample at high count \(k\), valid across the coefficient interval. Such prices are the \(\texttt{fano_bounds}\) of the checkpoint's \(\texttt{r26_flat_combined_verify.py}\), from the four tilted marked-flag comparisons in \(\texttt{r25-flat-trade.tex}\). A missing price can be replaced by zero. The hypotheses on each local price must hold on the proposed box. Averaging now gives
\[
 \sum_{k=0}^4 B_{k,t}\,[s^k] X(s)^2
 \ \le\ tA_*+L_*+\mathcal A-U+\tfrac23R_* . \tag{1}
\]
Here \(A_*,L_*\) are exactly the native means of the four exterior deficits, since all four individual positions are marginally uniform. No bound conditional on a uniform *kernel pair* has been applied with \(h\) fixed.

The left side of (1) is a rational quadratic \(F(p,\tau)\), where \(\tau=x_2\) is the same overlap used on the fixed-line master. On the compact polygon \(p_0\le p\le p_1,\ 2p-1\le\tau\le p\), lower affine supports can be constructed with arbitrary rational slopes \(\alpha,\beta\). The exact intercept is \(\min(F-\alpha p-\beta\tau)\) on the polygon. A quadratic achieves this minimum at a vertex, a stationary point on an edge, or a stationary point in its interior. If the stationary-point equations are singular and an interior minimizer exists, the quadratic is constant on its null direction through that point, and the same minimum occurs on the boundary. All necessary edge and nonsingular interior tests use rational arithmetic. [planted.py](planted.py) implements this construction and returns upper inequalities in the native coordinates and the shared \(\tau\). The high count already supplies \(p=\sum kP_k/4\). These inequalities may be used alongside any same-line rows for the final elimination of \(\tau\).

**Square based at a distinguished high.** Set the base equal to \(b\), keep \(h\), and use uniform \(v\). The total count is now \(j+2\) where \(j\) is the outside count. The actual seven deficits on each sample consist of the fixed kernel deficit \(\mathcal A-U\), the fixed sum \(U\) of the two high deficits, and the four outside deficits. Thus
\[
 tY_j+K_j+O_j
 \ \ge\big(B_{j+2,t}-\mathcal A+(1-t)U\big)x_j .
\]
On a band use the upper endpoint of \(\mathcal A\) and the lower endpoint of \(U\) for the archive's prices \(0\le t\le1\). This sign choice and the nonnegative zero lower bound are used by the same module.

**Type entry below the global \(5/8\) premise.** Suppose the dense containment \(E\subset C\) is given, \(w=p/2>0\), and the anchored high-pair and failed-triangle comparisons apply. Write \(H,L\) for the full-\(B\) expectations of the nonnegative high and low deficits, respectively. Independently sampling two uniform highs shows \(w\mathcal A\le2H+L\): for each possible sum there are at most \(|E|\) ordered pairs, and every sum is a low. Since \(S=d+w(M-d)-H-L\), it follows that
\[
 \mathcal A\le 2(M-d)+2(d-S)/w=3M-2+\frac{2(2-M-2S)}p .
\]
Consequently \(S>d+(p/2)(M-3/4)\) suffices for \(\mathcal A<M-1/2\), regardless of the sign of \(d-S\). The pinned failed-triangle pointwise comparison forces a genuine physical triangle on this minimizing line. As in the marked type classification, the two low lifts cannot both carry the predicted edges: that would make every physical vertex-incidence word on all seven lifts linear, of weight zero or four, inconsistent with the total of fourteen endpoints. Thus the physical marked line has type 17. For instance \(M=433/500,\ p=13/25\) gives type entry above \(S=14929/25000=0.59716\). This only establishes the indicated type on already-contained high sets. Other stopping, containment and high-only estimates from the checkpoint have their own hypotheses, so the verified numerical assembly still uses \(S>5/8\).
