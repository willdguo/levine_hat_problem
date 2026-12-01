# Five physical output hats on one side

**Theorem.** Suppose every positive-probability nonzero antipodal output difference of one player uses only a fixed set of at most five physical hats. The other player may use any measurable strategy on the full independent fair stacks. Then
$$
 u=4P-1\le\frac{51}{128},\qquad P\le\frac{179}{512}.
$$
Both bounds are attained. There are countably many disallowed ordered-label pairs, and each occurs on a null event, so the exceptional inputs have null union. A tie contributes zero and its common output may be outside the five hats.

## Sixteen head classes

Exchange the players if necessary and pad the permitted $X$ hats to five, indexed by $0,1,2,3,4$. Put
$$
 A=\frac{X_{f(Y)}-X_{f(-Y)}}2,\qquad
 B=\frac{Y_{g(X)}-Y_{g(-X)}}2.
$$
Independent sign reversal of the two stacks gives $u=\mathbb E AB$. Condition on all outside relative signs $(X_k X_0)_{k\notin[5]}$, where here $[5]=\{0,1,2,3,4\}$. They are independent of the five head signs and of $Y$. They are unchanged by global $X$-negation. Thus the 16 complementary head classes have equal mass and Bob assigns a fixed oriented arrow or tie to each representative at fixed outside data. The statement holds also with infinitely many outside signs, since their product law and its independence from the head follow on cylinders.

Use the representative whose positive set has size at most two. The empty set contributes zero. Write $B_i$ for the physical $Y$-arrow on singleton $\{i\}$, and $C_{ij}=C_{ji}$ for the arrow on doubleton $\{i,j\}$. Every such arrow has the form $(Y_s-Y_t)/2$, with $s=t$ allowed. Define $D_i=\sum_{j\ne i} C_{ij}$. For Alice's edge $a\to b$ on the given $Y$, her half-difference on a representative $S$ is $1_{a\in S}-1_{b\in S}$. The product is unchanged on the opposite representative. Consequently the sum over the 16 classes is $(B_a+D_a)-(B_b+D_b)$, or zero on a tie. It suffices to prove
$$
 \mathbb E_Y\operatorname{range}_{i\in[5]}(B_i+D_i)\le 51/8. \tag{1}
$$
This upper bound allows the actual selection to use all of $Y$.

We may take every $C_{ij}$ to have distinct endpoints. Replace each tied split arrow by its own independent arrow on two new fair signs. Conditional on all original signs its expectation is zero, and the range is convex. An upper bound on the enlarged expression therefore bounds the original. The singleton arrows may still be ties.

## The split classes

For the ten nonzero split arrows exactly one of the following alternatives is needed.

1. $\mathbb E\operatorname{range}(D)\le9/2$.
2. After permuting the head labels and possibly reversing all arrows, the split vector is
   $$
    D=(3U,3V,Z,Z,3W).
   $$
   Here $U=(Y_0-Y_2)/2$, $V=(Y_2-Y_1)/2$, and $W=(Y_1-Y_0)/2$ form a coherently directed triangle on three distinct physical hats. The arrow $Z$ joins a fourth physical hat to one of those three hats or to a fifth distinct hat.

The largest split-only expectation is $37/8$ in the second alternative. The classification uses no singleton data. Here is the finite proof of exhaustiveness. Represent each physical sign as $2x-1$ with $x\in\{0,1\}$. Regard the ten index pairs as the edges of $K_5$. The initial endpoints of the arrows partition these edges into blocks $\pi$ of equal physical label, and their terminal endpoints give another partition $\sigma$. For each endpoint partition retain exactly its positive-sign blocks and write $d_i^+,d_i^-$ for the degrees of vertex $i$ in the two retained graphs. Then $D_i=d_i^+-d_i^-$. For any partition $\pi$ put $w(\pi)=2\mathbb E(\max d_i-\min d_i)$ for the union of its independently retained fair blocks. Range subadditivity gives
$$
 \mathbb E\operatorname{range}(D)\le\tfrac12(w(\pi)+w(\sigma)),
