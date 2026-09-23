# Balanced-matrix bound for measurable strategies — candidate proof, version 1

Status: **candidate**. Identifier: `BALANCED_MATRIX_BOUND_v1`. Every new mathematical assertion and deduction in this file has status **candidate**. This proof has no promoted mathematical dependencies. Its exact claim is frozen in `CLAIM_CONTRACT_v1.md` in this directory.

## Theorem and conventions

Let \(m\) be a positive even integer, \(n\) a positive integer, and \(M\in\{0,1\}^{m\times n}\) a matrix with pairwise distinct labelled columns, each containing exactly \(m/2\) ones. Rows may repeat. Let \(\mathcal P_n\) be the set of every partition of the labelled columns \(\{1,\ldots,n\}\) into nonempty classes. For \(\tau\in\mathcal P_n\), with one independent fair bit \(e_c\) for each actual class, put
\[
A_M(\tau)=\mathbb E_e\max_{1\le r\le m}\sum_{j=1}^{n}M_{rj}e_{c_\tau(j)}.
\]
Here \(c_\tau(j)\) is the class containing \(j\), the bit for that class is shared by all its columns, and the maximum includes every row of \(M\). There are finitely many partitions of this finite nonempty column set, so the maximum over \(\mathcal P_n\) exists. Its value lies between zero and \(n\), because every summand does.

Let \(S=\{-1,1\}^{\mathbb N}\), with \(\mathbb N=\{1,2,\ldots\}\), carry its product sigma algebra and fair product measure \(\nu\). For independent stacks \(X,Y\) of law \(\nu\), a measurable strategy pair \(f,g:S\to\mathbb N\) succeeds when
\[
X_{f(Y)}=1\quad\text{and}\quad Y_{g(X)}=1.
\]
Thus Player 1 applies \(f\) to the other player's stack \(Y\) and selects a coordinate of \(X\), while Player 2 applies \(g\) to \(X\) and selects a coordinate of \(Y\). Write \(V_2\) for the supremum of this success probability over all measurable strategy pairs. We prove
\[
V_2\le\frac1n\max_{\tau\in\mathcal P_n}A_M(\tau).
\]

## Measurable versions of the strategies

It suffices to work with functions defined everywhere and measurable for the product sigma algebra. To justify the possible completed-measure convention, let \(h:S\to\mathbb N\) be measurable for the completion of \(\nu\). For each \(k\), the set \(\{h=k\}\) differs from a product-measurable set \(B_k\) by a null set. Outside the union of those countably many null sets, the sets \(B_k\) are exactly the fibres of \(h\). Define \(h_0(x)\) to be the least \(k\) for which \(x\in B_k\), and define \(h_0(x)=1\) when there is no such \(k\). Its fibres are product-measurable: for \(k>1\), the fibre is \(B_k\setminus\bigcup_{i<k}B_i\), and its fibre at one is the union of \(B_1\) and the complement of \(\bigcup_i B_i\). Thus \(h_0\) is product-measurable and equals \(h\) almost surely. A strategy given only almost everywhere can first be extended arbitrarily on its null exceptional set in the completed space, then treated in the same way.

Replacing \(f,g\) by these versions leaves success probability unchanged: any change in the success event is contained in the union of \(\{Y:f(Y)\ne f_0(Y)\}\) and \(\{X:g(X)\ne g_0(X)\}\), both null because the respective marginal distributions are \(\nu\). Fix, henceforth, any everywhere-defined product-measurable pair \(f,g\). The argument below gives the same bound for every such pair, without approximating the strategies or bounding their chosen coordinates.

## The coupled stacks have the game's exact distribution

