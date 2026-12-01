# A finite forbidden-pattern inequality for the unrestricted game

For a strategy \(f\), sample \(m+1\) independent observed stacks and form the graph of their nonzero antipodal output edges, discarding repetitions. Let \(\delta_f\) be the probability that this graph has a connected component on at least four vertices. Define \(\delta_g\) the same way, and write \(u=4P(f,g)-1\). For \(m\ge1,\ 0<h\le1/e\),
\[
 u \le \frac25+\frac{\delta_f+\delta_g}{2}
           +\frac{2}{h(m+1)}+2\sqrt{h\log(1/h)} .
\]
The number of hats, the output ranges, and the allowed dependence on observed coordinates are unrestricted. The check identifies a necessary pattern when the correlation exceeds the sharp triangle value. It does not bound \(\delta_f,\delta_g\) from above.

For each player call a label heavy if its unconditional choice probability is at least \(h\); there are at most \(1/h\) heavy labels. From the first \(m\) samples, when possible take the components of the observed graph (all of size at most three) as parts of a partition, with missing labels singleton. When some component is larger, take any partition into parts of size at most three. For an independent next sample call its nonzero edge bad-heavy if it crosses two partition parts and touches a heavy vertex. Its expected bad-heavy mass over this random partition is at most
\[
 \delta_f+\frac{2}{h(m+1)} .
\]
Indeed if the graph of all \(m+1\) samples is clean, a bad-heavy last edge must occur exactly once. Each heavy vertex in that final graph has degree at most two, so at most \(2/h\) positions in the final list can be singleton occurrences of edges touching a heavy vertex. Exchangeability bounds the probability that the last position is one of them by \(2/[h(m+1)]\). A failure of cleanliness costs at most \(\delta_f\) regardless of the edge. The same argument applies on the second side.

Conditional on fixed partitions, mask each player first to edges contained in one part. The retained–retained oriented correlation is at most \(2/5\) by the triangle theorem (one can turn omitted choices into antipodal ties, or use the independent continuation comparison). For the discarded first-player terms against the original second player, the bad-heavy contribution is at most half its mass, since the first edge crosses on independent \(X\) with probability \(1/2\). On the remaining bad-light event every selected label has unconditional probability less than \(h\). The masked first-moment matrix on that event has squared Frobenius norm at most \(2h\log(1/h)\) by the cell-entropy estimate in TRIANGLE_PACKING.md. Against the other player's matrix of squared norm at most \(1/2\), its contribution is at most \(\sqrt{h\log(1/h)}\). Perform the same decomposition on the discarded second-player term against the retained first-player rule, using the same bounds (a zero mask only decreases the activity and the first-moment squared norm bound remains at most \(1/2\)). All masks are even; this permits replacing oriented differences by first-moment matrix pairings. The sequential decomposition counts each discarded term once. Averaging over the two independent random partitions gives the displayed inequality.

For example \(h=2^{-23},\ m=2^{34}\) and \(u>0.4071\) force \(\delta_f+\delta_g>0.006\): \(2/[h(m+1)]<1/1024\) and \(2\sqrt{h\log(1/h)}<0.0028\) since \(\log2<0.7\). This is only an explicit dimension-independent cardinality bound, not an efficient test at that numerical accuracy.
