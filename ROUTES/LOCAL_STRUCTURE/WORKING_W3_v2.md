# LOCAL_STRUCTURE W3 early proof extension — v2

Frozen candidate derivation. No mathematical computation has run. This extends, rather than edits, v1.

## Exact new outside-template witness

In S-0001 frequency order use ordered endpoint classes

`N=(01,02,03,04,14,24,35)`.

Its graph is a diamond (two triangles sharing the 04 edge) with a two-edge tail 0–3–5. It has six classes. T4, the only six-class template, has degree multiset (4,4,2,2,1,1), whereas N has (4,3,2,2,2,1). It is therefore outside all template graph orbits.

The exact score is `A3(N)=161/32`. The paper calculation is being expanded in the deliverable. Its essential facts are these. The graph cycle space is spanned by the frequency lines {1,4,5} and {2,4,6}. Its 32 cut vectors have orientation-free range total 100. All seven balanced-four cuts have even selected-endpoint parity. There are six five-cuts; the ones omitting {1,2} and {5,6} have odd parity on their unique balanced four-subsets, and the other four have even parity. Thus the actual range total is 98, and the complement-pair identity gives `A3=7/2+98/64=161/32`.

For an explicit balanced-parity check, assign vertex potentials (0,1,2,3,4,4) to the six classes. Each edge frequency is the XOR of its endpoint potentials. Balanced class cuts are exactly the selections `(0,x,y,x+y,z,z)` modulo all-class complementation, for x,y,z in F2. Their selected-endpoint parity is identically zero: the four z terms, two xz terms, two yz terms, and the remaining x+y+x+y cancel.

The five-cut calculation retains the actual constants. Removing the unique extra frequency 7 toggles the leaf class 5, changing no retained endpoint. Removing frequency 3 toggles the tail {3,5}, reversing the selected constant only on retained frequency 7. This causes exactly the two odd five-cut parities stated above.

## Orientation-free graph filter

Let Z be the graph's binary cycle space, with its seven coordinates the actual frequencies. For a nonzero cycle-space vector z define W(z) by its support:

| Support | W |
|---|---:|
| size 2 | -5 |
| size 3, frequency XOR zero | 13 |
| size 3, frequency XOR nonzero | -3 |
| size 4 | -1 |
| size 5 | 1 |
| size 6 | 3 |
| size 7 | -11 |

Then the orientation-free range bound is

`A3 <= 7/2 + [375 + sum_(z in Z minus 0) W(z)]/256`.

It applies to disconnected graphs and every orientation because the cut vector is uniform on Z-perp and the bound replaces each actual range by its largest value for that crossing set. Component bits have not been declared irrelevant to the actual range.

For cycle rank zero this gives `1271/256<5`. For cycle rank one, score at least 5 forces a triangle whose actual frequency labels XOR to zero, and every such graph has bound `321/64<161/32`. For cycle rank two, score at least 161/32 forces either two dependent triangles sharing one edge (a diamond, plus two bridges), or a theta with path lengths 1,2,4 and a dependent short triangle. A parity obstruction in the theta's five-cuts lowers its true bound to 5. For diamond plus bridges, the balanced parity polynomial and independent component bits force all connected configurations except opposite diamond leaves and a two-edge tail at a diamond branch vertex below or equal to 5. The opposite-leaf configuration is T4; the tail configuration is N above, up to the specified label-preserving linear transport. The final proof will state and justify these reductions without identifying separately labelled overlap tokens.

No global compatibility, global target proof, independent review, or promoted status is claimed. The next deliverable will include all seven exact six-token overlap restrictions of N, to expose the concrete missing global compatibility test.
