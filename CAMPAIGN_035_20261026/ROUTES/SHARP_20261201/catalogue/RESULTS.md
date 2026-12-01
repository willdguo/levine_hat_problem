# The secondary catalogue at the sharp raw level

The fifteen ordered pairs and the shared four-bit decoder are as in the physical-extensions checkpoint at commit `5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4`. The sharp raw level is $L=16/5$. This note prices the fifty-two additional classes recorded by that checkpoint, which came from its scan at $323/100$. Additional classes that were screened out during the earlier scan can also enter at $16/5$.

## Values and new obstructions

| Exact maximum of the minimum exterior | Classes | Earlier raw records |
|--:|--:|--:|
| $155/48$ | 48 | 656 |
| $205/64$ | 1 | 1 |
| $407/128$ | 2 | 2 |
| $2643/832$ | 1 | 1 |

The published integer normal weights had established the upper bounds in this table. We now give a matching primal certificate for every entry. Consequently at least 63 inequivalent classes have value strictly above $16/5$, counting the fourteen classes previously known. The new classes at $155/48$ exceed $16/5$ by $7/240$. The class at $205/64$ exceeds it by $1/320$.

For an input sign vector $x$, set $A_v(x)=(x_{i_v}-x_{j_v})/2$, with $v=1,\ldots,15$ viewed as a nonzero four-bit vector. Each record stores nonnegative integers $d_{xr}$ with constant row sum $D>0$. The decoder uses frequency $r$ with probability $d_{xr}/D$ on input $x$. Thus all fifteen exterior sums can be evaluated by integer summation. The least of these sums attains the reported value. Conversely the average exterior with the stored nonnegative normal weights is at most its expectation after maximizing over $r$ pointwise. The integer verifier checks that this upper bound equals the attained lower bound. This establishes the values for common-decoder charts; further physical and maximizing-anchor requirements of the unrestricted game may still exclude them.

The only numerical search used one bounded LP per supplied class. From this directory run `python3 -B verify_boundary.py` for the independent integer check against the pinned bank. Its only prerequisites are Python and a local Git object for the pin. The certificate is `boundary_prices.json`, SHA-256 `e20056ddcd6d0faa0bc3e8353ac362b900cd4309cc3356f8db8a75d8d204335f`. The discovery code `price_boundary.py` is optional.

## A common triangle gap for the 48 new classes

In the coordinates of every stored record, the three nonzero cosets of $Z=\{0,3,5,6\}$ each carry four copies of an edge of one triangle. The three other positions carry distinct singleton edges. Take all twelve normals outside $Z^\perp$ with unit weights. Their combined support is $12(155/48)$. On a mixed triangle with head signs $a,b,c$ in increasing physical index order, the prescribed frequency $r_*$ is $0$ for $a>c$, $7$ for $b>a$, and $8$ for $c>b$. Exactly one case holds. On every mixed input it beats each other frequency by at least 16 units of the combined score. On a monochromatic triangle the repeated contrasts vanish. These statements, together with mean ideal contrast $1/2$ at each of the twelve repeated positions, are checked by `python3 -B verify_structure.py`. This enumerates at most nine fair signs per chart.

For an arbitrary common decoder let $B$ be its least exterior. With $q$ the unconditional mass of a wrong frequency on mixed triangle words, averaging the twelve exteriors gives
$$
 B\le 155/48-(4/3)q.
$$
If $B>16/5$, then $q<7/320$. At each repeated position the actual score is at least $1/2-2q$. A minimizing exterior normal in $Z^\perp$ would give $B\ge8(1/2-2q)>155/48$, a contradiction. Its seven-point anchor interior therefore contains two copies of every repeated edge and one singleton, determining the common triangle. The three prescribed frequencies restrict distinctly to the anchor because their nonzero pairwise differences belong to $Z^\perp$, whereas the anchor normal does not. This stability also coexists with the eleven older triangle shapes: their old error bound is $q<(3/4)(13/4-16/5)=3/80$; two prescribed projected maps differing on any one mixed triangle word have distance at least $1/8>2(3/80)$. Thus on a fixed anchor, every old or new repeated-triangle extension above $16/5$ prescribes precisely the same three projected quarters, after physical identification. The exceptional new class has all ten pairs on five physical hats, with five pairs doubled. Its chart requires a separate treatment.

## A rank obstruction valid at $16/5$

Let $S\subseteq\mathbb F_2^{15}$ be the physical cut space, $D$ the formal Walsh simplex, $p=\dim S$, and $r=\dim((S+D)/D)$. If $B>16/5$, then
$$
 p\le12, \qquad r\le8.
$$
This follows from an inexpensive necessary test on $S^\perp$. In particular a future enumeration at the sharp cutoff can stop after quotient rank eight.

