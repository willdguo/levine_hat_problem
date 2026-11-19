# Levine V2 upper-bound checkpoint · 19 November 2026

For two independent fair stacks and arbitrary measurable choices of hats, the computer-assisted upper bound is

$$
\frac7{20}\ \le\ V_2\ \le\ \frac{11257}{32000}=0.35178125.
$$

The remaining gap is $57/32000$. The upper bound improves the preceding affine estimate $563/1600$ by $3/32000$. The lower endpoint is attained by the recursive five-hat strategy of Bouquet et al. [Published strategy](https://arxiv.org/abs/2508.01737)

**Repository review status — self-audited.** The reference runs record exact certificate replays by the producing team. The repository's independent reconstruction, comparison and promotion process remains outstanding for this version.

## Read the proof

- Theorem 16 in Section 18, printed page 101, states the unrestricted result. Page 112 gives the case count for the central certificate. [Manuscript PDF](delivered/Levine_affine_upper_bound_v1.pdf)
- The proof selects two lines through high-scoring pairs. One minimizes a weighted deficit. The other first minimizes the kernel deficit. Their inequalities constrain the same exterior average, which allows a uniform estimate over the remaining coefficient and density ranges. [Theorem source](sources_by_packet/Levine_affine_upper_bound_v1/latex/r32-unrestricted.tex)
- The claim contract gives the strategy class and the normalization of the signed score. The proof guide identifies the end ranges, the finite-to-measurable step, and the separate construction for the lower endpoint. [Claim contract](sources_by_packet/Levine_affine_upper_bound_v1/CANDIDATES/AFFINE_AVERAGING_v1/CLAIM_CONTRACT_v1.md) · [Proof guide](sources_by_packet/Levine_affine_upper_bound_v1/CANDIDATES/AFFINE_AVERAGING_v1/CANDIDATE_PROOF_v1.md)

## Reproduce the computation

Run these commands from the directory containing this README. The first checks the SHA-256 manifest and requires only Python. The second runs the full mathematical verifier.

```sh
python3 replay.py verify
python3 replay.py run
```

The supplied verification programs use Python 3.10 or newer, NumPy, and a C++17 compiler for the supporting enumerations. Leave Python assertions enabled. SciPy is used in optional certificate discovery. The archived certificate replay uses exact integer and rational comparisons. A full run can take hours. Individual central comparisons can be selected or sharded, for example

```sh
python3 replay.py run --part cut
python3 replay.py run --part joint --shard 0 2
python3 replay.py run --part joint --shard 1 2
```

The central verifier checks the union of 1,439 closed rectangles, including their endpoints. The full command also checks the sparse cases, the upper coefficient ranges, and the 26-slab reduction used by the central argument. The recorded component outputs and the publication checks are included. [Verifier](sources_by_packet/Levine_affine_upper_bound_v1/experiments/r32_unrestricted.py) · [Central certificate](sources_by_packet/Levine_affine_upper_bound_v1/experiments/r32_unrestricted.json.gz) · [Verification record](sources_by_packet/Levine_affine_upper_bound_v1/EVIDENCE/VERIFICATION_v1.md)

To rebuild the PDF with pdfLaTeX and the repository's build script, run

```sh
python3 sources_by_packet/Levine_affine_upper_bound_v1/latex/build.py
```

The rebuilt PDF is written beside `main.tex`. The archive manifest identifies the original delivered PDF. [Editable manuscript](sources_by_packet/Levine_affine_upper_bound_v1/latex/main.tex) · [File hashes](SHA256SUMS.json) · [October checkpoint](../recovered_20261015/README.md)
