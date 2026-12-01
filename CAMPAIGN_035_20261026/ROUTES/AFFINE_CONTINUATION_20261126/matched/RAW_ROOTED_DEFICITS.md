# Rooted probabilities for the unsigned high deficit and its signed correction

In the dense sampler use the conventions of `CONDITIONAL_CUTS.md`. On a numerical high \(x\), write \(X(x)=M-Q_x\) and \(D(x)=M-s_x\), where the raw and signed scores both average the two anchor lifts. Then
\[
    0\le X(x)\le T=M-d,\qquad 0\le D(x)-X(x)=8n_x\le4 .
\]
Here \(n_x\) is the pair-averaged probability of a negative product of the players' two oriented contrasts. At a fixed input, this event requires the opposite stack to cut the actual physical column edge; distinct physical hats have a fair parity, so the probability is at most one half. This argument also gives the upper bound after averaging two lifts.

Let \(X_j\) and \(A_j\) denote the unnormalized expected total of \(X\) and \(D\), respectively, on all sampled highs when the four-point high count is \(j\). The native pair-graph block stores \(X_j/2\) for \(j=1,2,3,4\) as extra local variables. For a high-supported mark \(w\ge0\) let \(W_j\) denote its corresponding expected total. The rooted lexicographic comparison of `../dual_search/LEX_COUNTS.md` implies
\[
          W_4\le H_3(p)\sum_jW_j,\qquad
          W_1\le H_3(1-p)\sum_j W_j .                                   \tag{1}
\]
Conditional on a fixed exterior high root, the assigned weight is fixed, and the three other vertices have zero-sum constraint with this prescribed root. Applying the three-set compression bound to the highs or lows bounds the probability that they are all high or all low. Weight each of the four possible root positions and sum. The argument does not condition on the sampled inner plane.

Apply (1) to the actual marks \(X,\ T_0-X,\ D-X,\ 4-D+X\), where \(T_0=3n/2-1\) and \(n\) is the upper end of the coefficient interval. These are all nonnegative. Their respective five-count sums are
\[
 X_j,\qquad jT_0P_j-X_j,\qquad A_j-X_j,\qquad 4jP_j-A_j+X_j .
\]
They give eight rational global inequalities involving existing native auxiliary columns. The implementation appends them as *cross-group* rows, because each group's unsigned columns have to be added before using (1). For the density interval use the monotone caps \(H_3(q)\), \(H_3(1-p_0)\) as in the cited lexicographic comparison. No approximation of a signed deficit by an unsigned one is used.
