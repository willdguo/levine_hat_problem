# A shared triangle in Levine's two-player hat problem · 28 November 2026

On two independent fair stacks, the optimal probability that both players choose white hats satisfies

$$
\frac7{20}\le V_2\le\frac{2519}{7168}=0.35142299107142857\ldots .
$$

The upper bound applies to every measurable pair of strategies. It subtracts $1/7168$ from $45/128$ and leaves a gap of $51/35840$ to the recursive three-hat strategy. The proof fixes seven pairs of hats, classifies all four-dimensional extensions of that fixed choice, and bounds how often their scores can be large. [Upper-bound proof (PDF)](delivered/Levine_exterior_bound_v1.pdf) · [LaTeX source](sources_by_packet/Levine_exterior_bound_v1/latex/main.tex) · [Claim contract](sources_by_packet/Levine_exterior_bound_v1/CANDIDATES/EXTERIOR_BOUND_v1/CLAIM_CONTRACT_v1.md)

A companion paper determines the sharp positive-part estimate just below $1/8$. For $R_g$ the best-response half-range and $K(t)=\sup_g\mathbb E(R_g-t)_+$, it gives $K(1/8-h)=9/32+15h/16$ throughout $0\le h\le2^{-(2^{48}+17)}$. Two successive three-hat rules attain equality. [Price-interval proof (PDF)](delivered/Levine_price_interval_v1.pdf) · [LaTeX source](sources_by_packet/Levine_price_interval_v1/latex/main.tex) · [Claim contract](sources_by_packet/Levine_price_interval_v1/CANDIDATES/PRICE_INTERVAL_v1/CLAIM_CONTRACT_v1.md)

**Repository review status — self-audited.** Independent review is pending. The first paper uses the earlier sharp Walsh estimate. The second also uses the equality classification at the threshold. [Walsh estimate](../walsh_hinge_20261128/README.md) · [Equality classification](../hinge_refinements_20261128/README.md)

## Reproduce the results

From this directory, run the following commands with Python 3.10 or later and a C++17 compiler on the path as `c++`.

~~~sh
python3 replay.py verify
python3 replay.py run
~~~

The first command checks the archived SHA-256 fingerprints. The second also regenerates the graph catalogue in a temporary directory, checks the integer certificates, and compares both transcripts byte for byte. To run one proof, use `python3 replay.py run --packet exterior` or `python3 replay.py run --packet price`. The price verifier uses only the Python standard library. [Upper-bound verification record](sources_by_packet/Levine_exterior_bound_v1/EVIDENCE/VERIFICATION_v1.md) · [Price-interval verification record](sources_by_packet/Levine_price_interval_v1/EVIDENCE/VERIFICATION_v1.md)

Run `pdflatex -interaction=nonstopmode -halt-on-error main.tex` twice in either manuscript's `latex` directory to build its PDF. [Delivery manifest](DELIVERED_MANIFEST.json) · [SHA-256 fingerprints](SHA256SUMS.json)
