# Exact comparison report: R-WALSH-SELECTED-ONE-001, version 2

## Verdict

**PASS**

The proof-blind reconstruction is mathematically correct, reproduces every
contractual finite output, and proves exactly the implication in
`CLAIM_CONTRACT_v2.md`.  It uses the same intrinsic catalog, fixed-plane
symmetry reduction, exact extension graph, restricted-growth prefix tree,
safe-prefix monotonicity inequality, and zero-unsafe exhaustion as the
candidate proof.  Its direct Gray/bitset evaluation of child losses is an
independent implementation of the same prefix loss, not a changed mechanism,
claim bypass, or additional dependency.

No hypothesis, quantified object, class-bit identity, restriction rule,
endpoint polarity, symmetry, finite domain, output, conclusion, dependency,
or nonclaim differs materially.  This reconstruction belongs to candidate
`R-WALSH-SELECTED-ONE-001` version 2; it should **not** be treated as a new
candidate.

## 1. Authentication and comparison boundary

The frozen comparison input manifest authenticated as

`348feab23a4411f69250323e6dcc06f22975bf1e47637f546e20ab48dbc8ea1b`

for
`AUDITS/R-WALSH-SELECTED-ONE-001_v2_comparison_input_manifest_v1.md`.
Every allowlisted input then matched the manifest exactly:

| Input | Authenticated SHA-256 |
|---|---|
| `STATEMENT.md` | `003661cd7388c94f24d147cd5a99529a3ba0f87212bb331dec77c74d7678b5b7` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/CLAIM_CONTRACT_v2.md` | `204c995ab0846d23a963f394ea5bf810592f2fd1e651944b29f3fd4ad5b6e191` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/PROMOTED_DEPENDENCIES_v2.md` | `0f72a1249f4da61b46d29293a58ce52620463aaa9ad749c57344056e3d722d77` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/CANDIDATE_PROOF_v2.md` | `b156cc8c6f636d5317abab10b192195da3676d290ae6976d8824bd8e6a8dbb84` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/EVIDENCE_ARCHIVE_v2.tar` | `b7eb5521ddf3df2949d354c156a6f4234e886237d25d5d1e06e8c061d3971487` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/EVIDENCE_ARCHIVE_CONTENTS_v2.sha256` | `ac5785c6d2d17a306a012c579b84ca16bf65fa41f72df6060924875e14ea219c` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/PACKAGE_MANIFEST_v2.sha256` | `74ed347952f9fb8eef3d8a14657aeeee0902876b4efcb4983c4ac0ba48e29ec6` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/PACKAGE_SEAL_v2.sha256` | `db3be5d4954f721f44e0ddec9c23c1a440dad99e31cd1f821e152447a13dda8e` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/PREAUDIT_RECONSTRUCTION_BRIEF_v3.md` | `f56f265830d2a332516029d9019419200d47b51beedea154bfbf4d0077d3a98a` |
| `AUDITS/R-WALSH-SELECTED-ONE-001_v2_brief-v3_reconstruction_v1.md` | `79d8ddb25633b51498842e9bfe8bdbfbeb3ca9c2c7d4a499540c70b9b0418bad` |
| `AUDITS/reconstruction-support/selected_one_v2_reconstruction.py` | `0426ffd85013e946dc6869631d0ae5665cc69f649d9a687fd2104c22570bcf8d` |
| `AUDITS/reconstruction-support/selected_one_v2_reconstruction.out` | `2de0c1acfbea5149daac1f46ad76f414a7c968c350175a69a1022abae9da1ec4` |
| `AUDITS/reconstruction-support/selected_one_v2_traversal.cpp` | `c444983f2cd8ee7fef6b6354fab9b39287eace40c112be47a591d689a16c1e2e` |
| `AUDITS/reconstruction-support/selected_one_v2_traversal` | `718269983b355e13d7ef3168232c2fe515f860b91518774389553fd4d64cb2de` |
| `AUDITS/reconstruction-support/selected_one_v2_traversal.out` | `2fd8c4fc984abf453e900e1a6397718c47fe88cd19940b12dfefebf39386449f` |

The contract embedded in accepted brief v3, lines 15--199, is byte-for-byte
identical to the separately supplied contract.  Brief v3 supplies no
reconstruction hint.  The reconstruction record's four declared input hashes
match the corresponding authenticated files, and both support programs are
self-contained: neither reads candidate evidence or another mathematical
input at run time.

Inspection was confined to the frozen manifest, its listed files, and the
non-forbidden evidence-archive constituents named below.  No hostile or
leakage audit, route-transcript content, campaign ledger other than
`STATEMENT.md`, prior candidate version, or author commentary was inspected.

## 2. Exact claim map

