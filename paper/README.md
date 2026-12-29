# The value of Levine’s two-player hat problem

William Guo · Jonathan Pei · Vincent Zhang

**[Paper (PDF)](Levine-Hat-Game.pdf)** · [LaTeX source](Levine-Hat-Game.tex) · [Certificates (ZIP)](certificates.zip) · [Lean proof](../lean%20formalization/README.md)

The recursive three-hat strategy wins with probability $7/20$. The main theorem shows that no pair of measurable strategies can do better, even when each player sees the other player’s entire infinite stack.

## How the upper bound works

Give a white hat the sign $+1$ and a black hat the sign $-1$. Let $A$ and $B$ be the signs of the two chosen hats. Each has mean zero because the player choosing it sees only the other stack. Expanding the two white-hat indicators gives

$$
\Pr(\text{both white}) = \mathbb{E}\left[\frac{1+A}{2}\frac{1+B}{2}\right]
= \frac{1+\mathbb{E}[AB]}{4}.
$$

So it suffices to bound the correlation by $2/5$. Let $U$ be the supremum of $\mathbb{E}[AB]$ over all pairs of measurable rules.

1. **Fix Bob’s rule.** For each stack Alice can see, score a position by the expected product of the two signs if Alice chooses it. Reversing every color on the stack Alice sees negates every score. So the average best score equals half the average difference between the highest and lowest scores.
2. **Compare eight related stacks.** For finite rules, represent a stack by its sequence of signs. Three such sequences give seven nonempty products by multiplying corresponding signs. Choose the three sequences to maximize the sum of the seven score differences. For each product, record a highest-scoring and a lowest-scoring position. Now add a uniformly random fourth sequence. The eight products that use it give eight more pairs of positions. Drawing one edge per pair records which hats the comparisons have in common.
3. **Bound the average.** Multiplying the random sequence by any fixed sequence preserves its distribution. So each of the eight products has the same distribution as a fresh stack, even though the products depend on one another. Some groups of eight can exceed the target. The finite classification leaves four families of such graphs. Three families satisfy the bound after averaging. For repeated triangles, conditioning on agreement between signs bounds the excess by at most one quarter of the excess in the original game.

Taking the supremum gives

$$
0 \le U-\frac{2}{5} \le \frac{1}{4}\left(U-\frac{2}{5}\right).
$$

The three-hat strategy gives the first inequality. The second forces $U=2/5$, so the optimal win probability is $7/20$.

## Where to read

| Part of the paper | Main question |
| --- | --- |
| §2 | How does the three-hat strategy work, and why does it suffice to study finite rules? |
| §§3–4 | Which graphs can exceed the threshold? |
| §§5–8 | How does each of the four families satisfy the required average bound? |
| §§9–10 | Which families can occur together, and how do the estimates give the theorem? |
| Appendices A–B | How can one check a single certificate and reproduce the full computation? |

## Verify the certificates

Download the [certificate archive](certificates.zip) or save it from the PDF’s attachments. The checks run offline with Python 3.10 or later, NumPy, Git and a C++17 compiler supporting signed 128-bit integers. Leave Python assertions enabled.

From the directory containing `certificates.zip`, unpack it once. To regenerate the full catalogue and check the comparisons, run

```sh
unzip -q certificates.zip
python3 -B certificates/run_sharp.py --jobs 4 --receipt full.json
```

To use the stored catalogue and recompute the comparisons, run

```sh
python3 -B certificates/run_sharp.py --stored --receipt stored.json
```

A successful run prints `Completed` and writes a JSON receipt. The checks start with 121 classes, exclude nine and leave 112. These consist of 102 repeated triangles, three five-hat classes, six two-hub classes and one seven-hat class. The receipt records correlation `2/5` and win probability `7/20`.
