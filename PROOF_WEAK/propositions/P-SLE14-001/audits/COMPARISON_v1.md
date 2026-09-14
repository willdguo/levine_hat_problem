# Version-bound comparison — `R-WALSH-sle14_v1` versus reconstruction brief v1

## Verdict

**PASS** for exactly:

- candidate `CANDIDATES/R-WALSH-sle14_v1.md`, SHA-256
  `b08a81ec5d0c1a13cb853856ab3d65b86457ecef98410d9e183f0e0cdee97402`; and
- reconstruction `AUDITS/R-WALSH-sle14_v1_brief-v1_reconstruction_v1.md`, SHA-256
  `6a6420c2c68bd380327881dcb7212d6b7c9ec23d3d1e4336e749d2a4254e27bc`.

Each is an independently complete proof of the identical contracted claim

\[
\forall\Pi,\qquad s_\Pi\le14\Longrightarrow A_4(\Pi)\le\frac{171}{16}.
\]

The reconstruction uses a different and stronger exact rank-three local estimate and a different
`s=13` averaging proof.  Those differences neither alter the quantified claim nor introduce a
premise or promoted dependency.

## Input and authorization binding

The comparison input manifest was read first and has the required SHA-256
`f5b4059c49fb90914d696aeed9897f6cc47129b22a2cac8872db603be5a05e37`.  Every primary and
candidate-evidence hash in it matched.  The reconstruction final manifest has SHA-256
`0c5bbc21fb5c35918797d6fcc34b576121efe1bb4cc45a12dba6a4476ebbc0aa`; every file it names
was checked against every line of that manifest.  The proof-blind reconstruction input manifest
also has its pinned SHA-256
`770bc71f45a1d4f5928aac289452e5a84fc1fc10a5a5deae9d6080aa7219952d` and exposes no candidate
proof or candidate evidence to the reconstruction.

No leakage verdict, hostile audit, checklist, registry, run-state file, failed/proved ledger,
route, search transcript, other candidate/audit/evidence, source PDF, conversation, or live-work
file was opened.  The authorized-input and comparator-evidence boundary is sealed by the 76-record
manifest
`AUDITS/R-WALSH-sle14_v1_comparison_v1_evidence/R-WALSH-sle14_comparison-evidence-manifest_v1.sha256`,
whose SHA-256 is
`cb926de9cd6eceed9603bffe36275caa0a946b0ba459569141da388f06555130`.

## Exact object and identity map

Both arguments quantify over the same partition of the same thirty distinct affine tokens.  In
both, for every nonzero frequency `a`,

\[
t(a)=\Pi(a,0),\qquad h(a)=\Pi(a,1).
\]

Thus the tail owns the `b=0` token and the head owns the `b=1` token.  A loop is exactly
`t(a)=h(a)` while its two affine tokens remain distinct.  A nonloop is the oriented edge
`t(a)\to h(a)`.  Repeated endpoint pairs are retained as parallel labeled edges.  The nonloop set
and its size are identically

\[
S=\{a:t(a)\ne h(a)\},\qquad s=|S|.
\]

The reconstruction's incidence count

\[
n_c(x)=\sum_{a\ne0}\bigl(1_{a\cdot x=1,t(a)=c}+1_{a\cdot x=0,h(a)=c}\bigr)
\]

has the candidate's endpoint ownership: `L_{a,0}(x)` selects the tail exactly when
`a\cdot x=1`, and `L_{a,1}(x)` selects the head exactly when `a\cdot x=0`.  Hence
`sum_c n_c(x)=15`; a loop contributes its one shared class bit exactly once.  This covers every
number of classes, every loop, every parallel edge, every class-bit state, and all sixteen rows,
including zero.

For the original class bits `e`, put `y=2e-1`,
`chi_a(x)=(-1)^{a\cdot x}`, and

\[
W_e(x)=\sum_{a\in S}(e_{t(a)}-e_{h(a)})\chi_a(x),\qquad
F_y(x)=\sum_{a\in S}\frac{y_{h(a)}-y_{t(a)}}2\chi_a(x).
\]

Then `F_y=-W_e` state by state, and complementing every original class bit gives
`W_{1-e}=-W_e`.  Since the complete fair-bit cube is invariant under this complement,

