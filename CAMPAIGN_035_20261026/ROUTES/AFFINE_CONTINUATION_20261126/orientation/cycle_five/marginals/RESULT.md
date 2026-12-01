# Physical-arrow marginals for the eight-translate five-cycle

Let $w_j(t)=(-1)^{j\cdot t}$ for binary indices $t=0,\ldots,7$ and $j=1,\ldots,5$, cyclically ordered. All dot products in the exponent are over $\mathbb F_2$. For a signed arrow word $b\in\{-1,0,1\}^8$ put
$$
 \Phi(b)=\max_i \frac{|\langle w_i,b\rangle|+|\langle w_{i+1},b\rangle|}{2}.
$$
Equivalently $\Phi$ is the maximum of the twenty linear forms obtained by choosing the two signs independently in $(\pm w_i\pm w_{i+1})/2$. It is convex on $\mathbb R^8$.

For $k\in\{3,4,5\}$ let $L_k$ be the maximum of $\mathbb E\Phi$ over probability laws on the eight signed entries such that the marginal on **every** $k$-subset belongs to the convex hull of the joint laws of $k$ physical arrows. An arrow is $(Y_a-Y_b)/2$, with independent fair $Y$ signs. The table below uses distinct endpoints for each individual arrow; arrows at different positions may share either or both endpoints. We checked the four-arrow case separately with ties allowed.

| Local condition | Exact result |
| --- | --- |
| All three-arrow marginals, distinct endpoints | $L_3=589/174$ |
| All four-arrow marginals, distinct endpoints | $L_4=1160796685/361195667>16/5$ |
| All four-arrow marginals, ties allowed | The same exact value $1160796685/361195667$ |
| All five-arrow marginals, distinct endpoints | $L_5\le26209/8192<16/5$ |

The four-arrow obstruction exceeds the target by $24852753/1805978335$. Its witness is a synthetic law on eight entries, with 23 positive symmetry orbits and certified local mixtures; no joint physical realization is asserted. Each three-subset sits in a four-subset, so imposing the three-arrow and four-arrow tests together has exactly the four-arrow optimum. The five-arrow certificate has gap $16/5-26209/8192=27/40960$ and uses only prices in $(1/1024)\mathbb Z$. A separate higher-precision five-arrow witness yields the slightly stronger upper $10236563063/3200000000$, also checked exactly. No claim of five-marginal optimality is needed.

## Finite model and symmetry

For a fixed ordered set of $k$ positions, label the $2k$ physical endpoints by their equality partition, introducing labels in order of first occurrence. Distinctness only excludes equality in the two slots of a single arrow. Conversely, assigning a separate hat to each block realizes every remaining partition. If the partition has $m$ blocks, enumerate its $2^m$ equally likely sign words. This gives the exact finite list of local laws; all physical hats outside these endpoints are irrelevant. There are 87, 1,657, and 43,833 endpoint partitions for nonzero arrows with $k=3,4,5$. The four-arrow variant allowing ties has 4,140.

We use the group of 32 transformations
$$
 b_t\longmapsto \varepsilon b_{a+L^e(t)},\qquad
 a\in\mathbb F_2^3,\quad e\in\{0,1\},\quad\varepsilon\in\{-1,1\},
$$
where $L$ is the linear map with images $(7,4,2)$ on binary basis $(1,2,4)$. Its transpose fixes character 1, interchanges 2 with 5 and 3 with 4. Translations only alter Walsh signs. Thus these transformations preserve $\Phi$ and, by relabeling and reversing directed arrows, preserve feasibility. Averaging gives a symmetric maximizing law. It has 299 possible word orbits. It is enough to check one subset in each orbit and, there, one probability for each orbit of its stabilizer. The three-, four- and five-subsets have respectively 5, 10 and 5 representatives. For a representative, averaging any one physical distribution over its stabilizer preserves the local physical convex hull. Hence matching the total masses of these stabilizer orbits is both necessary and sufficient for a symmetric eight-word law.

## Upper and lower certificates

Choose a rational table $y_S$ on the signed words of each representative subset $S$. Let $H$ be the common group and $\mathcal A_k$ the enumerated physical laws for $k$ arrows. Every locally feasible law satisfies
$$
 \mathbb E\Phi\le
 \max_{b\in\{-1,0,1\}^8}
 \left[\Phi(b)-\frac1{|H|}\sum_{h\in H}\sum_S y_S((hb)|_S)\right]
 +\sum_S\max_{D\in\mathcal A_k}\mathbb E_Dy_S.
