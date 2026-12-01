# Rooted inequalities for the unsigned high deficit

The original pair-graph sampler stores one half of the per-square total of \(M-Q_b\) on the high vertices at count \(k\) in an auxiliary column \(X_k\). This is the variable called \(X/2\) in `latex/r27-pair-graph-moments.tex` and `unsigned[k]` in `experiments/r27_pair_graph_moments.py`. It is a group-local column. The statement below is summed over all kernel groups.

For an exterior high point \(b\), four nonnegative marked weights are available:
\[
 M-Q_b,\qquad 3n/2-1-(M-Q_b),\qquad Q_b-s_b,\qquad 4-(Q_b-s_b).
\]
Indeed \(d<Q_b\le M\), \(M-d=3M/2-1\le3n/2-1\), and \(Q_b-s_b\) is eight times the paired negative-product probability. The latter probability is at most \(1/2\), since one of the two physical edges crosses with probability \(1/2\) at each fixed lift. At count \(k\), the corresponding four totals are
\[
 2X_k,\quad (3n/2-1)kP_k-2X_k,\quad A_k-2X_k,\quad 4kP_k-A_k+2X_k.
\]
For the raw and signed quantities here use the same group-local range when forming these expressions; take the sum over groups only after materializing the coefficients. Each weight is determined by its marked point, allowing conditional pairwise independence of the other three indicators before grouping. The rooted comparisons of the lex source and their density-aware quadratic form from `DENSITY_MOMENTS.md` therefore apply to all four weights. The per-group inverse row-mass factors are not required because all variables are unnormalized.

The builder `lex_raw_marks.py` applies these as cross-group inequalities only. In modes 36, 40 and 41 the original unsigned columns were followed by one failed-square column and five component-charge columns, as well as eleven superhigh columns in modes 40 and 41. The inherited new comparisons add rows but never columns. The builder skips mode 25, which has no unsigned columns of this type.
