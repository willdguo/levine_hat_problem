# Eight translates with distinct opposing edges

Let the cycle of characters be $1,2,3,4,5,1$ in $\mathbb F_2^3$, with $w_i(t)=(-1)^{i\cdot t}$. For eight fixed opposing physical arrows $B_t=(Y_{a_t}-Y_{b_t})/2$ on independent fair signs, put
$$
 V(B)=\frac12\max_{ij\in C_5} \left(\left|\sum_t w_i(t)B_t\right|+\left|\sum_t w_j(t)B_t\right|\right).
$$
If the nonzero arrows have pairwise distinct unordered endpoints as edges, then $\mathbb E V(B)\le25/8$, independent of their orientations. The statement permits shared physical vertices.

For a realization let $z\subseteq\{0,\ldots,7\}$ be the input indices whose physical edge crosses. The words $(\pm w_i\pm w_j)/2$ have entries of magnitude one precisely on one of the affine planes perpendicular to $i+j$. The distinct plane masks in low-bit-first order are $15,85,102,105,150,153,170,240$. Thus $V(B)\le h(z)$, where $h(z)=\max_P |P\cap z|$. Ties can be padded by edges on distinct fresh pairs; their deletion only decreases $h$.

Let $G$ be the resulting loopless physical graph with eight labelled edges, let $C$ be its binary cut space, and let $K=C^\perp$ be its cycle space. The cut vector $z$ is uniform on $C$, as the vertex-sign-to-cut map is linear and all fibers have equal size. With $H(v)=\sum_z(-1)^{v\cdot z}h(z)$, character orthogonality gives
$$
 \mathbb E h(z)=\frac1{256}\sum_{v\in K}H(v).
$$
The following small Walsh table is sufficient. Write $b(v)=|v\cap\{0,2,4,6\}|\bmod 2$. Then $H(0)=768$; $H(v)=0$ for odd weights greater than one. On even weights at least four, $H(v)=0$ when $b(v)=0$ and $|H(v)|=8$ when $b(v)=1$. On weight two, $H(\{i,j\})$ is zero when $b(v)=0$, is $24$ when $i+j=3$ in the binary group, and is $-24$ for the other pairs with $b(v)=1$. These are fixed integer arithmetic on the eight given planes; [support_fourier.py](support_fourier.py) directly evaluates the displayed transform for all 256 masks. The cut of eight independent physical edges therefore has $\mathbb E h=3$.

For the simple graph, $K$ contains neither weight one nor weight two. Its even-weight subspace $K_0$ has dimension at most three. Indeed if the cut rank $r\ge5$ then $\dim K=8-r\le3$. A simple component of cut rank $s$ has at most $\binom{s+1}{2}$ edges. Total rank at most three permits at most six edges, and rank four split among two or more components permits at most seven. The only remaining case has one nontrivial component on five vertices and eight edges. It has an odd cycle, since five-vertex bipartite graphs have at most six edges. Consequently $K_0$ has codimension one in the four-dimensional $K$. In all cases at most four members of $K_0$ satisfy $b(v)=1$, since $b$ is a linear functional. Hence $\mathbb E h\le (768+4\cdot8)/256=25/8$.

The table also localizes the remaining potential exceptions using only edge repetitions. In an arbitrary loopless eight-edge graph let $D_+$ count repeated physical pairs at indices $i,j$ with $i+j=3$ in $\mathbb F_2^3$, and $D_-$ count the other repetitions with $b(\{i,j\})=1$. Put $N=|\{v\in K_0:b(v)=1\}|$. Then
$$
 \mathbb E h\le3+(8N+16D_+-32D_-)/256 .
$$
For cut rank at least six one has $N\le2$ and $D_+\le2$, since the distinguished repetition masks are disjoint and therefore independent in $K$. This gives $\mathbb E V\le51/16<16/5$ without any simplicity assumption. Thus the exact signed comparison at the $16/5$ threshold need only examine ranks at most five with repeated physical edges.
