# Early independent working proof v1

This is the early record, before the full reconstruction. Inputs are exactly those hashed in RECONSTRUCTION_INPUTS_v1.md. No other mathematical files, executable mathematical computations, web sources, or subagents have been used.

Write a=(t,h) with t in F_2^3 and h in F_2. Ignoring orientation, frequencies t and t+8 have the same class edge for t=1,...,7. These seven edges are 01,02,12,03,13,23,01. Frequency 8 has edge 23. Thus the four classes are nonempty and every complementary pair is separated.

A hyperplane with normal (u,0), u nonzero, contains frequency 8 and both copies of the three points in the Fano line u-perp. The seven possible low-frequency triples are 123,145,167,246,257,347,356. Their class graphs have doubled edges from the corresponding triple plus a single 23 edge. Only triples 123 and 145 can have the graph of catalog template T1; 246 and 356 have only three nonempty classes, 167 has edge multiplicity four, and 257 and 347 have only four distinct class edges. Those five restrictions cannot be any catalog template.

A hyperplane with normal (u,1) contains exactly one copy of each t=1,...,7, identified linearly with t. Its class graph is K4 with edge 01 doubled, so only T0 is possible. Relative to low copies, orientation changes only at t=3 and t=5, by u dot 3 and u dot 5 respectively. The remaining proof must exclude the eight T0 cases and the two T1 cases with the literal orientation constraints, allowing every GL action and class permutation.

For the cut expectation, each original bit vector and its complement give the same set D. There are eight cuts up to complement: empty, four singleton cuts and three two-versus-two cuts. If F is the subset of low frequencies whose edge crosses the cut and delta says whether edge 23 crosses, then D comprises both copies of every t in F, and also 8 if delta=1. For a row difference (v,s), the cut size in D is 2 times the number of t in F with t dot v=1 when s=0, and |F|+delta when s=1. Consequently R(D)=max(2 max_v |{t in F:t dot v=1}|, |F|+delta). Exact finite dot-product witnesses and upper bounds remain to be supplied by hand.
