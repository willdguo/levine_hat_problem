# Proof-blind reconstruction — R-WALSH `s`-at-most-fourteen theorem v1

## Theorem

Use exactly the objects and conventions of `STATEMENT.md`.  For a partition \(\Pi\), put
\[
S=S_\Pi=\{a\in\mathbb F_2^4\setminus\{0\}:\Pi(a,0)\ne\Pi(a,1)\},
\qquad s=|S|.
\]
Then
\[
s\le 14\quad\Longrightarrow\quad A_4(\Pi)\le \frac{171}{16}.
\]

The proof below is independent of any unseen candidate.  It has no promoted mathematical
dependencies.  Its one finite universal lemma is proved by an exact exhaustive certificate whose
encoding and verification are given in full below.

## 1. Exact class-incidence and Walsh identities

For every nonzero frequency \(a\), let
\[
t(a)=\Pi(a,0),\qquad h(a)=\Pi(a,1).
\]
Thus \(t(a)\) owns the \(b=0\) token (the **tail**) and \(h(a)\) owns the \(b=1\)
token (the **head**).  A loop means \(t(a)=h(a)\); the two affine tokens are still distinct.

For a row \(x\in\mathbb F_2^4\) and a global class \(c\), define the exact incidence count
\[
n_c(x)=\sum_{a\ne0}
 \left({\bf1}_{\{a\cdot x=1,\ t(a)=c\}}+
       {\bf1}_{\{a\cdot x=0,\ h(a)=c\}}\right).
\]
This ownership is forced by
\[
L_{a,0}(x)=1\iff a\cdot x=1,
\qquad
L_{a,1}(x)=1\iff a\cdot x=0.
\]
Consequently, for every class-bit state \(e\), including every loop and every parallel class
edge,
\[
\sum_{a\ne0}\sum_{b\in\mathbb F_2}e_\Pi(a,b)L_{a,b}(x)
=\sum_c n_c(x)e_c,                                      \tag{1}
\]
and exactly one endpoint is selected for each of the fifteen frequencies, so
\[
\sum_c n_c(x)=15.                                      \tag{2}
\]
In particular, a loop contributes its one shared class bit exactly once, independently of \(x\).

Put \(y_c=2e_c-1\).  The \(y_c\)'s are independent uniform signs over the original global
classes.  Write
\[
\chi_a(x)=(-1)^{a\cdot x},
\qquad
z_a(y)=\frac{y_{h(a)}-y_{t(a)}}2\quad(a\in S).
\]
For a nonloop, the selected sign is the head sign when \(a\cdot x=0\) and the tail sign when
\(a\cdot x=1\), hence it is exactly
\[
\frac{y_{t(a)}+y_{h(a)}}2+\chi_a(x)z_a(y).              \tag{3}
\]
For a loop it is \(y_{t(a)}\).  Therefore (1)--(3) give
\[
\sum_c n_c(x)y_c=\kappa(y)+\sum_{a\in S}z_a(y)\chi_a(x), \tag{4}
\]
where the row-independent term is
\[
\kappa(y)=\sum_{a\notin S}y_{t(a)}+
\frac12\sum_{a\in S}\bigl(y_{t(a)}+y_{h(a)}\bigr).
\]
Every occurrence is counted with its frequency multiplicity.  Thus shared vertices, loops, and
parallel edges are all covered by the same identity.  Linearity and \(\mathbb E y_c=0\) give
\(\mathbb E\kappa=0\), without any independence assumption between \(\kappa\) and the remaining
maximum.

Define
\[
M_S(y)=\max_{x\in\mathbb F_2^4}\sum_{a\in S}z_a(y)\chi_a(x).
\]
Using \(e_c=(1+y_c)/2\), (2), (4), and the fact that \(\kappa\) is row-independent,
\[
\boxed{A_4(\Pi)=\frac{15}{2}+\frac12\,\mathbb E_y M_S(y).} \tag{5}
\]
This identity includes \(x=0\).

Let
\[
K_S(y)=\sum_{a\in S}|z_a(y)|.
\]
Pointwise, \(M_S(y)\le K_S(y)\).  For every \(a\in S\), its endpoints are distinct global
classes, so their signs are independent and \(\mathbb E|z_a|=1/2\).  Correlations between
different edges do not matter for this marginal calculation, and hence
\[
\mathbb E K_S=\frac{s}{2}.                              \tag{6}
\]

