# Exact comparison — INC-SINGLE-DOUBLE-001 version 1

Comparison verdict: **PASS**. This verdict concerns only the comparison stage for the exact versions below. Mathematical status remains **candidate** pending the root's full cadence; no promotion or cross-family audit is asserted.

The candidate is `CANDIDATES/INC_SINGLE_DOUBLE_v1/CANDIDATE_PROOF_v1.md`, SHA256 `945e880c50b54dd0282c3fd4ccd495684d4f760c110153528bf1f9befc5a0d0c`. The reconstruction is `AUDITS/INC_SINGLE_DOUBLE_v1/RECONSTRUCTION_v1.md`, SHA256 `8086f8b44c7c982f260e17f644cd67f48145f6305d26aba9fe8535c212dbe176`. Their common contract and accepted brief are the exact versions listed in `COMPARISON_INPUT_MANIFEST_v1.md`. Promoted dependencies: none. All seven authorized input hashes matched. No prior audit or verdict was read.

## Exact contract correspondence

Every mathematical assertion below retains status **candidate**.

| Contract item | Exact correspondence and result |
| --- | --- |
| Every finite connected loopless multigraph with fifteen edges and fourteen distinct unordered endpoint pairs | Both arguments start with precisely this domain and derive the unique doubled pair. Neither requires connectedness, so no additional restriction is introduced. |
| Every bijection from edges to \(\mathbb F_2^4\setminus\{0\}\) | Candidate \(w_{\ell(f)}\) equals reconstruction \(v_{p(f)}\) under the vertex-basis identification. Neither assumes a preferred labelling or uses a symmetry reduction. |
| Original independent uniform bits on all vertices | Candidate \(\varphi_e\) and reconstruction \(\varepsilon\) are the same uniformly random full-dual functional. Conditional laws are derived from that original law. |
| Support \(D(e)\), every nonzero normal \(z\), and \(Q_z=\{x:x\cdot z=1\}\) | Identical definitions and normal range. Candidate bad event \(\mathcal B\) equals reconstruction \(N\). |
| No additional degree, vertex-count, placement, orientation, or score assumptions | Neither proof introduces any. Loops are excluded exactly as contracted; local disconnected graphs and isolated vertices are allowed. |
| Empty support | Contained in every \(Q_z\); excluded from the bad event in both arguments. |
| Required output and dependencies | Both give a complete analytic proof of \(\Pr(N)\geq3/8\) for the entire contract, with no external mathematical dependency. |

The contract is an auxiliary support-probability lemma. This comparison does not claim that the lemma alone resolves the score conjecture in `STATEMENT.md`.

## Reconstruction checked in full

**Edge-vector rank.** In any component on \(n\) vertices, path sums produce the \(n-1\) independent vectors joining a fixed vertex to every other vertex. Edge vectors have even coordinate sum, whose subspace has dimension \(n-1\). Thus this is exactly the component rank, including rank zero for an isolated vertex. Component supports are disjoint, so ranks add. If the component ranks are \(r_h\), simplicity bounds the number of edges by

\[
\sum_h\binom{r_h+1}{2}\leq\binom{\sum_h r_h+1}{2},
\]

because the difference is \(\sum_{h<j}r_hr_j\geq0\). Rank at most three permits at most six distinct pairs; hence seven distinct pairs have rank at least four. This covers disconnected auxiliary graphs.

**The repeated pair and probability split.** The sum of positive multiplicities minus their count is one, forcing exactly one doubled pair. Its two labels \(a,b\) are distinct nonzero vectors and hence independent over the binary field. The label \(c=a+b\) is nonzero and different from both, so its edge exists by bijectivity and uses another pair. Its vector \(t\) and the doubled-pair vector \(s\) are distinct nonzero vectors, therefore independent. This remains true if the pairs share an endpoint. The original vertex bits give a uniform full-dual functional; extending \(s,t\) to a basis proves that each of their four value pairs has probability \(1/4\). Thus \(F_{11}\) and \(F_{10}\) are disjoint events of probability \(1/4\). On \(F_{11}\), all of \(a,b,c\) are selected, while every linear functional taking value one on \(a,b\) takes zero on \(c\). Consequently \(F_{11}\subseteq N\).

**Normals and local constraints.** On \(F_{10}\), any covering normal satisfies \(a\cdot z=b\cdot z=1\). These are two independent equations in dimension four, giving exactly four solutions, all nonzero. Each kernel has seven nonzero labels and excludes both duplicated labels. Its seven edges therefore have distinct pairs. Their span \(R_z\) has rank \(r_z\geq4\). The kernel contains \(c\), so \(t\in R_z\). Containment in \(Q_z\) is exactly vanishing of \(\varepsilon\) on \(R_z\), since the generators enumerate every label outside \(Q_z\).

