# R-WALSH wave 19 uniform edge-cover run amendment v2

The v1 executable failed closed at its first off-plane edge state with exit code 19111 (reported
modulo 256 as 167).  The source had asserted that the ternary edge digit could not be zero after
assigning the two endpoints to distinct classes.  This is false: distinct classes have independent
bits and those bit values may agree, making the edge inactive in that state.  No mathematical
`.out`, `.log`, `.cert`, or witness was completed; the partial per-skeleton file, source, binary,
build records, and run records are retained unchanged and support no claim.

Version 2 removes exactly that assertion.  It retains digit 0 in the ternary pattern, as required
by the stated three-state encoding, and uses fresh v2 basenames for every output.  The exact domain,
work caps, timeout, memory, disk, I/O, and arithmetic analysis in
`wave19_uniform_edge_cover_plan_v1.md` otherwise applies unchanged.