## 2. The exact rank-three local lemma

### Lemma

Let \(W=\mathbb F_2^3\).  Give the seven nonzero labels \(a\in W\setminus\{0\}\) to the
seven directed edges of an arbitrary loopless directed multigraph; parallel edges and arbitrary
shared vertices are allowed.  Give its vertices independent uniform signs, and put
\(z_a=(y_{h(a)}-y_{t(a)})/2\).  Then
\[
\boxed{\mathbb E\max_{\xi\in W}\sum_{a\ne0}z_a(-1)^{a\cdot\xi}
\le \frac{25}{8}.}                                     \tag{7}
\]

### Reduction to an exact finite cut-space statement

Write \(y_v=(-1)^{p_v}\), with \(p_v\in\mathbb F_2\).  For an oriented edge \(a:u\to v\),
put
\[
w_a=p_u+p_v.
\]
Thus \(w_a=1\) exactly when the edge is active, and on an active edge
\[
z_a=(-1)^{p_v}.                                         \tag{8}
\]
For a state \(p\), let
\[
d(p)=\min_{\xi\in W}
 |\{a:w_a=1,\ p_{h(a)}\ne a\cdot\xi\}|.
\]
If \(K(p)=|\{a:w_a=1\}|\), (8) gives the exact decoding identity
\[
\max_{\xi\in W}\sum_{a\ne0}z_a(-1)^{a\cdot\xi}
=K(p)-2d(p).                                            \tag{9}
\]

Let \(C=\{(a\cdot\xi)_{a\ne0}:\xi\in W\}\subseteq\mathbb F_2^7\), and, for a cut word
\(w\), define the one-sided defect
\[
\delta(w)=\min_{q\in C}|\{a:w_a=1,\ q_a=0\}|.          \tag{10}
\]
Globally complementing every vertex bit leaves \(w\) unchanged and complements every active
edge sign.  The triangle inequality for Hamming distance on \(\operatorname{supp}(w)\), together
with linearity of \(C\), gives
\[
d(p)+d(p+\mathbf1)
\ge \min_{q,q'\in C}\operatorname{wt}_{w}(\mathbf1+q+q')
=\delta(w).                                             \tag{11}
\]

Let \(B\) be the binary vertex-edge incidence matrix.  The cut word is \(w=B^Tp\), so uniform
vertex states induce the uniform distribution on the cut space
\(D=\operatorname{im}B^T\); every fiber has the same size.  Because every local edge is a
nonloop, \(D\) has full coordinate support.  Averaging (11) over complementary state pairs yields
\[
\mathbb E d\ge\frac12\frac1{|D|}\sum_{w\in D}\delta(w). \tag{12}
\]
Thus every full-support cut space whose average defect is at least \(3/8\) already has
\(\mathbb E d\ge3/16\).

### Exhaustive exact certificate for the remaining cut spaces

Here is the complete encoding; no graph samples or unproved pruning enter it.

1. Coordinate \(i\in\{0,\ldots,6\}\) is the nonzero three-bit label \(a=i+1\).  A binary word
   is its seven-bit integer mask.  The eight words of \(C\) are generated directly by the eight
   three-bit values \(\xi\).  Formula (10) is evaluated by integer population counts.
2. Every subspace of \(\mathbb F_2^7\) is generated exactly once by its unique reduced-row-echelon
   basis.  For pivots \(p_0<\cdots<p_{r-1}\), a free entry in nonpivot column \(j\) is present
   exactly in rows \(i\) with \(p_i<j\).  Exhausting every pivot set and every such free bit gives
   exactly 29,212 subspaces; 15,414 have full coordinate support.  Every one of their \(2^r\)
   words and all eight codewords are tested.  Exactly 50 full-support spaces have average defect
   below \(3/8\).
3. For an exceptional rank-\(r\) space, every ordered basis is obtained by all
   \(GL(r,2)\) row changes.  Such a basis is the reduced incidence basis of a loopless graph
   precisely when each of its seven columns has Hamming weight one or two: weight one is edge
   \(\{0,i\}\), and weight two is edge \(\{i,j\}\), on vertices \(0,\ldots,r\).  Conversely these
   columns construct that graph.  Hence this test loses no graph.  The scan found 49 realizable
   exceptional spaces and one nongraphic space (RREF rows `55,66,78` in hexadecimal), 4,368 valid
   ordered incidence bases, and 70 labeled undirected realizations after canonicalizing by all
   vertex permutations.
