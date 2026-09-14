# R-WALSH wave 19 sealing plan, version 1

This plan was fixed before the sealing computations.

1. Recheck every `SHA256  path` record in the authenticated wave-18 recursive
   inventory.  Reject absolute paths, parent traversal, duplicate path records,
   malformed records, a record count other than 28,568, or any digest mismatch.
2. Hash an explicit allowlist of the wave-19 controlling inputs, source files,
   failed-closed build/run records, decisive outputs, independent-check outputs,
   and the mathematical deliverable.  Directory discovery is forbidden.
3. Bind the deliverable, evidence manifest, recursive recheck, scripts, and logs
   in a small final-hashes file.  The final-hashes file does not hash itself.

All computations are read-only except for the new versioned wave-19 evidence
and route files named by this plan.  No shared ledger is edited.
