# W3 analytic family certificate for all nine near-sharp seeds

Status: self-audited, paper proof only. This is a complete extension-family theorem, not coverage of every extension of a seed. No mathematical code was used to derive it.

## General repeated-outside-pair theorem

Let H be any rank-three frequency hyperplane, and let rho be any separated seed partition on its fourteen tokens. Denote its exact seed loss by l. Choose k distinct outside frequencies, 4<=k<=8. At all k assign the **same ordered** pair (U,V) of distinct class identities, with at least one of U,V absent from the seed. Complete the remaining outside pairs arbitrarily, preserving the given equivalence and inequivalence relations. Then

`L(full) >= l + (k-4)/8 * (7/4-l)`.

For k=8 this is an equality before adding anything further:

`L(full)=7/8+l/2`.

All later identifications with U,V and all other births are allowed. The hypothesis “absent from the seed” means that its original fair bit is independent of the seed-bit cube; it does not require its class to remain a singleton or confined to the repeated pairs.

**Proof.** For each fixed old seed-bit assignment e, let F_e(y) be its seed mismatch cost on y in H*, m_e its minimum, and g_e(y)=F_e(y)-m_e. Put g0=g_e(0). Every nonzero y evaluates to one on exactly four of the seven nonzero seed frequencies. Between zero and that y, at most these four mismatch indicators can change. Thus `0<=g0<=4`, including the case in which zero itself minimizes. Because each separated seed pair has tail bit one and head bit zero with probability 1/4,

`E F_e(0)=7/4`, hence `E g0=7/4-l`.

Write the outside coset as a+H and an ambient row as (y,t), so its evaluation at a+h is t+y(h). If e_U=e_V the k new pairs are inactive. Otherwise all demand the same bit e_U. At y=0 all k can be satisfied by one t. At each nonzero y, the full eight-set of h has four values zero and four one. Removing 8-k positions leaves at least k-4 requests of each parity. Therefore the minimum repeated-pair loss over t is at least k-4 for every nonzero y.

The loss increment over the seed minimum is consequently at least

`1[e_U!=e_V] min(g0,k-4)`.

For 0<=g0<=4 and 0<=k-4<=4,

`min(g0,k-4) >= (k-4)g0/4`.

Conditional on **every old seed-bit assignment**, activity has probability exactly 1/2: at least one endpoint bit is a fresh independent coordinate, and two fresh endpoints are distinct independent coordinates. Average the pointwise lower bound to obtain

`L(prefix) >= l + (k-4)/8 E g0`.

Prefix monotonicity proves the same lower bound for every completion. No activity independence among different repeated edges is used; in fact all are active or inactive together.

When k=8, each nonzero y has minimized outside cost exactly four, while zero has outside cost zero. If zero is a seed minimizer then g0=0 and the increment is zero. Otherwise a nonzero seed minimizer exists, so the active increment is `min(g0,4)=g0`. Thus the full loss is exactly `l+(1/2)E g0=7/8+l/2`. ∎

## All nine fixed seeds, with a strict threshold margin

For each M1–M6 and N3,N7, the seed loss is l=7/32. For U it is l=15/64. These local values are the inherited W5 values; the proposed exact source also reconstructs them directly on their literal ordered tuples.

Taking k=6 gives:

| Fixed seed | Certified full loss | Certified A4 | Margin below 171/16 |
|---|---:|---:|---:|
| M1–M6, N3,N7 | 77/128 | 1363/128 | 5/128 |
| U | 157/256 | 2723/256 | 13/256 |

Every six-subset of the outside coset is admitted. The remaining two outside pairs may use arbitrary original or fresh classes, including U and V. Thus this proves a substantive whole-descendant family for every requested seed, with all endpoint bits and constants retained.

For all eight repeated pairs, the exact losses are respectively 63/64 and 127/128, and the exact global scores are 657/64 and 1313/128.

## Scope obstruction

The proof does not cover repeated pairs whose two classes both meet the seed: then their activity can correlate with g0 and the conditional 1/2 factor is invalid. It also does not cover six arbitrary distinct endpoint pairs merely because each is individually active with probability 1/2. Those activity events can differ, and the uniform k-4 lower bound was proved for one common active set and one common demand. Such branches remain in the complete canonical extension tree.

The unrestricted nine-seed claim therefore still requires an exhaustive residual extension certificate or an additional family theorem covering every omitted branch. The all-fifteen-A3<=5 branch is not addressed by this theorem.