4. Vertex-permutation canonicalization is the only quotient: the edge-label order is retained and
   the lexicographically least endpoint-pair tuple over all \((r+1)!\) vertex permutations is used.
   Isomorphic representatives have identical state averages.  For every retained realization the
   scan tests all \(2^7\) edge orientations, all \(2^{r+1}\) vertex-sign assignments, and all eight
   Walsh rows, using (9) with integers.  The smallest expected distance is exactly \(3/16\).

To see why the connected reduced-incidence encoding also covers a disconnected original graph,
choose one root in every component and merge only those roots.  This preserves its binary cut
space and produces a graph on \(r+1\) vertices with a reduced incidence basis.  Conditional on
the relative vertex bits, independently complementing an original component multiplies all its
edge coefficients by \(-1\), exactly the same as reversing every edge in that component.  The
original expectation is therefore an average of expectations among the \(2^7\) orientations
already checked.  Since each checked orientation obeys the bound, so does every disconnected
realization.  Isolated vertices are irrelevant.

The certificate generator and independent checker are:

- generator source `AUDITS/R-WALSH-sle14-reconstruction_v1/R-WALSH-sle14_exceptional-graphs_v5.py`,
  SHA-256 `289cc6b3b99de36e7cfefe5b19845a45512ed1392886ce343dd4201f894685a3`;
- generator output `R-WALSH-sle14_exceptional-graphs-output_v5.txt`, SHA-256
  `c3db890642cebf0eb50bd04c66bcb6e327d5a2b9daf5b980716bc2b4fa78dc1d`;
- certificate `R-WALSH-sle14_exceptional-graphs-certificate_v5.txt`, SHA-256
  `766f58a8afddfadd2a328b48f972ecb118ca5837732b028dc75fc70f7a9e228c`;
- independent checker `R-WALSH-sle14_local-lemma-checker_v1.py`, SHA-256
  `d8bd68a0dbb574097e952ee037f4c598853ea6be4146a4f69929883137128a1e`;
- checker output `R-WALSH-sle14_local-lemma-check-output_v1.txt`, SHA-256
  `102a52916f0645860b1a1f195a969ce07703195b8425c6def194ff3c2a206e76`.

Both stderr logs are empty (SHA-256
`e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`).  Both runs used CPython
3.11.5 and the standard library only, closed standard input, exact integer/`Fraction` arithmetic,
a 105-second in-source alarm, and a 256-MiB address-space limit where the runtime supports it.
Their recorded wall times were 3.4 seconds and 2.6 seconds, respectively.  The checker independently
regenerated all 29,212 subspaces and all exceptional graph/orientation/state domains and exited
`status=verified`.

For the 15,364 nonexceptional full-support spaces, (12) gives \(\mathbb E d\ge3/16\).  For the
unique nongraphic exception there is no graph to consider, and the exhaustive direct calculation
gives the same inequality for every realization and orientation of each of the other 49 spaces.
Finally \(\mathbb E K=7/2\), so (9) yields
\[
\mathbb E\max_\xi\sum_{a\ne0}z_a(-1)^{a\cdot\xi}
=\frac72-2\mathbb E d
\le\frac72-\frac38=\frac{25}{8}.
\]
This proves the local lemma.

## 3. Frequency-subspace averaging and preservation of global bits

Let \(V=\mathbb F_2^4\).  For a three-dimensional linear subspace \(U\le V\), define, using the
same original global class signs and without merging any classes,
\[
f_U(\varphi)=\sum_{a\in S\cap(U\setminus\{0\})}z_a(-1)^{\varphi(a)},
\qquad
m_U=\max_{\varphi\in U^*}f_U(\varphi).                  \tag{13}
\]
Restriction intersects each original global class with the local endpoint set and deletes empty
intersections.  Two different global classes remain different vertices, even if their other
incidences disappear.  A global class meeting several subspaces retains the same sign in all of
them.  All inequalities below are pointwise in that one shared global state, so no independence
between different restrictions is asserted or needed.

