# WALSH_HINGE v1 verification record

**Review status — self-audited.** The producing team checked the argument and replayed the finite comparison by exact integer arithmetic on 28 November 2026. Independent review under the repository's promotion process remains pending.

## Recorded runs

The catalogue generator starts at the zero subspace, enumerates all qualifying extensions, and takes orbits under the position action of $\mathrm{GL}(4,2)$. A fresh compilation reproduced all 5,380 stored rows byte for byte. The catalogue SHA-256 is `5a46be082f8239fec31b0c824741ad80ea0712403b10bc591bfe8b13dd2abef6`. The output contains no qualifying rank-eight space. [Catalogue log](catalogue.log) · [Archived catalogue](../experiments/quotients.txt)

For fourteen paid positions, the verifier tested all eligible missing positions. After unsigned pruning, it examined 2,657 graph candidates. Every orientation met the total bound $25/4$. [Fourteen-position log](fourteen_positions.log)

For fifteen paid positions, the full search visited 1,171,764,113 complete graph representatives across 1,518 quotient representatives that required graph enumeration. The unsigned tests sent 20,165,379 graph candidates to the signed checks. The 1,215 orientation classes exceeding the unweighted cutoff all passed a weighted exterior comparison. Each comparison was evaluated on the exact physical sign assignments. Fifty-seven nonnegative integer normal-weight vectors were available. [Fifteen-position log](fifteen_positions.log) · [Integer weights](../experiments/r36_bellman_walsh_four_prices.txt)

| Quotient rank | Quotient representatives | Graph candidates after unsigned pruning | Orientations requiring an exterior weight |
|---:|---:|---:|---:|
| 1 | 12 | 1 | 0 |
| 2 | 130 | 168 | 90 |
| 3 | 1,522 | 12,012 | 1,047 |
| 4 | 2,822 | 336,242 | 78 |
| 5 | 811 | 3,960,206 | 0 |
| 6 | 80 | 15,856,750 | 0 |
| 7 | 3 | 0 | 0 |

## Scope of the checks

The verifier permits repeated edge labels, disconnected graphs and every orientation class modulo a common reversal and Walsh character. Each certified distribution on exteriors bounds every conditional decoder, including a decoder randomized after the physical endpoint signs are fixed. The reduction in the manuscript allows coincident images and dependent generators. The three-hat example supplies the reverse inequality for the positive-part estimate. The attainment and positive-measure cylinder arguments establish strictness for the unrestricted supremum. [Manuscript source](../latex/main.tex)
