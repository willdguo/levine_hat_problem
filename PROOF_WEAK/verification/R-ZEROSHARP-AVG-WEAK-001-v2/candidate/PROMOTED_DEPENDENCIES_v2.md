# Dependencies for R-ZEROSHARP-AVG-WEAK-001 v2 — \(A_4\le2415/224\), \(V_2\le805/2240\)

Status: **frozen dependency view**. Full promotion records are in `PROVED.md`. The final section
exposes literal comparison data; it does not authorize the desired catalog identity as a premise.

## P-SLE14-001

For every partition \(\Pi\) of the thirty labelled affine columns, if
\[
s_\Pi=|\{a:\Pi(a,0)\ne\Pi(a,1)\}|\le14,
\]
then \(A_4(\Pi)\le171/16\). The quantifier includes every class count, loop and parallel-edge
pattern, shared class-bit identity, and all sixteen rows. There is no promoted mathematical
dependency.

- Contract: `CANDIDATES/R-WALSH-sle14_contract_v1.md`
- Contract SHA-256: `fa89b80d718cf9c0a4401e5c0b031740e8a2838459ecd3a1b13d6d75cb9ee0fd`
- Promotion record: `PROVED.md#P-SLE14-001`

## P-SELECTED-ONE-001

Let \(Q\) be an all-separated global relation on the thirty labelled endpoint tokens. If at least
one three-dimensional plane restriction belongs to the selected catalog defined below, then its
expected global loss is at least \(9/16\), and hence \(A_4(Q)\le171/16\). The theorem needs only
one eligible restriction and assumes no independence or compatibility among other restrictions.
There is no promoted mathematical dependency.

The catalog is defined on \(W=\mathbb F_2^3\). Encode its nonzero vectors by the integers
\(1,\ldots,7\), and scan the fourteen labelled tokens in the common order
\[
(1,0),(1,1),(2,0),(2,1),\ldots,(7,0),(7,1). \tag{D1}
\]
An ordered two-digit pair gives the tail-class and head-class of its frequency. Start from
\[
\begin{aligned}
T_0&=(01,01,23,02,12,13,03),\\
T_1&=(01,01,02,03,13,13,03),\\
T_2&=(01,01,23,04,14,14,04),\\
T_3&=(01,02,03,04,14,24,34),\\
T_4&=(01,02,03,04,14,24,45).
\end{aligned} \tag{D2}
\]
For \(m\in\{0,\ldots,127\}\), bit \(a-1\) reverses the two endpoints of frequency \(a\).
Retain exactly the masks satisfying
\[
\begin{array}{c|c}
j&\text{conditions over }\mathbb F_2\\ \hline
0,1,2&\operatorname{par}(m\mathbin{\&}75)=
       \operatorname{par}(m\mathbin{\&}51)=0,\\
3&\operatorname{par}(m\mathbin{\&}75)=
   \operatorname{par}(m\mathbin{\&}45)=
   \operatorname{par}(m\mathbin{\&}30)=0,\\
4&\operatorname{par}(m\mathbin{\&}75)=1,\quad
   \operatorname{par}(m\mathbin{\&}45)=
   \operatorname{par}(m\mathbin{\&}30)=0.
\end{array} \tag{D3}
\]
Apply every element of \(GL(3,2)\) to the frequency labels and restricted-growth-canonicalize the
class names by first occurrence in (D1). The union is the selected catalog
\(\mathcal S_{\mathrm{sel}}\). The five images are disjoint and have sizes
\(1344,672,112,448,1344\), totaling 3,920. Transport to any plane by a linear isomorphism; the
result is independent of that isomorphism.

- Contract: `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/CLAIM_CONTRACT_v2.md`
- Contract SHA-256: `204c995ab0846d23a963f394ea5bf810592f2fd1e651944b29f3fd4ad5b6e191`
- Promotion record: `PROVED.md#P-SELECTED-ONE-001`

## P-ZSC-FP-001

On the separated fourteen-token rank-three domain, use exactly the token order (D1), the five
ordered class-pair templates (D2), the bit-reversal convention and parity predicates (D3), the
same action of every \(M\in GL(3,2)\) on frequency labels, and the same restricted-growth
canonicalization. The resulting union is the promoted fixed-plane catalog
\(\mathcal S_{\mathrm{fp}}\). Its five template images are pairwise disjoint with sizes
\(1,344,672,112,448,1,344\), totaling 3,920, and every member has local loss \(3/16\).

