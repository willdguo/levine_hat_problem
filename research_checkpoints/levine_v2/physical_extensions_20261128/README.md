# Physical extensions in Levine's two-player hat problem

For arbitrary measurable strategies on two independent fair stacks, the optimal probability that both selected hats are white satisfies

$$
\frac7{20}\le V_2\le\frac{2012503}{5734400}=0.3509526715959821\ldots .
$$

The upper bound reduces the previous gap to $7/20$ by $2697/8160$, or about 33.1%. The remaining gap is $5463/5734400$. The proof fixes seven pairs of physical hats. An exact catalogue leaves three ways to extend those pairs at the new cutoff. Conditioning on equal output signs handles the triangle and five-cycle cases. Sampling eight inputs of the same strategy handles the nine-hat graph. [Proof (PDF)](delivered/Levine_physical_extensions_v1.pdf) · [LaTeX source](sources_by_packet/Levine_physical_extensions_v1/latex/main.tex) · [Claim contract](sources_by_packet/Levine_physical_extensions_v1/CANDIDATES/PHYSICAL_EXTENSIONS_v1/CLAIM_CONTRACT_v1.md)

**Repository review status — self-audited.** Independent review is pending. The proof uses the earlier unrestricted Walsh estimate and the physical three-hat repair inequality. [Walsh estimate](../walsh_hinge_20261128/README.md) · [Previous upper bound and repair proof](../exterior_refinements_20261128/README.md)

## Reproduce the result

From this directory, use Python 3.10 or later and a C++17 compiler available as `c++`.

~~~sh
python3 replay.py verify
python3 replay.py run
~~~

The first command checks the delivery fingerprints and the two earlier checkpoints used by the proof. The second regenerates the quotient catalogue, checks the physical graph covers and integer price certificates, then compares the complete output to the archived transcript. The calculation runs locally. [Catalogue record](sources_by_packet/Levine_physical_extensions_v1/EVIDENCE/CATALOGUE.md) · [Verification record](sources_by_packet/Levine_physical_extensions_v1/EVIDENCE/VERIFICATION_v1.md) · [Transcript](sources_by_packet/Levine_physical_extensions_v1/EVIDENCE/replay.log)

To build the PDF, run `pdflatex -interaction=nonstopmode -halt-on-error main.tex` twice in the packet's `latex` directory. [Delivery manifest](DELIVERED_MANIFEST.json) · [File fingerprints](SHA256SUMS.json)