$$
also when the two endpoint sets share labels.

Enumerate the partitions in order of first appearance, assigning each next edge to any existing block or to one new last block. This generates each set partition once. For each partition sum the degree range of each of its $2^{|\pi|}$ block unions. The resulting maxima of $w$ by block count $1$ through $10$ are
$$
 0,\ 3,\ 9/2,\ 19/4,\ 9/2,\ 35/8,\ 35/8,\ 265/64,\ 255/64,\ 125/32 .
$$
Only 20 of the 115,975 partitions have $w>9/2$. They comprise one orbit under the 120 permutations of the head labels. In lexicographic edge order $01,02,03,04,12,13,14,23,24,34$, with bit zero first, its canonical block masks are $(7,776,112,128)$. If necessary interchange the two endpoint partitions, which negates $D$. In proving (1) one can negate the singleton arrows as well, preserving the range. Thus for a possible exception fix the canonical initial partition. Since its $w$ is $19/4$, only the 1,829 terminal partitions with $w>17/4$ remain.

Shared physical labels form a partial injection from the four initial blocks into the terminal blocks. A matched pair of blocks must have disjoint edge masks, because a split arrow has distinct endpoints. Conversely every partial injection with these disjointness conditions is realizable by assigning distinct new hats to unmatched labels. For each such injection, sum the range of $d^+-d^-$ over all sign choices consistent on the matched labels. With $k$ terminal blocks and $h$ matches there are exactly $2^{4+k-h}$ equally likely choices. This is the complete physical calculation for the split-only expression.

The integer verifier checks 295,351 partial injections and 41,720,816 joint sign assignments. Exactly four canonical end lists have expectation above $9/2$, all equal to $37/8$. In their order of first appearance the lists are
$$
 (177,14,832),\quad(49,142,832),\quad(49,14,960),\quad(49,14,832,128).
$$
In every case initial blocks $0,1,2$ match terminal blocks $2,0,1$, respectively, and initial block $3$ is unmatched. To read off the split vector, give the initial blocks physical labels $0,1,2,3$. The terminal block labels are then $1,2,0$, with label $4$ for any fourth terminal block. Summing incident arrows at head indices $0,1,4$ gives $3U,3V,3W$ respectively in all four cases. At each of head indices $2,3$ the sum is $(Y_3-Y_j)/2$, with $j=1,2,0,4$ for the four lists respectively. This proves the classification. The complete exact checker and an independent endpoint-partition check are provided beside this proof. [Physical classification](check_split_arrows.cpp) · [Endpoint check](endpoint_palettes.py)

## Coupling the exceptional split to the singletons

For $k=3$ or $5$ physical arrows or ties, their expected range is at most $2(1-2^{1-k})$. To prove this, let $h$ be the sum of the numbers of vertices minus one over the nontrivial components of their undirected graph. If $h\le k-1$, all signs agree inside each connected component with probability $2^{-h}\ge2^{1-k}$, giving no positive arrow. Otherwise $h=k$, so the $k$ arrows form a forest with no repetitions. In each component of $s$ vertices an ordering consistent with its oriented tree gives at least $s+1$ sign assignments with no positive transition, by taking successive terminal segments for the positive vertices in a topological ordering directed from the first endpoint to the second. For a single component this gives at least four assignments. For two or more components the increase over the $2^c$ componentwise-constant assignments is at least $(3/2)^c>2$, where $c$ is the number of components. Thus the no-positive probability is again at least $2^{1-k}$. Reversing all signs gives the same lower bound for no negative arrow, and the range is at most the sum of the two indicators of a positive and a negative arrow. This includes all ties.

In the first split alternative we obtain (1) directly, since $15/8+9/2=51/8$. In the second alternative write $T_0=U,T_1=V,T_4=W$ and call these three indices the core. When its three physical signs are not all equal, $(U,V,W)$ contains exactly one $+1$, one $-1$ and one zero. The extreme split rows are then $+3$ and $-3$ at the two corresponding unique core indices. The remaining rows have magnitude at most one. Adding numbers in $[-1,1]$ at every row cannot make any other row exceed the old maximal row or fall below the old minimal row, though a tie is possible. The range on this event is exactly
$$
 6+\sum_{i\in\{0,1,4\}} B_iT_i .
