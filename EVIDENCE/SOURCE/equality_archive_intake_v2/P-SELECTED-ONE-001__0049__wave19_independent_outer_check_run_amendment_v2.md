# R-WALSH wave 19 independent outer-check run amendment v2

The v1 checker ran through its mathematical reconstruction and failed closed on exit code 19308
(reported modulo 256 as 108) when its whole-file helper tested `eofbit` after constructing a string
from `istreambuf_iterator`s.  Reaching the iterator end sentinel already consumes the file to EOF,
but that iterator operation is not required to set `eofbit`; only `badbit` signals an I/O failure
for this use.  No v1 outer-check output/certificate was completed.  All v1 source, binary, build,
and run records are retained unchanged.

The named v2 filter requires exactly one replacement of `if (!in.eof())` by `if (in.bad())` and
changes all outer-check v1 output basenames to v2.  It dies on any unexpected replacement count.
No mathematical reconstruction, formula, expected value, cap, or decisive-input test changes.
The resource plan `wave19_independent_outer_check_plan_v1.md` applies unchanged.

