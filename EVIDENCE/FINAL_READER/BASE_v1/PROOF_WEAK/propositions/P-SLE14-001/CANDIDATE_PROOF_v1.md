# R-WALSH (s\le14) theorem v1

Candidate ID: `R-WALSH-sle14_v1`  
Status: immutable candidate; any mathematical or certificate edit requires a successor version.

This candidate version comprises this proof and the exact certificate files named and hash-bound in
the finite-certificate section below.

## Exact claim contract

Use the fixed objects and conventions of `STATEMENT.md`. For a partition (Pi), let

\[
s_\Pi=|\{a\in\mathbb F_2^4\setminus\{0\}:
      \Pi(a,0)\ne\Pi(a,1)\}|.
\]

The claim is

\[
\boxed{s_\Pi\le14\quad\Longrightarrow\quad A_4(\Pi)\le\frac{171}{16}.}
\tag{C}
\]

The quantifier covers every global partition of all thirty labeled columns, every number and shape
of nonempty classes, all shared class-bit identifications, all loops and parallel class edges, and
all sixteen rows including zero. The proof must cover the boundary cases (s\le12), (s=13), and
(s=14), and any computer-assisted finite lemma must specify an exhaustive exact encoding and a
checkable certificate. The artifact claims nothing for (s=15), so it does not resolve the full
conjecture or assert the bound on (V_2).

Promoted mathematical dependencies: none. The finite checker named below is part of this candidate
proof bundle, not a promoted premise.

## 1. Exact class-incidence identity

Make an oriented multigraph whose vertices are the classes of (Pi). For every nonzero (a), put
an edge from

\[
t_a=\Pi(a,0)\quad\hbox{to}\quad h_a=\Pi(a,1).
\]

It is a loop exactly when the two complementary columns share a class. Give every class vertex its
original independent fair bit (eta_v). Let (S) be the (s=s_Pi) nonloop labels and define

\[
K(\eta)=|\{a\in S:\eta_{t_a}\ne\eta_{h_a}\}|,
\]

\[
\rho(\eta)=\min_{x\in\mathbb F_2^4}
 |\{a\in S:\eta_{t_a}\ne\eta_{h_a},
                  a\cdot x\ne\eta_{h_a}\}|.
\tag{1}
\]

Thus the selected equation on a crossing edge is (a\cdot x=eta_{h_a}); the head contains
((a,1)), fixing the endpoint convention.

Put (chi_{a,b}(x)=(-1)^{a\cdot x+b}) and

\[
W_\eta(x)=\sum_{a\ne0}\sum_{b\in\mathbb F_2}
 \eta_{\Pi(a,b)}\chi_{a,b}(x).
\]

Since (L_{a,b}=(1-\chi_{a,b})/2), the statewise score is the activated-token count divided by two
minus (min_xW_\eta(x)/2). Its activated-token count has expectation (15). Also
(sum_{a,b}\chi_{a,b}(x)=0) for every row, so complementing all class bits sends (W) to
(-W). Averaging over the full class-bit cube gives

\[
A_4(\Pi)=\frac{15}{2}+\frac12\mathbb E\max_xW_\eta(x).
\tag{2}
\]

The two complementary characters have opposite signs, hence

\[
W_\eta(x)=\sum_{a\ne0}(\eta_{t_a}-\eta_{h_a})(-1)^{a\cdot x}.
\]

Loops vanish. On a crossing nonloop edge,
(eta_{t_a}-\eta_{h_a}=(-1)^{\eta_{h_a}}), so its summand is (+1) exactly when the equation in
(1) is satisfied and (-1) otherwise. Therefore, state by state,

\[
\max_xW_\eta(x)=K(\eta)-2\rho(\eta).
\]

Every nonloop crosses with marginal probability (1/2), without any independence assumption
between edges. Thus (mathbb EK=s/2), and (2) yields the lossless identity

\[
\boxed{A_4(\Pi)=\frac{15}{2}+\frac{s}{4}-\mathbb E\rho.}
\tag{3}
\]

Consequently (C) for a fixed (s) is equivalent to

\[
\mathbb E\rho\ge\frac{4s-51}{16}.
\tag{4}
\]

## 2. The cases (s\le13)

For (s\le12), (3) and (ho\ge0) give

\[
A_4(\Pi)\le\frac{15}{2}+3=\frac{168}{16}<\frac{171}{16}.
\]

Now suppose (s=13), and let (p,q) be the two loop labels. Put (r=p+q), which is a nonzero
member of (S). An additive line is a triple (T=\{a,b,a+b\}\subseteq S). For such a line define
the class-bit event

\[
\eta_{t_a}+\eta_{h_a}=1\quad(a\in T),
\qquad \sum_{a\in T}\eta_{h_a}=1.
\tag{5}
\]

