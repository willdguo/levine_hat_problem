# Coupling true raw high scores to oriented kernel and low deficits

Assume the directional orientation normalization of ../middle_third/POINTWISE_ORIENTATION.md. On a quotient position let \(F=1-2\bar\alpha\), where \(\bar\alpha\) is the row-cut probability averaged over both lifts. For each literal the column cut is fair, so \(|q|\le2\min(\alpha,1-\alpha)\) by the four-atom cut table. Also \(s\ge -2\alpha\) after choosing its sign. Averaging on each pair gives both \(F\le1+s\) and \(|F|\le1-|Q|\). In particular on a numerical high one may use \(|F|\le1-Q\).

For any fixed sampled line and its exterior translate, the seven formal positions are the nonzero vectors of a binary three-space. The vector of \(F\)'s on those positions is a nonnegative combination of the eight formal row characters with total mass \(b\le d=1-M/2\): rows cutting the forward anchor cancel from every pair, and anchor agreement gives \(\Pr(r\cdot a=1)\ge M/2\). Thus for arbitrary weights \(w\),
\[
 \sum_x w_x F_x\ge d\min_{t\in\mathbb F_2^3}\sum_{x\ne0}w_x(-1)^{t\cdot x}.
\]
The minimum is nonpositive by averaging over the formal characters. No injectivity of the actual sampling map is needed.

Take \(r,l,a\ge0\) and \(c\in\mathbb R\). Put weights \(r,l,a+c\) on the kernel, exterior lows and exterior highs, respectively. Upper-bound the first two groups by their weighted sums of \(1+s\), and each high term by \(a(1+s)+|c|(1-Q)\). For \(k\) highs let \(b_0=4-k\), \(u=a+c\). The lower character support is
\[
 L=\min\{3r+b_0l+ku,\;3r-b_0l-ku,\;-r+(b_0-4+2j)l+(k-2j)u:
                 \max(0,k-2)\le j\le\min(2,k),\ j\in\mathbb Z\}.
\]
Indeed a row character cuts the kernel nowhere or in exactly two positions. In the latter case it cuts exactly two exterior positions, of which \(j\) are high. The weighted upper bounds and this lower support imply
\[
 rR+lL_{\rm def}+aA-|c|H_{\rm raw}
 \le (3r+b_0l)(1+d)+ak(1+M)+|c|k(1-M)-dL .
\]
Here \(L_{\rm def}\) is the exterior low deficit, not the character support, and \(H_{\rm raw}=\sum_{\rm high}(M-Q)\). For \((r,l,a,c)=(1,1,0,1)\) this simplifies to \(R+L_{\rm def}-H_{\rm raw}\le 15-k-(8+k)M/2\). At \(k=2\) the resulting bound is \(R+L_{\rm def}\le13-5M+H_{\rm raw}\), improving the preceding bound \(13-4M\) by \(M-H_{\rm raw}\). In a mode without unsigned columns use \(H_{\rm raw}\le k(3M/2-1)\). This still improves that example by at least \(2(1-M)\).

At fixed \(k,r,l,a,c\), the right side is affine in \(M\). Multiplication by the group-count mass and maximization over the two coefficient endpoints give a legitimate local row. The implementation takes the extreme rays of a common conic subdivision in \((r,l,a,|c|)\) for each sign of \(c\). The subdivision boundaries are the four coordinate planes and the planes where two of the displayed character supports agree. The rays arise by intersecting triples of these planes; in any event, every tested weight vector is valid independently. The raw deficit in graph-native modes is twice the corresponding unsigned auxiliary variable. These constraints supply no numerical result until a certificate uses them.
