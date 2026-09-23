# Independent reconstruction of the balanced-matrix bound, version 1

Status: **candidate**. All mathematical assertions in this reconstruction have this status. Exact claim reconstructed: `BALANCED_MATRIX_BOUND_v1`, as specified by `CLAIM_CONTRACT_v1.md`, SHA256 `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a`. Promoted dependencies: none.

This argument was reconstructed from the three mathematical inputs listed in `RECONSTRUCTION_INPUT_MANIFEST_v1.md`. The candidate proof, other proof drafts, audits, search records, and source documents were not read. This document gives an argument for the contract; it gives no verdict on an unseen proof.

## Claim and definitions

Let \(m\) be a positive even integer, let \(n\) be a positive integer, and let \(M\in\{0,1\}^{m\times n}\) have pairwise distinct labelled columns, each of which contains exactly \(m/2\) ones. Repeated rows are allowed. For every set partition \(\tau\) of \(\{1,\ldots,n\}\), give its classes independent fair bits \(e_c\) and define
\[
A_M(\tau)=\mathbb E_e\max_{1\le r\le m}\sum_{j=1}^{n}M_{rj}e_{c_\tau(j)}.
\]
Write \(\mathcal P_n\) for the finite set of all these partitions and set
\[
B_M=\max_{\tau\in\mathcal P_n}A_M(\tau).
\]
The maximum exists because \(\mathcal P_n\) is finite and every value is a real number between \(0\) and \(n\).

Let \(S=\{-1,1\}^{\mathbb N}\), with its product sigma algebra \(\Sigma\) and fair product measure \(\nu\), where \(\mathbb N=\{1,2,\ldots\}\). For independent \(X,Y\) with law \(\nu\) and measurable \(f,g:S\to\mathbb N\), put
\[
p(f,g)=\mathbb P\bigl(X_{f(Y)}=1,\ Y_{g(X)}=1\bigr).
\]
We prove \(np(f,g)\le B_M\) for every such pair, including the completion and almost-everywhere conventions specified in the contract. Taking a supremum will give the required assertion
\[
V_2\le\frac{B_M}{n}.
\]

## Measurable versions

First it suffices to work with functions measurable on \((S,\Sigma)\) and defined at every point. To verify this reduction, suppose \(h:S\to\mathbb N\) is measurable for the completion of \(\nu\). For each \(k\in\mathbb N\), let \(A_k=\{h=k\}\). By the definition of completion, choose \(B_k\in\Sigma\) such that \(A_k\mathbin{\triangle}B_k\) is contained in a \(\Sigma\)-measurable null set. The union of these countably many null sets is a \(\Sigma\)-measurable null set \(Z\).

Define \(h_0(s)\) to be the least \(k\) with \(s\in B_k\), and set \(h_0(s)=1\) if there is no such \(k\). Its level sets lie in \(\Sigma\): for \(k\ge2\) they are \(B_k\setminus\bigcup_{i<k}B_i\), and for \(k=1\) the level set is \(B_1\cup(S\setminus\bigcup_iB_i)\). Thus \(h_0\) is measurable. For \(s\notin Z\), membership in every \(B_k\) agrees with membership in \(A_k\), so \(h_0(s)=h(s)\).

A measurable strategy specified only almost everywhere can first be assigned the value \(1\) on its exceptional null set and then treated in this way. Replacing \(f,g\) by such versions \(f_0,g_0\) changes the success indicator only if \(Y\) belongs to the null set on which \(f\) changed or \(X\) belongs to the null set on which \(g\) changed. That union has probability zero. Hence it does not change \(p(f,g)\). We use globally defined \(\Sigma\)-measurable versions for the rest of the proof.

All coordinate selections below are measurable even when their ranges are unbounded. For example,
\[
\{(x,y):x_{f(y)}=1\}
 =\bigcup_{k\in\mathbb N}\bigl(\{x:x_k=1\}\times\{y:f(y)=k\}\bigr).
\]
The same countable-union argument applies to the other selected coordinates in the proof.

## Coupling the games by matrix rows

Let \(\mathcal R=\{1,\ldots,m\}^{\mathbb N}\), endowed with the product sigma algebra and the measure \(\lambda\) under which its coordinates \(R_k\) are independent and uniform on \(\{1,\ldots,m\}\). On the product probability space with measure \(\nu\otimes\lambda\), take \(X\) to be the \(S\)-coordinate and \(R\) to be the \(\mathcal R\)-coordinate. In particular, \(X\) and the entire sequence \(R\) are independent.

