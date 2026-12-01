# The shared outside-score price at the three-quarters corner

Use a maximum-total two-high line (valid for \(M\le3/4\)). Assume
\(7498/10000\le M\le3/4\), \(0\le U\le A\le1/5000\), and
\(w\le251/1000\). Put \(\psi=2M-3/2+A-2U\).
If \(C_j\) is a translate's sum of four signed scores with \(j\)
outside highs, the local comparisons in corner.py give:

- When \(\psi\le0\), all \(C_j\le5/2\).
- When \(\psi\ge0\),
  \(C_0\le5/2-2\psi,\ C_1\le5/2-\psi/64,\ C_2\le5/2+\psi\).

Indeed, the pinned minimum-kernel signed systems supply local rows on
the seven pairs and their fifteen raw lifts. To use them on the ordinary
maximum line, drop the kernel minimum from each individual outside low
bound (replace \(d-\lambda\) by \(d\)) and from the sum of four lows
(replace \(4d-2\lambda\) by \(4d\)). The inside low still has its actual
score \(d-\lambda\), where \(\lambda=A-U\). Every two-high line still
has ordinary deficit at least \(A\ge\lambda\); outside pairs across
the selected difference still have combined high deficit at least \(U\).
The signed marked-hyperplane caps use their valid parameter ranges.
In particular the centered mark through this lower corner uses \(627/1000\).

For \(j=0\), the recomputed uncharged full-price archive checks all 1,412
type-17 flags on each of the two sign polytopes. For \(j=1,2\), the
ordinary maximum-total bound already covers 2,220 flag/sign pairs. A
further 1,431 are priced by archived kernel-equality, separation or
corner multipliers on the weakened systems. For three cases the new
nonnegative rational multipliers in corner_all.json.gz are needed.
For those, the combined system also uses the ordinary maximum-total-line
constraints and the pointwise orientation option, exactly as in
RELATIVE_PRICES.md. In every comparison the verifier computes the
support over all Walsh words in every syndrome, then checks the resulting
affine bound at all vertices of the stated parameter polytope including
the sign constraint. The omitted physical charts have
\(C_j\le37/10-2M+A\): subtract the inside raw anchor and signed scores
from the \(47/5\) total bound, the two signed exceptions also being
covered. The checker verifies their bounds explicitly.

Writing \(Q_j\) for the three count probabilities gives
\(\sum jQ_j=4w\). In the positive case the coefficient of the common
price in the total deficit is
\[
 2Q_0+Q_1/64-Q_2
  =(1-2/64)Q_0+1+2/64-4(1+1/64)w\ge0 .
\]
In the negative case all three bounds suffice individually. Uniform
translation therefore yields \(S=\mathbb E C_j/4\le5/8\).

This is a local corner calculation, not a claim that all sparse charts
satisfy its parameter hypotheses. It closes the 74 previously open
leaves in the wider four-parameter tree sparse_general_D.json.gz.
The combined proof-only process independently regenerated the pinned
profiles and tested all 3,632 main nodes and all flag/sign comparisons.
The resulting low-band certificate SHA-256 is
`674aafd726aa69afdf75d876b1354d766e78b07ecaec106a9089affca21a1bd9`.
Sources and receipt are in D_drivers.zip and sparse_general_D.json.verified.json.

The separate intermediate-coefficient cover coarse/4_5__5_6.json.gz
also passed a complete clean replay of its 43,320 nodes, including
20,685 objective duals and 264 infeasibility rays. Its SHA-256 is
`ca9a7728e15b852721f5be4aa7db9478656bd9f4da10a0def96c5ed8c1b2f5fd`.
Together with the earlier checked pieces, the outstanding sparse domain
is \(3/4<M<4/5\).
