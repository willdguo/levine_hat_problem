# ZONOTOPE W4 derivation — v1

Status: working candidate unless an individual statement below is explicitly proved. This file records the starting reduction immediately; it does not claim completion of any missing five-class case.

For a separated five-class partition write `q_i=sum_a B_(i,a) chi_a`, `Q_S=sum_(i in S)q_i`, and `r(S)=(max Q_S-min Q_S)/2`. The original independent-bit law pairs complementary cuts and gives

    A_4=15/2+(S+P)/32,
    S=sum_i r_i,  P=sum_(i<j)r_ij.

Every half-range is an integer at most eight. The degree bound gives `S<=30`. Consequently the desired five-class inequality is `P<=72+D`, with `D=30-S`. The inherited self-audited W3 boundary proves `P<=71` for `D=0`; `D>=8` is immediate from `P<=80`. The numerical cases `D=1,...,7` are the task.

A possible route being examined is to jointly count directions for the pair cuts rather than assume the saturated tournament persists after a singleton defect. Four-class contraction alone gives an inadequate average: for each merged pair ij, the general source bound for the resulting partition would yield `r_ij+sum_(k outside ij)r_k+sum_(kl outside ij)r_kl<=51`; summing gives `6S+4P<=510`, which does not close the five-class gap near `S=30`. This observation is not used as a new theorem or as an invocation of a new source beyond the allowed statements.
