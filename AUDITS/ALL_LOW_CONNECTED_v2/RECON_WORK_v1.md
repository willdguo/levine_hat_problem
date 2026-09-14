# Independent early reconstruction — ALL-LOW-CONNECTED-001 v2

Status: candidate, incomplete. This immutable early record is not a claim of completion and makes no judgment concerning a proof not read.

Inputs are pinned in `RECON_INPUT_MANIFEST_v1.md`. The exact target concerns a connected loopless class multigraph with fifteen frequency-labelled edges, between two and sixteen original classes, arbitrary endpoint orientation and parallel edges, original independent fair class bits, all fifteen actual rank-three scores at most 5, and conclusion A4 at most 171/16.

For a class assignment e and row x, let f_e(x) be the contract's integer score; let f_{e,H}(x) be its sum over nonzero frequencies in H. The latter depends only on x restricted as a linear functional on H. Every functional on H extends to V, so max over V equals the local maximum. Original class bits restrict to independent fair bits on the surviving original classes; deleting empty classes does not alter that law.

Every nonzero frequency belongs to seven of the fifteen hyperplanes. Indeed its orthogonal space in the z-variable has dimension three and hence seven nonzero vectors. Thus, pointwise,

    sum_H f_{e,H}(x) = 7 f_e(x).

Taking maxima gives nonnegative integer incidence slack

    D(e) = sum_H max_x f_{e,H}(x) - 7 max_x f_e(x) >= 0.

Its expectation is exactly

    E D = sum_H A(H) - 7 A4.

The local hypotheses alone give A4 <= 75/7. Since 75/7 - 171/16 = 3/112, a sufficient missing quantitative step is E D >= 3/16. That sufficient step need not hold if one instead exploits strict deficits in the local bounds; the combined exact requirement is

    sum_H (5 - A(H)) + E D >= 3/16.

Nothing in this early record proves that remaining improvement. I will continue from the graph representation and exact expectation arithmetic prescribed by the brief.
