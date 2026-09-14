# Complete proof of R-ZEROSHARP-AVG-WEAK-001 v2 — \(A_4\le2415/224\), \(V_2\le805/2240\)

Status: **candidate**.

## 1. Exact objects

Put \(V=\mathbb F_2^4\) and
\(\Omega_4=(V\setminus\{0\})\times\mathbb F_2\). Let \(\Pi\) be an arbitrary partition of
these thirty labelled tokens. Write \(c(a,b)\) for the class containing \((a,b)\), give the
classes independent fair bits \(e_c\), and set
\[
T_e(x)=\sum_{a\ne0}\sum_{b\in\mathbb F_2}e_{c(a,b)}L_{a,b}(x),
\qquad L_{a,b}(x)=a\cdot x+b\pmod2.
\]
Thus
\[
A_4(\Pi)=\mathbb E_e\max_{x\in V}T_e(x). \tag{1}
\]

Define
\[
s_\Pi=\#\{a\in V\setminus\{0\}:c(a,0)\ne c(a,1)\}. \tag{2}
\]
There are fifteen frequencies. Hence \(s_\Pi=15\) is exactly the all-separated condition.

For each nonzero \(z\in V\), put
\[
H_z=\{a\in V:a\cdot z=0\},\qquad
\Omega_z=(H_z\setminus\{0\})\times\mathbb F_2. \tag{3}
\]
Nondegeneracy of the dot product makes \(H_z\) three-dimensional. Conversely, every
three-dimensional linear hyperplane is the kernel of a unique nonzero functional because the only
nonzero scalar in \(\mathbb F_2\) is one. Thus the fifteen nonzero \(z\) give exactly the fifteen
hyperplanes.

The restriction \(\Pi|H_z\) has as classes the nonempty intersections of global classes with
\(\Omega_z\). Distinct global classes do not merge and a surviving class is not split. Under any
linear identification \(H_z\cong\mathbb F_2^3\), this is a partition of the fourteen nonconstant
rank-three affine columns. Its score \(A_3(\Pi|H_z)\) is independent of the identification because
a change of coordinates permutes the rows and labelled columns.

## 2. Literal identity of all three local catalogs

This step uses literal encoded objects, not merely common cardinalities or the informal word
“sharp.” Let \(\mathcal S_{\mathrm{sel}}\) be the selected-one catalog,
\(\mathcal S_{\mathrm{fp}}\) the promoted fixed-plane catalog, and \(\mathcal E\) the equality set
in source Proposition 3.

Both promoted contracts scan the same token sequence
\[
(1,0),(1,1),(2,0),(2,1),\ldots,(7,0),(7,1), \tag{4}
\]
where \(1,\ldots,7\) are the nonzero low-three-bit vectors. They use the same five ordered
tail/head class-pair templates
\[
\begin{aligned}
 &(01,01,23,02,12,13,03),\\
 &(01,01,02,03,13,13,03),\\
 &(01,01,23,04,14,14,04),\\
 &(01,02,03,04,14,24,34),\\
 &(01,02,03,04,14,24,45). \tag{5}
\end{aligned}
\]
For a mask \(q\in\{0,\ldots,127\}\), both reverse the endpoints of frequency \(a\) exactly when
bit \(a-1\) is set. For templates 1--3 both retain precisely
\[
\operatorname{par}(q\mathbin{\&}75)=
\operatorname{par}(q\mathbin{\&}51)=0;
\]
for template 4 both retain precisely
\[
\operatorname{par}(q\mathbin{\&}75)=
\operatorname{par}(q\mathbin{\&}45)=
\operatorname{par}(q\mathbin{\&}30)=0;
\]
and for template 5 both retain precisely
\[
\operatorname{par}(q\mathbin{\&}75)=1,qquad
\operatorname{par}(q\mathbin{\&}45)=
\operatorname{par}(q\mathbin{\&}30)=0. \tag{6}
\]
Finally, both apply every element of \(GL(3,2)\) to the frequency labels and
restricted-growth-canonicalize class names by first occurrence in (4). These are complete
extensional definitions on the same ordered labelled domain, so they give the first literal
identity
\[
\mathcal S_{\mathrm{sel}}=\mathcal S_{\mathrm{fp}}. \tag{7}
\]

