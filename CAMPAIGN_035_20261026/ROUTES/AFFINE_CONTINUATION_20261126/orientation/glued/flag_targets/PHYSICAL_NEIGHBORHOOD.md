# Near flag-predicted target triangles in the unrestricted physical game

Fix, on each stack, a countable family of physical test triangles whose four-state symbols are independent and uniform. Disjoint triangles and triangle cacti are examples. The actual selectors are unrestricted. Let \(I(T)\) predict Alice's output triangle from the mixed flags of the opposite family, and \(J(S)\) predict Bob's from the other flags. Define \(\delta_f,\delta_g\) as the respective probabilities that a **nonzero** antipodal edge is not contained in its predicted triangle. Set \(\delta=\delta_f+\delta_g\) and \(U=4V_2-1\). If \(\delta\le1/672\), then
\[
                4P-1\le3/8+U/16.
\]
Thus any pair achieving more than this Bellman comparison must fail every such prediction on mass greater than \(1/672\). The proof uses the [flag-target theorem](FLAG_TARGET_THEOREM.md), including its two one-sided discrete prediction comparisons.

First give the activity experiment a target-compatible edge by replacing every missed or tied edge by any fixed nonzero edge in the predicted triangle. For fixed \(Y\) on a nonzero change, the two distinct row-edge marks on \(X\) are independent fair bits even when their physical edges share an endpoint. Thus the decrease in joint activity against Bob is at most \(\Pr(I_{\rm old}=1,I_{\rm new}=0\mid Y)=1/4\). A tie cannot lose activity. The second replacement satisfies the same estimate with the stacks exchanged. The resulting unsigned two-cut probability \(W'\) is at least \(4P-1-\delta/4\). The repaired target policies use only the flags; their choice of edge inside a target can see everything.

If \(4P-1\le2/5\), the assertion already follows from \(U\ge2/5\). Otherwise the average of the two one-sided flag prediction payoffs from the cited proof is at least \(9W'/4>9/10-9\delta/16\). Interchange players if needed so one such payoff \(F_A\) has \(\epsilon=9/10-F_A\le9\delta/16\). Both payoffs are at most \(9/10\). The target rules in this auxiliary game are still \(I,J\). Only an active predicting control is appended to Bob's action. Bound it conditionally, also if the appended control is randomized.

We show that some actual indices \(i,j\) satisfy
\[
  \Pr(S_i=1,J\ne j)+\Pr(T_j=1,I\ne i)\le70\epsilon.
\]
Use \(p=3/4,q=1/4\) and the notation of the discrete prediction proof. Let \(a=\Pr(I=i)\) be the largest target mass and \(h=\sup_j\Pr(I=i,T_j=1)\). The bounds preceding its equation (4) and following it give
\[
 a\ge3/5-32\epsilon/3,\qquad
 \max(h,1-a)\ge3/20+3a/4-8\epsilon/3 .
\]
Since \(\epsilon\le9/(16\cdot672)=3/3584\), the second lower bound exceeds \(1-a\) and gives \(h\ge3/5-32\epsilon/3\). It also exceeds \(pa\), so Bessel's inequality there ensures the supremum is attained at some \(j\).

Put \(D=p+(a+p^2)/2-2h\). On \(S_i=1\), the action targeting \(j\) and predicting \(i\) beats any action predicting another control by at least \(h-9/16\ge1/70\), using the same column-sum computation as in the exact proof. The left-endpoint value in its secant bound (5) is at most \(3h/2+\max(D,0)\), and the upper endpoint is at most \(p+h/2\). This holds for either sign of \(D\) and also for a degenerate interval. Consequently the displayed \(459/512\) upper bound in the proof becomes
\[
 F_A\le459/512+3(h-a)/16+pq\max(-D,0).
\]
It implies \(-D\ge(9/10-459/512-\epsilon)/(pq)\ge1/70\). Thus an action predicting \(i\) but targeting a different index also loses at least \(1/70\) at every \(S_i=1\).

Let \(r_B\) be the probability Bob fails to both target \(j\) and predict \(i\) on \(S_i=1\). Enforcing both actions there gains at least \(r_B/70\). Thereafter, on every \(T_j=1\) the score when Alice targets \(i\) is exactly \(3p/2\). For another target \(k\) the base payoff is at most \(p\), and its bonus is at most \(\Pr(S_k=1,S_i=0)/2=pq/2\), because the enforced Bob control on \(S_i=1\) cannot predict \(k\). Enforcing Alice's target therefore gains at least \((p^2/2)r_A\) for \(r_A=\Pr(T_j=1,I\ne i)\). The modified rules' score remains at most \(9/10\); hence \(r_A+r_B\le70\epsilon\), proving the desired localization.

Return to the original physical pair. On the antipodally invariant tie event of either player, set their common choice to a fixed label of the extracted target triangle. Both directed differences and the full correlation remain unchanged. When the observed extracted triangle is mixed, the total probability of choosing outside the required opposing physical triangle is now at most \(\delta+r_A+r_B\le(1+70\cdot9/16)/672=323/5376<1/16\). The [small-escape renewal lemma](../../../renewal/SMALL_ESCAPE_RENEWAL.md) therefore gives \(4P-1\le3/8+U/16\). The argument never assumes that the actual output graph itself is a cactus, or that its nonzero edges outside the test triangles are bounded in number.
