# R-ZEROSHARP-COMP repaired-route kill-check computation plan v3

This plan is preregistered before any v3 checker source is authored or executed. It is
version-bound to `kill_input_manifest_v3.md` at SHA-256
`91ab4f44aa970464f49d6fbc0b2f715d8b878e87f93e0186eda9187b2e111586` and preserves the exact
v1 source-closure failure and v2 immutable-interface coverage-semantics failure.

## AUTH-CLOSURE-V3

- Named source to be authored: `EVIDENCE/R-ZEROSHARP-COMP/kill_check_v3.py`.
- Inputs: only the v3 manifest; its explicit files; `kill_package_v2.out`; the exact v2 artifacts
  named and hashed there; the v2 manifest and its explicit files; the exact Direct, Walsh, and v1
  inventories/packages recursively named there; every file named and hashed by those inventories;
  and new v3 route-local artifacts declared by this plan.
- Tasks: verify the v3 manifest digest, every explicit digest, every v2-package artifact digest,
  and all recursive v2/v1/Direct/Walsh inventory digests; reject missing, malformed,
  duplicate-conflicting, escaping, or unhashed paths; check quoted local C/C++ include closure.
- Runtime analysis: linear in the authenticated path count and total bytes. Expected below 30
  seconds and 1 GiB RSS.
- Internal timeout: 180 seconds. Outer timeout: 210 seconds. Standard input: `/dev/null`.
- Outputs: `kill_auth_closure_v3.log`, `kill_auth_closure_v3.out`, and
  `kill_auth_closure_v3.cert` under `EVIDENCE/R-ZEROSHARP-COMP/`.
- Fail closed on every mismatch, malformed inventory, source-closure escape, timeout, or uncaught
  exception.

## COMPLETE-UNION-CENSUS-V3

- Named fresh source to be authored:
  `EVIDENCE/R-ZEROSHARP-COMP/kill_union_census_v3.cpp`, compiled with
  `clang++ -std=c++20 -O3 -Wall -Wextra -pedantic` into
  `EVIDENCE/R-ZEROSHARP-COMP/kill_union_census_v3`.
- Authenticated runtime input:
  `EVIDENCE/R-DIRECT-CERT/direct_wave4_s15_g7_core_interface_v5.txt` at SHA-256
  `78b28d2798f47b0dbec2c5a06a4f04772a41b5b4ce28b2c77b7d4c286b66fc5c`.
  Source conventions are cross-checked against the authenticated Direct v4 source/frozen note and
  Walsh seven-sharp source already admitted by the recursive manifest.
- Domain and enumeration: all separated length-14 restricted-growth strings beginning with the
  forced first pair `(0,1)`. A precomputed exact descendant recurrence
  `D(r,k)=k(k-1)D(r-1,k)+2kD(r-1,k+1)+D(r-1,k+2)`, `D(0,k)=1`, supplies a
  lexicographic rank bijection. The run must reconcile the complete count 65,766,991, every rank,
  endpoint separation, RGS canonical naming, and the active-class histogram.
- Interface reconstruction: independently construct the 1,344 effective G7 token permutations,
  expand every one of the 44,928 strict interface records, deduplicate within each orbit, reject
  overlap between canonical records, rank every image into a 65,766,991-bit membership map, and
  require exact union size 56,656,567 and all recorded orbit/stabilizer fields.
- Sharp reconstruction: independently reconstruct the five authenticated templates under all
  admissible orientations and 168 `GL(3,2)` maps, require template image sizes
  `1344,672,112,448,1344`, total set size 3,920, and mark exact relation membership without
  orbit-size weighting. Decompose the catalog under effective G7 and reconcile the eight v2
  orbits while preserving all 784 v2 omissions.