The dot product identifies \(V\) with \(V^*\), and every functional on \(U\) extends to one on
\(V\) (extend a basis of \(U\) to a basis of \(V\)).  Hence
\[
\{a\mapsto a\cdot x\mid_U:x\in V\}=U^*;                \tag{14}
\]
the local maximum in (13) is over all eight local rows, including the zero functional.  After any
linear coordinate identification \(U\cong\mathbb F_2^3\), a restriction containing all seven
nonzero labels is exactly the domain of the local lemma.

There are fifteen three-dimensional subspaces of \(V\), namely the kernels of the fifteen
nonzero linear functionals.  Every fixed nonzero \(a\) belongs to seven of them, because the
annihilator of \(a\) has dimension three and hence seven nonzero functionals.  Therefore, for
every global state \(y\) and row \(x\),
\[
\sum_{a\in S}z_a\chi_a(x)
=\frac17\sum_{\substack{U\le V\\\dim U=3}}f_U(x|_U)
\le\frac17\sum_{\substack{U\le V\\\dim U=3}}m_U.       \tag{15}
\]
This is the exact incidence and averaging identity used for \(s=13\).

For a restriction having \(k\) labels, the pointwise bound by its active-edge count and the same
marginal argument as (6) give the unconditional local bound
\[
\mathbb E m_U\le\frac{k}{2}.                            \tag{16}
\]
When \(k=7\), (7) improves this to \(25/8\).

## 4. The three disjoint cases

### Case 1: \(0\le s\le12\)

Equations (6) and the pointwise inequality \(M_S\le K_S\) give
\[
\mathbb E M_S\le\frac{s}{2}\le6<\frac{51}{8}.          \tag{17}
\]

### Case 2: \(s=13\)

Let the two missing nonzero frequencies be \(h\ne j\).  Among the fifteen three-dimensional
subspaces:

- three contain both \(h,j\), because the annihilator of their two-dimensional span has three
  nonzero functionals; these restrictions contain five labels of \(S\);
- eight contain exactly one of \(h,j\) (four for each choice); these contain six labels of \(S\);
- the remaining four contain neither; these contain all seven of their nonzero labels.

These counts are disjoint and sum to fifteen.  Taking expectations in (15), using (16) for sizes
five and six and (7) for size seven, gives
\[
\mathbb E M_S
\le\frac17\left(3\cdot\frac52+8\cdot3+4\cdot\frac{25}{8}\right)
=\frac{44}{7}
\le\frac{51}{8},                                       \tag{18}
\]
where the last comparison is \(352\le357\).

### Case 3: \(s=14\)

Let \(h\) be the unique missing nonzero frequency.  Exactly eight three-dimensional subspaces do
not contain \(h\).  Each \(a\ne0,h\) lies in exactly four of these: seven hyperplanes contain
\(a\), and exactly three contain both \(a\) and \(h\).  Thus the sharper pointwise identity using
only these eight subspaces is
\[
\sum_{a\in S}z_a\chi_a(x)
=\frac14\sum_{\substack{U\le V,\ \dim U=3\\h\notin U}}f_U(x|_U)
\le\frac14\sum_{\substack{U\le V,\ \dim U=3\\h\notin U}}m_U. \tag{19}
\]
Every one of these restrictions has all seven nonzero labels.  The local lemma gives
\[
\mathbb E M_S\le\frac14\cdot8\cdot\frac{25}{8}
=\frac{25}{4}=\frac{50}{8}<\frac{51}{8}.                \tag{20}
\]

The three cases (17), (18), and (20) are disjoint and exhaust \(s\le14\).  In every case,
\(\mathbb E M_S\le51/8\).  Substitution into the exact identity (5) proves
\[
A_4(\Pi)\le\frac{15}{2}+\frac12\frac{51}{8}
=\boxed{\frac{171}{16}}.
\]

## 5. Scope and weakest dependencies

The argument covers every global number of nonempty classes, every loop and parallel-edge
pattern, all shared class-bit identifications, and all sixteen global rows.  Its restrictions
always retain original global class identities and bits; they never merge classes.

The case \(s=15\) is explicitly outside the contracted claim and is not covered by (19), which
requires a missing frequency.  Therefore this theorem does **not** prove the universal conjecture
in `STATEMENT.md` and does **not** imply the displayed bound on \(V_2\).

There are no promoted mathematical dependencies.  The weakest dependencies are the definitions
in `STATEMENT.md`, elementary finite-dimensional linear algebra and exact counting proved above,
and the candidate-independent finite source/certificate/checker artifacts explicitly hash-bound
in this reconstruction.

