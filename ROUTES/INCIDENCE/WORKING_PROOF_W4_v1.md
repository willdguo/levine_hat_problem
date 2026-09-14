# INCIDENCE W4 working proof v1

All new claims are self-audited only. Exact target S-0001 remains open. This is an early record, not a frozen deliverable.

For a state e on the original class vertices, its crossing frequencies D_e are the graph cut. Complementing every class bit preserves D_e and replaces each global score by 15 minus itself, each local score by 7 minus itself. Hence the paired incidence loss is the sum of local ranges minus seven times the global range.

If D_e is not contained in any affine eight-set Q_z, take global maximum/minimum rows x+,x- and z=x++x-. A nonempty crossing support has a nonzero Fourier coefficient, hence nonzero range and z nonzero. Each local range dominates its endpoint difference. Their endpoint differences total seven global ranges. On H_z that difference vanishes but D_e meets H_z, so this local integer score has range at least one. This rederives the supplied paired lower bound. Complement averaging uses the actual original product law.

Planned proof work: characterize affine-contained cuts by binary cut-space and affine-frequency linear algebra; prove or refute a uniform noncontainment probability bound, retaining every one of the fifteen frequency labels. No computation is authorized or planned at this early stage.

Final continuation record: a proposed exhaustive auxiliary test for paired loss at least four was saved but never executed. Root denied its registration and authorized ROOT_PAIRED_LOSS_ONE_v1.md, whose analytic counterexample has paired loss exactly one. The universal indicator coefficient cannot be raised statewise.

New proved paper mechanism: non-affine support probability is universally at least 3/16; it is at least 1/4 for every graph with a parallel pair, and at least 1/2 when graphic cut rank q<=3. A cycle-space double count gives an additional high-rank bound. These yield explicit new sufficient deficit strips but do not cover all D<9/16. Full proofs, the exact original-state normalization, the root witness's full score reconstruction, and the remaining gap are frozen in SEARCH_DELIVERABLE_W4_v1.md.
