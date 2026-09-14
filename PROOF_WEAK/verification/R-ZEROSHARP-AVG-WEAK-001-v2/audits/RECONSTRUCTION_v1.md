# Proof-blind reconstruction for R-ZEROSHARP-AVG-WEAK-001 v2

## Input authentication and authorized premises

The four authorized inputs were authenticated before use:

| input | bytes | LF | SHA-256 |
|---|---:|---:|---|
| `PROOF_WEAK/STATEMENT_WEAK.md` | 3,061 | 70 | `968a761ae66a8e32616c458da38448f927b19d14be106ad96c1165b3744e34a4` |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/CLAIM_CONTRACT_v2.md` | 5,897 | 112 | `372a56237be4519c46b51ef8d6cc75beb60b2bb4e5f4bd13e339571310a09842` |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PROMOTED_DEPENDENCIES_v2.md` | 7,471 | 159 | `07cf0f5a0cbf1028e410f3981a111679f49b3f9da7fef28e3c3c8f5e4409af91` |
| `CANDIDATES/R-ZEROSHARP-AVG-WEAK-001-v2/PREAUDIT_RECONSTRUCTION_BRIEF_v2.md` | 738 | 16 | `70189933f97ee711fdf0c72b85aa427785219eb2b5797a75cd526264cb5f5281` |

The argument below uses exactly these authorized mathematical premises:

1. **P-SLE14-001:** if \(s_\Pi\le 14\), then \(A_4(\Pi)\le171/16\), for every allowed class and identification pattern.
2. **P-SELECTED-ONE-001:** if \(\Pi\) is all-separated and at least one rank-three restriction lies in the selected catalog \(\mathcal S_{\rm sel}\), then \(A_4(\Pi)\le171/16\).
3. **P-ZSC-FP-001:** the catalog \(\mathcal S_{\rm fp}\) has the stated generator description and is exactly the union of the eight stated effective-affine orbits.
4. **Source Proposition 3:** every rank-three partition has score at most \(81/16\); its equality set \(\mathcal E\) is exactly the effective-affine orbit union of the eight Appendix A representatives; and every partition outside \(\mathcal E\) has score at most \(161/32\).
5. **Balanced-matrix reduction:**
   
   \[
   V_2\le \frac1{30}\max_\Pi A_4(\Pi).
   \]

Catalog identity is not assumed. It is proved next from the exposed literal data.

## 1. Literal identity of the three rank-three catalogs

### 1.1 The selected and fixed-plane catalogs agree generator by generator

Both definitions use \(W=\mathbb F_2^3\), label its seven nonzero frequencies by \(1,\ldots,7\), and scan the fourteen distinct endpoint tokens in the same order

\[
(1,0),(1,1),(2,0),(2,1),\ldots,(7,0),(7,1). \tag{1}
\]

In both definitions the five ordered tail/head class-pair templates are literally

\[
\begin{aligned}
T_0&=(01,01,23,02,12,13,03),\\
T_1&=(01,01,02,03,13,13,03),\\
T_2&=(01,01,23,04,14,14,04),\\
T_3&=(01,02,03,04,14,24,34),\\
T_4&=(01,02,03,04,14,24,45).
\end{aligned} \tag{2}
\]

For a mask \(m\in\{0,\ldots,127\}\), both definitions reverse the two entries at frequency \(a\) precisely when bit \(a-1\) of \(m\) is one. They retain precisely the same masks:

\[
\begin{array}{c|c}
j&\text{conditions in }\mathbb F_2\\ \hline
0,1,2&\operatorname{par}(m\mathbin{\&}75)=
       \operatorname{par}(m\mathbin{\&}51)=0,\\
3&\operatorname{par}(m\mathbin{\&}75)=
   \operatorname{par}(m\mathbin{\&}45)=
   \operatorname{par}(m\mathbin{\&}30)=0,\\
4&\operatorname{par}(m\mathbin{\&}75)=1,\qquad
   \operatorname{par}(m\mathbin{\&}45)=
   \operatorname{par}(m\mathbin{\&}30)=0.
\end{array} \tag{3}
\]

Finally, both constructions apply every \(M\in GL(3,2)\) to the seven frequency labels and restricted-growth-canonicalize the class names by their first occurrence in (1).

