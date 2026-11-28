# WALSH_HINGE_EQUALITY v1 claim contract

**Review status — self-audited.**

Let $X,Y$ be independent stacks of independent fair signs. Let $U=\sup_{f,g}\mathbb E[X_{f(Y)}Y_{g(X)}]$ for measurable, integer-valued rules. Given $g$, set $s_i(y)=\mathbb E[X_i y_{g(X)}]$ and $R_g(y)=(\sup_i s_i(y)-\inf_i s_i(y))/2$. Then

$$
\max_{g\,\colon\,\mathbb E(R_g-1/8)_+=9/32}\mathbb E R_g=3/8+U/16.
$$

The maximum is attained. In the seven-paid-position case of a maximizing three-dimensional chart, the exact branch maximum is $(25+U)/64$. These formulas cover ordinary measurable strategies on countably infinite stacks under the stated equality hypothesis. The sharp hinge theorem, four-dimensional exterior estimate, and attainment of the unrestricted game supremum are used from the Walsh paper. [Versioned proof](../../latex/main.tex) · [Walsh checkpoint at the dependency revision](https://github.com/willdguo/levine_hat_problem/tree/84cabd3ec86627f2874312dc6acb2e36d94af71b/research_checkpoints/levine_v2/walsh_hinge_20261128)
