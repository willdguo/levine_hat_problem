# LOCAL_STRUCTURE W3 early derivation — v1

Status: candidate working derivation, not a full target proof. No executable mathematical computation has run.

For a separated rank-three partition with C classes, let S be a uniform subset of its actual classes and R(S) the range of its selected score over all eight rows. Complementing all class bits gives f_(S^c)=7-f_S, so

`A3=7/2+(1/2) E_S R(S)=11/2-(1/2) E_S [4-R(S)]`.

Thus `A3>=5` is exactly the defect budget `E_S[4-R(S)]<=1`, and `A3>=161/32` is exactly `E_S[4-R(S)]<=15/16`. This uses every original class assignment; no component bits or endpoint constants have been dropped.

The inherited W2 range table handles crossing-frequency sets of sizes zero through six. For size seven the range is also exactly four for every orientation: the rank-three simplex code has eight words, of weights zero and four. Its sixteen cosets comprise the zero coset, seven unit-vector cosets, their seven complements, and the all-one coset. Distinctness follows because differences between purported representatives have weights in {1,2,3,5,6,7}, never four, except the possibility all-one plus two units has weight five, also excluded. More explicitly differences within each seven-family have weight two, between a unit and the complement of a unit have weight five or seven, and differences from zero or all-one have weights one, six, or seven. The zero and all-one cosets have range four. Each unit coset has minimum one and maximum five: four nonzero codewords contain its coordinate, giving resulting weight three, and three omit it, giving weight five. Complements have the same range. This covers all sixteen cosets and proves the assertion.

Consequently every local range is an exact function of the crossing set together with the selected-endpoint parity on its balanced four-subset when that parity is relevant. A complete classification can preserve the original fourteen token labels by generating restricted-growth partitions and retaining their seven labelled rank-two restrictions. Whether that enumeration is needed or small enough is not yet established; it has not been run or approved. The next proof step is to obtain orientation-independent restrictions from the exact defect budget before requesting computation.