$$
The event has probability $3/4$, and each $T_i$ vanishes on its complement. For a physical arrow $B_i$, $\mathbb E[B_iT_i]\le1/2$, with the value $1/2$ only for the identical directed edge. Every other arrow or tie gives at most $1/4$, by independence of the underlying signs.

If at least one core arrow is nonidentical, the contribution of the nonmonochromatic event to the expectation is at most $6(3/4)+5/4$. On the monochromatic event, the core hats collapse to a single fair sign, independent of all other hats. The split range is $|Z|$ and has conditional expectation at most $1/2$, while the singleton range is at most two. The total is at most
$$
 6(3/4)+5/4+(1/4)(1/2+2)=51/8 .
$$
If all three core arrows agree with $U,V,W$, the nonmonochromatic contribution is exactly $6(3/4)+3/2=6$. On the monochromatic event the full range is $\operatorname{range}(0,Z+B_2,Z+B_3)=\operatorname{range}(-Z,B_2,B_3)$. These are three physical arrows or ties on the collapsed independent signs, so its conditional expectation is at most $3/2$. This gives $6+(1/4)(3/2)=51/8$ again. Averaging over the outside signs proves the upper bound.

## Attainment

On a mixed triple indexed by $\mathbb Z/3$, select $-i$ if the lone positive is at $i$, and $1-i$ if the lone negative is at $i$. If both players use this rule and choose a fixed index on monochromatic triples, there are 15 wins on the 36 pairs of mixed triples. There are three wins for two positive minorities, six for two negative minorities and three for each of the two orders of opposite minority colors, by the sum of their minority indices modulo three. Of the 24 pairs with one monochromatic triple, 12 have the monochromatic signs positive, and their contribution is six wins. Of the four pairs with both triples monochromatic, one wins. Thus $P_3=22/64$ and $u_3=3/8$.

Use a first triple on hats $0,1,2$. When this observed triple is monochromatic, continue with the triple on hats $0,3,4$, using its fixed-index fallback if necessary. On two mixed first triples the contribution to $\mathbb E AB$ is $u_3$, since all other first-triple classes contribute zero in the stand-alone three-hat rule. If exactly one first triple is monochromatic, the corresponding selected edge on that stack lies within its first triple, giving $AB=0$. With probability $1/16$ both first triples are monochromatic. Each common sign and the two new physical signs form a fresh independent fair triple under this conditioning. The residual correlation is therefore $u_3$. Hence $u=3/8+(3/8)/16=51/128$ and $P=179/512$.


## Consequence for a potential improvement over $7/20$

Fix any five hats on one output side and let $e$ be the probability that its nonzero antipodal arrow has an endpoint outside them. On that antipodally invariant event replace the two choices by the same fixed head label. This makes the oriented difference zero there and preserves it elsewhere. For fixed $Y$ in the event, the original physical edge crosses with probability $1/2$ over $X$, and $|B|\le1$. Thus the old correlation exceeds that of the modified pair by at most $e/2$. The theorem gives
$$
 u\le51/128+e/2.
$$
Consequently any strategy pair with $P>7/20$ must have $e>1/320$ for every five-hat head on each output side.


## Replay

Run from this proof directory.

```sh
c++ -std=c++17 -O2 check_split_arrows.cpp -o /tmp/check_split_arrows
/tmp/check_split_arrows
python3 -B endpoint_palettes.py
```

The C++ run uses exact integers and requires assertions enabled. Every subset count is a power of two; the endpoint scale $1024$ is divisible by all of them. The joint-sign sum on a single partial injection has at most $2^{11}$ terms, each at most six. The aggregate sign-assignment counter uses a 64-bit integer. The Python check independently reconstructs the endpoint range table and its unique exceptional orbit using exact fractions.
