# Independent reconstruction work v1

Status: candidate work in progress, immutable first version.

Inputs and exclusions are recorded in INPUT_MANIFEST_v1.md. No promoted mathematical dependencies.

The intended reconstruction starts from the original bits on the connected class multigraph. For a class-bit assignment, subtract the row-independent half-total contribution and express the remaining row-dependent sum through signed active edges, where an edge is active when its two class bits differ. Both global and local scores must continue to use these same original class-bit assignments; deleting locally absent classes simply integrates out unused bits.

The immediate question is whether an incidence comparison of global and local row maxima gives the desired bound, and, if it falls slightly short, whether connectedness and the exact dyadic denominator force the required improvement. No conclusion has yet been established.
