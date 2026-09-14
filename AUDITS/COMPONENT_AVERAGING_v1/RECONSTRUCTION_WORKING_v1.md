# COMPONENT-AVERAGING-001: proof-blind working reconstruction v1

Status: reconstruction draft; not a promotion or an audit of the unseen candidate proof.

Only the three authorized source files were read. No candidate proof, other route,
audit, registry, conversation search, or mathematical computation was used.

## Early complete construction

Let the class graph of an all-separated partition have components G_1,...,G_k.
Choose one root r_j in each component. Given the original independent fair bits
e_v, condition on the k-1 relative-root bits

    e_(r_j) XOR e_(r_1) = t_j,  j=2,...,k,

and set t_1=0. Each t occurs with probability 2^(-(k-1)). Within component j,
put f_v=e_v XOR t_j. The f-root bits are now all equal. Their common value and
all the nonroot f_v are independent fair bits under this conditioning: their
assignment uniquely determines an original assignment satisfying the condition,
and each such original assignment had the same probability.

Make a partition pi_t by swapping (a,0) and (a,1) in their class assignments
for every edge a lying in a component with t_j=1, then identifying the k chosen
root classes as one class. No other classes are identified. Thus f is precisely
the independent fair class-bit assignment of pi_t.

For an unswapped edge the old and new row scores agree. For a swapped edge
whose old endpoint classes at constants 0,1 are u,v, respectively, write
L_0=L_(a,0)(x) and L_1=L_(a,1)(x). Since L_0+L_1=1, the old score minus the
new score is

    (1-f_u)L_0+(1-f_v)L_1 - (f_v L_0+f_u L_1)
      = 1-f_u-f_v.

This difference is independent of x and has conditional mean zero. Summing
over swapped edges, taking max over all sixteen rows, and averaging therefore
gives E[max old score | t]=A_4(pi_t). Total expectation proves the contract
with all 2^(k-1) weights equal to 2^(-(k-1)). For k=1 this is the single
unmodified partition with weight one.

Swapping endpoints preserves the component graphs. Root identification joins
all components, cannot identify both endpoints of any edge, and leaves all
classes nonempty. The resulting class count is C-k+1. Every finite connected
graph with n vertices has at least n-1 edge occurrences (grow a connected set
one vertex at a time). Hence 15 >= C-k and C-k+1 <= 16. Parallel edges and
all class sizes are allowed throughout.

## Input manifest

SHA-256 hashes of the complete files actually read:

- `STATEMENT.md`: `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`
- `CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md`: `5289efdb4eed18034caebb7b64b253dff59b06107905be06e9bede28095576c8`
- `CANDIDATES/COMPONENT_AVERAGING_v1/PREAUDIT_BRIEF_v1.md`: `f840904c3af6fac4b1e8952e311899fef5a66711582975b33089e538194b02fe`

Promoted dependencies: none. The final reconstruction will spell out the finite
conditional-uniformity bijection, row-score identity, and graph bound. No claim
change is made. No assertion about preserving sharpness is used or inferred.
