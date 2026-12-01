# Output-sign collisions and overlapping book extensions

The December 1 work uses the Walsh and physical-extension checkpoint at 5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4.

The all-rule collision inequality and an explicit distribution-free deficit below the affine exterior cutoff are in collision.tex. Its constants pass verify_collision.py. An independent mathematical review is in catalogue/COLLISION_AUDIT.md. The first lowered catalogue at 1447/448 was rebuilt from scratch with the original 107 residual records, with receipts in catalogue/verified.json and catalogue/clean.json.

The next exact full catalogue at 108511/33600 also has the same 107 records, by catalogue_twolevel/verified.json. Its unrestricted bound is 12074491/34406400, prior to subtraction of an optional microscopic collision correction. At this cutoff the bound follows from triangle, cycle and three book anchor classes. extended_families.tex gives the first two; book_matching.tex proves the book comparison. The earlier upper via two-level reference alignment is audited in TWO_LEVEL_AUDIT.md.

The matching argument applies for every cutoff between 155/48 and 1447/448 for which the same book class hypotheses hold. It uses the weighted König dual and the complete finite census in book_overlap_exhaust.py, supported by the integer loss table in book_triples.py. The fresh exact output is book_overlap_exhaust.json. Fixed book configurations earn four times the original single-miss charge when all seven leaf hats are used. Exact checks and both rational endpoint comparisons are in book_stoploss_numbers.py. At 155/48 this yields the conditional game bound 241483/688128, subject to the separate raw catalogue for that cutoff owned by root.

At the sharp cutoff 16/5 every cozero-hub book within an anchor has at least three of its exterior physical leaf hats in a single set of at most 8,336. BOOK_INFORMATION.md derives this from a common three-bit mutual-information budget. It covers the book anchor class only, and does not prove a sharp unrestricted upper bound.
