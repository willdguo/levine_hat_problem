# Reconstruction brief — R-WALSH (s\le14) theorem v1

Brief ID: `R-WALSH-sle14_reconstruction-brief_v1`  
Candidate access: forbidden during independent reconstruction.

## Exact claim contract

Use all objects and conventions in `STATEMENT.md`. For a partition (Pi), define

\[
s_\Pi=|\{a\in\mathbb F_2^4\setminus\{0\}:\Pi(a,0)\ne\Pi(a,1)\}|.
\]

Prove

\[
s_\Pi\le14\quad\Longrightarrow\quad A_4(\Pi)\le\frac{171}{16}
\]

for every global partition of all thirty labeled columns, every number and shape of nonempty
classes, every shared class-bit identification, every placement of complementary pairs, and all
sixteen rows including zero. The argument must cover disjointly and exhaustively the boundary cases
(s\le12), (s=13), and (s=14). If it uses a finite certificate, it must give an exhaustive exact
encoding, justify every reduction and pruning rule, use exact arithmetic, and supply a checkable
certificate. It must preserve global class-bit identities under every restriction. It must state
that (s=15) remains outside the claim and must not infer the full conjecture or the (V_2) bound.

Promoted mathematical dependencies: none. The reconstruction may use only `STATEMENT.md`, this
brief, and computation artifacts it authors itself under `AUDITS/R-WALSH-sle14-reconstruction_v1/`
after recording a runtime/completeness plan there.

## Non-substantive hints

- Preserve which class contains each affine endpoint and use the original shared class bits.
- Make every case boundary and every finite-domain completeness argument explicit.
