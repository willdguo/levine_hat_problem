# Pre-audit reconstruction brief — version 1

Claim identifier: `INC-DENSE-SUPPORT-001`, version `1`.

Status of the requested theorem: **candidate**.

This brief is bound to `CLAIM_CONTRACT_v1.md` in this directory and reproduces its exact theorem and conventions below. The reconstruction agent is to produce a complete analytic proof from this contract and the definition-only hints, without the candidate proof or any audit.

## Exact contract

Let \(V=\mathbb F_2^4\). For every finite connected loopless multigraph \(G\) with vertex set \(U\), exactly fifteen edges, and every bijection from its edges to \(V\setminus\{0\}\), assign independent uniform bits \(e_i\in\mathbb F_2\) to the original vertices \(i\in U\). Distinct parallel edges have distinct labels. Let \(C=|U|\), and let \(m\) be the number of distinct unordered endpoint pairs represented by the edges. If the edge labelled \(a\) has endpoints \(i_a\ne j_a\), define

\[
D_e=\{a\in V\setminus\{0\}:e_{i_a}+e_{j_a}=1\},
\qquad
Q_z=\{a\in V\setminus\{0\}:a\cdot z=1\}
\quad(z\in V\setminus\{0\}),
\]

where sums and dot products are in \(\mathbb F_2\). If \(m\leq13\) or \(C\leq6\), then

\[
\Pr_e\bigl(\forall z\in V\setminus\{0\},\ D_e\nsubseteq Q_z\bigr)
\geq\frac38.
\]

The empty support is good, since it is contained in every \(Q_z\). The quantification includes all edge multiplicities, vertex counts, and bijective frequency labellings satisfying the stated graph hypotheses. The probability uses the original independent vertex bits. There are no token-score, local-score, sharpness, orientation, degree, or further graph assumptions.

Required output: a complete analytic proof of this exact probability inequality throughout the stated domain.

Promoted dependencies: none.

## Definition-only strategy hints

1. Frequency triangles are triples of distinct nonzero binary frequency vectors whose sum is zero.
2. Affine evaluation events prescribe binary values for linear forms on the original vertex-bit space.
3. Even-cardinality graph cuts are cut words represented by vertex subsets of even cardinality.
