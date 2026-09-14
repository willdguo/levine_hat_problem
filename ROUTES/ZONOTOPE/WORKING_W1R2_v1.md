# Candidate working record — ZONOTOPE-W1R2-v1

Status: candidate and incomplete. Saved immediately after the allowed input reads, before further proof exploration. This does not establish S-0001, and earns no status or wave credit on its own.

The target remains: every all-separated rank-four partition with fifteen nonsharp induced rank-three restrictions has A_4 <= 171/16.

Allowed inputs are recorded in `INPUT_MANIFEST_W1R2_v1.md`. The kill deliverable supplies a self-audited warning that neither a covariance-only relaxation nor unconditional merge monotonicity is enough. Any reused identity will be proved in the deliverable rather than promoted by citation.

Bounded direction: seek an exact direction-specific transformation using the original independent class signs, or a sharp structured special-class bound, and state the exact obstruction to extending it. No executable computation is currently proposed or registered. Paper proof only.

## First saved mathematical piece

Candidate, self-checked on paper: for d >= 2 every all-separated partition with exactly three classes satisfies

    A_d <= (2^d-1)/2 + 3*2^(d-4),

and equality is attained. In particular A_4 <= 21/2 for C=3. For C=2 the exact maximum is (2^d-1)/2 + 2^(d-3), hence 19/2 at d=4.

Proof ingredient: define q_c(x) = sum_a B_(c,a) chi_a(x). Every q_c or sum over a class subset has Fourier coefficients in {-1,0,1}. Its range is at most 2^d, since two distinct rows differ on exactly 2^(d-1) nonzero frequencies. For C=3, the eight independent class-sign outcomes consist of two zero processes and three opposite pairs of processes +/-2q_c. Thus E max F = (1/4) sum_c range(q_c) <= 3*2^(d-2). The standard normalization follows directly from the original token definition and will be reproved in the finished deliverable.

Equality construction: write a=(a_1,a_2,...,a_d), and use endpoint pairs (1,2) for (a_1,a_2)=(1,1) or (0,0), (1,3) for (1,0), and (2,3) for (0,1). All nonzero a are included. The three q_c attain range 2^d on row pairs (0,e_1), (e_1,e_1+e_2), and (e_1+e_2,0), respectively. Every rank-three restriction has at most three classes, so no such restriction can belong to the supplied sharp catalog, whose templates each have at least four classes.

The detailed proof is being preserved in SEARCH_DELIVERABLE_W1R2_v1.md. Extension beyond C=3 is not proved. No executable computation was used.

## Second saved mathematical piece

Self-checked on paper after v1 was frozen: for C=4, let d_c be class-graph degrees, and k_1,k_2,k_3 the three balanced-cut sizes. The exact complementary-sign pairing and range capacity bound give

    E max F <= (1/4)[sum_c min(d_c,8) + sum_j min(k_j,8)].

Thus the rank-four target holds whenever sum_c(d_c-8)_+ + sum_j(8-k_j)_+ >=3. Every edge contributes two to total degree, so sum_c d_c=30.

A stronger joint bound handles every bipartite four-class graph: E max F<=25/2 and A_4<=85/8=170/16. If a bipartition has sides of sizes 1 and 3, the center degree is15, giving singleton-range half-sum<=8+15=23 and balanced half-sum<=24, hence E max F<=47/4. If a bipartition has sides 2 and2, one balanced cut uses all frequencies and the other two have disjoint supports partitioning the fifteen frequencies. For any Fourier sums with disjoint frequency supports, the sum of their half-ranges is<=12 in dimension4: row-difference supports are A_z={a:a dot z=1}; two distinct such sets have union size12, and equal ones have size8. Combining singleton half-sum<=30, the full balanced cut<=8, and the complementary pair<=12 gives total<=50, hence E max F<=50/4.

All details, the general disjoint-support lemma, and the exact remaining nonbipartite/high-class gap are preserved in SEARCH_DELIVERABLE_W1R2_v2.md. No executable computation was used.
