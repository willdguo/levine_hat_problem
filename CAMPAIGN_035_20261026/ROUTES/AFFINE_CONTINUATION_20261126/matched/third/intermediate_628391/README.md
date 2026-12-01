# Central-band intermediate certificate

For a finite noncolliding chart in the two-player fair independent game, let \(S=16\Pr(\mathrm{win})-5\). On the central coefficient band \(17/20\le M\le173/200\) the frozen dense-exterior comparison gives
\[
 S\le\frac{44219064191695}{70368744177664}
 =0.628390696870369\ldots<\frac{628391}{1000000}.
\]
The band probability cap at the displayed rounded threshold is \(5628391/16000000=0.3517744375\). The stricter proposed signed target \(t=201/320=0.628125\) remains a separate assertion. All witnesses here are re-priced with the *lower* premise \(S>t\). If a comparison gives upper \(u_i\) under that premise, the unconditional rectangle upper is \(\max(t,u_i)\). Thus a near miss at \(t\) is a valid proof leaf when its exact upper meets the present threshold. In this packet 121 leaves exceed the stricter \(t\).

## Dense reduction and orientation

Under a counterexample above the rounded threshold, maximize \(W=(1+S)/4=\mathbb E AB\) over the finitely many choices of orientations of the two actual unoriented maps. This operation is allowed before any rectangle selection and preserves those maps, all raw coefficients, \(M\), the high set and its density. It can only raise \(S\). On every antipodal input class, reversing one orientation reverses that class's signed contribution, so its conditional \(AB\) mean is nonnegative. The normalized strategy therefore still violates the proposed bound and satisfies every archived inequality with premise \(S>201/320>5/8\). In particular, in an application to every finite strategy in this coefficient band, the crossed-plane and \(313/500\) sparse comparisons of the November checkpoint reduce the counterexample to a containing exterior of relative density \(p>1/2\). The present packet checks the *closed* density interval \([1/2,1]\). Interchanging the stacks allows either eligible physical maximum.

The native dense rows are rebuilt on each recorded \((M,p)\) rectangle at \(t\). Additional matched rows price all physically matched lows, their conditional structural counts and their rooted deficits. The kernel-count, signed/unsigned, and lexicographic rows have the exact scopes in the listed source proofs. On an oriented leaf, use also (i) the actual raw high deficit in the paid budget, (ii) the global count-two kernel-charge inequalities with the fixed-line floor set to zero, and (iii) local countwise bounds from pointwise nonnegative oriented correlation. For (iii), the sum of the three kernel row-cut probabilities is at most \(2-M/4\). More generally for nonnegative kernel, exterior-low and exterior-high weights \(r,l,a\), the possible covered formal positions in the uncut-anchor case give the maximum of the constant-exterior pattern and the nonconstant pattern with two kernel cuts and two exterior cuts. This is the support function proved in \(\mathtt{POINTWISE\_ORIENTATION.md}\). The \(2/5\)-type equality, a previously certified upper of \(0.6284\), data-dependent local orientation optimality inside individual charts, and a positive fixed-line deficit floor are all unnecessary.

Every selected bound was produced by exact integer residual pricing on its entire parameter rectangle. A discovery that explicitly imposed residual caps has its auxiliary cap multipliers stripped and is verified here directly on the original matrix. All 620 selected witnesses use the ordinary \(2^{-22}\) multiplier grid and \(2^{-25}\) matrix coefficient grid. The selection comprises 387 analytic paid rectangles, 117 archived native duals at the new premise, 2 matched duals, 46 raw-grid duals and 68 oriented duals. The 116 new or re-encoded integer certificates are included and deduplicated in the compressed packet. No old residual upper or old unsigned score is promoted to a new premise.

## Reproduction

The base checkpoint is \(\mathtt{research\_checkpoints/levine\_v2/affine\_20261119}\) of Git commit \(\mathtt{51b697fce5d26401c8dc0ab347434a75cc94a484}\) in the original Levine repository. From the directory containing this page run

    python3 -B verify.py --checkpoint /absolute/path/to/affine_20261119

The path must contain the base checkpoint's published SHA256SUMS.json. By default the native profiles are reconstructed. The optional argument \(\mathtt{--profiles}\) accepts only the exact precomputed profile hash printed in the checker. Run \(\mathtt{--geometry-only}\) to check the packet, dependency pins, archive keys and the closed union without a numerical replay. The callable \(\mathtt{replay(experiments,profiles=None,...)}\) accepts a separately verified native experiment tree and optional baseline profile tuple, for integration with other coefficient components. All limiting mathematical source files for this band and the portable supplement are listed relative to the route root in \(\mathtt{SHA256SUMS}\); from that root verify them with

    shasum -a 256 -c matched/third/intermediate_628391/SHA256SUMS

The selection and exact dual expansions were byte-checked and the closed cover was replayed on export. The production comparisons themselves were already exact; a second complete run of the portable numeric checker is a distinct verification.