**Conditional count, including both membership cases.** Conditioning on \(\varepsilon(t)=0\) is a bijection to uniformly distributed functionals on \(\overline W=W/\langle t\rangle\). This is a conditional law of original assignments, not new independent edge bits. Independence of \(s,t\) gives \(\overline s\ne0\); inclusion \(t\in R_z\) gives \(\dim\overline R_z=r_z-1\). If \(\overline s\in\overline R_z\), value one on \(\overline s\) contradicts vanishing on \(\overline R_z\), so the conditional covering probability is zero. Otherwise a basis of \(\overline R_z\), followed by \(\overline s\), extends to a quotient basis. Conditional on value one on \(\overline s\), the remaining basis values are uniform and independent. The exact covering probability is \(2^{-(r_z-1)}\leq1/8\). The independent-list construction itself ensures all dimensional counts are nonnegative.

**Union, arithmetic, and scope.** Every possible covering normal on \(F_{10}\) is among the four counted above. Their union therefore has conditional probability at most \(1/2\); no independence between these events is needed. Disjointness of \(F_{11},F_{10}\) gives

\[
\Pr(N)\geq\Pr(F_{11})+\Pr(F_{10})\Pr(N\mid F_{10})
\geq\frac14+\frac14\cdot\frac12=\frac38.
\]

Dropping other assignments is valid for a lower bound. Both retained events have the doubled pair crossing, so neither contains the empty support. The component and dual-space arguments cover isolated local vertices, arbitrary degrees, all original bit assignments, and arbitrary label placement. No orientation, local score, sharpness, coordinate-change, finite computation, or global compatibility assumption appears. No mathematical failure was found.

## Mechanism mapping: conditional refinement of the same count

The candidate's distinguished vector \(u\) is the reconstruction's \(s\); its span \(S_z\) equals \(R_z\), with \(h_z=r_z\). Write \(F=\{\varepsilon(s)=1\}\) and \(C_z=\{D(e)\subseteq Q_z\}\). The candidate directly counts \(F\cap C_z\) for the same four normals. The reconstruction explicitly refines that same event, as follows.

For each such normal, \(t\in R_z\), so \(C_z\) forces \(\varepsilon(t)=0\). Hence

\[
F\cap C_z=F_{10}\cap C_z.
\]

Because \(\langle t\rangle\subseteq R_z\), the membership tests also agree:

\[
\overline s\in\overline R_z\quad\Longleftrightarrow\quad s\in R_z.
\]

Indeed, a difference in \(\langle t\rangle\) is already in \(R_z\). Thus both proofs assign probability zero in exactly the same membership case. In the other case, the reconstruction gives the candidate's exact joint count:

\[
\Pr(F\cap C_z)
=\Pr(F_{10})\Pr(C_z\mid F_{10})
=\frac14\,2^{-(r_z-1)}
=2^{-(r_z+1)}.
\]

For \(C\) original vertices, both count \(2^{C-r_z-1}\) original assignments. Therefore the reconstructed conditional argument checks the same exponent, original normalization, vanishing constraints, and distinguished nonzero value; it does not bypass that step.

The quotient descriptions agree as well. Since \(\langle t\rangle\subseteq R_z\), the map

\[
(W/\langle t\rangle)/(R_z/\langle t\rangle)\longrightarrow W/R_z,
\qquad (w+\langle t\rangle)+(R_z/\langle t\rangle)\longmapsto w+R_z
\]

is well defined and bijective: both equivalence relations identify exactly vectors differing by an element of \(R_z\). The reconstruction conditions on one vanishing constraint before imposing the rest; the candidate imposes them together. They describe the same original functionals.

Finally, \(F=F_{11}\mathbin{\dot\cup}F_{10}\), and all good assignments in \(F\) lie in \(F_{10}\). Thus the reconstruction's final subtraction is identically the candidate's:

\[
\Pr(F_{11})+\Pr(F_{10})-\Pr(F_{10}\cap N^c)
=\Pr(F)-\Pr(F\cap N^c).
\]

Both bound the final term by the same four joint probabilities. The three-label observation only explains an impossible part of the same selected branch; it introduces no extra hypothesis or substitute theorem. The decisive rank estimate, annihilator count, and four-event union bound are reproduced.

Both arguments implement all three definitions in the accepted brief: edge vectors, vanishing functionals, and quotient spaces. The brief does not prescribe an order for nested quotients. The exact correspondences above establish the same mechanism, so this is a validating refinement rather than a correct alternate mechanism requiring a new candidate.

## Disposition

The entire claim, object identities, quantifiers, hypotheses, output, and empty dependency set match. The reconstruction is complete and validates the candidate's mechanism at the exact versions named above. The comparison stage passes; this record grants no other cadence credit or mathematical status advancement.