- Loss: precompute the exact loss on all 16,384 endpoint masks twice, once with the literal
  correct-polarity kernel (`b=0` endpoint request) and once with the paired cut-disagreement
  kernel, and require equality mask by mask. For every relation outside the interface/sharp union,
  compute its exact expectation either by Gray-code class assignments or by an independently
  derived integer Walsh-dual subspace sum, choosing the smaller of `2^(k-1)` and `2^(14-k)` terms.
  Cross-check both expectation routes on all sharp relations, all discovered exception orbit
  representatives, and a fixed deterministic rank grid. Use signed 64-bit Fourier sums and
  unsigned 128-bit threshold comparisons; equality `16 L = 9*2^k` is a separate bucket.
- Required result: the exact 2-by-2-by-3 census indexed by interface membership, sharp membership,
  and loss `<`, `=`, or `>` `9/16`; the lexicographically smallest omitted nonsharp strict witness,
  if any; its exact loss under both endpoint polarities; and the exact exception relation/orbit
  census.
- Decisive augmented-interface test: if exceptions exist, expand their lexicographically canonical
  effective-G7 orbit representatives into a disjoint exception bitset, verify orbit closure and
  loss invariance, emit `kill_augmented_additions_v3.txt`, and rescan the complete domain to prove
  that no nonsharp strict relation remains outside the inherited interface plus those additions.
  If none exist, emit the same file with a zero-addition certificate.
- Runtime analysis: 60,383,232 raw interface transforms; at most 65,766,991 complete relations;
  at most 9,110,424 outside-interface relations needing loss classification before sharp removal;
  at most 64 table/Fourier terms per classified relation; at most 1344 transforms per exception
  orbit. Expected below 20 minutes, 2 GiB RSS, and 1.5 billion primitive table operations.
- Internal timeout: 1,800 seconds. Outer timeout: 1,860 seconds. Standard input: `/dev/null`.
- Outputs: `kill_union_compile_v3.log`, `kill_union_compile_v3.out`,
  `kill_union_census_v3.log`, `kill_union_census_v3.out`, `kill_union_census_v3.cert`, and
  `kill_augmented_additions_v3.txt`.
- Fail closed on an arithmetic/rank/recurrence/hash/schema/group/catalog/orbit/duplicate/loss
  mismatch, resource limit, timeout, or artifact write failure. A nonempty exception set is a
  successful adversarial finding, not a process failure.

## RECONCILIATION-V3

- Same named Python source, run in a separately selected mode after the exhaustive C++ result.
- Inputs: only authenticated inputs and new v3 artifacts named above.
- Tasks: strictly parse and hash the census artifacts, independently recompute recurrence totals,
  reconstruct the five sharp templates and the smallest reported witness loss under both endpoint
  polarities, check the 2-by-2-by-3 census sum, union arithmetic, augmented-frontier arithmetic,
  preserved v1/v2 failure statements, and source/binary identity.
- Runtime analysis: constant-size structural work plus at most 3,920 catalog relations times their
  class states; expected below 60 seconds and 1 GiB RSS.
- Internal timeout: 180 seconds. Outer timeout: 210 seconds. Standard input: `/dev/null`.
- Outputs: `kill_reconciliation_v3.log`, `kill_reconciliation_v3.out`, and
  `kill_reconciliation_v3.cert`.
- Fail closed on any mismatch.

## PACKAGE-V3

- Named source to be authored: `EVIDENCE/R-ZEROSHARP-COMP/kill_package_v3.py`.
- Inputs: only a fixed source-declared list of new v3 R-ZEROSHARP-COMP artifacts.
- Task: reject missing, duplicate, escaping, or nonregular targets; hash the exact list; emit
  `kill_package_v3.out`, `kill_package_v3.log`, and `kill_package_v3.cert` without directory
  enumeration.
- Runtime is linear in fixed artifact bytes, expected below 30 seconds and 256 MiB RSS.
- Internal timeout: 60 seconds. Outer timeout: 90 seconds. Standard input: `/dev/null`.

No shared ledger, candidate/audit collection, other unlisted route, PDF, transcript/conversation,
network source, or live work is authorized. This cross-pollinated repaired check earns no
independent-wave credit.
