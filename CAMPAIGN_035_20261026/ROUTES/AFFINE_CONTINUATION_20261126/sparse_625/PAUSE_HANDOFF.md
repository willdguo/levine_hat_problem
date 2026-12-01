# Sparse route paused

The user paused the campaign on November 26, 2026 (Pacific time).
The sole remaining sparse discovery process was interrupted and reaped
with exit code 130. All earlier sparse clean replays had already exited.
No sparse worker or replay remains live.

The verified sparse result is \(S\le5/8\) for \(M\le3/4\) or
\(M\ge4/5\). In particular the complete low band receipt is
sparse_general_D.json.verified.json. The upper bands use
coarse/4_5__5_6.json.verified.json, verify_A_candidate.json.verified.json,
and endpoint_fibers7.json.verified.json. These are fresh pinned-source
acceptance replays. The unrestricted sparse gap is \(3/4<M<4/5\).

For that gap, the latest completed checkpoint rare_C.json.gz has
16,866 nodes: 5,135 elementary leaves, 12 objective duals, 1,175
rare-corner leaves, and 2,112 open leaves. The interrupted follow-on
did not write frontier_C.json.gz and has no additional certified
coverage. The larger low-density cone comparisons are recorded as
local producer-side calculations; they are not a completed proof for
the gap. No work is scheduled to resume automatically.
