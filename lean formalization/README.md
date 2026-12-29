# Levine’s two-player hat game in Lean

**[Final proof](upper/GraphJoin/CIJoin.lean#L126-L146)** · [Proof guide](upper/README.md) · [Build from source](upper/handoff/REBUILD.md) · [Paper](../paper/Levine-Hat-Game.pdf)

Lean proves that **every pair of measurable rules wins with probability at most $7/20$**. It also proves that the supremum of these probabilities is exactly $7/20$.

## What Lean proves

Let $X$ and $Y$ be Alice’s and Bob’s independent stacks of fair hats. Alice sees $Y$ and chooses position $f(Y)$ on her own stack. Bob sees $X$ and chooses position $g(X)$ on his. They win when both $X_{f(Y)}$ and $Y_{g(X)}$ are white.

In [`Game.lean`](upper/Levine/Game.lean#L28-L45), a stack is a sequence of bits and a rule returns a natural number. The upper bound is

```lean
def UnrestrictedUpperBound : Prop :=
  ∀ f g : Rule, AEMeasurable f stackLaw → AEMeasurable g stackLaw →
    winProbability f g ≤ 7 / 20
```

The rules can differ and can use the entire observed stack. `AEMeasurable` includes every measurable rule and allows changes on sets of probability zero.

The [final file](upper/GraphJoin/CIJoin.lean#L126-L146) proves two theorems in the namespace `Levine.CI`.

| Theorem | Meaning |
| --- | --- |
| `upper : UnrestrictedUpperBound` | The bound holds for each pair of rules. |
| `value : gameValue = 7 / 20` | The bound is sharp. The [finite cyclic strategies](upper/Levine/LowerBridge.lean) approach it arbitrarily closely, which determines the [supremum](upper/Levine/GameValue.lean). |

## The original finite-stack formulation

Let $V_2(h)$ be the best win probability when each player wears $h$ hats. The [original conjecture](https://math.colgate.edu/~integers/graham8/graham8.pdf#page=10) asks for the limit of these probabilities.

$$
\lim_{h\to\infty} V_2(h) = \frac{7}{20}.
$$

A [separate Lean check](https://github.com/willdguo/levine_hat_problem/blob/3e87c517fcf5c5ed56cf03466cd57d43c70bd704/lean%20formalization/upper/handoff/final/ProblemAudit.lean#L34-L122) proves this limit. Every finite strategy can be played on infinite stacks by ignoring later hats. Conversely, once a finite strategy comes within a given error of $7/20$, it works at every larger height.

## Verification

The [verification run](https://github.com/willdguo/levine_hat_problem/actions/runs/52412956155) checked the combined proof and the finite-stack limit. Lean reported only `propext`, `Classical.choice` and `Quot.sound` for the final theorems. No cases remain as hypotheses.

For the full proof, use the [`upper` project](upper/README.md) and its [rebuild instructions](upper/handoff/REBUILD.md). Running `lake build` in this directory checks only the smaller [finite-game library](Levine/).
