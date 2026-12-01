# Independent book-product approval at \(361/112\)

The physical book-product proof gives \(\mathbb E B\le361/112\) if every \(B>361/112\) is a physical book on the fixed anchor. The unconditional mixed loss budget for a pair is \((7/2)(727/224-361/112)=5/64\). I checked the new incompatibility classification against the exact overlap costs independently audited for the preceding release. Compared with \(4921/1524\), exactly 48 additional layouts require prices. All 48 have three retained slots.

| Slots retained | Equivalent to a standard layout | Incompatible | Verified by pricing |
|---:|---:|---:|---:|
| 0 | 0 | 1 | 0 |
| 1 | 0 | 16 | 0 |
| 2 | 0 | 48 | 24 |
| 3 | 16 | 32 | 48 |
| 4 | 4 | 20 | 0 |
| **Total** | **20** | **117** | **72** |

I reran the frozen checker with \(\texttt{--cutoff 361/112}\), both with and without \(\texttt{--extra}\). Both commands exited zero. Their outputs matched the transcripts below byte for byte. The prior conditioning, chart alignment, and product-density proofs apply using the updated strict cutoff and loss budget. This approves the book branch independently of the remaining census and family comparisons.

| Reviewed artifact | SHA-256 |
|---|---|
| RELEASE_4921_BUILD/physical_helpers/physical_book_check.py | 9f3b71dda099def600fb8a173420b6c6b1d8b1de48ff66d992003f95ff68b1a7 |
| hinge/release_361_standard.jsonl | 647bd78422f3a2b075855d68fe5ce2fa64d0b39334a27cf87c3b5084d0d1c291 |
| hinge/release_361_overlaps.jsonl | 0ddcc7294adf10a2a80d16f7ce003e523bdb636173d9e295abb0470a452acce3 |