| Contract dimension | Candidate proof | Proof-blind reconstruction | Comparison |
|---|---|---|---|
| Global universe | $V=\mathbb F_2^4$, thirty tokens $(a,b)$ with $a\ne0$ | Same universe and coordinates, with a selected plane put at labels $1,\ldots,7$ and its complement at $8,\ldots,15$ | Exact |
| Relation and class bits | Equivalence relation with $C$ nonempty global classes; one independent uniform bit per global class | Same; assignments are over the actual $u$ or $C$ equivalence classes, never per-token surrogate bits | Exact |
| Domain hypothesis | Every complementary endpoint pair is in distinct classes | Enforced in the catalog and by every $K_2$ off-plane conflict | Exact |
| Endpoint convention and polarity | $(a,0)$ is tail $t_a$, $(a,1)$ is head $h_a$; active loss is $\mathbf1\{t_a\ne h_a\}\mathbf1\{a\cdot x\ne h_a\}$ | Uses the same tail/head placement; its code evaluates the equivalent active form $\mathbf1\{t=a\cdot x,\ h=1-a\cdot x\}$ | Exact |
| Row domain | Minimum and maximum range over all sixteen $x\in V$, including $x=0$ | Prefix traversal evaluates all sixteen rows; local catalog evaluation uses the eight intrinsic rows of $\mathbb F_2^3$, whose ambient duplication is immaterial | Exact |
| Restriction identity | Intersect global classes with plane tokens and delete empty intersections; surviving classes neither split nor merge | Plane blocks are permanent distinct initial classes; off-plane tokens may join them, and dormant global classes are counted only when they first appear | Exact |
| Shared classes | Plane and off-plane tokens, and many labels, may share a global class | The RGS tree permits every such identification except the explicit conflicts; the proof never factors plane and complement bits | Exact |
| Catalog object | Literal union obtained from $T_0,\ldots,T_4$, the exact mask parity rules, all 168 elements of $GL(3,2)$, and first-occurrence canonicalization | Reconstructs those templates, all 128 masks per template before filtering, exactly the stated parity rules, all 168 label maps, and literal RGS canonicalization | Exact |
| Catalog facts | Five disjoint pieces of sizes $1344,672,112,448,1344$; union size 3920; all-separated; normalized loss $3/16$ | Recomputes every literal member and every local state and obtains exactly those facts | Exact |
| Plane quantifier | There exists at least one eligible three-plane; the proof selects any one and requires neither uniqueness nor compatibility | Starts from an arbitrary eligible $P$, selects it, transports it, and explicitly permits additional eligible planes | Exact |
| Plane transport and orbits | Linear transport to a fixed plane; five loss-preserving fixed-plane orbits with sorted sizes $112,448,672,1344,1344$ | Reconstructs the same five orbits under label linear maps, row-translation endpoint reversals, and simultaneous reversal | Exact |
| Extension constraints | Exactly $K_r\sqcup8K_2$ for $r=4,4,5,5,6$ | Derives exactly the same graph: a clique on local blocks and one conflict for each of eight off-plane pairs, with no other forbidden identification | Exact |
| Completion encoding | Proper RGS extensions of eight ordered pairs; child multiplicities $u(u-1),2u,1$ | Generates the identical children token-by-token and proves the identical completion recurrence | Exact |
| Prefix loss | $L_u(p)=\sum_{\eta\in\mathbb F_2^u}\min_x c_p(x,\eta)$ | Same definition with the same completed edges, global-class sharing, and sixteen-row minimum | Exact |
| Safe predicate | $16L_u(p)\ge9\,2^u$, with equality safe | Same weak integer inequality and separate equality count | Exact |
| Visited tree | Five roots; safe prefixes stop; unsafe prefixes before depth eight have every proper child; unsafe depth-eight prefixes are residual | Implements exactly this recursive set; completion DP is used only to count descendants already certified by a safe prefix | Exact |
| Loss conclusion | Every terminal descendant of a safe prefix has average loss at least $9/16$; zero unsafe residual covers all extensions | Proves the same monotonicity and partitions all leaves into safe-prefix descendant sets plus unsafe depth-eight leaves, the latter empty | Exact |
| Score conclusion | $A_4(H)=45/4-\mathbb E\rho_H$, hence $A_4(H)\le171/16$ | Derives the same identity and implication with the same polarity and averaging domain | Exact |
| Dependencies | No promoted mathematical dependency | Uses none; its two recurrence lemmas are proved internally from definitions | Exact |
| Scope and nonclaims | Only the catalog-plane/all-separated implication; no universal conjecture, $V_2$ bound, zero-sharp classification, same-class-pair domain, or no-catalog-plane domain | Repeats and respects all exclusions | Exact |

## 3. Mathematical correctness checks

### 3.1 Score/loss identity and polarity

For one frequency, the score contribution is

