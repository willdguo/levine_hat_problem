# PREFIX_EXTENSION matured W3 early derivation v1

Status: self-audited paper derivation; no mathematical execution. Scope is all extensions of nine **fixed ordered** seeds. Other sharp planes are allowed. The separate branch in which every rank-three score is at most five remains unresolved.

## Exact seeds, denominator, and missing increment

The W5 tuples at frequencies 1,...,7 are:

M1=(01,01,02,03,04,31,41), M2=(01,01,02,03,13,43,23),
M3=(01,01,02,03,31,41,04), M4=(01,01,23,02,12,13,42),
M5=(01,02,03,04,12,24,34), M6=(01,02,12,03,13,24,04),
N3=(01,02,03,04,14,24,35), N7=(01,02,35,04,14,24,03),
U=(01,02,12,03,14,15,06).

M1–M6 have r=5 and local loss numerator 7 over 32. N3,N7 have r=6 and numerator 14 over 64. U has r=7 and numerator 30 over 128. These follow from `L_seed=21/4-A3`: the first eight losses are 7/32 and U's is 15/64. Missing expected loss to reach 9/16 is respectively 11/32 and 21/64. A complete extension can have every actual class count r,...,r+16, including C=23 for U. These facts are inherited score values to be checked directly by the proposed source, not a new execution.

For endpoint identities u_a,v_a, set

`delta_P(e)=min_(x=0,...,15) sum_(assigned a) 1[e_u!=e_v] 1[parity(a&x)!=e_u]`.

All sixteen rows and every original bit are present. `D(P)=sum_e delta_P(e)`, `L(P)=D(P)/2^C`, and every full partition has `A4=45/4-L(full)`. Existing classes never merge or split, hence adding pairs and fresh bits makes expected loss monotone. `16D(P)>=9*2^C` therefore certifies every descendant.

## A legitimate complement-pair implementation

The assignments e with e_0=0 index pairs `{e,1-e}` bijectively. Their contributions are **added**, not equated. Represent every assigned frequency by ternary digit 0 if inactive, 1 if active with e_u=0, 2 if active with e_u=1. If rho(code) is its minimum mismatch over all sixteen rows and swap exchanges digits 1 and 2, then

`D(P)=sum_(e:e_0=0) [rho(code(e))+rho(swap(code(e)))]`.

This is a change in summation order on the full 2^C cube. It fixes no component gauge and requires no pointwise complement symmetry. C=23 requires 2^22 paired states and all 2^23 actual contributions. Class arrays need at least 23 entries, endpoint arrays thirty, and count arrays indexed 0,...,23.

## Complete canonical coverage and reconciliation

Embed the seed at frequencies 1,...,7 of H={a:a_4=0}, then process outside frequencies 8,...,15, with endpoint 0 before endpoint 1. At C existing classes allow C(C-1) ordered old-old pairs, 2C pairs with precisely one fresh class, and one pair with two fresh classes C,C+1. Fresh classes retain their independent bits and can be reused by every later token. Renaming any final partition by first token appearance gives exactly one path, with no later merges.

Let F_m(u,C) count m-pair completions to final count C. Then F_0(u,C)=1[u=C] and

`F_m(u,C)=u(u-1)F_(m-1)(u,C)+2uF_(m-1)(u+1,C)+F_(m-1)(u+2,C)`.

Each safe prefix at depth j charges F_(8-j)(u,C) to safe counts. Unsafe depth-eight nodes charge one to their actual final count and retain a literal witness. Completed runs must reconcile safe+unsafe with F_8(r,C) separately for every seed and every C. As an independent formula, proper color partitions of K_r disjoint 8K_2 are

`F_8(r,C)=(1/C!) sum_(q=0,...,C) (-1)^(C-q) binom(C,q) (q)_r [q(q-1)]^8`.

No outside sharp-plane exclusion is used. Thus a fixed-seed theorem needs neither the catalogue's completeness nor the selected-sharp theorem.

## Symmetry transport of the local nine-seed catalogue

In rank three the permitted XOR-zero masks equal E+span(J), where E consists of row-evaluation masks and J reverses all seven endpoints. Write a local mask as `(a dot t)+epsilon`. Extend t to an ambient row functional and apply the same row translation on all fifteen pairs; if epsilon=1, reverse all fifteen pairs too. Restriction gives the desired local action, while the outside endpoint changes are allowed because their assignments are unrestricted. A GL(3,2) map extends to GL(4,2) by choosing an outside basis vector; class renaming permutes fair-bit coordinates.

For simultaneous endpoint reversal on every global pair, pointwise `delta_reversed(e)=delta_original(1-e)`, since both operation descriptions reverse every active demand. Consequently the full expected loss is preserved. This does **not** assert `delta(e)=delta(1-e)`, nor arbitrary XOR-zero reversal in rank four. Hence a proof for all extensions of the nine representatives transports to their complete stated local orbits. To cover every none-sharp partition with at least one A3>5 restriction additionally requires the W5 catalogue-completeness dependency at its actual audit status. The all-fifteen-A3<=5 branch remains separate.

## Present obstruction

The W1/W2 three-class repeated-pair families do not have these near-sharp seeds. Their proofs provide useful certificate identities but no coverage theorem for these nine whole extension trees. The complete raw tree is finite and enormous: every parent has at most 21 classes, thus at most 463 children; nine trees have fewer than `10*463^8<2^76` nodes. Exact direct losses can use 2^23 original assignments each. No numerical estimate of pruning success is justified without a separately registered run. The next artifact will be a self-contained source/runner/coverage plan, with bounded pilot distinct from full completion.
