# Attainment of the unrestricted supremum and infinite rank on both sides

Let \(U=4V_2-1\). There is a deterministic measurable pair on the original independent fair infinite stacks with correlation \(U\). Every attaining pair has infinite-rank antipodal output graphs on both sides.

The pinned source `latex/r25-extremizers.tex` already proves deterministic attainment, infinitely many positive-probability output labels, and absence of antipodal ties. Its abstention proposition gives the two-event variational inequality below. The calculations here also quantify the loss at finite one-sided graph rank and relate the optimizer's lower conditional-score tail to escape from the components of any prescribed graph.

**Compactness of the correlation.** For any strategy pair write \(p_i=\Pr(f(Y)=i)\), \(q_j=\Pr(g(X)=j)\), \(F_{ij}=\mathbb E[1_{\{f(Y)=i\}}Y_j]\) and \(G_{ji}=\mathbb E[1_{\{g(X)=j\}}X_i]\). Independence gives \(u=4P-1=\sum_{ij}F_{ij}G_{ji}\); the sum is absolutely convergent since \(|F_{ij}G_{ji}|\le p_iq_j\). Bessel's inequality for the orthonormal coordinate functions gives \(\|F\|_{\mathrm F}^2\le\sum_i p_i=1\) and likewise for \(G\).

In a sequence with \(u_n\to U\), relabel the \(X\) coordinates for pair \(n\) so that the first \(n\) labels contain the \(n\) largest masses of the first selector in decreasing order, padding with zeros when necessary. Independently relabel the \(Y\) coordinates using the second selector's masses. Each relabelling is applied to the input stack of one player and the output labels of the other. The change of variables in the independent fair stacks preserves the payoff.

For a cell of mass \(p>0\), its first-moment row \(a\) satisfies \(\|a\|_2^2\le 2p^2\log(1/p)\). Indeed for finite unit \(w\), Jensen on the conditional cell and \(\mathbb E e^{t\langle w,Y\rangle}\le e^{t^2/2}\) give \(t\langle a,w\rangle/p\le t^2/2+\log(1/p)\). Minimize after division by \(t>0\), then take the supremum over \(w\); at \(p=1\) the row vanishes. The exponential bound follows from \(\cosh x\le e^{x^2/2}\). For \(n\ge k\ge2\), each label outside the first \(k\) has mass at most \(1/(k+1)\), so that
\[
  \sum_{i>k}\|F_{n,i\cdot}\|_2^2\le 2\log(k+1)/(k+1)
\]
by monotonicity of \(p\log(1/p)\) on \([0,1/e]\). The same holds for the rows of \(G_n\). Cauchy–Schwarz thus bounds the absolute contribution to the trace from outside the first \(k\)-by-\(k\) square by \(2\sqrt{2\log(k+1)/(k+1)}\).

Take a single diagonal subsequence on which all selector indicators \(1_{\{f_n=i\}},1_{\{g_n=j\}}\) converge weakly in \(L^2\) to functions \(a_i,b_j\) on their respective product spaces. This uses weak subsequential compactness of the unit ball of a separable Hilbert space, equivalently diagonal extraction against an orthonormal basis followed by the squared-norm bound. Each limit is nonnegative almost everywhere and every finite partial sum is at most one almost everywhere, by testing against nonnegative indicators. Thus \(\sum_i a_i,\sum_j b_j\le1\) off null sets. The moment entries converge by testing against the coordinate functions. The limiting rows satisfy the same norm and tail bounds by lower semicontinuity, or by first taking finite subsums of squared entries. The uniform square truncation estimate proves that the limiting moment trace is \(U\).

Add one fresh physical coordinate on each stack. Use a private independent uniform number to select label \(i\) with conditional probability \(a_i(Y)\) or the fresh dummy label with the remaining probability. Define the other selector using \(b_j(X)\) and an independent private uniform. Both ignore the fresh observation coordinate on the opposite stack. Their old moment entries equal the limits. The row for a dummy selection can have old-coordinate moments, but the other matrix has a zero column for the fresh independent sign. All trace terms involving a dummy therefore vanish. The independent kernels give exactly \(U\) after averaging over the uniforms. For fixed uniforms these are admissible deterministic selectors after reindexing the countable enlarged stacks, so every fixed value is at most \(U\). Equality follows for almost every pair of uniforms. This proves attainment.