\[
t_a(a\cdot x)+h_a(1-a\cdot x).
\]

It is the constant $t_a$ when $t_a=h_a$, and the contracted active-loss
indicator when $t_a\ne h_a$.  Candidate equation (3) writes the global-bit
complement relation as a maximum equal to $D-\rho$.  Reconstruction equation
(16) writes the equivalent relation

\[
\min_x q_H(1-\eta,x)=D(\eta)-\max_x q_H(\eta,x).
\]

The two forms are the same identity with the complemented state placed on the
opposite side.  Complementation is a bijection.  All-separatedness makes the
two endpoints of each fixed label distinct fair class bits, even when those
classes are shared with other labels, so

\[
\mathbb E Z=15/4,\qquad \mathbb E D=15/2.
\]

Thus the reconstruction correctly obtains

\[
A_4(H)=15/4+15/2-\mathbb E\rho_H=45/4-\mathbb E\rho_H.
\]

There is no maximum/minimum reversal or head/tail sign error.

### 3.2 Catalog, symmetry, and arbitrary-plane coverage

The Python checker constructs the catalog from the contract rather than from
an imported list.  Its integer encoding uses $1,2,4$ as a basis and XOR as
addition, so the 168 generated maps are exactly $GL(3,2)$.  Reversal bit
$2^{a-1}$, all four parity systems, label transport, and first-occurrence
class canonicalization agree literally with the contract.

For fixed-plane orbiting it applies

\[
(a,b)\mapsto(g(a),b+g(a)\cdot t+s).
\]

Every $g\in GL(3,2)$ extends to an automorphism of $V$; the functional
$g(a)\cdot t$ extends to $V$ and is absorbed by a row translation; and
$s=1$ is absorbed by complementing every global class bit.  These are
bijections on labels, rows, class assignments, and full extensions.  They
preserve arbitrary class sharing and permute the eight off-plane labels.
Consequently reduction of any eligible plane member to one of the five roots
does not narrow the global extension domain.

### 3.3 Safe-prefix lemma

For a completion with $C$ global classes, future edge terms are
nonnegative at each fixed row.  Hence its full row minimum is at least the
prefix row minimum for each full assignment.  Exactly $C-u$ global classes
are absent from the prefix, so every prefix assignment has $2^{C-u}$ full
class-bit extensions.  This yields

\[
\sum_{\mathbb F_2^C}\rho_H\ge2^{C-u}L_u(p).
\]

No independence of plane and off-plane bits is asserted or needed.  Dividing
by $2^C$ proves that the weak threshold, including equality, certifies every
descendant uniformly in its eventual class count.

### 3.4 Exact child-loss recurrence

The reconstruction's second lemma is correct.  For a next label $a$, let
$m_s$ be the current minimum restricted to $a\cdot x=s$.  Adding the
active indicator of one halfspace raises an integer row minimum by one exactly
when $m_s<m_{1-s}$; a tie raises it by zero.  The four tail/head placement
types therefore have exact loss sums

\[
L+N_{cd},\quad 2L+N^T_c,\quad 2L+N^H_d,\quad 4L+N_*.
\]

The C++ implementation's bit predicates match these polarities:

- $Q_0\land(\eta_c,\eta_d)=(0,1)$ and
  $Q_1\land(\eta_c,\eta_d)=(1,0)$ for two old classes;
- $Q_s\land\eta_c=s$ for an old tail and new head;
- $Q_s\land\eta_d=1-s$ for a new tail and old head; and
- one increasing new-bit orientation for each assignment in $Q_0\cup Q_1$
  when both classes are new.

Its Gray update removes each incident edge's old contribution before flipping
a class bit and adds the new contribution afterward.  The stored pattern
`parity(a & x) == tail_bit` is exactly the active loss indicator because an
active edge has a head bit equal to one minus its tail bit.  Every expanded
unsafe child is directly re-evaluated and required to equal the recurrence
value.  Integer ranges fit
the declared byte and unsigned 64-bit types, and every safety comparison is
integer exact.

### 3.5 Exhaustion

A proper partition of $K_r\sqcup8K_2$ is equivalent to one RGS completion.
For an ordered pair, the zero-, one-, and two-new-class cases have respectively
$u(u-1)$, $2u$, and $1$ choices, so generation is disjoint and exhaustive.
Distinct safe prefixes have disjoint descendant sets.  Induction on remaining
pairs proves that safe descendant sets plus unsafe depth-eight leaves partition
all extensions.  The independently computed all-leaf recurrence totals equal
the traversal's accounted totals for every final $C$, and the unsafe vector
is zero.  Thus pruning does not omit an uncertified completion.

## 4. Exact output reconciliation