The first equations say that all three edges cross. On (5), summing their selected equations makes
the left sides zero and the right sides one, so (ho\ge1).

Call the three edge occurrences a class triangle when their unordered endpoint pairs are precisely
the three sides on three vertices. If they are not a class triangle, the three-edge loopless
multigraph is bipartite, so some vertex coloring makes all three edges cross. Complementing all its
bits preserves crossing and flips the parity of the three head bits; one of the two colorings also
satisfies the last equation in (5). Thus (5) is a nonempty affine event cut out by at most four
linear conditions, and its probability is at least (1/16).

It remains to prove that (S) contains a line which is not a class triangle. Assume the contrary.
Let the edge labeled (r) have endpoints (u,v). The involution (b\mapsto r+b) partitions the
other twelve labels of (S) into six pairs; it cannot hit (p) or (q), since those two labels are
partners. For each pair, the line ({r,b,r+b}) is by assumption a triangle, so exactly one of
the paired edge occurrences is incident with (u), and the other is incident with (v). Choose
the former label from each pair and call the resulting six-set (U).

For distinct (b,d\in U), one must have (b+d\in\{p,q\}). Indeed, if (b+d\in S), it is not
(r) because only one partner was chosen. The edges (b,d) are both incident with (u). If their
other endpoints agree they are parallel and cannot be two distinct sides of a triangle; if those
endpoints differ, the third side is incident with neither (u) nor (v). But every edge in
(S\setminus\{r\}), through its triangle with (r), is incident with exactly one of (u,v).
Either possibility contradicts the assumed triangle on ({b,d,b+d}).

Choose three distinct (b,d,f\in U). The two distinct sums (b+d,b+f) are therefore (p,q) in
some order, whence (d+f=p+q=r\in S), contradicting the same conclusion for (d,f). The desired
nontriangle line exists. Its event (5) proves
(mathbb E\rho\ge\Pr[(5)]\ge1/16), and (3) gives

\[
A_4(\Pi)\le\frac{15}{2}+\frac{13}{4}-\frac1{16}
=\frac{171}{16}.
\tag{6}
\]

## 3. Universal seven-edge lemma

Let (P\cong\mathbb F_2^3), and let (G) be any oriented loopless class multigraph whose seven
edges are bijectively labeled by (P\setminus\{0\}). With independent fair vertex bits, define
(ho_G) by (1), with (x\in P). Then

\[
\boxed{\mathbb E\rho_G\ge\frac5{32}.}
\tag{7}
\]

Here is the analytic reduction used by the exact finite certificate. Let
(mathcal C=\{(a\cdot x)_{a\ne0}:x\in P\}\) be the length-seven simplex code. For a vertex state
put (d_a=\eta_{t_a}-\eta_{h_a}\in\{-1,0,1\}), let (A=\operatorname{supp}d), and on (A) put
(r_a=1) exactly when (d_a=-1). Then (ho(d)) is the distance of (r) to the restricted
simplex code. Complementing every vertex bit sends (d) to (-d). Define

\[
\phi(d)=\rho(d)+\rho(-d)
\]

and

\[
g(A)=(|A|-4)_+
+1_{\{|A|=3,\ \bigoplus_{a\in A}a=0\}}
+1_{\{|A|=4,\ \bigoplus_{a\in A}a\ne0\}}.
\tag{8}
\]

For all (d),

\[
\phi(d)\ge g(A).
\tag{9}
\]

Indeed, triangle inequality compares the two target words with their complementary difference.
The difference of two simplex words has total weight zero or four, giving the first term. On an
additive three-line every restricted linear word has even parity, whereas the complementary target
pair has opposite parity. For a four-set with nonzero xor, its xor belongs to the set and deleting
it leaves an additive line, giving the same parity obstruction. The three corrections in (8) apply
to disjoint support sizes, proving (9).

Let (D\le\mathbb F_2^7) be the graph cutspace and let its rank be
(r=|V|-c) after isolated vertices are omitted. Every cut has equally many vertex-state preimages,
and global complement pairs those preimages. Therefore (9) gives exactly

\[
\mathbb E\rho_G\ge
 \frac1{2^{r+1}}\sum_{\delta\in D}g(\operatorname{supp}\delta).
\tag{10}
\]

Every coordinate of (D) is nonzero because the graph is loopless.

### Exact finite certificate

For cutspace dimensions (5,6,7), the checker enumerates every full-support subspace of
(mathbb F_2^7). A dimension-five subspace is the common kernel of a unique two-dimensional dual
space, encoded by its sorted three nonzero masks; dimensions six and seven use one or zero parity
checks. It obtains