Indeed, the necessary total exceeds $15(16/5)/8=6$. The antipodal unsigned total bound $31/4-\tfrac12\mathbb E d_*(c)$ from the checkpoint gives $\mathbb E d_*(c)<7/2$, where $c$ is uniform on $S$ and $d_*(c)$ is distance to a nonzero word of $D$. For $g(z)=(4-|z|)_+$ the radius-three supports about distinct simplex words are disjoint because their distance is eight, so
$$
 d_*(c)\ge 4-\sum_{d\in D\setminus\{0\}}g(c+d).
$$
Write $H(w)=\sum_z(-1)^{h\cdot z}g(z)$ for $|h|=w$ and $t=15-2w$. Its explicit value is
$$
 H(w)=4+3t+t^2-15+(t^3-43t)/6.
$$
The coefficients follow by extracting powers zero through three in $(1-z)^w(1+z)^{15-w}$, with weights $4,3,2,1$. For $w=0,\ldots,15$ the successive values are
$$
714,470,286,154,66,14,-10,-14,-6,6,14,10,-14,-66,-154,-286.
$$
Subspace character orthogonality consequently gives the strict necessary inequality
$$
\sum_{0\ne h\in S^\perp}
 (16\,1_{h\in D^\perp}-1)H(|h|)>2^{14}-15\cdot714=5674.
$$
A nonzero $h\in D^\perp$ has weight at least three, since the formal coordinate labels are distinct and nonzero. Its contribution is at most $2310$, attained only for weight three. Any of its other contributions are at most $990$. For $h\notin D^\perp$, weight fifteen is impossible since all fifteen formal labels sum to zero, and its contribution is at most $154$, or at most $66$ if its weight differs from fourteen.

If $p\ge13$, the dual space has dimension at most two. At most two of its three possible nonzero elements can have odd weight. Therefore the sum is at most $2(2310)+990=5610$, too small.

For the stronger quotient result use ordinary distance to all sixteen simplex words on $S+D$. Adding a uniformly random simplex word to the uniform cut $c$ gives a uniform element of $S+D$ and preserves ordinary distance to $D$. Ordinary distance is bounded above by $d_*(c)$, so it too must have mean below $7/2$. The radius-three argument on $S+D$, summed over **all** sixteen words, now gives
$$
 \sum_{0\ne h\in W} H(|h|)>2^{14}/16-714=310,\qquad
 W=(S+D)^\perp\ \subseteq D^\perp,\quad \dim W=11-r .
$$
If $r\ge9$, then $W$ contains at most three nonzero words, of weight at least three. Weight three contributes 154, and any other weight contributes at most 66. Therefore there must be two words of weight three, and the third must have weight four: their sum has even weight, and if they are disjoint its weight is six and contributes $-10$. Their supports are distinct formal lines meeting in one position, because each support consists of three formal labels summing to zero. A linear change of the four formal bits sends them to $\{1,2,3\}$ and $\{1,4,5\}$ by taking their shared point and one other point of each as the first three basis vectors. They span $W$. Its orthogonal $W^\perp=S+D$ is thus uniquely determined up to the formal group. For each word whose four positions $1,2,4,8$ are zero and whose parity on each specified line is even, take its minimum distance to the sixteen simplex words. This enumerates exactly one representative of each coset modulo $D$, since the four specified positions are the identity information set for $D$. The counts at weights $0,1,\ldots,6$ are $(1,10,47,144,203,102,5)$, also checked by `verify_structure.py`. Their mean is $1888/512=59/16>7/2$, ruling out this remaining case.


At the new cutoff the quotient leader must have mean below $7/2$, in place of $271/80$. Even the old rank-eight orbit of leader mean $27/8$ now passes the former corrected distance test at physical rank twelve since $27/8+52/4096<7/2$. The old quotient catalogue is therefore insufficient as a completeness argument for the sharp cutoff.

## A further constraint available to future pricing

For extremizing physical witnesses write $m_{ir}=\mathbb E[X_i1_{r(X)=r}]$, and write $H_0$ for the seven fixed formal anchor positions. Every position actually selects a maximum-minus-minimum physical score. Thus its chosen ordered pair must dominate every competing pair in the same column:
$$
\sum_r(m_{i_vr}-m_{j_vr})\chi_v(r)
  \ge \sum_r(m_{ir}-m_{jr})\chi_v(r).
$$
A second constraint follows from full maximality of the original three-bit anchor. Every map $\tau:\mathbb F_2^4\to\mathbb F_2^3$ gives an admissible alternative anchor by assigning $\tau(r_j)$ to physical output label $j$, where $r_j$ is its existing four-bit frequency. For arbitrary seven directed physical pairs $(i_u,j_u)$ this implies
$$
 \sum_{v\in H_0}w_v\ \ge
 \tfrac12\sum_{u\ne0}\sum_r(m_{i_ur}-m_{j_ur})(-1)^{u\cdot\tau(r)}.
$$
Indeed every alternative score on the right is bounded by its true half-range; the sum of those seven half-ranges cannot exceed the maximizing anchor's. Both families of inequalities are linear in the conditional decoder probabilities and use only endpoint variables when the compared hats are endpoints. The attainment certificates above pertain to raw chart values; neither additional family was imposed on them.
