# Common exterior total on a bin of the mean kernel deficit

Let $r=\mathbb E R$ be the total three-position mean kernel deficit. Fix $S\in[t,t+\varepsilon]$, $M\in[m,n]$ as in the normalized score-window comparison. For fixed inner $h$ write $Z_h=\mathbb E[L+A\mid h]$ and $e=3M/2-1$. Every exterior location is uniform marginally conditional on $h$, so $Z_h=Z$ is independent of $h$ and $\mathbb E[N\mid h]=4p_*$. Averaging $S=d+p_*e/2-r/6-Z/8$ gives the exact identity
$$
 Z_h-e\,\mathbb E[N-2\mid h]=6-M-8S-4r/3.
$$
The high-only ceiling yields $Z-e(4p_*-2)\ge0$, hence $0\le r\le 3(6-m-8t)/4$. Every true strategy therefore belongs to at least one member of any finite collection of closed mean-deficit bins covering this interval.

For a bin $a\le r\le b$, add the global inequalities $a\le\sum_kR_k\le b$. In each group add the two distinct inequalities
$$
 6-n-8(t+\varepsilon)-4b/3
 \ \le\ \frac{\sum_k (L_{gk}+A_{gk}-(k-2)eP_{gk})}{\sum_k P_{gk}}
 \ \le\ 6-m-8t-4a/3 .
$$
Multiply by group mass so that the rows remain valid for zero mass. Minimize each coefficient over $M=m,n$ after rearranging the inequality into $\le0$ form. The same upper endpoint bounds the group mean of $L$ and of $A-(N-2)e$ separately, since the two means are nonnegative. A calculation on one bin is conditional on this extra physical parameter. A whole rectangle needs a verified chain of bins covering the stated interval. This optional extension is not included in a basic weighted-window receipt.
