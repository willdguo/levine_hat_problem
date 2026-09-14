# Proof-blind reconstruction G — `ALL-LOW-CONNECTED-001 v2`

Status: **failed reconstruction**.

## Input manifest

I used only `STATEMENT.md`, `CANDIDATES/ALL_LOW_CONNECTED_v2/CLAIM_CONTRACT.md`, and
`CANDIDATES/ALL_LOW_CONNECTED_v2/RECONSTRUCTION_BRIEF.md`. I did not inspect the
candidate proof or any other campaign artifact.

## Exact reduction obtained

For an assignment \(e\), let

\[
M(e)=\max_{x\in \mathbb F_2^4}f_e(x).
\]

For nonzero \(z\), retain only the seven edges whose labels lie in \(H_z\),
but keep the original class bits, and denote the corresponding maximum by
\(M_z(e)\). Every nonzero frequency belongs to exactly seven of the fifteen
hyperplanes. Consequently, for every \(x\),

\[
\sum_{z\ne0} f_{e,z}(x)=7f_e(x).
\]

Taking a global maximizing row on the right and bounding every summand on the
left by its local maximum gives the pointwise incidence inequality

\[
7M(e)\leq \sum_{z\ne0}M_z(e).
\]

The restriction uses precisely the global bits attached to classes incident
with its seven edges. Marginalizing the other independent bits therefore
shows

\[
\mathbb E M_z(e)=A(H_z).
\]

Thus the hypotheses imply only

\[
A_4(\pi)\leq \frac17\sum_{z\ne0}A(H_z)\leq \frac{75}{7}.
\]

The target \(171/16\) requires an additional expected incidence slack of

\[
\mathbb E D(e)\geq\frac3{16},\qquad
D(e):=\sum_{z\ne0}M_z(e)-7M(e).
\]

Here \(D(e)\) is a nonnegative integer, so it would suffice to prove
\(\Pr(D(e)>0)\geq3/16\).

## Graph-to-equation reformulation

This reformulation preserves the original probability law. Orient the edge
of label \(a\) from the class containing \((a,0)\) to the class containing
\((a,1)\). If its endpoint bits agree, that edge contributes a constant to
every row. If they differ, selecting its endpoint is equivalent to satisfying
one affine equation

\[
a\mathbin\cdot x=s_a,
\]

where \(s_a\) is determined by which endpoint has bit one and by the fixed
orientation. Therefore, after constants are removed, \(M(e)\) is the maximum
number of simultaneously satisfied equations among the cut edges

\[
S(e)=\{a:e_{u(a)}\ne e_{v(a)}\},
\]

and \(M_z(e)\) is the analogous optimum for the subsystem
\(S(e)\cap H_z\). Constant-edge contributions cancel exactly in \(D(e)\),
because every edge occurs in seven hyperplanes.

Since the class graph is connected, the map from vertex bits modulo global
complementation to its cut vector is injective, with image equal to the cut
space of the graph. Hence the missing assertion can be stated exactly as:
for every connected loopless multigraph having the fifteen distinct nonzero
vectors of \(\mathbb F_2^4\) as edge labels, and every endpoint orientation,
the uniform average over its cut space of

\[
\sum_{z\ne0}\operatorname{opt}(S\cap H_z)
-7\operatorname{opt}(S)
\]

is at least \(3/16\), with the right-hand sides of the equations induced by
the oriented vertex coloring.

## Compatibility characterization

For fixed \(e\), choose a global maximizing row \(x\). Equality \(D(e)=0\)
holds if and only if some global maximizing row is simultaneously maximizing
for all fifteen restricted systems. Indeed, equality in the sum of fifteen
termwise inequalities is equivalent to equality in each term. In particular,
if all affine equations on the cut edges are jointly consistent, then
\(D(e)=0\). The converse need not follow merely from the incidence argument,
because inconsistent equations may have compensating violations in every
local subsystem.

Equivalently, at a proposed common maximizing row define
\(\delta_a\in\{-1,0,1\}\) to be the score change on edge \(a\) when its
selected endpoint is switched. Local optimality is the complete collection
of inequalities

\[
\sum_{\substack{a\cdot z=0\\a\cdot y=1}}\delta_a\leq0
\quad(z\ne0,\ y\notin\langle z\rangle).
\]

Thus each constraint is the sum over a four-point affine plane not containing
zero. These inequalities do not individually force \(\delta_a\leq0\), so an
edgewise-consistency counting argument alone is insufficient.

## Unresolved decisive step

I could not prove the required uniform cut-space average bound
\(\mathbb E D\geq3/16\), nor derive the same \(3/16\) saving from the local
bounds \(A(H_z)\leq5\). Connectivity gives an exact cut-space parametrization
and \(C\leq16\), but it does not by itself make the fifteen edge disagreement
indicators independent (they are independent only when the graph is a tree).
Any completion must handle cycles, parallel edges, arbitrary orientations,
and the possibility that a globally inconsistent affine system nevertheless
has one row optimal on every seven-edge hyperplane subsystem.

Accordingly this document is not a proof of the contract and gives no verdict
on the unseen candidate. The exact remaining lemma is the expected-slack
inequality above; asserting it without a proof would simply relocate the full
missing content.
