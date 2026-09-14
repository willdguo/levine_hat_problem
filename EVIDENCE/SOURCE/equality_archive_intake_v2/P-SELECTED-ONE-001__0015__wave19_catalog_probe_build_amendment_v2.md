# R-WALSH wave 19 catalog probe build amendment v2

The v1 compilation failed closed before producing a binary because four histogram accumulators
were declared as `std::map<int,int>`, while the authenticated formatting helper accepts
`std::map<int,std::uint64_t>`.  No mathematical computation ran and no `.out`, `.log`, or `.cert`
was produced.  The v1 source and its build records are retained unchanged.

The v2 source is a wrapper around the unchanged v1 source.  Before including it, v2 supplies the
same deterministic formatter for the exact `std::map<int,int>` type and renames the v1 entry
point.  It changes no catalog, group action, skeleton, loss, bound, or output statement.

The domain and resource analysis in `wave19_catalog_probe_plan_v1.md` applies unchanged.  The v2
compile and run use new binary/build basenames; the mathematical outputs retain their originally
declared v1 basenames because no earlier executable existed and those outputs are confirmed absent.

