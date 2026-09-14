# Hostile audit: R-WALSH-SELECTED-ONE-001, version 2

Date: 2026-08-23  
Audit identity: `R-WALSH-SELECTED-ONE-001_v2_hostile_audit_v1`  
Checklist: revision AC-0039, authenticated SHA-256
`07187eaf4c5ff88ec41f3bd34873e28b7216b2c072ea229233b69615a04992a0`

## Version-bound verdict

**PASS.**  The authenticated version-2 proof and its authenticated constituent evidence archive
establish the exact contracted theorem:

> If an all-separated global relation on the thirty tokens has at least one three-plane restriction
> in the intrinsically defined 3,920-member catalog, then
> \(\mathbb E\rho_H\ge 9/16\), hence \(A_4(H)\le171/16\).

This verdict is deliberately narrower than the conjecture in `STATEMENT.md`.  It does **not** cover
same-class complementary pairs, all-separated relations with no catalog-plane restriction, every
set partition, the full finite conjecture, or the displayed bound on \(V_2\).  The candidate states
all of those limitations explicitly.  Nothing in this audit advances the root conjecture or the
infinite-game consequence.

The mathematical verdict is exact and not tolerance-based.  The only adverse implementation
observation is a nonfatal parser-hardening limitation described below: the independent outer
checker consumes the complete aggregate and certificate files but tests selected substrings rather
than enforcing a unique full schema.  The exact authenticated files themselves were separately
strict-parsed, hash-checked, freshly regenerated, and reproduced byte-for-byte, so this limitation
does not change the version-bound theorem verdict.

## Complete authorized-input manifest

The audit authenticated every commissioned input before reading it.  Sizes are byte sizes.

