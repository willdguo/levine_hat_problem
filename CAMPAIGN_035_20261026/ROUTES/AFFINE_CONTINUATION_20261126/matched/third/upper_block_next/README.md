# Two further upper-wing coefficient strips

At signed threshold \(t=201/320\), this packet verifies the two closed rectangles
\[
[.8700,.8725]\times[49/64,7/8]\qquad\text{and}\qquad[.8750,.8775]\times[5/8,27/32].
\]
The frozen source roster comprises 25 original rectangles. The 20 that were open at assignment all used native mode 41. The other five are repriced from their stored witnesses. Every certificate is evaluated under the new premise \(S>201/320\), using the machine-checked native matrix and the exact nonnegative integer multipliers in the receipt.

All intervals in wings_import.json are closed. Index 328 is split at \(p=347/400\). Its upper part uses the analytic paid comparison. The lower part uses the oriented native system on its full width and the ordinary multiplier denominator \(2^{22}\). Pricing the original seed gave \(44203609426647/2^{46}\). Reoptimizing a small set of global and group prices gave the accepted bound \(44155375007975/2^{46}\). The discovery routine plays no role in replaying it. All other indices use one numerical certificate each.

For a fresh proof-only run in this directory, point the verification command at the pinned native source tree and profile cache.

    python3 -B -u finish.py verify /private/tmp/levine-wings-20261126
    python3 -B seal.py

The first command reconstructs the mathematical matrices, checks the exact prices and analytic case, tests closed-box coverage, and writes wings_import.json. The second checks the source identities, every selected receipt and dual digest, and the covered coefficient and density intervals using a separate sweep. Its result is verified.json. All certificate paths in the import file are relative to this directory. The source seed is main commit 51b697fce5d26401c8dc0ab347434a75cc94a484. The delegated roster digest is 276daba588da87e838f3e7c05c87cb2a9a8ec676274fd25009defd4756fd7ecb.
