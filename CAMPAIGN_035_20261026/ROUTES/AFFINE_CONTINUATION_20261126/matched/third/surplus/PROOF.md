# Conditioning on the common exterior surplus

Assume the dense chart in the middle coefficient band and \(t<S\le S_0\), where \(t=201/320\) is the new target and the preceding separately verified milestone gives \(S_0=1571/2500\). Put \(T=M-d\), \(d=1-M/2\), \(u=(M+d)/2\), and let \(\bar D=d-\mathbb E_Hs\) be the mean kernel deficit. For a uniformly translated exterior square write \(B_L=\mathbb E L\) and \(B_A=\mathbb E A\) for the expected sums of signed low and high deficits. These expectations are unchanged by conditioning on either fixed inner generator pair. Define
\[
 Z=B_A+B_L-4(p-1/2)T .
\]
The raised high-only ceiling gives \(B_A\ge4(p-1/2)T\), so \(Z\ge0\), \(B_L\le Z\) and \(B_A-4(p-1/2)T\le Z\). The exact score decomposition gives
\[
            Z+4\bar D=4(d+u-2S)=4(3/2-M/4-2S).
\]
It follows that \(0\le Z\le U=4(3/2-m/4-2t)\) on the full coefficient interval \([m,n]\). The branches cover the closed interval \([0,U]\), including all boundaries.

Fix a branch \(z_0\le Z\le z_1\) and put
\[
 D_-= \max\{0,3/2-n/4-2S_0-z_1/4\},\qquad
 D_+=3/2-m/4-2t-z_0/4 .
\]
Then \(D_-\le\bar D\le D_+\). In every inner group \(J\) its unnormalized means satisfy
\[
  \sum_k [(k-2)T+z_0]P_{J,k}
  \le \sum_k(A_{J,k}+L_{J,k})
  \le \sum_k [(k-2)T+z_1]P_{J,k}.
\]
Indeed the total deficit mean conditional on \(J\) equals the same \(B_A+B_L\), and the conditional count mean is \(4p\), since each translated exterior position remains uniform. A zero-mass group satisfies both inequalities with equality. The coefficient endpoint signs are accounted for separately for each \(k\).

The branch therefore admits the native per-group hypotheses \(0\le B_L\le z_1\) and \(0\le B_A-4(p-1/2)T\le z_1\), the two local comparisons just displayed, and the global bound \(3D_-\le\sum R_k\le3D_+\). The paid density and rooted comparisons may use the sharper kernel-loss lower bound \(D_-\). If its upper matched-density cap is below the density lower endpoint, the branch is impossible. This is a one-dimensional split of a sum of two formerly separately conditioned quantities. The older native adaptive solver already prices the separate low deficit and high slack; the lower-kernel endpoint here uses the genuine previous upper \(S_0\). Any numerical conclusion requires all nonempty closed branches.