\[
\mathbb E\max_xF_y(x)=\mathbb E\max_xW_e(x).
\]

The candidate derives this through `L=(1-chi)/2` and complement symmetry; the reconstruction
derives it through the exact incidence identity and the zero-mean row-independent term.  Both
therefore obtain exactly

\[
A_4(\Pi)=\frac{15}{2}+\frac12\mathbb E\max_xF_y(x)
         =\frac{15}{2}+\frac12\mathbb E\max_xW_e(x).
\]

For a crossing edge, the candidate's selected equation is
`a\cdot x=e_{h(a)}`; its contribution to `W_e` is `+1` exactly when this equation holds.  If `K`
is the number of crossing nonloops and `rho` is the minimum number of violated selected equations,

\[
\max_xW_e(x)=K-2\rho.
\]

For the reconstruction, write its uniform sign as `y=(-1)^p`.  Its coefficient
`(y_h-y_t)/2` is the candidate coefficient for the complemented fair state `p=1-e`, and its target
bit is `p_h`; thus its decoding distance `d` is exactly the candidate `rho` after this bijective
state relabeling.  Since `E K=s/2` uses only each edge's marginal crossing probability and assumes
no edge independence, the formulations are equivalent in expectation:

\[
\mathbb E\max F=\frac{s}{2}-2\mathbb E\rho,
\qquad
A_4(\Pi)=\frac{15}{2}+\frac{s}{4}-\mathbb E\rho.
\]

This proves that the candidate's restricted-simplex loss formulation and the reconstruction's
centered-Walsh-maximum formulation implement the identical claim contract.

## Candidate argument

The candidate's three cases are disjoint and exhaustive.

- For `s<=12`, nonnegativity of `rho` gives
  `A_4<=15/2+12/4=168/16<171/16`.
- For `s=13`, the two loop labels are `p,q` and `r=p+q` is a nonloop.  The proof correctly shows
  that `S` contains an additive line whose three class edges are not a class triangle.  A
  three-edge loopless multigraph which is not that triangle is bipartite; a crossing coloring and
  its global complement give a solution with odd head parity.  The resulting inconsistency event
  has at most four affine bit conditions, probability at least `1/16`, and forces `rho>=1`.
  Hence `E rho>=1/16` and `A_4<=171/16`.  The six-pair contradiction used to force the
  nontriangle line is valid, including parallel-edge and shared-vertex possibilities.
- For `s=14`, the unique loop frequency is `p`.  Exactly eight rank-three frequency subspaces omit
  `p`; every nonloop label belongs to exactly four.  For a fixed original global state, each local
  optimum is no larger than the violations made by a globally optimal row, so
  `sum_P rho_P<=4 rho`.  The inequality direction is correct.  Taking expectations over the same
  global bits and applying the local `5/32` bound gives `E rho>=5/16`, then
  `A_4<=171/16`.

The candidate's universal seven-edge certificate is complete.  It verifies the pointwise
minorant on all `3^7=2,187` signed vectors.  For ranks five, six, and seven it covers every
full-support subspace and obtains respectively `(count,min g-sum)=(2247,12),(120,30),(1,73)`.
For ranks at most four, the loopless restricted-growth encoding is a bijection on all oriented,
labeled endpoint equivalence relations and reaches exactly 65,766,991 leaves.  Endpoint order
retains orientation; distinct labels retain parallel edges; disconnected graphs and every vertex
state are present; local loops are excluded exactly because all seven local labels lie in `S`.
Every leaf not discharged by the support bound is evaluated over a representative of each global
complement pair.  The reported exact minima exceed `5/32`.

The freshly compiled unchanged source reproduced `result=PROVED` and the pinned output and log
byte-for-byte.  The replay output has SHA-256
`0235ce987bbbc72e67e1cc53d91649ee91e80110be396ad11303c8239ae0474f`; its run metadata records
closed stdin, a finite timeout, integer arithmetic in the checked source, return code zero, and no
timeout.

## Reconstruction argument

The reconstruction's different local proof is correct.

For a local seven-edge graph, its cut word is uniform on the binary cut space `D`; looplessness
gives full coordinate support.  If `d(p)` and `d(p+1)` are the two complementary decoding losses,
the Hamming triangle inequality and linearity of the simplex code give

