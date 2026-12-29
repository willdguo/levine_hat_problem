# The value of Levine’s two-player hat problem

William Guo · Jonathan Pei · Vincent Zhang

**[Read the paper (PDF)](paper/Levine-Hat-Game.pdf)** · [Proof and certificates](paper/README.md) · [Lean formalization](lean%20formalization/README.md)

## The problem

Alice and Bob each wear an infinite stack of hats. Every hat is independently white or black with probability $1/2$. Each player sees the other player’s entire stack and none of their own. They agree on a strategy in advance, then simultaneously choose one hat on their own stack. They win if both chosen hats are white.

What is the largest possible probability of winning?

$$
V_2 = \frac{7}{20} = 35\%.
$$

Since Alice sees only Bob’s hats, her choice is white with probability $1/2$. The same holds for Bob. Their strategy controls how often they succeed **together**. If both always choose the first hat, they win with probability $1/4$. A recursive strategy that examines hats in groups of three attains $7/20$.

Our result is the matching **upper bound for every pair of measurable strategies**. The players may use different rules, and neither rule needs a fixed bound on how many hats it inspects.

## Read and verify the proof

| Goal | Resources |
| --- | --- |
| Follow the mathematical argument | [Guide to the paper](paper/README.md) · [LaTeX source](paper/Levine-Hat-Game.tex) |
| Reproduce the finite computations | [Offline certificates](paper/certificates.zip) · [Verification commands](paper/README.md#verify-the-certificates) |
| Inspect the formal statement | [Rules of the game](lean%20formalization/upper/Levine/Game.lean#L28-L45) · [Final theorems](lean%20formalization/upper/GraphJoin/CIJoin.lean#L126-L146) |
| Check the Lean proof | [Build from source](lean%20formalization/upper/handoff/REBUILD.md) · [Verification run and axiom reports](https://github.com/willdguo/levine_hat_problem/actions/runs/52412956155) |

This settles [Conjecture 2 of Buhler et al.](https://math.colgate.edu/~integers/graham8/graham8.pdf#page=10). Their paper defines $V_2$ as the limit of the optimal probabilities for finite stacks. Lean checks [that formulation](https://github.com/willdguo/levine_hat_problem/blob/3e87c517fcf5c5ed56cf03466cd57d43c70bd704/lean%20formalization/upper/handoff/final/ProblemAudit.lean#L109-L122) as well.
