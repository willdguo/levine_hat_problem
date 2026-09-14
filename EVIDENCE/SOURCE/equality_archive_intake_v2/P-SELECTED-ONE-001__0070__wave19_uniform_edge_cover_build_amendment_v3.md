# R-WALSH wave 19 uniform edge-cover build amendment v3

The v2 compilation failed closed before producing a binary.  One declaration used a single
`const auto` declaration list for two `uint64_t` counters and two 23-entry `u128` arrays; C++
requires all declarators in that list to deduce the same type.  No run occurred and no v2
mathematical output exists.  The v2 source and build records remain unchanged.

The versioned filter `wave19_uniform_edge_cover_v3_filter.pl` requires exactly one byte-for-byte
match of the defective declaration and replaces it by four separate `const auto` declarations.
It dies unless exactly one replacement occurs.  The decisive v3 translation unit is defined
reproducibly as the authenticated v2 source passed through that named filter.  No expression,
type value, branch, bound, recurrence, output, or certificate statement changes.  The resource
analysis in `wave19_uniform_edge_cover_plan_v1.md` applies unchanged; build and run artifacts use
fresh v3 basenames, and the executable itself writes fresh v3 mathematical basenames after the
same mechanical filename substitution.

