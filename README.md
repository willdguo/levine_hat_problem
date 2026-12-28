# Levine’s two-player hat problem

## December 2026 · The exact value

Each player sees the other player’s infinite stack of hats and chooses a position in their own. All hats are independently white or black with equal probability. Let $V_2$ be the supremum, over measurable strategies, of the probability that both players choose white.

**1 December.** The manuscript proves that $V_2=7/20$. The recursive three-hat strategy attains this probability. The new result is the matching upper bound for arbitrary measurable strategies. Its computer-assisted proof fixes seven pairs of hats, classifies the ways a fourth binary generator can extend that choice, and bounds the contribution of each surviving case. [Manuscript (PDF)](paper/Levine-Hat-Game.pdf) · [LaTeX source](paper/Levine-Hat-Game.tex) · [Offline proof certificates](paper/certificates.zip)

**1–3 December.** The Lean development established the winning probability of the finite three-hat strategies, the resulting lower bound $V_2\ge 7/20$ for measurable strategies, and the reduction of the measurable upper bound to finite games. It also checked parts of the finite classification. The unrestricted upper bound remains open in Lean. [Lean formalization and current status](lean%20formalization/README.md)

**28 December, 21:19 UTC.** Lean has checked 3,873 of 3,882 graph cases individually. The nine remaining cases are all in dimension six. The repository now includes the [assembly source](lean%20formalization/upper/GraphJoin/CIJoin.lean) and [replay instructions](lean%20formalization/upper/handoff/REBUILD.md). Verification of the unrestricted theorem is still in progress.

## November 2026 · Upper bounds approaching 7/20

The November manuscripts recorded the following bounds for arbitrary measurable strategies. Their authors released each proof with materials for reproducing the calculations. Independent review was pending when these versions were recorded. The original manuscripts and verification records are preserved on the [research archive branch](https://github.com/willdguo/levine_hat_problem/tree/archive/pre-publication-research).

| Date | Upper bound | Argument |
| --- | --- | --- |
| 19 November | $V_2\le 11257/32000=0.35178125$ | Two choices of a line in the same affine space constrain the same average, leaving a gap of $57/32000$ to $7/20$. [Affine averaging][affine] |
| 28 November | $V_2<45/128$ | A sharp estimate for the upper tail of the best-response score gives the strict inequality. [Walsh estimate][walsh] |
| 28 November | $V_2<45/128-2^{-40972}$ | A concentration bound on the hats selected by an optimal strategy makes the improvement explicit. A companion proof characterizes equality in the Walsh estimate. [Concentration and equality][hinge] |
| 28 November | $V_2\le 2519/7168$ | High-scoring extensions share a triangle on the same three hats. Bounding their frequency saves $1/7168$ below $45/128$. A companion proof gives the sharp upper-tail estimate immediately below the threshold $1/8$. [Shared triangle and threshold estimate][exterior] |
| 28 November | $V_2\le 2012503/5734400\approx0.35095267$ | Above the new cutoff, seven fixed pairs of hats extend to a triangle, a five-cycle, or a nine-hat graph. The nine-hat case sets the bound, leaving a gap of $5463/5734400$. [Physical extensions][physical] |

Between the 28 November bound and the exact value, the project recorded successive upper bounds of $160999/458752$, $12074491/34406400$, $539/1536$, $17113/48768$, and $1257/3584$. The last left a gap of $13/17920$ to the three-hat strategy. [Intermediate manuscripts and verification records][intermediate]

## September 2026 · The rank-four project

The project asked for the best upper bound obtainable from the matrix of all thirty nonconstant affine functions on four bits. Partition the columns into classes, assign one independent fair bit to each class, and retain the columns whose class receives a one. Write $A_4(\pi)$ for the expected largest row sum of the retained columns under partition $\pi$. The matrix bound gives $V_2\le \max_\pi A_4(\pi)/30$.

The conjecture was $\max_\pi A_4(\pi)=171/16$. The remaining case consisted of partitions that separate every pair of complementary columns and for which none of the fifteen rank-three hyperplane restrictions attains the local maximum $81/16$. The September proof established $A_4(\pi)\le171/16$ in this case. Together with the earlier cases and a six-class partition attaining equality, this settled the conjecture and gave $V_2\le57/160=0.35625$. [Rank-four manuscript and computations][rank-four]

## August 2026 · The original outside improvement

Buhler et al. had proved $7/20\le V_2\le81/224$ and proposed studying the rank-four matrix. In his **2 August** manuscript, Pei improved their upper bound to $809/2240$, a gain of $1/2240$, by showing that at least three of the fifteen rank-three restrictions fall strictly below the local maximum. On **24 August**, a further analysis of the rank-four cases brought the upper bound down to $805/2240=23/64$, the starting point for the September project. [Buhler et al., *On Levine’s Notorious Hat Puzzle*][buhler] · [August results and source details][august]

[affine]: https://github.com/willdguo/levine_hat_problem/tree/2f0f9311a93b446906a613671faf3f6adcb443e4/research_checkpoints/levine_v2/affine_20261119
[walsh]: https://github.com/willdguo/levine_hat_problem/tree/2f0f9311a93b446906a613671faf3f6adcb443e4/research_checkpoints/levine_v2/walsh_hinge_20261128
[hinge]: https://github.com/willdguo/levine_hat_problem/tree/2f0f9311a93b446906a613671faf3f6adcb443e4/research_checkpoints/levine_v2/hinge_refinements_20261128
[exterior]: https://github.com/willdguo/levine_hat_problem/tree/2f0f9311a93b446906a613671faf3f6adcb443e4/research_checkpoints/levine_v2/exterior_refinements_20261128
[physical]: https://github.com/willdguo/levine_hat_problem/tree/2f0f9311a93b446906a613671faf3f6adcb443e4/research_checkpoints/levine_v2/physical_extensions_20261128
[rank-four]: https://github.com/willdguo/levine_hat_problem/tree/2f0f9311a93b446906a613671faf3f6adcb443e4/PROOF
[buhler]: https://math.colgate.edu/~integers/graham8/graham8.pdf
[august]: https://github.com/willdguo/levine_hat_problem/tree/2f0f9311a93b446906a613671faf3f6adcb443e4/PROOF_WEAK

[intermediate]: https://github.com/willdguo/levine_hat_problem/blob/2f0f9311a93b446906a613671faf3f6adcb443e4/CAMPAIGN_035_20261026/ROUTES/SHARP_20261201/STATUS.md
