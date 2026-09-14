# W3 repeated-outside-pair family certificate v2

Status: self-audited, paper proof. The immutable v1 gives a complete proof for a common pair with at least one endpoint absent from the seed. This version retains that theorem and adds all common old pairs. The branch using a common old pair absent from the seed's edge list explicitly inherits W5 catalogue completeness; it is not a dependency-free fixed-seed proof.

## Retained fresh-endpoint theorem

For seed loss l, k common ordered outside pairs, 4<=k<=8, and at least one endpoint absent from the seed,

`L(full)>=l+(k-4)(7/4-l)/8`.

The proof in v1 uses zero-row excess `g0=F_seed(0)-delta_seed`, with `0<=g0<=4` and `E g0=7/4-l`. On activity, nonzero seed rows incur at least k-4 new mismatches, while zero incurs none. Thus the increment is at least `I min(g0,k-4)`, and conditional activity probability is exactly 1/2. For k=6 this is at least 77/128 for the eight M/N seeds and 157/256 for U. All remaining outside pairs are arbitrary.

## Old-pair identity

Now U,V are two distinct actual seed classes, and let m be the number of seed frequency edges with **unordered** endpoints {U,V}. Let I=1[e_U!=e_V]. Let rho' denote the seed partition obtained by identifying U and V, solely for this analytic conditional expectation; it is not a permitted step in the extension tree. Define l' as its expected minimum active mismatch with the same seven frequencies, allowing the m formerly U–V edges to become inactive loops. No separated score normalization for rho' is presumed when m>0.

For every seed edge not having both endpoints U,V,

`Pr(I=1, e_tail=1,e_head=0)=1/8`.

If it meets neither class this follows by independence of four bits; if it meets one, fixing the edge's two bits leaves the other of U,V as an independent bit that differs with probability 1/2. For each of the m edges with endpoints U,V, its (1,0) endpoint event already forces activity I, so this probability is 1/4. Therefore

`E[I F_seed(0)]=(7+m)/8`.

Conditioning on e_U=e_V has probability 1/2 and gives exactly the fair cube of rho'. No other class is changed, and every row mismatch is literally the merged cube's mismatch. Consequently

`E[(1-I) delta_seed]=l'/2`,

`E[I g0]=(7+m)/8-l+l'/2`.

The six-common-pair geometric argument of v1 needs no activity independence and gives the pointwise increment at least `I min(g0,2)>=I g0/2`. Thus every completion satisfies

`L(full)>=7/16+l/2+m/16+l'/4`.                 (1)

This conditional-merge identity does not license merging existing classes in a search or invoke loss monotonicity under merging. It is an exact slice of the original bit cube.

## All common old pairs already present in the seed

If m>=1, nonnegativity l'>=0 alone gives the following dependency-free family bounds once the literal seed losses are known:

| Seed | Lower bound for full loss | Upper bound for A4 |
|---|---:|---:|
| M1–M6,N3,N7 | 39/64 | 681/64 |
| U | 79/128 | 1361/128 |

Both upper bounds are strictly below 171/16. They include both orientations of the common pair; I and m do not distinguish them. The other two outside pairs are arbitrary, and all old class identities remain permanently distinct in the actual partition.

## Absent old pairs, with an explicit catalogue dependency

If m=0, identifying U,V creates no same-class complementary pair. Thus rho' is a separated rank-three partition. The full W5 catalogue theorem implies every such partition has A3<=81/16: scores at most five already satisfy this; its complete above-five list has maximum 81/16. Hence l'>=3/16 by separated normalization.

Substituting in (1) gives:

| Seed | Lower bound for full loss | Upper bound for A4 |
|---|---:|---:|
| M1–M6,N3,N7 | 19/32 | 341/32 |
| U | 77/128 | 1363/128 |

These are also strictly below 171/16. **This branch depends on W5 completeness at its existing self-audited status.** An independent proof of its finitely many merged local scores, or of the universal rank-three bound, would remove that catalogue-completeness dependency from this family theorem. The fresh and m>=1 cases do not use it.

Together the three cases cover every legal choice of the common pair: two distinct old classes, one old and one fresh, or two fresh classes. Therefore, conditional on the declared W5 local bound, **six outside frequencies sharing any one ordered pair of distinct class identities certify all nine seed extension families**. This still does not cover six arbitrary endpoint pairs or every full extension tree.