Take a sequence \(R=(R_k)_{k\in\mathbb N}\) of independent uniform elements of \(\{1,\ldots,m\}\), an independent uniform element \(J\) of \(\{1,\ldots,n\}\), and a random stack \(Y\) of law \(\nu\) independent of \((R,J)\). All these variables can be taken as coordinate functions on the product of their stated probability spaces. For every column \(j\) and coordinate \(k\), define
\[
Z_k^j=2M_{R_k,j}-1,\qquad Z^j=(Z_k^j)_{k\in\mathbb N},\qquad X=Z^J.
\]
For fixed \(j\), balance gives
\[
\mathbb P(Z_k^j=1)=\frac{m/2}{m}=\frac12,
\qquad
\mathbb P(Z_k^j=-1)=\frac12.
\]
Different coordinates of \(Z^j\) are functions of different independent \(R_k\). Consequently, for any distinct indices \(k_1,\ldots,k_t\) and any signs \(s_1,\ldots,s_t\),
\[
\mathbb P\bigl(Z_{k_1}^j=s_1,\ldots,Z_{k_t}^j=s_t\bigr)=2^{-t}.
\]
These are exactly the finite-coordinate probabilities defining \(\nu\), so \(Z^j\) has law \(\nu\). Conditional on every value \(J=j\), independence of \(J\) from \(R\) gives this same law for \(X\). Mixing over the finitely many equally likely values of \(J\) therefore gives law \(\nu\) for \(X\) as well. Since \(X\) is a measurable function of \((R,J)\) and \(Y\) is independent of that pair, \(X\) and \(Y\) are independent. Thus the success probability evaluated in this construction is exactly that of the original fixed pair \((f,g)\) in the game.

The stacks \(Z^1,\ldots,Z^n\) can be dependent on each other. No independence between them has been asserted or will be used.

## The column partition and its exact conditional bit law

Fix a row sequence \(R\). Every \(Z^j\) is then fixed. Define the positive integers
\[
k_j=g(Z^j)\qquad(j\in\{1,\ldots,n\}),
\]
and define a partition \(\tau_R\) of the labelled columns by
\[
i\sim_{\tau_R}j\quad\Longleftrightarrow\quad k_i=k_j.
\]
Equality of integers is an equivalence relation, so its nonempty equivalence classes form an element of \(\mathcal P_n\). For each such class \(c\), write \(k_c\) for its common value and define
\[
e_c(Y)=\mathbf 1_{\{Y_{k_c}=1\}}.
\]
The integers \(k_c\) for distinct classes are distinct, by the definition of \(\tau_R\). The partition and these integers depend only on \(R\), not on \(Y\). For this fixed \(R\), integration with respect to the independent law \(\nu\) of \(Y\) therefore gives, for every choice of bits \((b_c)_{c\in\tau_R}\),
\[
\mathbb P_Y\bigl(e_c(Y)=b_c\text{ for every }c\in\tau_R\bigr)=2^{-C(\tau_R)},
\]
where \(C(\tau_R)\) is the number of classes. This follows by applying the product law of \(Y\) to the finitely many distinct coordinates \(k_c\). It is precisely the joint law of the independent fair bits in the definition of \(A_M(\tau_R)\). Columns in the same class retain one shared bit. No additional independent bits are introduced for repeated column occurrences within a class.

## Pointwise bound and integration

For fixed \(R,Y\), the only remaining random choice is the uniform independent column \(J\). If \(J=j\), then \(X=Z^j\), so success for the fixed strategy pair is exactly the event indicated by
\[
\mathbf 1_{\{Z^j_{f(Y)}=1\}}\mathbf 1_{\{Y_{g(Z^j)}=1\}}.
\]
It follows that a version of the conditional success probability is
\[
\begin{aligned}
\mathbb P(\mathrm{success}\mid R,Y)
&=\frac1n\sum_{j=1}^{n}\mathbf 1_{\{Z^j_{f(Y)}=1\}}\mathbf 1_{\{Y_{g(Z^j)}=1\}}\\
&=\frac1n\sum_{j=1}^{n}M_{R_{f(Y)},j}e_{c_{\tau_R}(j)}(Y)\\
&\le\frac1n\max_{1\le r\le m}\sum_{j=1}^{n}M_{rj}e_{c_{\tau_R}(j)}(Y).
\end{aligned}
\]
The equality in the second line uses the definitions of \(Z^j\), \(k_j\), and the original class bit. For the inequality, \(f(Y)\) is some positive integer for every \(Y\), so \(R_{f(Y)}\) is one of the \(m\) row indices. That remains true when \(f\) is unbounded or depends on infinitely many coordinates of \(Y\). The maximizing set contains all rows, whether or not a particular row occurs in the sampled sequence. Dependence of \(f(Y)\) on any of the selected bits causes no problem because this is a pointwise maximum over all rows.

