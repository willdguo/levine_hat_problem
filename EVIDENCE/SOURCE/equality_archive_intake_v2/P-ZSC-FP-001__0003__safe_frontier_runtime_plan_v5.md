# R-ZEROSHARP-COMP canonical safe-frontier emission plan v5

This plan is preregistered after the v3 exhaustive census and independent v4 reconciliation.  It
creates the immutable canonical input for the terminal eight-pair traversal; it does not perform
that traversal.

## Exact operation

Named source `EVIDENCE/R-ZEROSHARP-COMP/emit_safe_frontier_v5.py` will authenticate:

- the interface at SHA-256
  `78b28d2798f47b0dbec2c5a06a4f04772a41b5b4ce28b2c77b7d4c286b66fc5c`;
- the augmented additions at SHA-256
  `5dd950890a167696291fce4ddf521250ed416abbe6e42b365565e2822f3f5025`;
- reconciliation-v4 output at SHA-256
  `c234c7cc46d2b830aee455204a5866543acaa98af8094875b65a78f9839c8476`.

It will strictly parse numeric fourteen-token RGS records; remove exactly the five interface
records of loss `3/16` already identified as sharp effective-G7 orbits; combine the remaining
44,923 interface representatives with the 8,263 nonsharp addition representatives; reject any
duplicate; sort by numeric tuple; and emit every record with classes, exact loss, and orbit size.
It must require 53,186 representatives and relation-size sum 65,615,083.

## Runtime and outputs

- Output: `EVIDENCE/R-ZEROSHARP-COMP/safe_zero_sharp_frontier_v5.txt`.
- Log/certificate: `safe_zero_sharp_frontier_v5.log` and
  `safe_zero_sharp_frontier_v5.cert`.
- Standard input `/dev/null`, no network, internal timeout 60 seconds, outer timeout 90 seconds,
  expected runtime below 10 seconds and RSS below 256 MiB.

The source fails closed on every hash, schema, order, RGS, separation, reduced-dyadic, duplicate,
count, relation-sum, write, timeout, or path-identity mismatch.  The emitted list is a finite
artifact at candidate status until the exact classification receives the full verification
cadence.
