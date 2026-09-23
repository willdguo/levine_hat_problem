# A rank-four bound for Levine's two-player hat problem

This self-contained publication package proves
\[
\max_{\pi\in\mathcal P_4}A_4(\pi)=\frac{171}{16},
\qquad
V_2\leq\frac{57}{160}=0.35625.
\]
The factor relating these constants is \(30\): \(171/16\) is the finite partition optimum, not the probability bound.

## Read the proof

- **main.pdf** is the complete typeset manuscript.
- **main.tex** and **sections/** contain its complete editable LaTeX source.
- **reproducibility/** contains only the search/checker code, source-generating filters, exact reference outputs, certificates, and instructions used by the proof.
- **provenance/** records exact theorem-source identities, the supplied human audit, and the publication validation record.
- **SHA256SUMS.txt** binds every delivered file except itself.

The manuscript includes all fifteen operative proofs, including the measurable-game reduction, both earlier cases, the entire all-separated case, the six graph estimates, and the matching attainment partition. It requires no mathematical source outside this folder.

## Build and reproduce

Install Python 3.10 or later and a LaTeX distribution such as TeX Live or MacTeX with the standard packages named in main.tex. From this directory:

    python3 build.py

The script creates the 30-page main.pdf using three bounded pdflatex passes. It keeps intermediate files and build logs in a separate temporary directory, reported on completion. To select that directory explicitly, use a new path:

    python3 build.py --build-dir /tmp/levine-latex-build-001

Check the mathematical supplement's integrity:

    python3 reproducibility/replay.py verify

Reproduce all finite computations, with a new scratch directory outside the supplement:

    python3 reproducibility/replay.py run --stage all --scratch /tmp/levine-replay-001

The replay additionally requires a POSIX environment, Perl, and a C++ compiler with C++20 and 128-bit integer support. Compiler selection, individual stages, runtime budgets, and exact acceptance conditions are documented in reproducibility/README.md. Every failure or incomplete computation is reported as such. Supplied references are never overwritten.

## Verification and scope

The exact underlying theorem versions are **independently audited** under the user's explicit confirmation that all promoted results awaiting external/human audits have been manually checked. The statement and exact source hashes are recorded in provenance/HUMAN_AUDIT.json and provenance/SOURCE_MAP.json. The LaTeX edition preserves those arguments; its transcription, compilation, visual checks, and fresh computational reproduction are recorded separately in provenance/PUBLICATION_VALIDATION.json.

This is a computer-assisted mathematical proof with source code and exact finite certificates. It is not a Lean/Isabelle formalization or a claim of journal acceptance. Authorship and affiliation are left off the manuscript rather than inferred.

Only material used in the final proof is included. Exploratory annealing runs, failed approaches, superseded proof candidates, unrelated audit transcripts, platform binaries, and intermediate build files are excluded.
