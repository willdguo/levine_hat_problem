# R-ZEROSHARP-COMP independent reconciliation repair plan v4

This plan is preregistered after, and preserves without alteration, the failed
`RECONCILIATION-V3` artifacts.  Version 3 failed because it compared comma-separated decimal
canonical words as strings; labels `10` and above do not respect the numeric lexicographic order
used by the C++ census.  No v3 source, output, certificate, or log will be overwritten.

## Exact inputs

- `ROUTES/R-ZEROSHARP-COMP/kill_runtime_plan_v3.md` and
  `kill_runtime_plan_v3_amendment1.md`;
- `EVIDENCE/R-ZEROSHARP-COMP/kill_union_census_v3.cpp`, its compiled binary, compile log, census
  log, census output, census certificate, and augmented-additions artifact;
- the authenticated interface
  `EVIDENCE/R-DIRECT-CERT/direct_wave4_s15_g7_core_interface_v5.txt` at SHA-256
  `78b28d2798f47b0dbec2c5a06a4f04772a41b5b4ce28b2c77b7d4c286b66fc5c`.

The checker must reject a changed source, binary, interface, census output, census certificate, or
additions file by comparing their live hashes with the v3 compile/census logs.  It uses no network,
directory enumeration, shared ledger, candidate, audit, PDF, or transcript input.

## Named source and outputs

- Source to be authored: `EVIDENCE/R-ZEROSHARP-COMP/kill_reconcile_v4.py`.
- Outputs: `kill_reconciliation_v4.out`, `kill_reconciliation_v4.cert`, and
  `kill_reconciliation_v4.log` in the same evidence directory.
- Standard input: `/dev/null`.
- Internal timeout: 180 seconds; outer timeout: 210 seconds; expected runtime below 45 seconds and
  RSS below 1 GiB.

## Independent checks

Using fresh Python logic rather than importing or executing the C++ source, the checker will:

1. parse additions words as fourteen-integer tuples, require numeric lexicographic increase, exact
   restricted-growth/separation conventions, reduced dyadic loss tokens, exact record/orbit sums,
   and exact agreement with the census counts;
2. independently recompute the paired-RGS recurrence and its class histogram, obtaining exactly
   65,766,991 relations and matching every certificate class count;
3. independently generate all 168 linear automorphisms of `F_2^3`, all eight endpoint-switch
   translations, and the five sharp templates with their stated orientation parity constraints;
   require template sizes `1344,672,112,448,1344`, disjoint total size 3,920, eight effective-G7
   orbits, and exact sharp-orbit agreement with the five `3/16` canonical interface records plus
   three omitted orbits totaling 784 relations;
4. independently reconstruct the literal and opposite-polarity endpoint loss tables, check their
   complement identity on all 16,384 masks, and compute both-polarity exact expectations for all
   3,920 sharp relations and the lexicographically smallest exception; require sharp loss `3/16`
   and the reported exception loss;
5. strictly parse the complete 2-by-2-by-3 census, threshold buckets, low-loss totals, exception
   totals, interface/sharp overlap, safe-zero-sharp and augmented-union arithmetic, and the C++
   certificate terminal validation marker.

Any mismatch, malformed field, timeout, nonregular/symlink input, or uncaught exception is a
fail-closed result.  Passing v4 repairs only the reconciliation process.  It does not validate the
mathematical use of the augmented frontier or advance any universal candidate status.