We next compare this common catalog with the source equality set. The effective affine action used
by the fixed-plane orbit table is
\[
(a,b)\longmapsto(Ma,b+a\cdot t),
\qquad M\in GL(3,2),\quad t\in\mathbb F_2^3, \tag{8}
\]
followed by RGS relabeling. This is also the source's induced affine-column action: under a row
change \(x\mapsto Bx+t\),
\[
L_{a,b}(Bx+t)=L_{B^{\mathsf T}a,\,b+a\cdot t}(x),
\]
and \(B^{\mathsf T}\) ranges over all \(GL(3,2)\). Thus the two orbit decompositions act on exactly
the same labelled tokens.

The promoted fixed-plane orbit table lists, in order (4),
\[
\begin{array}{l}
F_0=(0,1,0,1,0,2,0,3,1,3,1,3,0,3),\\
F_1=(0,1,0,1,2,0,0,3,1,3,1,3,0,3),\\
F_2=(0,1,0,1,2,3,0,2,1,2,1,3,0,3),\\
F_3=(0,1,0,1,2,3,0,4,1,4,1,4,0,4),\\
F_4=(0,1,0,2,0,3,0,4,1,4,2,4,3,4),\\
F_5=(0,1,0,2,0,3,0,4,1,4,2,4,5,4),\\
F_6=(0,1,0,2,1,2,0,3,1,3,4,0,4,1),\\
F_7=(0,1,0,2,1,2,0,3,1,3,4,0,5,1).
\end{array} \tag{9}
\]
Its exact-orbit-table assertion says
\(\mathcal S_{\mathrm{fp}}=\bigcup_{i=0}^7G_7F_i\).
Independently, Appendix A of the source lists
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
\end{array} \tag{10}
\]
Source Proposition 3 and its completeness paragraph say
\(\mathcal E=\bigcup_{i=0}^7G_7E_i\). Direct entrywise comparison of the two separately exposed
lists gives \(F_i=E_i\) for every \(i\). With the common action (8), equality of the orbit unions
gives
\[
\mathcal S_{\mathrm{fp}}=\mathcal E. \tag{11}
\]
Combining (7) and (11),
\[
\boxed{\mathcal S_{\mathrm{sel}}=\mathcal S_{\mathrm{fp}}=
\{R:A_3(R)=81/16\}.} \tag{12}
\]
The cardinality 3,920 and the eight orbit sizes are consistency checks, not the inference proving
(12).

Transporting (12) along a linear isomorphism \(\mathbb F_2^3\to H_z\) is independent of that
isomorphism because both sides are \(GL(3,2)\)-invariant. Consequently, for every plane,
\[
R\notin\mathcal S_{H_z}\quad\Longrightarrow\quad
A_3(R)\le\frac{161}{32}, \tag{13}
\]
by the second-value clause of source Proposition 3.

## 3. Rank-four incidence inequality and marginal law

We prove
\[
\boxed{7A_4(\Pi)\le\sum_{z\ne0}A_3(\Pi|H_z)}. \tag{14}
\]
Fix a global class-bit state \(e\). For \(z\ne0\), let
\[
T_{z,e}(x)=
\sum_{a\in H_z\setminus\{0\}}\sum_{b\in\mathbb F_2}
e_{c(a,b)}L_{a,b}(x). \tag{15}
\]
Only the restriction to \(H_z\) of the functional \(a\mapsto a\cdot x\) matters. The map
\[
V\longrightarrow H_z^*,\qquad x\longmapsto(a\mapsto a\cdot x)
\]
has kernel \(H_z^\perp=\operatorname{span}\{z\}\), hence rank three, and is onto all eight local
rows. Thus \(\max_xT_{z,e}(x)\) is exactly the local row maximum.

