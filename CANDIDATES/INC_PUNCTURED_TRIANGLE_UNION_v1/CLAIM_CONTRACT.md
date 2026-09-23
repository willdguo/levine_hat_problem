# Claim contract — INC-PUNCTURED-TRIANGLE-UNION-001 version 1

Status: **candidate**.

Promoted dependencies: none.

Let \(V=\mathbb F_2^4\), let \(a,b\in V\setminus\{0\}\) be distinct, and put \(X=V\setminus\{0,a,b\}\). Let \(W\) be any finite-dimensional vector space over \(\mathbb F_2\), and let \(f:X\to W\setminus\{0\}\) be any map whose values span \(W\). Write \(r=\dim W\). Choose a linear functional \(\lambda\) uniformly from the dual space \(W^*\). Define the event

\[
E_f=\bigl\{\lambda\in W^*:\text{there exist distinct }x,y\in X
\text{ with }x+y\in X\text{ and }
\lambda(f(x))=\lambda(f(y))=\lambda(f(x+y))=1\bigr\}.
\]

For every such choice of \(a,b,W,f\), the following implications hold:

\[
r\geq5\ \Longrightarrow\ \Pr(E_f)\geq\frac18,
\qquad
r\geq6\ \Longrightarrow\ \Pr(E_f)\geq\frac7{32}.
\]

The map \(f\) need not be injective. All probabilities use the uniform distribution on the entire original dual space \(W^*\). The required output is a mathematical proof of both implications for all the stated objects. No graph-realizability hypothesis is imposed, and no conclusion about the full fixed hat-problem statement is part of this contract.
