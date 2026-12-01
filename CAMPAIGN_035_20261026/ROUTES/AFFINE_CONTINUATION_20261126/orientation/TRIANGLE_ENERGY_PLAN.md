# One-sided energy test for triangle components

For an auxiliary relaxation, reveal the product of the three signs in every triangle component on both stacks. Independently on each component the remaining state is uniform on four symbols, zero for monochromatic and the three minority indices otherwise. A chosen signed physical edge then produces, up to the known component sign, the difference of two singleton indicators. Against another such selector the payoff is a trace of first-moment matrices. A universal squared Frobenius norm at most 2/5 would settle this restricted component class. Selecting a signed root on every input may enlarge the feasible moment matrices; this is safe for seeking an upper bound.

Test that proposed sufficient energy inequality for input dimension at most three four-symbol components and output dimension at most three components. Use deterministic seeded short ascent and recompute the largest sampled energy as an exact rational. One worker only, fewer than 2,000 starts, no inference from a failure to find an obstruction and no search for an original-game strategy. Save the algorithm and exact rational output.

## Exact obstruction found

The proposed universal one-sided energy bound fails. One output triangle and two independent input components suffice. For rows and columns in symbol order \(0,1,2,3\), the ordered output endpoints are
\[
\begin{pmatrix}
31&12&31&23\\
23&13&21&23\\
31&32&31&21\\
12&12&32&13
\end{pmatrix}.
\]
Here \(ab\) denotes \(e_a-e_b\). For each input component \(i\) and \(j=1,2,3\), use \(Z_{ij}=1_{\{v_i=j\}}-1_{\{v_i\ne0\}}/3\). Summing the 16 equally likely input pairs gives
\[
48\,\mathbb E[R Z^\top]=\begin{pmatrix}
0&-9&9&9&-9&0\\
9&0&-9&-9&0&9\\
-9&9&0&0&9&-9
\end{pmatrix}.
\]
Its squared Frobenius norm after normalization is \(972/48^2=27/64>2/5\). This is a counterexample to the sufficient energy inequality in the auxiliary relaxation only. Its matrix is rectangular, and unrestricted attainability of the transposed response was never assumed.
