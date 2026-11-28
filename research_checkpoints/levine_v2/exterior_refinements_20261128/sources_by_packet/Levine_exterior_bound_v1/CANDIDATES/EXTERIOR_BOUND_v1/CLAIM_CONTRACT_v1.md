# EXTERIOR_BOUND v1 claim contract

**Review status — self-audited.**

Let $X,Y$ be independent countably infinite stacks of independent fair signs. The players use arbitrary measurable selectors $f(Y)$ and $g(X)$ in their respective stacks. The supremum $V_2$ of the probability that both selected signs are positive satisfies

$$
\frac7{20}\le V_2\le\frac{2519}{7168}.
$$

Equivalently, the supremum of $\mathbb E[X_{f(Y)}Y_{g(X)}]$ is at most $727/1792$. The proof covers charts with dependent generators, all finite and countably infinite strategies, and arbitrary use of hats outside the graph carrying the selected pairs. Finite approximation uses disagreement probability uniformly over output observations. [Proof](../../latex/main.tex) · [Complete integer replay](../../experiments/verify.py)

The earlier Walsh estimate at $1/8$ bounds the positive part of the half-range and gives the known preliminary upper bound $U\le13/32$. The recursive three-hat strategy gives the lower bound. [Walsh manuscript and certificates](https://github.com/willdguo/levine_hat_problem/tree/84cabd3ec86627f2874312dc6acb2e36d94af71b/research_checkpoints/levine_v2/walsh_hinge_20261128)
