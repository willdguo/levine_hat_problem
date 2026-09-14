# Proof-blind reconstruction attempt — `ALL-LOW-CONNECTED-001 v2`

Status: **partial; does not validate the candidate**.

## Input manifest

This reconstruction used only `STATEMENT.md`,
`CANDIDATES/ALL_LOW_CONNECTED_v2/CLAIM_CONTRACT.md`, and
`CANDIDATES/ALL_LOW_CONNECTED_v2/RECONSTRUCTION_BRIEF.md`.  In particular, it
did not inspect the candidate proof or any other route or audit artifact.

## A rigorous universal bound

Write the endpoints of the edge with frequency (a\) as (u_a) and (v_a),
where the ordering is chosen so that (u_a=c_\pi(a,0)) and
(v_a=c_\pi(a,1)).  For a class-bit assignment (e) and a row (x\in V),
the contribution of this edge to the global score is

\[
 e_{u_a}(a\mathbin\cdot x)+e_{v_a}(1-a\mathbin\cdot x),
\]

where the parenthesized quantities are integers in ({0,1}).  Thus each
frequency edge contributes the bit at exactly one of its two endpoints.

Fix (e), and choose a row (x_e\in V) attaining the global maximum.  For
each nonzero (z\in V), let

\[
 M_z(e)=\max_{y\in V/\langle z\rangle}
 \sum_{a\in H_z\setminus\{0\}}
 \bigl(e_{u_a}(a\mathbin\cdot y)+e_{v_a}(1-a\mathbin\cdot y)\bigr).
\]

This is well-defined because (a\mathbin\cdot(y+z)=a\mathbin\cdot y) for
(a\in H_z).  Under any linear identification of (H_z) with
(\mathbb F_2^3), the eight cosets (V/\langle z\rangle) are precisely its
eight dual rows.  Moreover, bits belonging to original classes that meet the
restriction remain independent uniform bits, while bits of absent classes do
not affect the displayed maximum.  Consequently

\[
 \mathbb E_e M_z(e)=A(H_z).
\]

Using the coset of (x_e) as a competitor in every local maximum gives

\[
 M_z(e)\geq
 \sum_{a\in H_z\setminus\{0\}}
 \bigl(e_{u_a}(a\mathbin\cdot x_e)+e_{v_a}(1-a\mathbin\cdot x_e)\bigr).
\]

Every nonzero (a\in V) belongs to exactly seven of the fifteen hyperplanes:
the solutions (z) of (a\mathbin\cdot z=0) form a three-dimensional
subspace with eight elements, one of which is zero.  Summing the preceding
inequality over all nonzero (z) therefore yields, pointwise in (e),

\[
 \sum_{z\ne0}M_z(e)\geq 7\max_{x\in V}f_e(x).
\]

Taking expectations and invoking all fifteen hypotheses (A(H_z)\leq5)
proves

\[
 7A_4(\pi)\leq\sum_{z\ne0}A(H_z)\leq75,
 \qquad\text{hence}\qquad
 A_4(\pi)\leq\frac{75}{7}.
\]

This argument covers arbitrary class sizes, repeated unordered graph edges,
orientations, and every class count in the contract; it also preserves the
original probability law in each restriction.

## Exact unresolved gap

The contract asks for (A_4(\pi)\leq171/16).  The bound above is weaker by

\[
 \frac{75}{7}-\frac{171}{16}=\frac{3}{112}.
\]

Equivalently, if

\[
 D(e)=\sum_{z\ne0}M_z(e)-7\max_x f_e(x)\geq0,
\]

then an exact proof of the contract by this comparison would have to establish

\[
 \sum_{z\ne0}\bigl(5-A(H_z)\bigr)+\mathbb E_eD(e)\geq\frac{3}{16}.
\]

Neither connectedness nor the restriction (C\leq16) was needed for the
proved (75/7) estimate.  I did not derive the displayed (3/16) stability
gap from those two hypotheses.  Simple denominator rounding closes the gap
only for (2\leq C\leq5): since (2^C A_4(\pi)) is an integer,
(A_4(\pi)\leq75/7) implies (A_4(\pi)\leq171/16) in precisely those stated
small-(C) cases (among the range checked here).  For example, at (C=6)
the same rounding permits (A_4(\pi)=685/64>171/16), so it cannot complete
the required range (C=6,\ldots,16).

Accordingly this document is an incomplete reconstruction and must not be
treated as a passing reconstruction verdict or as validation of the unseen
candidate.