$$
Indeed the first maximum bounds the residual on every orbit, and the marginal condition bounds each remaining expected price. Every term on the right has an exact finite evaluation. In the five-arrow proof there are just 478 tabulated local-orbit prices and five physical support maxima.

The lower certificates specify the global mass of each occupied orbit and local convex-combination weights for representative subsets. To verify them, expand each orbit into its equiprobable distinct words. For each representative, reconstruct every specified local physical law by incidence partition, average over its stabilizer, and compare the resulting rational mixture to every actual marginal word mass. This verifies all subset constraints by the group action. For $k=3,4$ the objective of the constructed law is identical to the validated dual upper. For the five-arrow upper no primal witness is required.

The independent standard-library checker computes the ternary code of each local word and sums over all physical sign assignments directly. For integer endpoint bits $x_j$, a ternary digit is $1+x_a-x_b$. Thus all $2^m$ codes can also be generated by adding the signed place weights of one physical label at a time, without any numerical optimizer. The LP and its column-generation variant were used only to discover prices and probability weights. The final checker imports neither NumPy nor SciPy.

## Implication for a one-sided five-cycle coloring

Suppose one player's nonzero antipodal output edges admit a coloring by $1,\ldots,5$ such that every positive-mass edge joins consecutive colors of the five-cycle. For fixed $X$, translate its signs with the eight masks $w_{c(j)}(t)$. Each translate has the same product law and the opposite stack's eight oriented half-differences $B_t(Y)$ are physical arrows at fixed $X$. For a nonzero first-player choice the first-player half-difference across translates is $(\sigma w_i-\tau w_{i+1})/2$, where the endpoint signs $\sigma,\tau$ are fixed once $X,Y$ are fixed. A tied first-player choice contributes zero. Maximizing pointwise and then averaging gives $8(4P-1)\le\mathbb E\Phi(B)$.

If some $B_t$ is a tie, replace each such zero by a separate fresh nonzero arrow on independent fair signs. Conditional on all earlier arrow signs their means are zero. Jensen's inequality for $\Phi$ bounds the original expected value by the filled one. This completion takes place after the pointwise maximum has eliminated the other player's choice. Every five-entry marginal of the filled word is physical, including when labels at different positions coincide. Consequently
$$
 P\le\frac{91745}{262144}<\frac7{20}
$$
using the small-price certificate (the larger five-arrow price denominator gives another slight improvement). This is a restricted graph-class result. An independent eight-arrow enumeration by the parent team gives the stronger width $25/8$.

## Reproduction

Run with assertions enabled from this directory:

```sh
python3 -B check_certificate.py lp3-exact.json
python3 -B check_certificate.py lp4-exact.json
python3 -B check_certificate.py lp4-ties-exact.json
python3 -B check_certificate.py five_prices.json
python3 -B check_certificate.py cg5-dual.json
```

Each command checks the exact finite group, the local partitions, all applicable primal feasibility conditions, and every term of the rational dual bound. The plain JSON files contain all witness data. The discovery scripts retain the small primal/dual LP runs and the column-generation prices for reproducibility.

## An explicit failing projection

For the exact four-marginal optimizer and the dyadic five-arrow price table on slots $\{0,1,2,4,5\}$, the optimizer's expected price is $253980925647/5917829808128$. The largest possible physical five-arrow expected price for that table is $111/8192$. The excess is exactly $173795487573/5917829808128>0$, pinpointing a local compatibility condition missed by every four-arrow test. [Projection check](obstruction.py) · [All five separations](five_separations.json)

Appending just that one separating inequality and its symmetry images to the four-arrow model suffices: independent rational support pricing gives $107072865/33554432=3.1910200417\ldots<16/5$. Here the five-position table is a nonnegative multiple of the single separating table, while the other ten price tables are quartet tables. [Single-cut certificate](one_cut.json) · [Single-cut exact checker](one_cut_check.py). All five listed primal/dual certificates also passed in a relocated directory using Python with both isolated mode and site imports disabled. [Standalone acceptance](independent_replay.json)