| (r) | full-support subspaces | minimum (sum_{\delta\in D}g(\delta)) |
|---:|---:|---:|
| 5 | 2247 | 12 |
| 6 | 120 | 30 |
| 7 | 1 | 73 |

Substitution in (10) is strictly stronger than (5/32) in all three rows.

For ranks at most four, the checker enumerates the fourteen ordered endpoint tokens as a
restricted-growth string (q_0,\ldots,q_{13}): (q_0=0), every later entry is an existing class
or the next unused class, and the tail/head entries of each edge must differ. This is a bijection
with all oriented loopless labeled endpoint equivalence relations. Inclusion-exclusion over the
seven forbidden endpoint identifications independently gives

\[
\sum_{j=0}^7(-1)^j\binom7j B_{14-j}=65{,}766{,}991,
\]

exactly the number of generated leaves. At each leaf it constructs the cutspace from the vertex
incidence rows. If (10) already proves the target, it stops at that leaf; otherwise it evaluates one
representative from every global-complement pair of vertex states, computes both distances to all
eight simplex words, and cross-multiplies the exact sum against (5/32). It separately verifies
(9) on all (3^7=2187) ternary coefficient vectors. The complete output is

| rank | endpoint graphs | support-certified | exactly evaluated | minimum in exact cases |
|---:|---:|---:|---:|---:|
| 1 | 64 | 64 | 0 | -- |
| 2 | 48,608 | 48,608 | 0 | -- |
| 3 | 1,596,560 | 1,591,184 | 5,376 | (3/16) |
| 4 | 10,790,640 | 10,786,608 | 4,032 | (8/32) |

The remaining generated graphs have ranks five through seven and are covered by the complete
full-support subspace calculation above. No equality or counterexample at (5/32) occurs in any
exact case. This proves (7), including loops' exclusion, arbitrary parallel edges, arbitrary
orientations, disconnected graphs, and every shared vertex-bit identification.

The exact candidate certificate files are:

| role | file | SHA-256 |
|---|---|---|
| pre-run completeness/runtime plan | `EVIDENCE/R-WALSH-MAX/wave3_run_plan_v6.md` | `584227188d3ce134119ca999925ecc4cfdf24fabe0aecad248426497abe21823` |
| integer checker source | `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.cpp` | `7e0bf65727ab68a11982be93ad6ee1e9691d73247000e158ff2572a0a687697b` |
| exact output | `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.out` | `0235ce987bbbc72e67e1cc53d91649ee91e80110be396ad11303c8239ae0474f` |
| run log | `EVIDENCE/R-WALSH-MAX/wave3_universal_checker_v6.log` | `99cd6c48d6d80dfa1e00c16f5ea127de967a374071203ed846215ef381af29c7` |

The source enforces a 900-second alarm, uses integers only, asserts every independent domain count
and threshold, and completed with status `PROVED`.

## 4. The case (s=14)

Let (p) be the unique loop label and (S=(\mathbb F_2^4\setminus\{0\})\setminus\{p\}). There
are exactly eight three-dimensional subspaces (P\le\mathbb F_2^4) not containing (p): write
them as kernels of nonzero (u), and the condition (u\cdot p=1) has eight solutions. Every fixed
(a\in S) lies in exactly four of them, since

\[
u\cdot p=1,\qquad u\cdot a=0
\]

are two independent affine conditions on (u\in\mathbb F_2^4).

Restrict the fourteen-edge class graph to the seven labels (P\setminus\{0\}). It remains an
oriented loopless class multigraph, and restriction of ambient dot products realizes every linear
functional on (P), so (7) applies exactly. For a fixed original class-bit state, choose a global
row attaining (ho). Each restricted optimum is at most the number of its equations violated by
that same row. Summing the eight inequalities counts every global violated edge exactly four times:

\[
\sum_{P\not\ni p}\rho_{G[P]}\le4\rho.
\]

Taking expectations uses the original shared class bits and only their correct marginal laws; it
does not assume independence between restrictions. Hence

\[
\mathbb E\rho\ge\frac14\cdot8\cdot\frac5{32}=\frac5{16}.
\]

Equation (3) now gives

\[
A_4(\Pi)\le\frac{15}{2}+\frac{14}{4}-\frac5{16}
=\frac{171}{16}.
\]

Together with (6) and the (s\le12) calculation, this proves the exact contracted claim (C).

## Scope and authoring-input manifest

This proof controls every partition with (s\le14) and deliberately makes no claim for the
remaining (s=15) case. It therefore does not derive a bound on (V_2).

The mathematical authoring inputs were `STATEMENT.md`, the isolated R-WALSH route deliverables
through wave 3, and the four exact route-local certificate files hash-bound above. No other live
route, candidate, audit, current campaign ledger, source PDF, transcript, or unlisted evidence was
used. No promoted mathematical result is a dependency.