Integrating this inequality in \(Y\) for a fixed \(R\), the exact bit law established above gives
\[
\mathbb P(\mathrm{success}\mid R)
\le\frac1n A_M(\tau_R)
\le\frac1n\max_{\tau\in\mathcal P_n}A_M(\tau).
\]
In particular, the rightmost bound does not depend on \(R\). Integrating in \(R\) proves the same bound for the success probability of the fixed original measurable strategy pair. Taking the supremum over every such \((f,g)\) yields
\[
\boxed{V_2\le\frac1n\max_{\tau\in\mathcal P_n}A_M(\tau).}
\]
The maximum over partitions permits every class count from one to \(n\); neither endpoint requires an exception. Repeated rows and the possible equality of several selected coordinates have already been included in the construction.

## Measurability and conditional-expectation justification

Each coordinate \(Z_k^j\) is a measurable function of \(R_k\); hence \(Z^j\) is measurable into the product sigma algebra of \(S\). The composition \(g(Z^j)\) is therefore measurable. Each equality \(k_i=k_j\) is the countable union over positive integers \(q\) of the measurable events \(\{k_i=q,k_j=q\}\). The event that \(\tau_R\) is any specified partition is a finite intersection of such equalities or their complements. Thus \(R\mapsto\tau_R\), with its finite set of possible partitions, is measurable, and so is \(A_M(\tau_R)\).

For any fixed column \(j\), evaluation \(Y_{g(Z^j)}\) is measurable on the product space: its event of being one is
\[
\bigcup_{q\in\mathbb N}\{g(Z^j)=q\}\cap\{Y_q=1\}.
\]
Similarly, for a fixed row index \(r\),
\[
\{R_{f(Y)}=r\}=\bigcup_{q\in\mathbb N}\{f(Y)=q\}\cap\{R_q=r\},
\]
which is measurable. Every class-bit expression appearing in a column sum can equivalently be written as \(\mathbf1_{\{Y_{g(Z^j)}=1\}}\), so variable class names create no measurability assumption. The success indicator, the finite sums, and the finite row maximum are consequently measurable and bounded, the sums and maximum being between zero and \(n\). Integrating these bounded functions on the explicit product space justifies each iterated integral and the displayed versions of conditional expectations. The fixed-\(R\) integrations can be read directly as these product-space integrals, without assigning positive probability to a singleton row sequence.

If initial completed-measure strategy versions were changed on null sets, each \(Z^j\) has the original law \(\nu\). The change to \(g\) therefore affects \(g(Z^j)\) only on a null event for each \(j\), and the union over the finite set of columns remains null. The change to \(f\) affects \(f(Y)\) only on a null event. Thus the version choice does not restrict the admissible strategies or alter any success probability in the construction.

## Distinctness of columns

The proof of the bound did not require identifying \(J\) from \(X\). To check what the stated distinct-column hypothesis supplies, let \(i\ne j\), and let \(d_{ij}\) be the number of rows where the two columns differ. Distinctness gives \(1\le d_{ij}\le m\). For each sampled row, the two signs agree with probability \(1-d_{ij}/m\); independence of the row samples implies that the first \(N\) signs agree with probability
\[
(1-d_{ij}/m)^N.
\]
The events of agreement on the first \(N\) coordinates decrease to \(\{Z^i=Z^j\}\). Their probabilities tend to zero, so \(\mathbb P(Z^i=Z^j)=0\). The finite union over pairs is still null; when \(n=1\), there are no pairs. This confirms the collision property without using it as an extra premise of the bound or introducing another strategy class. No source theorem, finite hat-specific optimum, or numerical specialization enters this standalone proof.