For every column label \(j\in\{1,\ldots,n\}\), define a sequence \(Y^{(j)}\in S\) by
\[
Y^{(j)}_k=2M_{R_kj}-1\qquad(k\in\mathbb N).
\]
This is a measurable function of \(R\). For any fixed \(j\), column balance gives
\[
\mathbb P(Y^{(j)}_k=1)=\frac1m\sum_{r=1}^{m}M_{rj}=\frac12,
\qquad
\mathbb P(Y^{(j)}_k=-1)=\frac12.
\]
The variables \(Y^{(j)}_k\), with \(j\) fixed and \(k\) varying, are independent because each uses its own independent row variable \(R_k\). More explicitly, for distinct indices \(k_1,\ldots,k_t\) and arbitrary signs \(a_1,\ldots,a_t\),
\[
\mathbb P\bigl(Y^{(j)}_{k_1}=a_1,\ldots,Y^{(j)}_{k_t}=a_t\bigr)=2^{-t}.
\]
Thus \(Y^{(j)}\) has law \(\nu\), as these cylinder probabilities characterize the fair product law. Since it is a function of \(R\), it is independent of \(X\). Consequently \((X,Y^{(j)})\) has exactly the law of the independent pair \((X,Y)\) from the game, for every \(j\). No independence between different \(Y^{(j)}\) is asserted or used.

Fix any admissible pair \(f,g\). For each \(j\), set
\[
I_j=f(Y^{(j)}),\qquad E_j=\frac{1+X_{I_j}}2.
\]
The total number of successful games in this coupling is
\[
T(X,R)=\sum_{j=1}^{n}E_j M_{R_{g(X)},j}.
\]
Indeed, \(E_j\) is the indicator that \(X_{f(Y^{(j)})}=1\), and \(M_{R_{g(X)},j}\) is the indicator that \(Y^{(j)}_{g(X)}=1\). Every summand therefore has expectation \(p(f,g)\). By addition of these finitely many expectations,
\[
\mathbb E_{X,R}T(X,R)=np(f,g).
\]

## The partition after conditioning on the rows

Fix any realization \(R=\rho\). The selected indices
\[
i_j(\rho)=f(Y^{(j)}(\rho))\in\mathbb N\qquad(1\le j\le n)
\]
are now fixed integers. Define \(\tau_\rho\in\mathcal P_n\) by declaring that two labelled columns \(j,\ell\) are in the same class exactly when
\[
i_j(\rho)=i_\ell(\rho).
\]
This is an equivalence relation and hence a set partition of all the labelled columns into nonempty classes. Every number of classes from \(1\) through \(n\) is allowed.

For each actual class \(c\) of \(\tau_\rho\), let \(q_c\) be its common selected index and define
\[
e_c(X)=\frac{1+X_{q_c}}2.
\]
Different classes have different indices \(q_c\). Since \(X\) has the fair product law and is independent of \(R\), the variables \(e_c(X)\), with \(\rho\) fixed, are independent fair bits, one per class. This holds for classes of every size and for arbitrary, possibly very large, values of the indices. In particular,
\[
E_j=e_{c_{\tau_\rho}(j)}(X).
\]

For every \(X\) and every fixed \(\rho\), the index \(g(X)\) is some positive integer, so \(\rho_{g(X)}\) is one of the row labels \(1,\ldots,m\). Therefore the following pointwise inequality holds:
\[
T(X,\rho)
 =\sum_{j=1}^{n}M_{\rho_{g(X)},j}e_{c_{\tau_\rho}(j)}(X)
 \le\max_{1\le r\le m}\sum_{j=1}^{n}M_{rj}e_{c_{\tau_\rho}(j)}(X).
\]
This inequality uses the maximum over every row. It imposes no restriction on the dependence of \(g(X)\) on any coordinates of \(X\), including the coordinates giving the class bits. It does not require the randomly selected row to be independent of those bits.

Integrating this inequality over \(X\) for the fixed \(\rho\), the established independent fair law of the class bits gives
\[
\int_S T(x,\rho)\,d\nu(x)\le A_M(\tau_\rho)\le B_M.
\]
The partition-valued map \(\rho\mapsto\tau_\rho\) is measurable: it takes values in the finite set \(\mathcal P_n\), and its value is determined by finitely many measurable equalities \(i_j(\rho)=i_\ell(\rho)\). All functions integrated above are measurable and bounded by \(n\). Integrating over \(\rho\), with the iterated integral justified by bounded measurability, yields
\[
np(f,g)=\mathbb E_{X,R}T(X,R)
 \le\int_{\mathcal R}A_M(\tau_\rho)\,d\lambda(\rho)
 \le B_M.
\]
Since \(n>0\), division by \(n\) and taking the supremum over all measurable strategy pairs proves
\[
\boxed{V_2\le\frac1n\max_{\tau\in\mathcal P_n}A_M(\tau).}
\]
The measurable-version reduction proves the same assertion under both additional strategy conventions in the contract.

## Coverage and dependencies

The construction works for every positive even \(m\) and positive \(n\) admitted by the contract. It uses each labelled row with probability \(1/m\), which remains valid when some rows repeat, and the maximum retains every row. The partition contains every column label and permits both extreme class counts and all intermediate class counts. The proof requires neither bounded strategy ranges nor dependence on only finitely many input coordinates. There is no passage from a finite truncation to the infinite game.

Pairwise distinctness of the columns is one of the contract's hypotheses. The argument does not need that additional restriction and in particular applies to every matrix satisfying it. No numerical specialization, finite optimum, equality assertion, or attainment of the strategy supremum was used or established as part of this contract.

There are no promoted mathematical dependencies and no external mathematical source inputs. The proof uses elementary product probability, independence, measurable versions for countable-valued functions as proved above, and integration of bounded measurable functions.
