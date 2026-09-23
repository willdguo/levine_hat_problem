# Balanced-matrix bound — exact claim contract, version 1

Status: **candidate**. Identifier: `BALANCED_MATRIX_BOUND_v1`. Every mathematical assertion in this contract has status **candidate**. Promoted dependencies: none.

## Exact objects and hypotheses

Let \(m\) be any positive even integer and \(n\) any positive integer. Let \(M=(M_{rj})\) be any matrix in \(\{0,1\}^{m\times n}\) such that its \(n\) labelled columns are pairwise distinct and
\[
\sum_{r=1}^{m}M_{rj}=\frac m2\qquad\text{for every }j\in\{1,\ldots,n\}.
\]
Rows are labelled by \(\{1,\ldots,m\}\); repeated rows are permitted.

Let \(\mathcal P_n\) denote the set of all set partitions of \(\{1,\ldots,n\}\) into nonempty classes. For \(\tau\in\mathcal P_n\), let \(C(\tau)\) be its number of classes and let \(c_\tau(j)\) denote the class containing column \(j\). Associate one independent fair bit \(e_c\in\{0,1\}\) to each actual class \(c\) of \(\tau\). Define
\[
A_M(\tau)=\mathbb E_e\max_{1\le r\le m}\sum_{j=1}^{n}M_{rj}e_{c_\tau(j)}.
\]
The maximum uses every row, and each class has its one shared original bit, regardless of its size. Every partition is allowed, including the one-class partition, the partition into singleton classes, and all intermediate class counts \(1\le C(\tau)\le n\).

Let \(S=\{-1,1\}^{\mathbb N}\), where \(\mathbb N=\{1,2,\ldots\}\), with its product sigma algebra and fair product probability measure \(\nu\). Let \(X,Y\) be independent random elements of \(S\), each of law \(\nu\). A strategy pair consists of arbitrary measurable functions \(f,g:S\to\mathbb N\); no bound on their values and no dependence on only finitely many input coordinates is assumed. Player 1 selects coordinate \(f(Y)\) of \(X\), and Player 2 selects coordinate \(g(X)\) of \(Y\). Define
\[
V_2=\sup_{f,g}\mathbb P\bigl(X_{f(Y)}=1\text{ and }Y_{g(X)}=1\bigr),
\]
where the supremum is over all such pairs. Allowing strategies measurable for the completion of \(\nu\), or specified only almost everywhere, is included by taking measurable versions; the asserted bound covers these conventions as well.

## Required output

Prove the following single inequality for every matrix satisfying the hypotheses above:
\[
V_2\le\frac1n\max_{\tau\in\mathcal P_n}A_M(\tau).
\]

This contract has no promoted mathematical dependencies. It requests no finite optimum, no numerical specialization, and no equality or attainment assertion.
