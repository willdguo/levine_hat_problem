# Levine V2 upper-bound checkpoint · 28 November 2026

The optimal win probability for two players with independent fair hat stacks and arbitrary measurable strategies satisfies

$$
\frac7{20}\le V_2<\frac{45}{128}=0.3515625.
$$

The upper endpoint improves the 19 November bound by $7/32000$. The gap to $7/20$ is now less than $1/640$. **Repository review status — self-audited.** Independent review and promotion remain pending. [Five-page proof](delivered/Levine_Walsh_hinge_v1.pdf) · [Earlier checkpoint](../affine_20261119/README.md)

## The estimate

For a fixed opposing rule $g$, write $R_g(y)$ for half the difference between the highest and lowest expected signed scores at the observed word $y$. The largest possible $\mathbb{E}(R_g-t)_+$ is exactly $(3/4)(1/2-t)$ at every threshold $1/8\le t\le1/2$. At $t=1/8$ this gives $9/32$. A three-hat rule realizes equality throughout. Extending a maximizing three-dimensional binary subspace by a random fourth generator reduces the upper bound to a comparison on fifteen positions. The proof includes the passage to infinite stacks and the attainment argument needed for strictness. [Editable LaTeX source](sources_by_packet/Levine_Walsh_hinge_v1/latex/main.tex) · [Claim contract](sources_by_packet/Levine_Walsh_hinge_v1/CANDIDATES/WALSH_HINGE_v1/CLAIM_CONTRACT_v1.md)

## Reproduce the proof

From this checkpoint directory, run the integrity check and then the mathematical replay.

~~~sh
python3 replay.py verify
python3 replay.py run
~~~

The first command uses Python's standard library. The second also needs a C++17 compiler with the GCC or Clang bit-count builtins. It builds in a temporary directory, regenerates the 5,380 quotient representatives, checks them against the archived catalogue, and tests both active-position cases. The catalogue generator uses about 450 MB for its largest bitset. The full graph search is computationally intensive. [Replay script](replay.py) · [Integer verifier](sources_by_packet/Levine_Walsh_hinge_v1/experiments/r36_bellman_walsh_four.cpp) · [Verification record](sources_by_packet/Levine_Walsh_hinge_v1/EVIDENCE/VERIFICATION_v1.md)

To select a portion, give an inclusive pair of zero-based orbit indices or the number of active positions. The first command below checks every fourteen-position case. The second checks the first 142 quotient representatives with fifteen positions.

~~~sh
python3 replay.py run --active-count 14
python3 replay.py run --active-count 15 --orbits 0 141
~~~

From the checkpoint directory, rebuild the manuscript with two LaTeX passes.

~~~sh
cd sources_by_packet/Levine_Walsh_hinge_v1/latex
pdflatex -interaction=nonstopmode -halt-on-error main.tex
pdflatex -interaction=nonstopmode -halt-on-error main.tex
~~~

The delivered PDF and the archived files have recorded SHA-256 fingerprints. [Delivery manifest](DELIVERED_MANIFEST.json) · [File hashes](SHA256SUMS.json)
