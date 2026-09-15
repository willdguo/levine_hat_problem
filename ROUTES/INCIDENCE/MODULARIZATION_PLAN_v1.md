# Incidence modularization plan — version 1

Status: **candidate**. This is proof-authoring work within the matured `INCIDENCE` family. It is neither a verification record nor an independent search-wave credit. Every proposed mathematical result below has status **candidate**. No existing immutable artifact is modified.

## Authorized inputs

The complete input allowlist for this assignment is:

- `STATEMENT.md`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/ALL_LOW_CONNECTED_v2/CANDIDATE_PROOF.md`, SHA256 `4a9b70648345085be76b7f06aa24d7ca2d5dfc8a1e3e21b6cc641d1d668c0d59`.
- `CANDIDATES/ALL_LOW_CONNECTED_v2/CLAIM_CONTRACT.md`, SHA256 `35ec42693af94e92d57e9aaf91cb5f151723d25d17bddc8c3170f5bab647ed2f`.
- `CANDIDATES/ALL_LOW_CONNECTED_v2/RECONSTRUCTION_BRIEF.md`, SHA256 `53e8108fb54e46e998b54a5842ac4ac6071b95d4b56276c4a81e41019b446932`.
- `ROUTES/INCIDENCE/ROOT_SYNTHESIS_W6_v1.md`, SHA256 `ba8546ee2243f5c55bf7d1a4a723abc082679ca7552adb23a2e58f6700cce2a7`.

No other route, candidate, audit, registry, or mathematical source was read. Root subsequently reserved the source proof's Section 9 for a separate root-authored package. That reservation is coordination, not a mathematical premise. No mathematical computation is used in this plan or the first package.

## Common conventions for the graph statements

Let \(V=\mathbb F_2^4\). A graph below is a finite loopless multigraph with exactly fifteen edges, bijectively labelled by \(V\setminus\{0\}\); isolated vertices may be deleted unless a stated vertex count retains them. A uniform independent bit is assigned to every vertex. Its crossing support \(D\) is the set of labels whose edge endpoints have different bits. Write

\[
Q_z=\{a\in V:a\cdot z=1\},\qquad
p=\Pr\bigl(\text{there is no }z\ne0\text{ with }D\subseteq Q_z\bigr).
\]

The empty support is therefore good. Write \(C\) for the vertex count, \(\kappa\) for the component count, \(q=C-\kappa\) for the incidence rank, and \(m\) for the number of distinct unordered edges. The uniform original vertex-bit law, including its component-constant multiplicities, is part of every probability statement. A near-simple graph means \(m\in\{14,15\}\), equivalently a simple graph or a graph with exactly one unordered edge occurring twice and all others once.

Every source-section reference below means the exact authorized version of `CANDIDATES/ALL_LOW_CONNECTED_v2/CANDIDATE_PROOF.md` identified above. Proposed dependencies name results that must themselves complete the verification cadence before being used as promoted premises. At present none is a promoted premise in this plan.

## Proposed standalone statements

### `INC-M1`: original shared-bit incidence loss

For every all-separated token partition in dimension four, let \(A_4\) be its actual original-bit score, let \(A(H)\) be its fifteen actual restricted scores, and let \(p\) be the bad-support probability of its original class graph. Then

\[
7A_4\leq\sum_H A(H)-\frac p2.
\]

All global rows and local functionals are included; local classes are intersections of original classes without splitting or merging. Connectivity, a bound on the class count, and a bound on local scores are not required. In particular, if every \(A(H)\leq5\), then \(7A_4\leq75-p/2\). Also \(2^C A_4\) is an integer for the original class count \(C\).

Exact source: Sections 1 and 2. Suggested package: the paired-loss argument plus its elementary Fourier nonconstancy justification. Dependencies: none. Remaining gap: no new mathematical gap is identified in the source argument, but its exact quantifiers, complement identity, and shared-bit law require the full fresh cadence. The integrality clause must retain \(C\), rather than the incidence rank \(q\).

### `INC-M2`: multiplicity support bound

For every graph under the common conventions, if \(m\leq13\), then \(p\geq3/8\).

Exact source: Section 4, with the frequency-triangle observation in Section 1. Suggested package: a self-contained proof from the affine events produced by parallel pairs. Dependencies: none. Remaining gap: the collapse of all repeated-pair events to one event and the exclusion of two simultaneous doubled forms must both be proved; neither is an admissible theorem-only contract hint. These steps are explicitly argued in the source but remain unverified. This statement is genuinely bounded and independent of the all-low score hypothesis.

### `INC-M3`: punctured frequency-triangle union

Let \(a,b\) be distinct nonzero vectors of \(V\), let \(X=V\setminus\{0,a,b\}\), let \(W\) be a finite-dimensional binary vector space, and let \(f:X\to W\setminus\{0\}\) span \(W\), of dimension \(r\). Choose \(\lambda\) uniformly from \(W^*\). Let \(E\) mean that some three distinct vectors \(x,y,x+y\) in \(X\) all satisfy \(\lambda(f(\cdot))=1\). Then

\[
r\geq5\implies\Pr(E)\geq\frac18,
\qquad
r\geq6\implies\Pr(E)\geq\frac7{32}.
\]

Exact source: Sections 5.1 and 5.2. Package selected first: `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/`. Dependencies: none; the extension theorem for additive maps on \(X\) is proved inside the package. Remaining gap: no omitted derivation step is presently identified after author inspection, but the affine-union geometry and quotient extension are the substantive verification obligations. Quotient forms may vanish. The proof must permit this in its extension lemma and may require nonvanishing only for the original forms. Distinct affine events need distinct frequency triangles when bounding the extension kernel. No graph representation hypothesis is needed.

### `INC-M4`: one-duplicate conditional support bound

For every graph under the common conventions with exactly one doubled unordered edge and no other repetition,

\[
q\geq6\implies p\geq\frac5{16},
\qquad
q\geq7\implies p\geq\frac{23}{64}.
\]

Exact source: Section 5.3, using Sections 5.1 and 5.2. Proposed dependency: promoted `INC-M3`, or embed its complete proof. Remaining gap: the conditional restriction of the original edge-form space must have dimension exactly \(q-1\), and precisely the two duplicated frequencies become zero. The uniform conditional law and its factor \(1/2\) require an explicit proof. These are finite linear-algebra facts, not score-hypothesis transfers.

### `INC-M5`: low-vertex near-simple support bound

For every connected graph under the common conventions with \(C\leq6\) and \(m\in\{14,15\}\), one has \(p\geq3/8\). More specifically, every labelled \(K_6\) has \(p\geq1/2\), and every graph obtained from \(K_6\) by deleting one unordered edge and doubling a different unordered edge has \(p\geq3/8\).

Exact source: Sections 3.1 and 3.2. Dependencies: none. Remaining gap: the two four-dimensional code spaces in the \(K_6\) proof, and the exhaustive small-cut counts for adjacent versus disjoint missing and doubled edges, need full verification. The broad \(C\leq6\) statement outside the near-simple hypothesis can then use `INC-M2`; no such dependency is needed for the proposed bounded package itself.

### `INC-M6`: simple graphs on seven through nine vertices

For every connected simple graph under the common conventions,

\[
C=7\implies p\geq\frac38,
\qquad
C=8\implies p\geq\frac{25}{64},
\qquad
C=9\implies p\geq\frac{93}{256}.
\]

Exact source: Sections 7.1 through 7.6, with the good-subspace union count in Section 1 and the rank lower bound at the beginning of Section 6. Dependencies: none if the elementary graph counts and union formula are embedded. Recommended later split: a standalone lemma controlling the number of rank-four frequency hyperplanes from vertex isolations and clique counts; then separate vertex-count probability packages. Remaining gap: the degree-case enumeration, all small clique bounds, bridge-plane intersection restrictions, and the leaf-completion rank comparison must each be checked. The completion argument transfers ranks only. It cannot transfer actual local-score hypotheses. This is longer than `INC-M3` and is not the first package.

### `INC-M7`: incidence rank nine near-simple support bound

For every graph under the common conventions with \(q=9\) and \(m\in\{14,15\}\), one has \(p\geq99/256\).

Exact source: Sections 8.1 through 8.3, with the elementary good-subspace bound from Section 1. Dependencies: none if the graph-rank and cycle-space facts are embedded. Remaining gap: the interaction of frequency-plane cycle spaces, the possible cyclic lines in rank-four local graphs, the exact bridge-normal pattern counts, and the exceptional rank-three plane must be checked. The normal-count argument needs all frequency-placement cases, including dependent bridge labels. These are the terminal obligations of this bounded graph lemma; the all-low score hypothesis is absent.

### `INC-M8`: small cycle-space near-simple support bound

For every graph under the common conventions with \(q\geq10\) and \(m\in\{14,15\}\), one has \(p\geq25/64\).

Exact source: Section 9. Root owns the separate package for this statement; this assignment will not freeze it. Dependencies: none if its pair-counting identity and binary sum-free estimate are embedded. Remaining gap: the low-frequency-rank even-edge vectors must form a sum-free set under the unique-duplicate hypothesis, and the incidence pair count must preserve actual frequency ranks. This plan makes no verification claim about the reserved package.

### `INC-M9`: connected all-low assembly

Every all-separated token partition with connected class graph and all fifteen actual restricted scores at most \(5\) satisfies \(A_4\leq171/16\).

Exact source: Sections 6 and 10 together with the original objects in Section 1. Proposed dependencies: `INC-M1` through `INC-M8`. A connected graph with fifteen edges has \(C\leq16\). The published assembly proof should spell out the vertex-count and multiplicity coverage and the three original-score rounding checks, even after the support lemmas are promoted. Remaining gap: every proposed dependency is presently candidate in this plan, and the original-score integer checks require their actual class counts. This is an assembly target, not the first bounded lemma to freeze.

## Dependency DAG

The intended mathematical dependencies are:

- `INC-M1`, `INC-M2`, `INC-M3`, `INC-M5`, `INC-M6`, `INC-M7`, and `INC-M8`: no promoted premises needed when authored self-containedly.
- `INC-M4`: `INC-M3`.
- `INC-M9`: `INC-M1`, `INC-M2`, `INC-M4`, `INC-M5`, `INC-M6`, `INC-M7`, and `INC-M8`.

`INC-M3` includes a complete internal punctured-additivity argument; that internal argument is not an independent unpromoted premise. Every later use must reference the exact promoted package version or reproduce a complete proof. Proposed proof order is an authoring plan only and will not be copied into theorem-only contracts or proof-blind briefs.

## First package and remaining scope

The first package is `CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/`. Its external contract states only `INC-M3`, with no intermediate claims or proof roadmap. Its brief will contain at most three generic one-sentence hints. Its candidate proof will reproduce the required extension and affine-union arguments completely. No source citation substitutes for a proof step.

This modularization does not resolve the full fixed statement. Even after the connected all-low result is promoted, the authorized root synthesis still identifies separate high-local and disconnected assembly obligations. No assertion here removes those obligations or supplies a sharpness-catalog theorem. A failure of any proposed bounded lemma would be a method obstruction unless it independently yields an admissible counterexample to the exact fixed statement. Every package still requires leakage checking, hostile audit, proof-blind reconstruction, exact comparison, and any required checklist supplement before its label can advance.