| Authorized input | Bytes | Required and observed SHA-256 |
|---|---:|---|
| `STATEMENT.md` | 3,721 | `003661cd7388c94f24d147cd5a99529a3ba0f87212bb331dec77c74d7678b5b7` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/CLAIM_CONTRACT_v2.md` | 8,405 | `204c995ab0846d23a963f394ea5bf810592f2fd1e651944b29f3fd4ad5b6e191` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/CANDIDATE_PROOF_v2.md` | 12,426 | `b156cc8c6f636d5317abab10b192195da3676d290ae6976d8824bd8e6a8dbb84` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/PROMOTED_DEPENDENCIES_v2.md` | 681 | `0f72a1249f4da61b46d29293a58ce52620463aaa9ad749c57344056e3d722d77` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/EVIDENCE_ARCHIVE_v2.tar` | 4,751,360 | `b7eb5521ddf3df2949d354c156a6f4234e886237d25d5d1e06e8c061d3971487` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/EVIDENCE_ARCHIVE_CONTENTS_v2.sha256` | 13,217 | `ac5785c6d2d17a306a012c579b84ca16bf65fa41f72df6060924875e14ea219c` |
| `CANDIDATES/R-WALSH-SELECTED-ONE-001-v2/PACKAGE_MANIFEST_v2.sha256` | 979 | `74ed347952f9fb8eef3d8a14657aeeee0902876b4efcb4983c4ac0ba48e29ec6` |
| `AUDIT_CHECKLIST.md` | 63,576 | `07187eaf4c5ff88ec41f3bd34873e28b7216b2c072ea229233b69615a04992a0` |

The evidence archive was extracted into the fresh support directory
`AUDITS/R-WALSH-SELECTED-ONE-001_v2_hostile_audit_v1_support`.  Its exact complete constituent
manifest is the authorized 109-line `EVIDENCE_ARCHIVE_CONTENTS_v2.sha256` above.  The tar member
list and manifest path list have empty set differences, both contain exactly 109 names, every tar
member is a regular file, and all 109 member digests verify.  No absolute path, parent traversal,
symlink, hard link, device, extra member, or missing member was present.

Authorization did not expand merely because a pathname appeared in a manifest.  Archive members
that were reconstruction/search briefs, prior audit/failed/proved views, or route transcripts were
authenticated as opaque bytes only and were not inspected.  No registry, other candidate, author
defense, leakage record, or shared ledger was consulted.  The archived older checklist member was
also not substituted for the commissioned AC-0039 checklist.

## Mathematical audit

### Endpoint polarity and score-loss identity

For one label, with tail bit \(t\), head bit \(h\), and \(p=a\cdot x\), the raw two-token score is

\[
             tp+h(1-p).
\]

It is the constant 1 exactly when \(t=h=1\), is zero when \(t=h=0\), and for \(t\ne h\) is
\({\bf1}\{p\ne h\}\).  Thus the candidate's head-bit polarity is correct.  Complementing all
global class bits preserves the active set and changes the active row sum from \(\ell\) to
\(d-\ell\).  Because the endpoint classes are distinct in the contracted domain, the two marginal
bits for each label are independent even when either is shared with other labels.  Therefore

\[
 \mathbb E q=15/4,\qquad \mathbb E d=15/2,\qquad
 A_4(H)=45/4-\mathbb E\rho_H.
\]

This derivation uses all thirty tokens and all sixteen rows, including \(x=0\).  As an adversarial
cross-check, the independent audit code exhaustively tested all \(2^{15}=32,768\) all-separated
two-class orientations and all four shared-class states (131,072 exact state cases), evaluating all
sixteen rows directly.  Every relation satisfied the state-summed identity.

The AC-190 opposite-polarity transport is also objectwise, not histogram-only.  For each relation
and class state \(\eta\), the opposite active summand \({\bf1}\{p=h_\eta\}\) equals the selected
summand \({\bf1}\{p\ne h_{\bar\eta}\}\); complementation is a bijection on the same global class
cube.  The same equality holds after restriction because restriction retains the surviving global
classes.  The independent catalog calculation obtained the same complete local numerator
histogram under both polarities as a corroborating check.

### Intrinsic catalog and symmetry coverage

An independently written constructor regenerated the catalog directly from the five templates,
the four mask-equation systems, all 128 masks, all 168 elements of \(GL(3,2)\), and first-occurrence
canonicalization.  The five sets were pairwise disjoint with ordered sizes

\[
                 1344,\ 672,\ 112,\ 448,\ 1344,
\]

and their union contained exactly 3,920 literal fourteen-endpoint relations.  Every member is
all-separated.  Exhaustive shared-class-bit and eight-row local evaluation gave

| Local classes \(r\) | Members | Exact loss numerator | Expected local loss |
|---:|---:|---:|---:|
| 4 | 2,016 | 3 | \(3/16\) |
| 5 | 560 | 6 | \(6/32=3/16\) |
| 6 | 1,344 | 12 | \(12/64=3/16\) |

The extra eight ambient rows are duplicates on a fixed three-plane.  Independently applying all
\(GL(3,2)\) label maps and all affine endpoint reversals split the catalog into five disjoint,
exhaustive fixed-plane orbits of sorted sizes
\(112,448,672,1344,1344\), with representative class counts \(4,4,5,5,6\).

Every three-plane in \(\mathbb F_2^4\) is the kernel of one nonzero normal.  The exact source and
fresh check build all 20,160 elements of \(GL(4,2)\); the fixed-normal stabilizer has 1,344
elements, and the standard orbit-stabilizer quotient is 15.  Linear transport, row translation,
and simultaneous reversal followed by global class-bit complementation all preserve expected
loss.  Hence an arbitrary eligible plane and literal catalog member is carried to one of the five
checked representatives.  Relations with several eligible planes may be covered more than once,
but none is omitted and no compatibility or independence between plane restrictions is assumed.

### Exact extension domain and bijection

For a representative with \(r\) local blocks, different local blocks cannot merge in a global
extension because re-restriction would then merge them.  They form a permanent \(K_r\).  The
sixteen off-plane tokens form eight ordered complementary pairs, and all-separatedness contributes
exactly eight disjoint \(K_2\) conflicts.  There is no further restriction: an off-plane token may
join any local block or any class used by other off-plane tokens subject only to these conflicts.
Thus the extension graph is literally

\[
                          K_r\sqcup8K_2.
\]

Its conflict-edge counts are 14, 14, 18, 18, and 23 for the five representatives.  A proper
unlabelled coloring is exactly a global equivalence relation extending the fixed local relation;
fixing the local block names and naming every later class at first off-plane occurrence gives a
unique inverse restricted-growth word.  This establishes the claimed bijection without class-label
multiplicity and preserves every shared class bit.

At a pair boundary with \(u\) used names, the zero-, one-, and two-new-name branches are disjoint
and exhaustive with counts \(u(u-1),2u,1\).  The audit independently recomputed the eight-pair
recurrence and, separately, inclusion-exclusion from
\((q)_r[q(q-1)]^8\).  They agree for every \(r=4,5,6\) and every feasible final class count.

### Pruning inequality, equality, and terminal coverage

For a prefix after \(p\) completed off-plane pairs, the source enumerates the actual shared
\(u\)-class cube, not independent per-edge bits.  Its ternary word records inactive, active with
head 0, or active with head 1 for each of all fifteen labels.  Every one of the
\(3^{15}=14,348,907\) words is evaluated on all sixteen rows, totaling 229,582,512 row cases.
Complement pairing fixes one existing class bit to zero and enumerates all \(2^u\) class states
exactly once.

Future edges are nonnegative at every fixed row.  Any class first introduced later is dormant in
the prefix, so summing its bit gives exactly the factor \(2^{C-u}\), even when future edges reuse
old classes or share new ones.  Consequently

\[
 \sum_{\text{terminal states}}\rho_H
 \ge 2^{C-u}L_u(p),
\]

and \(16L_u(p)\ge9\,2^u\) certifies every descendant.  The direction is correct, and equality is
safe.  No completion-signature premise or independence assumption is used.

The exact visited/safe depth census reproduced byte-for-byte is:

| Depth | Visited | Safe |
|---:|---:|---:|
| 0 | 5 | 0 |
| 1 | 147 | 0 |
| 2 | 5,347 | 18 |
| 3 | 235,803 | 8,225 |
| 4 | 12,115,186 | 6,351,273 |
| 5 | 368,678,869 | 362,657,786 |
| 6 | 344,985,849 | 344,081,015 |
| 7 | 46,334,006 | 46,157,678 |
| 8 | 8,663,856 | 8,663,856 |
| **Total** | **781,019,068** | **767,919,851** |

Exactly 3,948,255 safe nodes meet the threshold with equality.  Every unsafe nonterminal has all
proper restricted-growth children; every safe node charges its complete recurrence vector; every
depth-eight unsafe node would be written as a residual.  The strict per-skeleton parser verified
for all five roots and every \(C=4,\ldots,22\) that

\[
 \text{safe} + \text{unsafe} = F_8(r,C) = \text{accounted},
 \qquad \text{unsafe}=0.
\]

The five-root aggregate counts are exactly:

| \(C\) | Count | \(C\) | Count |
|---:|---:|---:|---:|
| 4 | 859,963,392 | 5 | 101,540,036,608 |
| 6 | 2,522,429,981,696 | 7 | 20,019,511,331,072 |
| 8 | 67,359,850,116,352 | 9 | 114,793,520,902,272 |
| 10 | 111,147,315,207,104 | 11 | 66,056,814,147,968 |
| 12 | 25,422,197,183,200 | 13 | 6,576,670,457,376 |
| 14 | 1,173,176,073,936 | 15 | 146,624,747,424 |
| 16 | 12,934,168,256 | 17 | 804,135,024 |
| 18 | 34,813,992 | 19 | 1,021,552 |
| 20 | 19,274 | 21 | 210 |
| 22 | 1 |  |  |

Every aggregate unsafe field is zero, the residual witness is exactly the two lines
`no_residual_terminal` and `complete=1`, and the independent output ends with the exact verdict
`INDEPENDENT_SELECTED_ONE_RECONCILED`.

## Fresh rebuilds, replays, and independent checks

The generated translation units were rebuilt with Apple clang 17.0.0, C++20, optimization, and
thread support.  The versioned filters each made exactly their required replacement; the generated
source digests were:

| Generated source | SHA-256 |
|---|---|
| uniform-edge-cover v3 (authenticated v2 source through authenticated v3 filter) | `7fcdfffb490f4f5baa98c1f924815e64f2ce7ec8162edf7d310f043038257a43` |
| independent-outer v2 (authenticated v1 source through authenticated v2 filter) | `90e8bcdc92ca4228bd44560f6c2c6ec0adccfac1a81e3c46f9ecf6ade8c3ae40` |

Fresh audit binary digests were `194d6393...662ead662` (uniform),
`3656944d...984335ae` (catalog), and `fe1d76b6...78b66f14` (outer).  Binary-byte identity was not
assumed across builds; output-byte identity was required.

- The catalog probe completed under its 300-second internal limit and reproduced its `.out`,
  `.cert`, and `.log` exactly.
- The 781,019,068-node decisive traversal completed in approximately 84 seconds under its
  900-second internal limit and reproduced its `.out`, `.cert`, `.log`, `.witness`, and
  `.per_skeleton.cert` exactly.
- The independent outer checker completed under its 600-second internal limit and reproduced its
  `.out`, `.cert`, and `.log` exactly.
- No work, memory, file, node, lookup, pattern, word, row, orbit-image, or parsed-line cap was hit.

Selected reproduced artifact hashes are:

| Artifact | SHA-256 |
|---|---|
| `wave19_catalog_probe_v1.out` | `2c14a5c55a827f872e4fb905624f9b26b82e53c91403af7745452ba3cfa99428` |
| `wave19_catalog_probe_v1.cert` | `04d60db300eca6282e1ee9700075dcd1303fb21b9ae9f3fe731b1774069a2958` |
| `wave19_uniform_edge_cover_v3.out` | `64e0687768926722a680730be412c6e5a77bc9e4a45e6009a3caa86ba980dfa6` |
| `wave19_uniform_edge_cover_v3.cert` | `112ce5302a223de33068496062c6f268e25fee8617111756c196f01c854138b4` |
| `wave19_uniform_edge_cover_v3.per_skeleton.cert` | `0449fda6ac865227a4390b1feec02b2e44a9e5af9ad149a0189fa0bee2769074` |
| `wave19_uniform_edge_cover_v3.witness` | `da715e2ac5a35a25fe98e0c2f7d7579f901b9fb576054986be18c2e2d87254ed` |
| `wave19_independent_outer_check_v2.out` | `e5cda75bcd208350d2b721e092161499f488a2ebe706aa2a70b68011e01f3697` |
| `wave19_independent_outer_check_v2.cert` | `d3d7afb0a918dc14ad35c87e643541a3ab33ab57c1685de81ffa41001c6e514a` |

The independently authored audit program is
`AUDITS/R-WALSH-SELECTED-ONE-001_v2_hostile_audit_v1_support/hostile_independent_checks.py`,
SHA-256 `eeadf1e1bb5e55161fc4ac625a2f70753b7a2a2ff87848b9bae5adaafabb6d25`.
It reconstructs the catalog and orbit union without consuming the recorded catalog output,
recomputes both local polarities, exhausts the two-class endpoint-identity test, independently
derives recurrence and chromatic counts, strictly parses every decisive record, and compares fresh
and archived bytes.  Its exact terminal result was `HOSTILE_INDEPENDENT_CHECKS_PASS`.

## Output parsing, EOF, and telemetry

The per-skeleton parser is strict: it verifies the five record schemas, every field count and
value, both terminal lines, and exact EOF.  Appending `TRAILING_GARBAGE=1` made it fail at source
exit path 19327 (shell status 127).  The residual witness is checked by exact whole-file equality.
The audit's separate strict parsers require one terminal newline, ASCII, no NUL/CR, exact line and
field counts, unique keys where applicable, the full \(C\)-range, exact terminal records, and no
suffix; both archive and replay pass.

The independent outer checker's `read_all` routine does consume the aggregate and certificate to
physical EOF, but later tests only required substrings.  Two negative mutations demonstrate the
distinction:

- appending `result=CONTRADICTORY_TRAILING_RECORD` to an otherwise exact aggregate returned zero;
- appending a later `unsafe_total=1` to an otherwise exact certificate returned zero.

Accordingly, the proof's broad operational sentence that every malformed record exits nonzero
should be read narrowly as applying to the records actually parsed, not as a unique-schema claim
for those two files.  This is not used to rescue corrupt evidence: the authorized archive hash,
109-member manifest, individual file hashes, strict audit parser, and fresh byte-identical replay
all bind the actual exact records.  It is therefore a hardening observation, not a counterexample
to the contracted theorem or a required-output mismatch.

The archived `pair_lookups` and `pattern_operations` values were observed but were not treated as
claim outputs, atomic-operation counts, replay obligations, or premises.  They are telemetry only,
exactly as version 2 declares.  All mathematical counts and bounds were checked independently of
those values.

## AC-001 through AC-191 disposition

The following checklist items were applicable in whole or by their general safeguard and were
tested explicitly:

| Items | Result and evidence |
|---|---|
| AC-001--004 | PASS: thirty tokens, sixteen rows including zero, exact class-bit identity, and every max/min/expectation direction were rederived and exhaustively spot-extended. |
| AC-006--009 | PASS: no local-compatibility inference, complete symmetry action, integer exactness, and a direct monotone finite certificate rather than a circular reformulation. |
| AC-012--015 | PASS: branch/equality cases are exhaustive; dependency set is empty; parser/encoding/pruning completeness was audited; the pinned PDF was not treated as an instruction or consulted. |
| AC-017 | PASS: `(a,0)` is tail, `(a,1)` is head, and the literal `p != head` truth table matches the affine columns. |
| AC-025 | PASS by applicable RGS safeguard: fixed local names plus first new off-plane occurrence give a bijection; tail/head order and exactly the eight complementary conflicts are retained. |
| AC-029 | PASS: endpoint relations, orientations, canonicalization, five disjoint template sets, literal union, class histogram, and exact loss were independently reconstructed.  No broader sharp classification is claimed. |
| AC-031--033 | PASS: global equality closure/restriction is preserved; extra catalog planes cause only safe overcoverage; every quotient action, orbit union, and score/loss invariance is proved and checked. |
| AC-034--035 | PASS: old/new class reuse and shared future bits are handled pointwise; equality pruning uses the proved descendant lower bound; no incomplete memo/dominance quotient occurs. |
| AC-058 | PASS: decisive runs completed within their sealed caps, all input and output bytes were authenticated, and no external process/status message was used mathematically. |
| AC-120--121 | PASS for the exact evidence: full archived and replay byte sequences were compared and strict serialization order was independently parsed.  The built-in substring-parser hardening limitation is recorded above rather than overstated. |
| AC-144 and AC-153 | PASS by applicable endpoint-identity safeguard: all thirty raw token contributions, agreeing-one term, active polarity, bit complement, constants, and all rows were independently recomputed.  Their route-specific `s<=14` and obstruction claims are not invoked. |
| AC-164 | PASS by applicable polarity safeguard: objectwise class-bit complementation, not paired-histogram coincidence, supplies the reversal identity. |
| AC-165 | PASS: all immutable commissioned files were authenticated before reading and no transient mismatch occurred. |
| AC-174 | PASS by applicable intrinsic-object safeguard: the catalog is defined and rebuilt from templates, mask equations, and group actions; no forbidden auxiliary set is a theorem object. |
| AC-188 | PASS: there is no promoted dependency, and every catalog minimum, histogram, orbit, count, and threshold fact used downstream is proved and recomputed inside this candidate package. |
| AC-190 | PASS: the exact global and restricted-plane complement bijections are shown above. |

AC-002 was tested as a scope gate: the root statement quantifies over every partition, whereas this
candidate intentionally proves only its contracted implication.  It passes only with that explicit
version-bound scope and cannot be cited as a universal result.

The remaining items are inapplicable because their antecedent object, route, theorem, file format,
or claimed consequence does not occur in this candidate.  The complete inapplicable set is:

`AC-005, AC-010--011, AC-016, AC-018--024, AC-026--028, AC-030, AC-036--057,
AC-059--119, AC-122--143, AC-145--152, AC-154--163, AC-166--173, AC-175--187,
AC-189, AC-191`.

In particular: there is no frequency-plane averaging coefficient (AC-005), no finite-to-infinite
claim (AC-010), no refutation (AC-011), no reconstruction-brief premise (AC-016), no
completion-signature or transformed-ancestor/set-only interface, no provisional preflight premise,
and no header-bearing threshold-frontier serialization.  Route-specific items were not silently
treated as proved; their antecedents were checked against the contract before being marked N/A.

## Circularity, dependencies, and final conclusion

The promoted-dependency set is literally empty.  The proof does not import a zero-sharp
classification, a Direct result, a transformed-ancestor interface, a provisional preflight fact,
or a derived fact merely because some earlier artifact is authenticated.  The catalog is an
intrinsic finite object; the group reduction is constructive; the extension domain is a direct
conflict-graph bijection; the pruning inequality is pointwise; and the remaining assertion is an
explicit finite exhaustive computation with independently reconciled counts.  No step assumes an
equivalent-strength global loss bound.

Therefore the version-2 contracted implication and its score consequence are verified.  By the
score-loss identity,

\[
             \mathbb E\rho_H\ge9/16
             \quad\Longrightarrow\quad
             A_4(H)\le45/4-9/16=171/16.
\]

The audit verdict remains **PASS for R-WALSH-SELECTED-ONE-001 version 2, and for no broader claim**.