**Strict finite-rank gap.** A graph of finite rank \(r=\sum_C(|C|-1)\) has flat probability \(2^{-r}\), meaning all signs are equal within each component. Suppose both directed output graphs have finite ranks \(r,s\), and \(r+s>0\). Take countably many independent copies of the entire original game, padding each copy with all auxiliary observed hats it requires. On each side use the first copy of the observed stack where that stack's output graph is nonflat, then use the original directed output in the corresponding own copy. In this prescription a “stack's output graph” is the graph **on the physical coordinates of that stack**, whose edges are the possible directed choices by its owner. A directed choice is realized by selecting its positive endpoint, with any fixed fallback on a tie. If both ranks are positive the first nonflat indices are almost surely finite. On different indices the product of directed half-differences vanishes. At the same index the previous joint flat tests cost \(2^{-(r+s)}\) per copy, while the original product already vanishes if either current graph is flat. Summing the geometric series gives a legal pair with correlation \(u/(1-2^{-r-s})\). If either rank is zero the original correlation vanishes. In particular
\[
                     u\le U(1-2^{-r-s}).
\]

Now suppose only the first graph has finite positive rank \(r\). By the [conditional root identification](../finite_five/GRAPH_RANK_RENEWAL.md), its correlation is an average of correlations in games with \(r+1\) independent physical signs on that output side, where Bob observes precisely those signs and reconstructs the rest of his observation from fixed conditional data. There are \(2^r\) antipodal input classes for Bob. The monochromatic class can be assigned a tie since the first directed half-difference is zero there for every choice. Each of the remaining \(2^r-1\) classes supplies at most one nonzero undirected edge for Bob, so his output graph has rank at most \(2^r-1\). The first output graph has rank at most \(r\). Apply the preceding finite-rank comparison in each conditional game, adjoining ignored independent coordinates to the short stack as needed. This yields the one-sided bound
\[
              u\le U\big(1-2^{-(r+2^r-1)}\big)<U.
\]
The strict inequality uses \(U>0\), for example from the cyclic three-hat strategy. Rank zero also gives a strict gap. By exchange of players, no optimizer has a finite-rank output graph on either side. Neither assertion identifies the numerical value of \(U\).

**A variational inequality for an optimizer.** Write \(T=A B\), \(k(X)=\mathbb E[T\mid X]\) and \(h(Y)=\mathbb E[T\mid Y]\) for an attaining deterministic pair. These variables are even under their respective global negations. For any even events \(E\) of \(Y\) and \(D\) of \(X\),
\[
 U\Pr(E)\Pr(D)\le\mathbb E[1_DT]+\mathbb E[1_E1_{D^c}T].
\]
To see this, keep both original directed choices outside their respective events. On its event each player instead uses the corresponding choice of an independent fresh copy of an optimal pair, evaluated on the new physical hats. The selectors can identify their own replacement events and use a common prescribed copy. If exactly one choice is replaced, its centered physical half-difference has expectation zero over the fresh stack on which it is evaluated, conditionally on both old stacks and the other fresh stack. The twice-replaced contribution has mean \(U\Pr(E)\Pr(D)\). Optimality of the old pair now gives the inequality.

In particular let \(E\) mean a finite graph on the \(Y\)-coordinates is flat, of probability \(p=2^{-s}\) at rank \(s\). Let \(L\) be the event on \(X\) that Bob's nonzero chosen endpoints are in different components of this graph, counting all other coordinates as singleton components. On \(E\times L^c\), Bob's half-difference vanishes. On conditioning on \(E\) the component signs are independent and fair, so for fixed \(X\in L\) Bob's half-difference has magnitude one with probability \(1/2\). Since \(|T|\le |B|\), this gives, for all even \(D\),
\[
 \mathbb E[1_D(pU-k)]\le \tfrac p2\Pr(L\cap D^c).
\]
In particular \(\mathbb E[(pU-k)_+]\le (p/2)\Pr(L)\), on taking \(D=\{k<pU\}\). Taking larger and larger heads that connect the first \(m\) labels gives \(\Pr(L)\to0\) by countability, although \(p\) tends to zero. With \(D=\{k\le0\}\), the inequality gives \(U\Pr(D)\le\Pr(L)/2\) for each head, so \(k>0\) almost surely. Exchanging players gives \(h>0\) almost surely. In particular ties have zero probability on both sides at every optimizer. If one also takes \(D\) to be the flat event of a rank-\(r\) graph on the \(X\)-coordinates and denotes the analogous two escape probabilities by \(e_f,e_g\), then
\[
                 2U\le 2^s e_f+2^r e_g .
\]
This follows from \(\mathbb E[1_D T]\le2^{-r-1}e_f\) and \(\mathbb E[1_E1_{D^c}T]\le2^{-s-1}e_g\). The event-dependent inequality retains more information than this last scalar consequence.