For fixed nonzero \(a\), the normals satisfying \(a\cdot z=0\) form the eight-element space
\(a^\perp\). Removing \(z=0\) leaves exactly seven hyperplanes containing \(a\). Therefore,
before maximizing and for every global row \(x\),
\[
\sum_{z\ne0}T_{z,e}(x)=7T_e(x). \tag{16}
\]
Choose a global maximizer \(x_e\), including zero when it is a maximizer. Then
\[
7\max_xT_e(x)
=\sum_{z\ne0}T_{z,e}(x_e)
\le\sum_{z\ne0}\max_xT_{z,e}(x). \tag{17}
\]
This establishes the maximum inequality in the required direction for every fixed bit state.

For a fixed \(z\), let \(I_z\) be the global classes meeting \(\Omega_z\). Restricted classes are
in bijection with \(I_z\). The local maximum depends only on their bits, whose marginal under the
global product-uniform law is exactly the product-uniform law used to define
\(A_3(\Pi|H_z)\); absent bits sum out. The same global bit may occur in several restrictions, but
linearity of expectation requires no independence between restrictions. Averaging (17) proves
(14).

## 4. Exhaustive global alternatives

Fix an arbitrary partition \(\Pi\).

If \(s_\Pi\le14\), promoted `P-SLE14-001` gives
\[
A_4(\Pi)\le\frac{171}{16}=\frac{2394}{224}<\frac{2415}{224}. \tag{18}
\]

Suppose instead that \(s_\Pi=15\). Then \(\Pi\) is all-separated. If at least one restriction
\(\Pi|H_z\) belongs to \(\mathcal S_{H_z}\), promoted `P-SELECTED-ONE-001`, together with the
literal identification (7), gives
\[
A_4(\Pi)\le\frac{171}{16}<\frac{2415}{224}. \tag{19}
\]
This uses only one eligible plane and allows any behavior on the other fourteen.

It remains that \(s_\Pi=15\) and no restriction lies in its selected catalog. Global separation and
the induced-restriction rule imply that all fifteen restrictions are separated, while (12)--(13)
give for every one
\[
A_3(\Pi|H_z)\le\frac{161}{32}. \tag{20}
\]
Apply (14):
\[
\begin{aligned}
A_4(\Pi)
&\le\frac17\sum_{z\ne0}A_3(\Pi|H_z)\\
&\le\frac17\left(15\cdot\frac{161}{32}\right)
=\frac{2415}{224}=\frac{345}{32}. \tag{21}
\end{aligned}
\]
The factor is \(1/7\), and equality at the last endpoint is allowed.

The integer alternatives \(s_\Pi\le14\) and \(s_\Pi=15\) are exhaustive. In the latter case,
membership in the finite catalog on at least one plane and membership on no plane are complementary.
Thus (18)--(21) prove
\[
\boxed{A_4(\Pi)\le\frac{2415}{224}}
\]
for every admissible partition, including arbitrary parallel class edges, cross-frequency mergers,
classes disappearing on restriction, and every class count.

## 5. Infinite-game consequence and scope

The exact balanced-matrix reduction in the source gives
\[
V_2\le\frac1{30}\max_\Pi A_4(\Pi).
\]
Hence
\[
V_2\le\frac1{30}\frac{2415}{224}
=\frac{161}{448}
=\boxed{\frac{805}{2240}}. \tag{22}
\]

For scope, the historical stronger endpoint differs by
\[
\frac{2415}{224}-\frac{171}{16}=\frac3{32},
\]
and its infinite-game consequence differs by \(1/320\). Candidate version 2 proves only the exact
replacement theorem in its contract. No new computation is used.
