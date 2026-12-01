# Direct low census at 4921/1524

Run inside a Git checkout containing commit 5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4. Python 3.10+ and a C++17 compiler are sufficient.

    python3 -B verify.py /path/to/scratch

If the high-rank verifier has already regenerated its quotient table, reuse that file after digest verification.

    python3 -B verify.py /path/to/scratch --quotients /path/to/high/quotients.data

The two portable inputs are verify.py and extra-prices.json. All other sources and earlier certificate data are read from the pinned Git commit. The native program exhausts all 15-active physical graph covers in quotient ranks one through five. It uses the distinct strict threshold for each total, exterior, and distance test, and the same graph and orientation equivalences as the pinned catalogue. The verifier canonicalizes every emitted record under the full formal linear group and its signed gauges. Fourteen old classes are checked against the original sharp normal/decoder certificates. The 48 secondary triangles receive fresh twelve-normal and full mixed-word checks. The two new tiny normal vectors exclude the residual classes outside the earlier price bank. The projected inequality for the eleven old triangles is verified separately for each of the 132 original anchor/class cases. For the secondary shapes it follows from their stronger full-error certificate and the endpoint arithmetic. A complete run writes low-verified.json to the scratch directory.
