# R-WALSH wave 19 catalog probe build amendment v3

The v2 wrapper also failed closed before producing a binary.  Its added overload made historical
initializer-list calls ambiguous, and a nested dependency intentionally undefines the generic
`main` macro, so the wrapper could not rename the v1 entry point.  No mathematical computation
ran.  The v1 and v2 sources and both build records remain unchanged.

The v3 source is a self-contained corrected transcription of the v1 probe body.  Its sole semantic
change from v1 is to give the four histogram maps the `std::uint64_t` value type required by the
authenticated formatter.  It retains the same authenticated dependency, catalog/group domain,
integer loss calculation, invariants, and output contract.  The resource analysis in
`wave19_catalog_probe_plan_v1.md` applies unchanged.