The candidate archive's decisive catalog, traversal, residual, and independent
outer records were read directly from the authenticated archive.  Their member
hashes match `EVIDENCE_ARCHIVE_CONTENTS_v2.sha256`, including:

- catalog output/certificate:
  `2c14a5c55a827f872e4fb905624f9b26b82e53c91403af7745452ba3cfa99428`,
  `04d60db300eca6282e1ee9700075dcd1303fb21b9ae9f3fe731b1774069a2958`;
- decisive output/certificate/witness/per-skeleton certificate:
  `64e0687768926722a680730be412c6e5a77bc9e4a45e6009a3caa86ba980dfa6`,
  `112ce5302a223de33068496062c6f268e25fee8617111756c196f01c854138b4`,
  `da715e2ac5a35a25fe98e0c2f7d7579f901b9fb576054986be18c2e2d87254ed`,
  `0449fda6ac865227a4390b1feec02b2e44a9e5af9ad149a0189fa0bee2769074`;
- independent outer output/certificate:
  `e5cda75bcd208350d2b721e092161499f488a2ebe706aa2a70b68011e01f3697`,
  `d3d7afb0a918dc14ad35c87e643541a3ab33ab57c1685de81ffa41001c6e514a`.

The candidate and reconstruction agree on the complete contractual interface:

| Output | Exact reconciled value |
|---|---|
| Catalog piece sizes | $1344,672,112,448,1344$ |
| Catalog size | $3920$ |
| Local class histogram | $r=4:2016,\ r=5:560,\ r=6:1344$ |
| Unnormalized local loss | $r=4:3,\ r=5:6,\ r=6:12$ |
| Sorted orbit sizes | $112,448,672,1344,1344$ |
| Orbit class counts | $4,4,5,5,6$ |
| Conflict graphs | $K_r\sqcup8K_2$ for those five $r$ values |
| Visited prefixes | $781,019,068$ |
| Safe prefixes | $767,919,851$ |
| Exact-threshold safe prefixes | $3,948,255$ |
| Unsafe total for every $C=4,\ldots,22$ | $0$ |
| Residual | `no_residual_terminal` |
| Independent verdict | `INDEPENDENT_SELECTED_ONE_RECONCILED` |

The exact accounted totals are:

| $C$ | Total | $C$ | Total |
|---:|---:|---:|---:|
| 4 | 859963392 | 5 | 101540036608 |
| 6 | 2522429981696 | 7 | 20019511331072 |
| 8 | 67359850116352 | 9 | 114793520902272 |
| 10 | 111147315207104 | 11 | 66056814147968 |
| 12 | 25422197183200 | 13 | 6576670457376 |
| 14 | 1173176073936 | 15 | 146624747424 |
| 16 | 12934168256 | 17 | 804135024 |
| 18 | 34813992 | 19 | 1021552 |
| 20 | 19274 | 21 | 210 |
| 22 | 1 |  |  |

The feasible domain is exactly $4\le C\le22$: a selected root has
$r\in\{4,5,6\}$, and sixteen off-plane tokens can introduce at most sixteen
new classes.  The reconstruction imposes no additional identification bound.

The archived `pair_lookups` and `pattern_operations` values are correctly
omitted from reconstruction obligations.  They are noncontractual telemetry,
and the reconstruction does not silently replace them with another asserted
work-count convention.  No completion-signature DP premise is introduced.

## 5. Fresh rebuild

The two authenticated reconstruction sources were rerun in fresh temporary
support space.  The Python run reconstructed all literal catalog members,
local losses, five orbits, roots, and all-completion totals and terminated with
`PYTHON_EXACT_CHECKS_PASSED`.

The C++ source was freshly compiled with the recorded optimization and language
settings and run to depth eight.  It exited successfully and reproduced:

```text
visited 781019068
safe 767919851
exact_threshold_safe 3948255
unsafe_totals 4:0 ... 22:0
residual no_residual_terminal
verdict INDEPENDENT_SELECTED_ONE_RECONCILED
```

Its full accounted vector matched the table above.  Runtime values were ignored
as informational and noncontractual.

## 6. Final conclusion and scope

For every all-separated global relation $H$, if at least one three-plane
restriction is a literal member of the transported 3,920-member catalog, the
reconstruction proves

\[
\mathbb E\rho_H\ge9/16
\quad\text{and hence}\quad
A_4(H)\le171/16.
\]

It does not claim the universal finite conjecture, a bound on $V_2$, coverage
of same-class complementary pairs, coverage of all-separated relations with no
catalog plane, exhaustion of another definition of local sharpness, a
zero-sharp candidate count, or any retracted/transformed-ancestor interface.
It neither assumes uniqueness of the selected plane nor independence among
classes meeting different geometric regions.

Accordingly, the exact comparison verdict bound to all hashes in Section 1 is
**PASS**.