\[
d(p)+d(p+\mathbf1)\ge
\delta(w)=\min_{q\in C}|\{a:w_a=1,q_a=0\}|.
\]

Thus `E d >= (1/2) E_D delta`.  The finite domain contains every subspace of `F_2^7`, once, by
its unique RREF basis: 29,212 total and 15,414 with full support.  Exactly 50 have average defect
below `3/8`.  For each exception, every ordered basis is generated by `GL(r,2)`.  A changed basis
is a reduced incidence basis of a connected loopless graph exactly when every coordinate column
has weight one or two; weight one joins the deleted root and weight two joins two nonroot vertices.
The scan retains edge labels and quotients only by all vertex permutations.

It finds 49 graphic exceptional spaces and the sole nongraphic RREF space `55,66,78`, with 4,368
valid ordered incidence bases and 70 canonical labeled undirected realizations.  Every one of the
`2^7` orientations, every vertex-sign state, and all eight Walsh rows is evaluated.  The exact
minimum expected loss is `3/16`, so

\[
\mathbb E\max_\xi\sum_a z_a(-1)^{a\cdot\xi}
\le\frac72-2\frac3{16}=\frac{25}{8}.
\]

Disconnected graphs are also covered: merging one root from each component preserves the cut
space and gives a connected reduced-incidence realization.  Conditional on relative vertex bits,
an independent whole-component sign complement reverses all coefficients in that component,
which is exactly a mixture of the complete orientation domain already checked.  Since every
orientation separately satisfies the bound, the disconnected expectation does too.  Isolated
vertices do not occur in the edge incidence and are irrelevant.

The freshly rerun generator reproduced the certificate byte-for-byte, SHA-256
`766f58a8afddfadd2a328b48f972ecb118ca5837732b028dc75fc70f7a9e228c`.  The independent checker
then regenerated the entire domain from that fresh certificate, returned `status=verified`, and
reproduced its pinned output byte-for-byte, SHA-256
`102a52916f0645860b1a1f195a969ce07703195b8425c6def194ff3c2a206e76`.

The reconstruction's global averaging also has the correct domain and direction.  Every linear
functional on a rank-three frequency subspace extends to a global dot-product functional, so its
local maximum includes exactly all eight rows.  The restrictions keep the original global class
vertices and bits; they delete absent incidences and never merge two classes.  All averaging
inequalities are pointwise in one global state, so overlap between restrictions creates no
independence assumption.

- For `s<=12`, `E M<=s/2<=6<51/8`.
- For `s=13`, among all fifteen rank-three subspaces, the two missing frequencies yield exactly
  three restrictions of size five, eight of size six, and four of size seven.  Each retained
  frequency has multiplicity seven.  Therefore
  `E M <= (3*(5/2)+8*3+4*(25/8))/7 = 44/7 <= 51/8`.
- For `s=14`, exactly eight rank-three subspaces omit the missing frequency and every retained
  frequency has multiplicity four.  Therefore
  `E M <= 8*(25/8)/4 = 25/4 < 51/8`.

Substitution in the exact incidence/Walsh identity gives `A_4<=171/16` in every case.  The
comparator-authored exact check exhausted all 2,187 signed local vectors, all 16,384 paired-defect
support/target cases, all 105 two-missing-frequency choices, and all fifteen one-missing-frequency
choices; it returned `status=verified`.  Its output has SHA-256
`42b45764d046cf6d6d8a60e2c7a3849a93f8ad26b4f7bc9ecaa2a0494ccdb99b`.

## Brief compliance, dependencies, conclusion, and scope

The reconstruction implements the accepted no-hint brief.  It proves the requested theorem from
the authorized statement/contract/brief inputs and its own exact computation artifacts.  Its
all-subspaces/graphic-exception local proof replaces the candidate's support-minorant/RGS proof,
and its `s=13` hyperplane average replaces the candidate's inconsistent-line event, but neither
change modifies a hypothesis, object, conclusion, or required mechanism.  Both are exact
centered-Walsh/restricted-simplex arguments over the original class bits.  There are no promoted
mathematical dependencies in either proof.

Both artifacts explicitly exclude `s=15`.  Consequently this PASS proves only the contracted
`s<=14` theorem; it does not prove the universal conjecture in `STATEMENT.md` and does not imply
the displayed bound on `V_2`.
