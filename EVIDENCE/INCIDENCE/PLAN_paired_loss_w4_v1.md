# Registered-run request: paired_loss_w4_v1

Not executed when written. Require explicit root registration before invocation.

Purpose: exact graph-free auxiliary test of the minimum complement-paired incidence loss over all signed supports u in {-1,0,1}^15 whose active support is not contained in an affine Q_z. This does not enumerate partitions, certify nonsharpness, or settle the target. A low witness can be reconstructed by hand; a favorable finite bound requires proof or independent verification before promotion.

Source: EVIDENCE/INCIDENCE/paired_loss_w4_v1.cpp. Runner: EVIDENCE/INCIDENCE/run_paired_loss_w4_v1.py. Outputs: paired_loss_w4_v1.bin, .compile.log, .run.log, .output.txt in that evidence directory. Existing generated paths cause refusal, so no overwrite is permitted. The output is an exact histogram and minimizing signed support with all sixteen Walsh values, which is a witness certificate, not a complete per-state certificate.

Complete enumeration: 3^15=14,348,907 signed vectors; each qualifying leaf compares 15*8 antipodal row pairs using F_H=(F(x)+F(x+z))/2. Time O(3^15*15*8), under two billion elementary pair visits; anticipated 5–45 seconds optimized C++, compile timeout30s, run timeout120s. Space O(2^15+16^2) under1MiB. Every Walsh entry is in [-15,15], each pair sum in [-30,30], total local numerator at most900 and 14 global range at most420; signed32-bit arithmetic suffices. Histogram counts and leaf count fit uint64. Recursion depth15. Mathematical output is exact integer arithmetic; only elapsed runtime uses floating point.

Named runner invocation (after registration): python3 EVIDENCE/INCIDENCE/run_paired_loss_w4_v1.py. No inline stdin, no external dependency, no network, no inputs beyond its own source and standard compiler/runtime. Root preregistration must precede this invocation.