For an eligible triple \((j,m,M)\), let \(R(j,m,M)\) denote the resulting canonical fourteen-coordinate tuple. The preceding literal comparison shows that the selected construction and the fixed-plane construction produce the same \(R(j,m,M)\) for every eligible triple, with the same range of triples. Hence

\[
\mathcal S_{\rm sel}
=\{R(j,m,M):(j,m,M)\text{ is eligible}\}
=\mathcal S_{\rm fp}. \tag{4}
\]

This is term-by-term identity of the defining images. The common total \(3{,}920\) is therefore not being used as a cardinality-only inference.

### 1.2 The fixed-plane catalog and source equality set agree orbit by orbit

The promoted effective-affine group and the source affine-column group have the same action on the same ordered tokens:

\[
(a,b)\longmapsto (Ma,b+a\cdot t),
\qquad M\in GL(3,2),\quad t\in\mathbb F_2^3, \tag{5}
\]

followed by the same restricted-growth relabeling. Indeed, an affine row substitution \(x\mapsto Bx+t\) gives

\[
L_{a,b}(Bx+t)
=L_{B^{\mathsf T}a,\,b+a\cdot t}(x),
\]

and \(B^{\mathsf T}\) ranges over all of \(GL(3,2)\). Thus (5) is not merely an abstractly isomorphic action: it is the same permutation action on the fourteen labelled affine columns. Call this group \(G_7\).

The two separately named representative lists compare coordinate by coordinate as follows:

\[
\begin{array}{c|l|r}
i&F_i=E_i&|G_7F_i|\\ \hline
0&(0,1,0,1,0,2,0,3,1,3,1,3,0,3)&336\\
1&(0,1,0,1,2,0,0,3,1,3,1,3,0,3)&336\\
2&(0,1,0,1,2,3,0,2,1,2,1,3,0,3)&1344\\
3&(0,1,0,1,2,3,0,4,1,4,1,4,0,4)&112\\
4&(0,1,0,2,0,3,0,4,1,4,2,4,3,4)&224\\
5&(0,1,0,2,0,3,0,4,1,4,2,4,5,4)&672\\
6&(0,1,0,2,1,2,0,3,1,3,4,0,4,1)&224\\
7&(0,1,0,2,1,2,0,3,1,3,4,0,5,1)&672.
\end{array} \tag{6}
\]

The displayed orbit sizes check exactly:
\[
336+336+1344+112+224+672+224+672=3920.
\]
This count is consistent with the source exhaustion statement, but the identity argument below uses the literal representatives and actions.

The exact promoted orbit table says

\[
\mathcal S_{\rm fp}=\bigcup_{i=0}^7G_7F_i, \tag{7}
\]

while the source's Appendix expansion and exhaustion statement says

\[
\mathcal E=\bigcup_{i=0}^7G_7E_i. \tag{8}
\]

For every \(i\), (5) and the literal equality \(F_i=E_i\) in (6) give \(G_7F_i=G_7E_i\). Taking unions in (7)--(8) proves

\[
\mathcal S_{\rm fp}=\mathcal E. \tag{9}
\]

Again, this conclusion is orbit-by-orbit and not an inference from two sets having \(3{,}920\) elements. Combining (4) and (9),

\[
\boxed{\mathcal S_{\rm sel}=\mathcal S_{\rm fp}=\mathcal E}. \tag{10}
\]

For an arbitrary three-dimensional \(H\le\mathbb F_2^4\), choose a linear identification \(H\cong\mathbb F_2^3\). Any two choices differ by an element of \(GL(3,2)\), under which the sets in (10) are invariant. Thus (10) transports to every \(H\), and catalog membership is independent of the chosen identification.

## 2. The rank-four incidence inequality and exact restriction marginals

Let \(V=\mathbb F_2^4\), and for \(a\ne0\) and \(b\in\mathbb F_2\) put
\[
L_{a,b}(x)=a\cdot x+b\pmod 2,
\]
regarded as the integer zero or one. Let \(\mathcal C\) be the set of the \(C\) nonempty classes of an arbitrary partition \(\Pi\) of

\[
\Omega_4=(V\setminus\{0\})\times\mathbb F_2,
\]

