# Proof-blind reconstruction C — `ALL-LOW-CONNECTED-001 v2`

Status: **candidate obstruction**, not an audit verdict and not a proof of the contracted claim.

## Authorized inputs

This reconstruction used only `STATEMENT.md`, `CANDIDATES/ALL_LOW_CONNECTED_v2/CLAIM_CONTRACT.md`, and `CANDIDATES/ALL_LOW_CONNECTED_v2/RECONSTRUCTION_BRIEF.md`. In particular, it did not inspect the candidate proof or any audit of it.

## Exact reduction obtained

For a class-bit assignment \(e\), orient the edge of frequency \(a\) toward the endpoint whose token contributes at row \(x\). Thus the chosen endpoint is \(c_\pi(a,1)\) when \(a\mathbin\cdot x=0\), and \(c_\pi(a,0)\) when \(a\mathbin\cdot x=1\). Edges whose endpoints have equal \(e\)-bits contribute a constant. Every edge crossing the cut

\[
S_e=\{c:e_c=1\}
\]

instead contributes one precisely when one affine equation

\[
a\mathbin\cdot x=r_a\(e\)
\]

is satisfied, where the right-hand side is fixed by the endpoint orientation and by which endpoint lies in \(S_e\).

Let \(E_e\) be this affine system, and let (k\(e\)) be the minimum number of its equations left unsatisfied by a point of (\mathbb F_2^4). For nonzero \(z\), let (k_z\(e\)) be the corresponding minimum for the subsystem whose coefficients lie in \(H_z\setminus\{0\}\). If (q\(e\)) denotes the number of edges whose two endpoint bits are both one and (q_z\(e\)) its restriction, then

\[
M\(e\):=\max_x f_e\(x\)=q\(e\)+|E_e|-k\(e\)
\]

and

\[
M_z\(e\)=q_z\(e\)+|E_e\cap H_z|-k_z\(e\).
\]

Every nonzero coefficient \(a\in\mathbb F_2^4\) lies in exactly seven of the fifteen hyperplanes. Consequently,

\[
D\(e\):=\sum_{z\ne0}M_z\(e\)-7M\(e\)
=7k\(e\)-\sum_{z\ne0}k_z\(e\)\ge0.
\]

The last inequality is rigorous: if deleting a set \(K\subseteq E_e\) of (k\(e\)) equations makes the global system consistent, then deleting \(K\cap H_z\) makes every restricted system consistent, so

\[
k_z\(e\)\le |K\cap H_z|,
\qquad
\sum_{z\ne0}|K\cap H_z|=7|K|.
\]

The probability law is also preserved. Although the local score in the contract is defined using fresh independent bits only on the surviving classes, the restriction of the original independent class bits has exactly this law. Hence

\[
\mathbb E M_z=A(H_z)\le5.
\]

It follows that

\[
7A_4(\pi)+\mathbb E D\(e\)
=\sum_{z\ne0}\mathbb E M_z\le75.
\]

Thus the desired conclusion would follow from the sharp quantitative statement

\[
\mathbb E D\(e\)\ge\frac3{16},
\]

because then

\[
A_4(\pi)\le\frac{75-3/16}{7}=\frac{171}{16}.
\]

## Exact obstruction

I could not derive (\mathbb E D\(e\)\ge3/16) from connectedness. The elementary deletion argument above proves only (D\(e\)\ge0), yielding

\[
A_4(\pi)\le\frac{75}{7},
\]

which is weaker than the contracted bound by \(3/112\).

The precise missing assertion is not merely that an inconsistent affine cut system has positive defect. One must prove a probability-weighted defect bound, uniformly over every connected labelled class multigraph and every endpoint orientation:

\[
2^{-C}\sum_{e\in\mathbb F_2^C}
\left(7k\(e\)-\sum_{z\ne0}k_z\(e\)\right)\ge\frac3{16}.
\]

Neither connectedness alone nor the restriction assumptions were converted here into that strict inequality. Claiming that a globally minimal deletion set must be nonminimal in some hyperplane would require proof: other contradictory circuits surviving in that hyperplane can keep the local deletion number unchanged.

## Decisive next test

The decisive next test is an exact search over connected endpoint partitions, quotienting by class relabelling and the natural \(\mathrm{GL}(4,2)\) action, which computes both

\[
\mathbb E D\(e\)
\quad\text{and}\quad
\bigl(A(H_z)\bigr)_{z\ne0}.
\]

It should first determine whether the minimum of (\mathbb E D\(e\)) among objects satisfying all fifteen inequalities \(A(H_z)\le5\) is at least \(3/16\). If it is, a certificate should identify a finite list of local circuit/deletion configurations whose weighted inequalities sum to the required bound. If it is not, the test should return the smallest connected labelled obstruction; one must then check whether the local hypotheses still force the target by slack in \(\sum_z A(H_z)\le75\). This test directly distinguishes a viable strict-defect proof from a false intermediate lemma.

## Reconstruction outcome

No complete proof was reconstructed. The formulas above are a candidate reduction and an exact statement of the unresolved step; they do not validate any unseen candidate version.
