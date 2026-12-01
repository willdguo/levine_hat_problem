# Sharp-level projected mixed-frequency errors

Fix one of the 48 secondary repeated-triangle records of ceiling $T=155/48$, in the equivalence coordinates used in the pinned price bank. The three repeated edge cosets are outside $Z=\{0,3,5,6\}$. Write $a\notin Z^\perp$ for the nonzero normal to the actual seven-position anchor. There are twelve choices. For physical head coordinates $i<j<k$, the unique ideal frequency on a mixed word is $r_*(x)=0$ if $x_i>x_k$, $7$ if $x_j>x_i$, or $8$ if $x_k>x_j$. In these coordinates it makes every repeated half-difference times its character nonnegative. Its three distinct restrictions to the anchor give the common three physical cylinders. A full frequency has the correct restriction precisely when it equals $r_*$ or $r_*+a$. Thus the only wrong fourth bit in the correct class is realized by $r_*+a$. Let $q'$ be its unconditional probability on the mixed head words. Let $\eta$ be the unconditional probability of every other wrong mixed frequency. Monochromatic words contribute to neither error.

**Secondary-price lemma.** Every one of the 576 chart/normal pairs satisfies
$$
 q'\le\tfrac38(T-B),\qquad
 q'+\eta/4\le\tfrac{15}{32}(T-B),\qquad
 q'+\eta\le\tfrac34(T-B).
$$
In 116 cases both of the first two slopes can be replaced by $1/4$. In particular, for $B>16/5$, $q'<7/640$, even if $\eta$ is unknown. The third price is the common full-error gap in the preceding catalogue.

**Original-price lemma.** On the original eleven repeated-triangle classes, with $M=13/4$ and $D=M-B$, all 132 chart/normal pairs satisfy
$$
 q'-\eta\le D/4,\qquad q'\le3D/8,\qquad q'+\eta/2\le7D/16 .
$$
Combining with the original full error $q'+\eta\le3D/4$ gives
$$
 q'\le\min\{D/4+\eta,\ 7D/16-\eta/2,\ 3D/4-\eta\}.
$$
The maximum of this right side in $\eta\ge0$ is $3D/8$, at $\eta=D/8$. The breakpoints are $D/8$ and $5D/8$. This same envelope with $D=M-B$ holds throughout all 102 repeated-triangle classes when $B\ge16/5$. Indeed the secondary-price bounds imply the first line by $(3/8)(T-B)\le (M-B)/4$, and imply the second by $(3/4)(T-B)\le (7/16)(M-B)$. The latter comparison is equality at $B=16/5$. Both continue in the stated direction for larger $B$. The 43 remaining classes have ceiling $77/24$ and their full-error slope $3/4$ by triangle_structure.py in the adjacent full census, so their full error alone is small enough for the envelope. A proof using the worst ceiling $M$ can therefore use $s<1/80+\eta$ on the smallest-error interval and $s<7/320-\eta/2$ on the intermediate interval at the sharp cutoff.

**Integer prices.** Let $n_b$ be stored nonnegative integer exterior weights, $N=\sum_b n_b>0$, $b_v=\sum_{b:b\cdot v=1} n_b$, and $d>0$ be an integer bonus. For a chosen coefficient $\lambda$ give bonus $d$ at the wrong lift, $d\lambda$ at wrong restrictions, and zero at the correct frequency and on monochrome. The combined price is
$$
 NB+d(q'+\lambda\eta)\le
 \mathbb E_X\max_r\left(\sum_v b_v A_v(X)(-1)^{r\cdot v}+\operatorname{bonus}_X(r)\right).
$$
This includes $\lambda=-1$, where an incorrect restriction receives a signed penalty while the exterior weights remain nonnegative. Direct integer summation over all endpoint assignments gives precisely $NT$ on the secondary classes or $NM$ on the original classes. This upper holds for arbitrary conditional decoder kernels, including choices depending on other fair hats. Gauge changes preserve the two error events when the frequencies and orientations are transformed together, and simultaneous reversal sends $X$ to $-X$. The verifier checks the six prescribed mixed words, every anchor choice, each integer support sum and every ratio $N/d$.

Run verify.py and check_witnesses.py with Python assertions enabled from a checkout containing commit 5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4. Five price banks are enumerated in verified.json. find.py is the optional discovery LP. Three rational decoder tables in sharp-witnesses.json attain $(\eta,q')=(0,1/80),(1/160,3/160)$ for the original ceiling, and $(0,7/640)$ for the secondary. In each example $B=16/5$, the specified anchor is its chart's minimizing exterior, and all fifteen directed pairs give true extrema of the represented sign table, also allowing an unused hat of score zero. However the anchor sums are respectively $31/10,123/40,31/10$, strictly below the best seven-generator-position sums $25/8,25/8,997/320$ attained by alternative choices of three generators on their seven active frequency bins. The examples establish sharpness of these closed-level raw error estimates, while leaving room for stronger bounds using the global maximizing-anchor requirement.