The effective affine token group \(G_7\) has 1,344 elements and acts by
\[
(a,b)\longmapsto(Ma,b+a\cdot t),
\qquad M\in GL(3,2),\quad t\in\mathbb F_2^3, \tag{D4}
\]
followed by restricted-growth relabeling. In the order (D1), the exact effective-\(G_7\) orbit
table of \(\mathcal S_{\mathrm{fp}}\) has the following eight canonical representatives:
\[
\begin{array}{ll}
F_0=(0,1,0,1,0,2,0,3,1,3,1,3,0,3),&|G_7F_0|=336,\\
F_1=(0,1,0,1,2,0,0,3,1,3,1,3,0,3),&|G_7F_1|=336,\\
F_2=(0,1,0,1,2,3,0,2,1,2,1,3,0,3),&|G_7F_2|=1344,\\
F_3=(0,1,0,1,2,3,0,4,1,4,1,4,0,4),&|G_7F_3|=112,\\
F_4=(0,1,0,2,0,3,0,4,1,4,2,4,3,4),&|G_7F_4|=224,\\
F_5=(0,1,0,2,0,3,0,4,1,4,2,4,5,4),&|G_7F_5|=672,\\
F_6=(0,1,0,2,1,2,0,3,1,3,4,0,4,1),&|G_7F_6|=224,\\
F_7=(0,1,0,2,1,2,0,3,1,3,4,0,5,1),&|G_7F_7|=672.
\end{array} \tag{D5}
\]
Thus the phrase “exact orbit table” in the promoted contract asserts that
\(\mathcal S_{\mathrm{fp}}\) is the union of these eight effective-\(G_7\) orbits, with the
displayed orbit sizes. There is no promoted mathematical dependency.

- Contract: `CANDIDATES/R-ZEROSHARP-COMP-fixed-plane-classification_v4_contract.md`
- Contract SHA-256: `a158e0c2f67ef18cbffdff7b60b2601af815472b9df6328b456b2156aa352c1b`
- Promotion record: `PROVED.md#P-ZSC-FP-001`

## Source theorem and literal Appendix data

The exact external source is `levine_hat_improved_upper.pdf`, 252,745 bytes, SHA-256
`392d088130026a24f9024153c56832f0f343c6472861191dbd7b24c53b7f18b1`. Its affine columns use
\(L_{a,b}(x)=a\cdot x+b\pmod2\), and its rank-three exhaustive encoding uses exactly the token
order (D1), with integers \(1,\ldots,7\) denoting the nonzero three-bit vectors and each displayed
tuple restricted-growth-canonicalized.

Source Proposition 3 states that every rank-three partition has score at most \(81/16\), exactly
3,920 labelled partitions attain equality, every other rank-three partition has score at most
\(161/32\), and the equality partitions form eight orbits under \(AGL(3,2)\). The source further
states that expanding its Appendix A representatives under all \(168\cdot8=1344\) affine
transformations produces 3,920 distinct labelled equality partitions and, together with the
symmetry-free equality count, exhausts the equality set \(\mathcal E\).

In the source order (D1), Appendix A gives the following separate list:
\[
\begin{array}{l}
E_0=(0,1,0,1,0,2,0,3,1,3,1,3,0,3),\\
E_1=(0,1,0,1,2,0,0,3,1,3,1,3,0,3),\\
E_2=(0,1,0,1,2,3,0,2,1,2,1,3,0,3),\\
E_3=(0,1,0,1,2,3,0,4,1,4,1,4,0,4),\\
E_4=(0,1,0,2,0,3,0,4,1,4,2,4,3,4),\\
E_5=(0,1,0,2,0,3,0,4,1,4,2,4,5,4),\\
E_6=(0,1,0,2,1,2,0,3,1,3,4,0,4,1),\\
E_7=(0,1,0,2,1,2,0,3,1,3,4,0,5,1).
\end{array} \tag{D6}
\]

An affine row change \(x\mapsto Bx+t\) sends
\(L_{a,b}(x)\) to
\(L_{B^{\mathsf T}a,\,b+a\cdot t}(x)\). As \(B^{\mathsf T}\) ranges over all of
\(GL(3,2)\), the effective action on the labelled affine columns is exactly (D4), up to the harmless
renaming \(M=B^{\mathsf T}\). Hence the source's \(AGL(3,2)\) orbit union and the promoted
effective-\(G_7\) orbit union use the same token action.

The source also supplies the balanced-matrix consequence
\[
V_2\le\frac1{30}\max_\Pi A_4(\Pi). \tag{D7}
\]

## Exposed comparison data and authorization boundary

The selected-one definition and fixed-plane definition have, entry for entry, the same ordered
domain (D1), templates (D2), reversal-bit semantics and predicates (D3), frequency action, and RGS
canonicalization. Separately, comparison of (D5) with (D6) gives the eight literal coordinate
equalities
\[
F_i=E_i\qquad(0\le i\le7), \tag{D8}
\]
and both orbit decompositions use the action (D4).

Equations (D1)--(D8) are the complete literal input data that version 1 failed to expose to its
proof-blind reconstructor. A reconstruction must itself infer the equality of the three catalog
objects from the identical definitions and orbit unions; that desired equality is not separately
authorized as a promoted or source premise. No other mathematical premise is authorized.
