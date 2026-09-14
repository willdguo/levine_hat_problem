# CUT-ENVELOPE-OBSTRUCTION-001 contract v1

Status: candidate. Use exactly S-0001 frequency labels, tokens, rows, classes, all separation and sharpness definitions. Let pi have class labels0,1,2,3 and ordered endpoint pairs by a=1,...,15:

    10,02,12,03,13,23,01,23,10,02,21,03,31,23,01.

For independent fair original class bits e, let D_e be the set of frequencies whose endpoint bits differ. For D subset of the fifteen nonzero frequencies define R(D)=max_(z in F2^4)|{a in D:a dot z=1}|.

Exact claim: pi is a valid partition into four nonempty classes, all complementary pairs separated, all fifteen induced rank-three restrictions nonsharp, and E R(D_e)=13/2>51/8. Required outputs: check every token/class condition and every induced nonsharp condition, and derive the exact expectation over all sixteen original bit assignments and all row-difference vectors z. Consequently the auxiliary assertion E R(D_e)<=51/8 throughout the none-sharp all-separated domain is false. No original-score violation, actual A4 value, target refutation, universal upper bound or minimality is claimed.

Promoted dependencies: none beyond the fixed definitions/catalog in S-0001. Every specialized identity or catalog transport used must be proved. The endpoint list is the exact claim object. A later route closure may concern only the stated auxiliary bound, never the full target.
