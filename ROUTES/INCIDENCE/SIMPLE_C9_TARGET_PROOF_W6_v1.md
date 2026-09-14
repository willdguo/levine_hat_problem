# Connected simple C9 all-low theorem — W6 v1

Status: self-audited only. Paper proof; no mathematical execution or new independent-wave credit. The rank-four bound for eight vertices used below is proved in SIMPLE_C8_PROOF_W6_v1.md and depends only on minimum degree at least two, not on the absence of bridges.

**Theorem.** Every connected simple class graph on nine vertices with fifteen labelled edges and with every actual original rank-three local score at most5 satisfies A4<=171/16. The proof supplies p>=47/128 when the minimum degree is at least two, p>=93/256 for a sole bridge with a leaf, and p>=3/8 for the other bridge cases. The first two bounds do not prove the stronger auxiliary p>=3/8 statement.

## Minimum degree at least two

Write n4 for the number of rank-four seven-edge local graphs, I for all vertex/hyperplane isolations, and J for the number of rank-four planes of type K4+K2. The rank-four classification gives4n4-J<=I. Each global K4 contributes to at most one J, so J<=K, the global K4 count. We prove I+K<=30 and therefore n4<=7.

Let t be the number of degree-two vertices. Every other vertex has degree at least three and at most eight, and contributes at most two to I; a degree-five-or-higher vertex contributes at most one. A degree-two vertex contributes at most four. These isolation bounds are uniform over the actual frequency placement, as proved in the C8 note.

There are at most seven degree-two vertices: eight would leave one vertex whose degree, by the total degree sum30, is14, impossible. For t=7 the two other degrees are8,8, so I<=30 and K=0. For t=6 the other three degrees sum18, so at most one can be at most four (otherwise the sum is at most4+4+8=16). Hence I<=24+4=28 and K=0. For t=5 the other four degrees sum20, so at least one is at least five; I<=20+7=27 and K<=1. For t=4 the other five degrees sum22, so at least one is at least five; I<=16+9=25 and K<=5, since all K4s lie on those five other vertices.

For t=3, I<=24. Deleting the three degree-two vertices leaves six vertices and9+e_LL edges, where e_LL counts edges between deleted vertices. Connectedness excludes e_LL=3, since that would be a component consisting of a triangle of degree-two vertices. Thus at most eleven edges remain and K<=5 by the six-vertex twelve-edge bound in the C8 note. This gives I+K<=29. For t=2, I<=22 and deleting those vertices leaves seven vertices with at most twelve edges, so K<=5 and I+K<=27.

For t=1, I<=20; deletion leaves eight vertices with thirteen edges, which have at most six K4s. To verify this small clique bound, take a vertex of degree at most three. Degree at most two leaves the seven-vertex thirteen-edge bound K<=6. Degree three loses at most one K4 and leaves seven vertices with ten edges; these have a vertex of degree at most two, so deleting it loses no K4 and the six-vertex ten-edge bound gives at most five. Thus K<=6 and I+K<=26.

Finally t=0 gives I<=18. The degree sum forces a degree-three vertex, and deleting it loses at most one K4 while leaving eight vertices with twelve edges. Such a graph has at most five K4s: delete a vertex of degree at most three; degree at most two leaves the seven-vertex twelve-edge bound, and degree three leaves seven vertices with nine edges, which have a degree-at-most-two vertex and hence at most the six-vertex nine-edge bound of two K4s. Thus K<=6 and I+K<=24. This exhausts t and proves the claimed upper bound30.

The cut quotient has256 states. A rank-four good subspace has fifteen nonzero states, and every other local rank is at least five and has at most seven. The good-cut count is therefore at most1+15n4+7(15-n4)=106+8n4<=162. Hence p>=94/256=47/128.

## Bridges and leaves

At most three bridges are possible. Removing b>=4 bridges would leave at least11 simple edges at total graphic rank at most4, contradicting the maximum10; further bridges only worsen the corresponding edge-versus-rank inequality.

If there are exactly two bridges, a rank-four local graph contains at most one: removing two would leave five simple edges at rank at most two, whose maximum is three. At most four hyperplanes avoid both bridge labels, since two distinct nonzero labels give independent equations a dot z=b dot z=1. For each bridge, at most one rank-four hyperplane contains it: the other six edges would be K4, and two K4 edge sets never have exactly two common edges, as required for two hyperplanes sharing that bridge to meet in three labels. Consequently n4<=4+1+1=6, the good-cut count is at most154, and p>=102/256=51/128>3/8. Three bridges are already covered by W5's p>=55/128, or by its same bridge-frequency counting proof.

It remains to consider a graph with one bridge and minimum degree one. There is exactly one leaf. Deleting it and the bridge leaves a connected simple eight-vertex graph with fourteen edges and no bridges, hence with minimum degree at least two. Add any missing unordered edge on these eight vertices, and assign it the original bridge frequency. The resulting fifteen-edge simple graph has minimum degree at least two, so the proved C8 rank-histogram lemma gives at most eight rank-four hyperplanes. On planes avoiding the bridge label the local rank is unchanged. On planes containing that label, the original bridge always adds one to the rank of the core edges, while the added edge increases it by at most one. Thus every original rank-four plane is rank four in the completed graph (all local simple ranks are at least four), and the original n4<=8.

The eight good subspaces whose hyperplanes avoid the bridge all contain the same nonzero bridge cut. Relative to summing their nonzero-state counts this gives at least seven excess copies. The full good-cut count is therefore at most106+8*8-7=163, proving p>=93/256.

A graph with no leaves already falls under the preceding minimum-degree case, whether or not it has a bridge. A graph with two or more leaves has at least two bridges and is covered above. Thus all connected simple C9 graphs are included.

## Exact original-score compensation

The actual global score satisfies N=512 A4 in Z: it is the sum of512 integer row maxima under the original nine class bits. The original-state paired-loss identity gives E Delta>=p/2, and the hypothesis on the fifteen actual local scores gives7A4<=75-E Delta. The weakest new probability bound93/256 therefore yields

    7N <=75*512-93=38307.

Since7*5472=38304 and7*5473=38311, N<=5472, or A4<=5472/512=171/16. This rounds the actual nine-class score; it never substitutes the cut rank eight for the class count nine. Equivalently the sufficient probability threshold is the strict inequality p>89/256, which all bounds above meet.

No frequency placement or orientation is omitted. Graph ranks alone are not claimed to determine the local scores: the hypothesis is explicitly on the actual original local scores, and their sum is the only score input. This theorem does not prove the high-local branch, nor does it establish or refute p>=3/8 in every C9 subfamily. Its compensation is the exact original score denominator, not a claim of an orientation-averaged local deficit.
