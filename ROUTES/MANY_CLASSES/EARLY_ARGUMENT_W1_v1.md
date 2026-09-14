# MANY_CLASSES W1 early argument v1

Claim status: **candidate**. This is an early derivation, not a proved threshold theorem.

For an all-separated partition, give each nonempty global class an independent sign `s_c=2e_c-1`. Put

`h_c(x) = sum_{(a,b) in c} (-1)^b (-1)^(a dot x)`.

Expanding the indicator `L_(a,b)(x)=(1-(-1)^b(-1)^(a dot x))/2` and discarding a random row-constant term only after expectation gives

`A4(pi) = 15/2 + (1/4) E max_x sum_c s_c h_c(x)`.

The sign minus in the direct expansion is removed by the joint symmetry of all independent signs. For each fixed row, the moment-generating function factors over the genuinely independent class signs:

`E exp(lambda sum_c s_c h_c(x)) = product_c cosh(lambda h_c(x))`.

This suggests a complete upper bound for all partitions with class count near thirty by bounding the class sizes and retaining the sum over all sixteen rows. A useful refinement is that the orthogonality identity `sum_x h_c(x)^2 = 16 |c|` holds for separated classes (each class contains at most one token of each frequency), even when the class graph is disconnected or has parallel edges. It can prevent a worst row from being substituted at every row.

The first planned proof work is to convert this moment bound into an exact rational numerical inequality for the complete range `C>=29`, then seek a larger range using class-size excess and Fourier orthogonality. No monotonicity under splitting or merging is assumed. No computation is authorized or executed by this note.