and write \(c(a,b)\in\mathcal C\) for the class containing \((a,b)\). Give the classes independent uniform bits \(\varepsilon=(\varepsilon_c)_{c\in\mathcal C}\). For a fixed assignment define

\[
F_\varepsilon(x)
=\sum_{a\ne0}\sum_{b\in\mathbb F_2}
  \varepsilon_{c(a,b)}L_{a,b}(x). \tag{11}
\]

Then \(A_4(\Pi)=\mathbb E_\varepsilon\max_{x\in V}F_\varepsilon(x)\).

For each \(z\ne0\), put \(H_z=\{a:a\cdot z=0\}\) and

\[
\mathcal C_z=\{c\in\mathcal C:c\cap((H_z\setminus\{0\})\times\mathbb F_2)\ne\varnothing\}.
\]

Intersecting with the restricted token set leaves one nonempty induced class for each \(c\in\mathcal C_z\); distinct global classes do not merge. The quotient \(V/\langle z\rangle\) is the natural eight-row space dual to \(H_z\): if \(a\in H_z\), then

\[
L_{a,b}(x+z)=L_{a,b}(x).
\]

In particular, \(1\le|\mathcal C_z|\le\min(C,14)\); classes missing the restricted token set simply disappear.

Thus the restricted score for a fixed global bit assignment is the well-defined function

\[
F_{z,\varepsilon}(\bar x)
=\sum_{a\in H_z\setminus\{0\}}
  \sum_{b\in\mathbb F_2}
  \varepsilon_{c(a,b)}L_{a,b}(x),
\qquad \bar x=x+\langle z\rangle. \tag{12}
\]

This is exactly the usual rank-three affine score after any linear coordinate choice on \(H_z\).

The vector \((\varepsilon_c)_{c\in\mathcal C_z}\) has the exact uniform product law on \(\{0,1\}^{|\mathcal C_z|}\): it is a subvector of the independent global class bits. Bits of classes outside \(\mathcal C_z\) do not occur in (12). Consequently, writing \(M_z(\varepsilon)=\max_{\bar x\in V/\langle z\rangle}F_{z,\varepsilon}(\bar x)\),

\[
\begin{aligned}
\mathbb E_{\varepsilon\in\{0,1\}^{C}}M_z(\varepsilon)
&=2^{-C}\sum_{\eta\in\{0,1\}^{\mathcal C_z}}
  \sum_{\xi\in\{0,1\}^{\mathcal C\setminus\mathcal C_z}}M_z(\eta)\\
&=2^{-|\mathcal C_z|}\sum_{\eta\in\{0,1\}^{\mathcal C_z}}M_z(\eta)\\
&=A_3(\Pi|H_z). 
\end{aligned} \tag{13}
\]

This proves the marginal law, including the normalization, rather than treating a restriction as if it had freshly resampled bits.

For a fixed nonzero frequency \(a\), the orthogonal space \(a^\perp\) has \(2^3=8\) vectors, exactly seven of them nonzero. Hence each labelled token \((a,b)\) occurs in exactly seven of the fifteen restrictions. Using (11)--(12), for every \(x\in V\) and every fixed global assignment,

\[
\sum_{z\ne0}F_{z,\varepsilon}(x+\langle z\rangle)
=7F_\varepsilon(x). \tag{14}
\]

It follows pointwise in the class-bit assignment that

\[
\begin{aligned}
7\max_{x\in V}F_\varepsilon(x)
&=\max_{x\in V}\sum_{z\ne0}
  F_{z,\varepsilon}(x+\langle z\rangle)\\
&\le \sum_{z\ne0}
  \max_{\bar x\in V/\langle z\rangle}F_{z,\varepsilon}(\bar x).
\end{aligned} \tag{15}
\]

The direction in (15) is \(\le\): allowing a separate maximizing row for every restriction can only increase the value relative to forcing all local rows to arise from one global \(x\). Averaging (15), using linearity of expectation and then (13), gives the sevenfold incidence inequality

\[
\boxed{
A_4(\Pi)\le\frac17\sum_{z\ne0}A_3(\Pi|H_z).
} \tag{16}
\]

No independence between different restrictions was used. They may share any number of global class bits; only each individual marginal in (13) and linearity of expectation are needed.

