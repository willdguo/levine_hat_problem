# Proof-blind reconstruction — `ALL-LOW-CONNECTED-001` v3

## Input manifest

This reconstruction used only `STATEMENT.md`,
`CANDIDATES/ALL_LOW_CONNECTED_v3/CLAIM_CONTRACT.md`, and
`CANDIDATES/ALL_LOW_CONNECTED_v3/RECONSTRUCTION_BRIEF.md`.  It did not use the
candidate proof or any prior audit, route, registry, or failure record.

## Verdict

I could not reconstruct a complete proof from the permitted inputs.  The
argument below gives an exact reduction, with all multiplicities and
orientations retained, but it stops at a precise combinatorial slack lemma.
That lemma is exactly strong enough to prove the contracted conclusion and is
not a consequence of the elementary averaging argument established here.

## Exact graph representation

For each nonzero \(a\in V\), orient the edge labelled \(a\) from
\(u_a=c_\pi(a,0)\) to \(v_a=c_\pi(a,1)\).  Separation says \(u_a\ne v_a\), so
there are no loops.  Different labels may have the same ordered or unordered
pair of endpoints, so all formulas below treat \(G\) as a multigraph and count
all fifteen labelled edges with multiplicity.

For an assignment \(e\in\{0,1\}^C\), the contribution of frequency \(a\) at
row \(x\) is

\[
q_{a,e}(x)=
\begin{cases}
e_{v_a},&a\mathbin\cdot x=0,\\
e_{u_a},&a\mathbin\cdot x=1.
\end{cases}
\]

Indeed, exactly one of \(a\mathbin\cdot x\) and
\(a\mathbin\cdot x+1\) is \(1\).  Thus

\[
f_e(x)=\sum_{a\ne0}q_{a,e}(x).
\]

This formula permits arbitrary endpoint orientations, repeated edges,
singleton classes, and vertices of every degree.  The only use of the class
count so far is that \(e\) ranges over exactly \(2^C\) assignments.

## Global-to-local identity

Fix nonzero \(z\in V\), and let \(f_{z,e}(x|_{H_z})\) be the score on the
restriction to \(H_z\), with the bits inherited from the original assignment.
If an original class misses the restriction, its bit simply does not occur.
Consequently the inherited surviving bits remain mutually independent and
uniform, exactly as required by the definition of \(A(H_z)\); no independence
between different hyperplanes is asserted or needed.

For \(a\in H_z\setminus\{0\}\), the rows \(x\) and \(x+z\) select the same
endpoint.  For \(a\notin H_z\), they select opposite endpoints.  Hence, with

\[
K_z(e)=\sum_{a\notin H_z}(e_{u_a}+e_{v_a}),
\]

one has the pointwise identity

\[
f_e(x)+f_e(x+z)=2f_{z,e}(x|_{H_z})+K_z(e). \tag{1}
\]

This remains true with parallel edges because every labelled frequency is
summed separately.

Now sum (1) over the fifteen nonzero \(z\).  In the left side, \(f_e(x)\)
occurs fifteen times and the other summand visits every row except \(x\), so

\[
\sum_{z\ne0}\bigl(f_e(x)+f_e(x+z)\bigr)
=14f_e(x)+T(e),
\qquad
T(e)=\sum_{y\in V}f_e(y).
\]

Every nonconstant affine token takes the value \(1\) on exactly eight of the
sixteen rows.  Also, for a fixed nonzero \(a\), exactly eight nonzero \(z\)
satisfy \(a\mathbin\cdot z=1\).  Therefore

\[
T(e)=8\sum_{a\ne0}(e_{u_a}+e_{v_a}),
\qquad
\sum_{z\ne0}K_z(e)=8\sum_{a\ne0}(e_{u_a}+e_{v_a}),
\]

and in particular these two terms are equal pointwise.  We obtain

\[
14f_e(x)=2\sum_{z\ne0}f_{z,e}(x|_{H_z}). \tag{2}
\]

The cancellation in (2) is exact and does not depend on class sizes or on the
connectivity of \(G\).

Let

\[
M(e)=\max_{x\in V}f_e(x),
\qquad
M_z(e)=\max_{r\in H_z^*}f_{z,e}(r),
\]

where \(H_z^*\) denotes the eight linear evaluation rows on \(H_z\).  Taking a
maximizing global row in (2) gives

\[
14M(e)\le 2\sum_{z\ne0}M_z(e).
\]

Averaging over the original \(C\) bits is legitimate for each local maximum:
bits of classes absent from \(H_z\) contribute a multiplicative factor that
cancels in the average.  Thus

\[
14A_4(\pi)\le2\sum_{z\ne0}A(H_z)\le150,
\]

or

\[
A_4(\pi)\le\frac{75}{7}. \tag{3}
\]

## Equivalent range formulation and the exact missing slack

Complement all class bits.  At every row, each of the fifteen frequencies
selects exactly one endpoint, so

\[
f_{1-e}(x)=15-f_e(x).
\]

Writing

\[
R(e)=\max_x f_e(x)-\min_x f_e(x),
\]

and pairing \(e\) with \(1-e\) yields

\[
A_4(\pi)=\frac{15}{2}+\frac12\mathbb E R(e). \tag{4}
\]

Likewise, each restriction contains seven frequencies.  If \(R_z(e)\) is its
row range, then

\[
A(H_z)=\frac72+\frac12\mathbb E R_z(e).
\]

Therefore the local hypothesis is exactly

\[
\mathbb E R_z(e)\le3 \quad(z\ne0). \tag{5}
\]

Subtracting \(2\) for two global rows and maximizing their difference proves

\[
7R(e)\le\sum_{z\ne0}R_z(e). \tag{6}
\]

Define the nonnegative integer slack

\[
S(e)=\sum_{z\ne0}R_z(e)-7R(e).
\]

Equations (4)--\(6\) show that the desired bound

\[
A_4(\pi)\le\frac{171}{16}
\]

would follow exactly from

\[
\boxed{\mathbb E_e S(e)\ge\frac38.} \tag{7}
\]

Indeed, \(5\) and (7) give

\[
7\mathbb E R(e)
\le45-\frac38,
\qquad
\mathbb E R(e)\le\frac{51}{8},
\]

and (4) then gives \(A_4(\pi)\le171/16\).

Thus the decisive missing lemma is: **for every connected, loopless,
fifteen-edge labelled class multigraph arising from the contract, with
\(2\le C\le16\), arbitrary endpoint orientations and parallel edges, if all
fifteen induced seven-frequency ranges satisfy \(5\), then its averaging slack
in (6) satisfies \(7\).**  I do not have a proof of this lemma from the
authorized inputs.  Connectivity has not yet entered the proved argument, so
any completion must exploit it precisely at this point (or replace this
reduction by a stronger mechanism).

## Why exact rounding alone does not fill the gap

Because \(M(e)\) is integral,
\(A_4(\pi)=2^{-C}\sum_eM(e)\) is a multiple of \(2^{-C}\).  Bound (3) and this
rounding do imply the target for \(2\le C\le5\).  They do not do so for every
contracted class count.  For example, when \(C=6\), the largest multiple of
\(2^{-6}\) not exceeding \(75/7\) is

\[
\frac{685}{64}>\frac{171}{16}.
\]

The same issue persists through \(C=16\); at that endpoint the elementary
rounded bound is

\[
\frac{702171}{65536}>\frac{171}{16}.
\]

Hence neither integrality nor the exact denominator allowed by the class
count proves \(7\).  Establishing the connected-graph slack lemma above, or an
equally strong replacement, is the exact obstruction to a complete
reconstruction.
