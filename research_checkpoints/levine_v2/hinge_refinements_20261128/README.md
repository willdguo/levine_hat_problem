# Explicit upper bound and equality in the Walsh estimate · 28 November 2026

For arbitrary measurable strategies on the two independent fair stacks, the optimal win probability satisfies

$$
\frac7{20}\le V_2<\frac{45}{128}-2^{-40972}.
$$

The correction makes the strict upper bound explicit. The two endpoints still differ by approximately $0.0015625$. The argument shows that at every optimal pair, one player chooses from at most 40,960 hats with probability greater than $1793/2048$. [Three-page proof (PDF)](delivered/Levine_output_concentration_v1.pdf) · [LaTeX source](sources_by_packet/Levine_output_concentration_v1/latex/main.tex) · [Claim contract](sources_by_packet/Levine_output_concentration_v1/CANDIDATES/OUTPUT_CONCENTRATION_v1/CLAIM_CONTRACT_v1.md)

The second paper characterizes equality in the earlier sharp estimate at threshold $1/8$. Write $U=4V_2-1$ and $R_g$ for the best-response half-range. Among all rules $g$ with $\mathbb E(R_g-1/8)_+=9/32$, the largest possible $\mathbb E R_g$ is $3/8+U/16$. Thus if $V_2>7/20$, an optimal rule must fall strictly short of equality in the sharp estimate. [Eight-page proof (PDF)](delivered/Levine_Walsh_hinge_equality_v1.pdf) · [LaTeX source](sources_by_packet/Levine_Walsh_hinge_equality_v1/latex/main.tex) · [Claim contract](sources_by_packet/Levine_Walsh_hinge_equality_v1/CANDIDATES/WALSH_HINGE_EQUALITY_v1/CLAIM_CONTRACT_v1.md)

**Repository review status — self-audited.** Independent review and promotion remain pending. Both papers use the earlier sharp Walsh estimate and unrestricted attainment. [Walsh manuscript and certificates](../walsh_hinge_20261128/README.md)

## Reproduce the results

Run from this directory with Python 3.10 or later.

~~~sh
python3 replay.py verify
python3 replay.py run
~~~

The first command checks the SHA-256 fingerprints. The second also runs both exact verifiers and compares their output to the archived transcripts. The concentration calculation uses the standard library. The equality classification requires NumPy and generates its finite graphs and grids from scratch. Either can be run separately with `python3 replay.py run --packet concentration` or `python3 replay.py run --packet equality`. [Concentration verification](sources_by_packet/Levine_output_concentration_v1/EVIDENCE/VERIFICATION_v1.md) · [Equality verification](sources_by_packet/Levine_Walsh_hinge_equality_v1/EVIDENCE/VERIFICATION_v1.md)

Each manuscript can be built by running `pdflatex -interaction=nonstopmode -halt-on-error main.tex` twice in its own `latex` directory. Both delivered PDFs are listed in the manifest. [Delivery manifest](DELIVERED_MANIFEST.json) · [SHA-256 fingerprints](SHA256SUMS.json)
