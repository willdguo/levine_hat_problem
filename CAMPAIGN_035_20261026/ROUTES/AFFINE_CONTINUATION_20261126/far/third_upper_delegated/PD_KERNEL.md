# Positive-definite tests for oriented kernel deficits

Fix a finite orientation-normalized pair as in ../middle_third/POINTWISE_ORIENTATION.md. Let \(H\) be the kernel in the pair quotient, \(D_h=d-s_h\) the signed deficit at a kernel pair, and \(\alpha_h\) its pair-averaged probability of a row cut. Both lifts have nonnegative conditional signed correlation. Hence \(0\le D_h\le d+2\alpha_h\). For each \(h\in H\),
\[
 1-2\alpha_h=\mathbb E_y1_{r(y)\cdot a=0}(-1)^{r(y)\cdot h}.
\]
Indeed an opposite pair of row bits cancels from the sign average; when \(r\cdot a=0\), the character descends to the quotient and is well-defined on \(H\). The right side is a nonnegative linear combination of characters, including any repetitions after restriction. If a nonnegative function \(F\) on \(H\) has nonnegative Fourier coefficients, orthogonality gives \(\mathbb E(1-2\alpha_h)F(h)\ge0\). Thus
\[
                     \mathbb E D_h F(h)\le(d+1)\mathbb E F(h).
\]
This is a global inequality on the uniform kernel. It does not assert a pointwise cap \(D_h\le d+1\).

Choose either the high or the low color on the exterior; let its true density be \(\theta\), and in exterior coordinates write \(z_h=\mathbb E_x1_E(x)1_E(x+h)\) for this color. The Fourier coefficients of \(z\) are \(|\widehat{1_E}|^2\), with constant coefficient \(\theta^2\). For any \(0\le\nu\le1\) the function \(z_h-\nu\theta^2\) has nonnegative Fourier coefficients, as does its square, by convolution, and the latter is pointwise nonnegative. Apply the preceding bound to \(F(h)=(z_h-\nu\theta^2)^2\).

Conditionally on one marked kernel direction \(h\), the square consists of two independent uniform \(h\)-pairs. For \(j\) chosen-color exterior points this gives \(\mathbb E[1_{j=4}\mid h]=z_h^2\) and \(\mathbb E[\binom j2\mid h]=2z_h+4\theta^2\). The three kernel directions are symmetric even with repeated formal points. If the native high count is \(k\), put \(j(k)=k\) for high as the chosen color and \(j(k)=4-k\) for low; let \(b=4,0\) respectively. With the unnormalized native total \(R_k\) and count masses \(P_k\), the result on \(m\le M\le n\) is
\[
 \sum_k\left(1_{j(k)=4}-\nu\theta^2\binom{j(k)}2+(4\nu+\nu^2)\theta^4\right)R_k
 \le 3(2-m/2)\bigl(P_b+(\nu^2-2\nu)\theta^4\bigr).
\]
The substitution \(d+1\le2-m/2\) is applied to \(\mathbb E F\ge0\). If \(u\le\theta\le v\), use a lower Bernstein bound for each coefficient of the nonnegative \(R_k\); on the right use \(u\) in the nonpositive term. Density zero or one and \(\nu=0,1\) require no division. These optional rows do not change the mathematical status of any prior receipt.