There are exactly fifteen distinct hyperplanes in (16). Indeed \(z\) ranges over the fifteen nonzero vectors of \(V\), and the nondegenerate dot product identifies \(H_z\) with the kernel of the nonzero functional \(a\mapsto a\cdot z\). Equal kernels would make the two nonzero functionals scalar multiples, and over \(\mathbb F_2\) that forces the same \(z\).

## 3. Exhaustive cases

Define
\[
s_\Pi=\bigl|\{a\ne0:\Pi(a,0)\ne\Pi(a,1)\}\bigr|.
\]
For each of the fifteen nonzero frequencies \(a\), its two labelled endpoints are either in the same global class or in different global classes. Therefore \(0\le s_\Pi\le15\), and exactly one of the following alternatives occurs.

### Case 1: \(s_\Pi\le14\)

P-SLE14-001 applies directly, including every possible class count, loop or parallel-edge pattern, shared-bit identity, cross-frequency identification, and all sixteen global rows. Hence

\[
A_4(\Pi)\le\frac{171}{16}
=\frac{2394}{224}
<\frac{2415}{224}. \tag{17}
\]

The strict comparison is exact because \(2415-2394=21>0\).

### Case 2: \(s_\Pi=15\) and at least one restriction is selected

Here \(\Pi\) is all-separated. If \(\Pi|H_z\in\mathcal S_{\rm sel}\) for at least one of the fifteen \(z\ne0\), P-SELECTED-ONE-001 gives

\[
A_4(\Pi)\le\frac{171}{16}
=\frac{2394}{224}
<\frac{2415}{224}. \tag{18}
\]

This premise requires only one selected restriction, so (18) covers exactly one, several, or all fifteen selected restrictions without any compatibility or independence assumption.

### Case 3: \(s_\Pi=15\) and no restriction is selected

If \(\Pi\) is all-separated, then every induced restriction is also separated: the two tokens \((a,0)\) and \((a,1)\) begin in distinct global classes, and restriction cannot merge distinct classes. Arbitrary other identifications within and across frequencies are retained.

For every \(z\ne0\), the hypothesis of this case and the literal catalog identity (10) give

\[
\Pi|H_z\notin\mathcal S_{\rm sel}=\mathcal E.
\]

The source second-value clause therefore applies to every one of the fifteen restrictions:

\[
A_3(\Pi|H_z)\le\frac{161}{32}.
\]

Substitution in (16) yields

\[
\begin{aligned}
A_4(\Pi)
&\le\frac17\sum_{z\ne0}A_3(\Pi|H_z)\\
&\le\frac17\cdot15\cdot\frac{161}{32}\\
&=\frac{15\cdot161}{7\cdot32}
=\frac{2415}{224}
=\frac{345}{32}. 
\end{aligned} \tag{19}
\]

The last equality follows from \(2415=7\cdot345\) and \(224=7\cdot32\). The endpoint in this case is nonstrict equality at the contracted upper bound.

The split is exhaustive: either \(s_\Pi\le14\) or \(s_\Pi=15\); in the latter event, the finite set of fifteen restrictions either contains a member of \(\mathcal S_{\rm sel}\) or contains none. Thus (17)--(19) prove for every admissible partition

\[
\boxed{A_4(\Pi)\le\frac{2415}{224}=\frac{345}{32}}. \tag{20}
\]

The proof never changes or duplicates a shared class bit, and it permits \(1\le C\le30\), disappearing classes on restriction, arbitrary loop/parallel-edge and cross-frequency patterns, and the zero row among the sixteen rows in the global maximum.

## 4. Infinite-game consequence

There are finitely many partitions of the thirty labelled tokens, so (20) bounds the maximum appearing in the authorized balanced-matrix reduction. Therefore

\[
\begin{aligned}
V_2
&\le\frac1{30}\max_\Pi A_4(\Pi)\\
&\le\frac1{30}\cdot\frac{2415}{224}\\
&=\frac{2415}{6720}
=\frac{161}{448}
=\frac{805}{2240}.
\end{aligned} \tag{21}
\]

Here \(2415=15\cdot161\), \(6720=15\cdot448\), and the last displayed fraction is obtained by multiplying numerator and denominator of \(161/448\) by \(5\). Hence

\[
\boxed{V_2\le\frac{161}{448}=\frac{805}{2240}}.
\]
