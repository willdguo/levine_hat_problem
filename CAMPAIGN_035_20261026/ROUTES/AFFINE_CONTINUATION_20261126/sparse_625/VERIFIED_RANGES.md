# Sparse signed ceiling \(5/8\), November 26

**Certified so far.** Every strategy in the checkpoint's unrestricted
sparse alternative satisfies \(S\le5/8\) if
\[
 M\le \frac34,\qquad
 \text{or}\qquad \frac45\le M\le1 .
\]
These are sufficient conditions. The complete sparse alternative is
not certified. The first condition combines the checkpoint's
\(M\le357/500\) theorem with 49 fresh low-coefficient rectangles.
They use its \(29{,}650\) full-price local supports and the same
four-vertex outside-count polygon. The new closed comparison and
source digests are in low-verified.json. The endpoint \(M=1\)
follows analytically from the density comparison in PLAN.md.

On \([.9900,.9902]\), suppose \(S>5/8\). The crossed-plane lemma forces
sum-freeness, the sparse alternative gives \(w\le5/16\), and the
maximal-two-high-line lemma supplies a line of type 17. The deficits
of the line and its two highs obey \(0\le U\le A\). Since
\(d=1-M/2\le5/8<S\), one has \(w>0\), and the upper bound on \(A\)
in PLAN.md applies. The retained native variables, their nonnegative
ranges, and the full Fano and marked-line comparisons are those in
the pinned files r26_inverse_convolution.py, r27_sparse_marked_line.py,
and r28_flat_typed_line.py. ROOTED.md derives the additional
low-root, complementary-mark, and pair-charge rows. In particular its
upper bounds at a repeated image use formal-position multiplicity.

To keep the score aligned with its actual high count, the cost
minimized in an \([m,n]\) cell uses probability coefficients
\[
 c_j=-\max_{x\in\{m,n\}}\{jx+(7-j)(1-x/2)\},\qquad 0\le j\le4,
\]
unit coefficients on the nine Fano deficit coordinates, and zero on
the nine fixed-line coordinates. Then \(c\cdot z\le-7S\) for each
actual feasible vector \(z\). The verifier gives a lower bound for
\(c\cdot z\): for \(Rz\le b,\ 0\le z_j\le u_j,\ y\ge0\), it uses
\[
 c\cdot z\ \ge -y\cdot b+
             \sum_j u_j\min\{0,c_j+(y^\top R)_j\}.
\]
Thus a certificate value at least \(-7(5/8)\) suffices.

The compact binary tree in probe_9900_9902.json starts from the full
applicable domains on both sides of \(w=1/4\) and splits using adjacent
closed intervals. Its 1,516 rational dual leaves and 160 elementary
leaves all passed the proof-only replay. The fresh process extracted
commit 51b697fce5d26401c8dc0ab347434a75cc94a484, checked all 357
source-manifest entries, reconstructed its physical profiles without
using the discovery cache, and completed every leaf. Reproduce from
the repository checkout using

~~~sh
python3 sparse_625/replay_pin.py sparse_625/probe_9900_9902.json
~~~

Here the working directory is the continuation route (or use absolute
paths). An unverified search with a cached profile is not evidence.
The earlier files with the pilot prefix contain explicit open leaves.
Their partial node counts are not used by this result.

**Wider completed band.** The same comparison at \(24/25\le M\le97/100\)
starts from the sharpened density and line-deficit limits in PLAN.md,
rounded outwards. It separately uses \(A<1-M\) when \(w\le1/4\).
Where used, pure infeasibility prices apply the same bounded-residual
formula with zero objective: a strictly positive rational lower bound
for zero rules out the box. The completed_9600_9700.json tree covers
36,182 nodes, with 17,604 priced leaves and 488 elementary leaves.
A fresh process reconstructed the complete physical profiles from Git,
then accepted all leaves. Its receipt is
completed_9600_9700.verified.json. The same replay command applies
with this completed certificate in place of probe_9900_9902.json.
For the narrower earlier proof the exact source bytes named in its
receipt are also preserved in verified_9900_9902_drivers.zip.
The wider receipt's exact replay-driver versions are in
verified_9600_9700_drivers.zip.

**Further exploration.** The files named grid_*.json record
pointwise, floating LP diagnostics, not certificates. The sampled
coefficients \(0.74,0.76,0.775,0.8,0.825,0.85,0.875,0.9\) exhibited
no relaxation score above \(5/8\) on the limited grid. Its largest
sample was \(0.62453125\) at \(M=4/5,w=5/16,A=7/50,U=7/100\).
Nothing follows for untested parameter points. The current analytic
routes for further progress are documented in MIN_KERNEL.md and
SINGLE_PAIRS.md. In particular they distinguish a locally valid
kernel comparison from stronger hypotheses needing a new proof.
