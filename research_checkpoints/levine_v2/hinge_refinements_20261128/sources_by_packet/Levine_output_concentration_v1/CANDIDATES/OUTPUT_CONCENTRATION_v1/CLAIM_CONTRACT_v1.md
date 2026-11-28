# OUTPUT_CONCENTRATION v1 claim contract

**Review status — self-audited.**

For two independent infinite stacks of independent fair hats, optimize the probability that two measurable players both select a white hat. The rules may differ, depend on the whole observed stack, and have countably many possible outputs. For every optimal pair, one player selects from a set of at most 40,960 labels with probability greater than $1793/2048$. The unrestricted value satisfies

$$
7/20\le V_2<45/128-2^{-40972}.
$$

Random seeds independent of the hats give mixtures of deterministic pairs and preserve the upper bound. The paper uses the recursive lower bound, attainment, and the positive-part estimate for the best-response score at $1/8$ from the 28 November Walsh checkpoint. Its new truncation lemma includes suboptimal deterministic pairs with the loss in correlation as an explicit error term. [Versioned proof](../../latex/main.tex) · [Walsh checkpoint at the dependency revision](https://github.com/willdguo/levine_hat_problem/tree/84cabd3ec86627f2874312dc6acb2e36d94af71b/research_checkpoints/levine_v2/walsh_hinge_20261128)
