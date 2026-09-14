# LOCAL_STRUCTURE W1R2 first substantive deliverable — v1

Frozen candidate proof; no verifier-backed, promoted, or independent-audit status. This continues IW1-LOCAL-0001 and does not create an additional wave. Full target S-0001 remains unresolved.

## Exact new claim: labelled overlap agreement is sufficient for global gluing

Let V = F_2^4 and let T(H) = (H \\ {0}) x F_2 for each of the fifteen three-dimensional linear subspaces H of V. For every H, choose an arbitrary set partition rho_H of its fourteen labelled tokens. There is a global partition pi of (V \\ {0}) x F_2 whose induced restriction to every H is exactly rho_H if and only if the following condition holds:

> For every pair H,K, the equivalence relations rho_H and rho_K induce exactly the same equivalence relation on the six labelled tokens T(H intersection K).

When it exists, pi is unique as a partition of labelled tokens. No naming or ordering of local classes is part of the condition. The condition compares actual token equalities, including their constant labels b, and never compares overlap partitions merely up to a frequency relabelling or endpoint swaps.

If every rho_H is separated, the unique pi is all separated. If in addition every rho_H is outside the literal sharp catalog transported to H as specified in S-0001, pi is none-sharp. Conversely every none-sharp all-separated pi yields exactly such a compatible family. Thus none-sharp all-separated global partitions are in bijection with families of separated, literal-nonsharp local partitions satisfying the stated overlap agreement.

### Proof

Necessity follows from restriction of a fixed global equivalence relation: for tokens s,t in T(H intersection K), their equivalence in either restriction means exactly that s and t lie in the same global class.

For sufficiency, write a(s) for the nonzero frequency of token s=(a,b). Any set of at most three frequencies spans a linear subspace of dimension at most three and is therefore contained in some three-dimensional H. In particular, every pair of tokens lies in at least one T(H). Define s ~ t if rho_H identifies them for any H containing both frequencies. If H and K both contain them, their tokens lie in T(H intersection K), so the assumed overlap agreement gives the same answer. The definition is therefore independent of H. It is reflexive and symmetric because each local relation is.

For transitivity, suppose s ~ t and t ~ u. Choose a three-dimensional H containing the three frequencies a(s),a(t),a(u). Such an H exists even if some frequencies coincide or the three are dependent. By independence of the definition from its witnessing plane, rho_H identifies s with t and t with u. Its transitivity identifies s with u, proving s ~ u. Hence ~ is an equivalence relation and defines a global partition pi.

For any H and any s,t in T(H), the definition of ~ evaluated in H is exactly rho_H, so pi restricts to rho_H without splitting or merging any of its classes. Uniqueness follows because every pair of global tokens occurs together in some T(H), where its equivalence has been prescribed.

If all rho_H are separated, take any nonzero a and any H containing a. Its tokens (a,0),(a,1) are inequivalent in rho_H and hence in pi. Therefore pi is all separated. Each induced restriction of pi is exactly the prescribed rho_H; literal catalog exclusion and none-sharpness consequently agree, using the admitted SRC-CATALOG identity in S-0001. These arguments prove both directions of the final bijection.

## Why this is an actual structural assertion

Generic overlapping partitions can agree pairwise on overlaps while their transitive closure merges distinct classes inside one patch. Here that obstruction is excluded by a specific geometric fact: every three token frequencies are jointly present in one prescribed patch. The proof does not assume a global partition, does not assume independence of local class bits, and does not assign fresh independent bits to local classes. Once pi is glued, every one of its global classes receives one shared bit exactly as in S-0001.

The theorem retains orientation: (a,0) and (a,1) are separate labelled tokens throughout. It is compatible with arbitrary global class counts, parallel frequency edges, singleton classes, disconnected class graphs, high degree, and classes absent from some H. It makes no graph-shape exclusion and therefore does not contradict the route's preparatory examples.

## Exact gap and decisive next test

This is a proved candidate compatibility lemma, not a bound on A_4 and not a target-equivalent inequality asserted without proof. It replaces the warning that pairwise overlap compatibility might fail by an exact sufficient condition specific to all fifteen rank-three patches in dimension four. Its statement does not imply the desired score bound by itself.

The remaining gap is to show that every compatible family of literal-nonsharp separated rho_H has sufficiently small global score. No inequality gaining the missing 3/32 over the admitted local-gap incidence bound has been established.

Smallest known obstruction to this precise lemma: none; the supplied proof rules out an obstruction. A decisive next structural test is whether reducing the overlap data to lower-order restrictions preserves this exact gluing property. Specifically, attempt the same reconstruction from rank-two frequency subspaces and either prove transitivity or exhibit the smallest labelled separated family whose rank-one overlaps agree but whose prescribed equalities force a forbidden merge. This tests the minimum overlap information an eventual literal-catalog argument must retain. Any subsequent score argument must still retain full literal rank-three catalog membership and global class bits.

## Dependencies and audit boundary

- S-0001: definitions of tokens, restrictions, separation, literal catalog and none-sharpness; fixed campaign statement.
- SRC-CATALOG as admitted in BASELINE_PROVED_P0001.md P-0001: inherited promoted catalog identification. Used only to translate literal catalog exclusion into the word nonsharp.
- Elementary finite-dimensional linear algebra: the span of at most three vectors has dimension at most three and extends to a three-dimensional subspace of V; proof of the needed gluing step is written above.
- No numerical rank-three gap theorem, prior candidate calculation, or unstated overlap theorem is used in the new proof.

All new assertions are candidate and self-checked on paper only. No executable computation, external source, or cross-family review has run.

## Full actual input manifest and outputs

Actual mathematical inputs read:

1. `STATEMENT.md` — S-0001.
2. `ROUTES/LOCAL_STRUCTURE/RESTART_W1_v2.md` — replacement amendment.
3. `ROUTES/LOCAL_STRUCTURE/SEARCH_BRIEF_W1_v1.md` — IW1-LOCAL-0001.
4. `ROUTES/LOCAL_STRUCTURE/BASELINE_AUDIT_AC0001.md` — AC-0001.
5. `ROUTES/LOCAL_STRUCTURE/BASELINE_FAILED_F0001.md` — F-0001.
6. `ROUTES/LOCAL_STRUCTURE/BASELINE_PROVED_P0001.md` — P-0001.
7. `ROUTES/LOCAL_STRUCTURE/KILL_BRIEF_v1.md` — KB-0001.
8. `ROUTES/LOCAL_STRUCTURE/KILL_DELIVERABLE_v1.md` — KD-LS-0001-v1, candidate.

Root messages only supplied administrative assignment/resumption instructions. No other mathematical files, existing agent conversation, external source, sibling route, root registry, CANDIDATES, or AUDITS were read. Initial artifacts were authored in this assignment, not imported as premises.

Exact output versions so far:

- `ROUTES/LOCAL_STRUCTURE/INPUT_MANIFEST_W1R2_v1.md`.
- `ROUTES/LOCAL_STRUCTURE/WORKING_W1R2_v1.md`.
- `ROUTES/LOCAL_STRUCTURE/SEARCH_DELIVERABLE_W1R2_v1.md` — this immutable substantive proof.

Any extension or correction will be saved to v2 or later without mathematical edits to this version.
