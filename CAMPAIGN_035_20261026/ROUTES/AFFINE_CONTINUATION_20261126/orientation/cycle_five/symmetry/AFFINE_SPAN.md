# Affine-span invariance and the triangle obstruction

Let a palette graph $H$ with at least one edge have distinct labels in $\mathbb F_2^d$. For arbitrary physical opposing arrows $B_t=(Y_{a_t}-Y_{b_t})/2$, define the free-phase local score
$$
 L_H(B)=2^{-d}\max_{ij\in E(H),\;s_i,s_j\in\{-1,1\}}
 \sum_{t\in\mathbb F_2^d}\frac{s_i w_i(t)-s_j w_j(t)}2 B_t,
 \qquad w_i(t)=(-1)^{i\cdot t}.
$$
The supremum of $\mathbb E L_H(B)$ over the arrows is unchanged by an affine isomorphism of the palette's affine span. A linear change of coordinates merely permutes the translates. Adding a fixed $c$ to every label multiplies each summand by $w_c(t)$, which can be absorbed into the orientation of its arrow. After shifting the labels into a linear subspace of dimension $r$, write each $t$ in coordinates $(u,v)$ so the characters depend only on the $r$ bits of $u$. Move the maximum inside the average over $v$ to obtain an upper bound by the average of valid $r$-dimensional scores. Conversely, copying each arrow at $u$ to all $(u,v)$ attains that score. These arguments permit ties and do not require distinct physical endpoints at different translates.

If $H$ contains a triangle, its local score dominates the triangle-only score. For three distinct adjacent labels $a,b,c$, translation by $a+b+c$ changes them to the three nonzero elements of their two-dimensional span. On the four reduced translates the words $(s_iw_i-s_jw_j)/2$ offer all six unordered two-position supports. Each restriction to its support has one $+1$ and one $-1$, and both orientations are available. Indeed each nonzero difference $i+j$ supplies the two lines in its parallel class; the independent character $i$ is balanced on each. Hence the reduced maximum equals the range of the four fixed opposing arrows. Take a consistently directed four-cycle on four distinct physical signs. Unless they are all equal, two opposite transitions occur, so the range is two; all signs agree with probability $1/8$. This gives $\mathbb E L_H(B)\ge (7/4)/4=7/16$ for any palette containing a triangle.

The obstruction concerns the free choice of phases at a fixed orbit. It does not yield a hat-game strategy with that correlation. Restricted palette assignments or coupling the chosen phases across orbits can provide additional information.
