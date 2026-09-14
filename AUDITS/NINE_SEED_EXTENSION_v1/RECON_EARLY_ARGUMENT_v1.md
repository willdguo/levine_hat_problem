# Early independent mathematical argument — v1

Status: candidate; this is an initial derivation, not a complete proof of the nine claims.

Fix any one of the nine literal seeds and any permitted extension. Write `c(a,b)` for the class of token `(a,b)`. Put `chi_a(x)=(-1)^(a dot x)`. The original integer-valued summand satisfies

`e_c(a,0) L_(a,0)(x) + e_c(a,1) L_(a,1)(x) = (e_c(a,0)+e_c(a,1))/2 + (e_c(a,1)-e_c(a,0)) chi_a(x)/2`.

Consequently, with `W_e(x)=sum_(a=1)^15 (e_c(a,1)-e_c(a,0)) chi_a(x)`, one has exactly

`A4(pi)=15/2 + (1/2) E_e max_(x in F_2^4) W_e(x)`.

The desired bound is therefore equivalent, separately on each contracted seed domain, to `E max_x W_e(x)<=51/8`. This identity uses only fairness of each class bit for the constant term; it preserves all dependencies caused by shared class names.

Writing `x=(y,t)` with `y in F_2^3` and `t in F_2`, and `a=(h,s)` in the same coordinates, define

`P_e(y)=sum_(h=1)^7 (e_c(h,1)-e_c(h,0)) (-1)^(h dot y)`

and

`Q_e(y)=sum_(h=0)^7 (e_c(h+8,1)-e_c(h+8,0)) (-1)^(h dot y)`.

Then `max_x W_e(x)=max_y (P_e(y)+abs(Q_e(y)))` exactly. In particular, the same seed bits occur in both quantities whenever their classes meet the outside tokens.

A complete reconstruction still needs a universal bound over all partitions of the sixteen outside tokens into growing seed classes and newly born classes. None is assumed here. A finite extension traversal must use a canonical first-appearance order for genuinely new classes, permit every existing seed class at each outside token, and enforce distinct endpoint names only within each frequency. Such a traversal covers the full range `r<=C<=r+16`, including newly born singleton classes and new classes first encountered at the last token. A computational certificate requires a separately justified upper bound for any pruned partial branch and complete accounting of unpruned leaves.
