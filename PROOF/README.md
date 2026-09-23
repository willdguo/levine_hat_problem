# A rank-four bound for Levine's two-player hat problem

The manuscript proves the remaining all-separated, none-sharp estimate
\(A_4(\pi)\le171/16\).  Together with the nonseparated and sharp-restriction
cases, matching construction, and balanced-matrix reduction established in
the supplied source, this yields
\[
\max_\pi A_4(\pi)=171/16,\qquad V_2\le57/160.
\]

`main.tex` and the files it includes form the complete editable manuscript.
The source uses ordinary 11pt A4 journal formatting with 28mm margins and
compiles to 32 pages.  This is two pages above the requested target; no font,
margin, or spacing compression is used.  The remaining length is the detailed
proof of the graph estimates needed for the all-low case.

Build with:

    python3 build.py

or choose a fresh build directory explicitly:

    python3 build.py --build-dir /tmp/levine-latex-build

The `reproducibility/` directory contains the source, exact reference outputs,
and replay interface for the two finite classifications used in the
manuscript.  Verify it with:

    python3 reproducibility/replay.py verify

and reproduce the computations as described in
`reproducibility/README.md`.
