# Seven-leaf anchor with one replacement per exterior

Let \(H\) be the maximizing three-generator anchor, \(L=16/5\), and \(G=\{y:B(y)>L\}\). Suppose its seven prescribed interior edges form a star with seven different leaves. A chart of the following type has a hub \(h\), seven known leaves \(p_v\) at \(v\in H\setminus\{0\}\), and an exterior hub \(b\) outside these eight hats. Write \(c\) for the exterior formal position of the hub edge. The oriented interior edges go from \(h\) to \(p_v\). The exterior edge at \(v+c\), for each nonzero \(v\in H\), goes from \(b\) to a leaf \(p'_v\). The two leaf lists agree except at at most one position. At a changed position the new leaf can be any different old leaf or a new physical leaf distinct from the two hubs. The hub and the possible replacement depend on the chart. Usual global orientation and Walsh changes in the formal chart are allowed.

**Theorem.** If every chart in \(G\) has this type then \(\mathbb E B\le16/5\). Among the 117 physical classes above the cutoff in quotient ranks one through five, three admit a seven-leaf star anchor. All three have this type. Their exact raw class values are \(727/224\) for the book, \(411/128\) when a leaf is identified with another old leaf, and \(825/256\) when a leaf is replaced by a new one.

For the classification [star_profiles.py](star_profiles.py) tests all fifteen anchor hyperplanes per surviving canonical class, compares physical vertices including multiplicity, and checks the orientations and all fourteen leaf incidences. Each of the three listed representatives has just one star hyperplane. Its seven nonzero interior positions can be relabeled by any linear automorphism of \(H\). The shared physical interior is fixed, so the relative reorientation on \(H\) must be trivial after both charts have been oriented outwards from the unique hub. The same sign and phase argument as in [BOOK_PRODUCT.md](BOOK_PRODUCT.md) applies. In particular independently choosing each exterior generator at its hub edge changes the product positions only by a translation. Under these choices the two decoded frequencies agree on \(H\), and at its eight positions the product signs are \(\chi_r(v)(-1)^{1_{r\ne s}}\), up to fixed witness reversals.

For any individual chart let \(F_x\) be the unweighted sum of the fourteen leaf scores with their formal characters and let \(d_x(r)=\max_u F_x(u)-F_x(r)\). A uniform price on the seven nonzero exterior normals annihilating \(c\) assigns weight \(4/7\) to each leaf edge and zero to the hub edge. Since every normal exterior scores at least \(B(y)\) for the actual decoder, this gives
\[
 C_y=\tfrac47\mathbb E\max_r F_X(r),\qquad
 \mathbb E d_X(r_y(X))\le\tfrac74\big(C_y-B(y)\big).
\]
The constants \(C_y\) for the three chart types are \(727/224,207/64,727/224\), respectively, computed by exact summation over the physical signs. This price is also valid for the two classes with sharper raw prices.

For a pair of charts with constants \(C_y,C_z\), put \(D_X=d_X(r)+d'_X(s)\), \(t_0=(7/4)(C_y+C_z-2L)\). Check the same grouped endpoint inequalities as in BOOK_PRODUCT.md with this \(t_0\). Every group has a nonnegative price and the total price is at least \(1/2\). The resulting bound is
\[
 L-B(yz)\ge\tfrac78\big[(B(y)-L)+(B(z)-L)\big].
\]
If the minimum possible mean loss is already at least \(t_0\), both charts cannot be high. Averaging the other cases on \(G\times G\) and applying its product density bound \(1/\Pr(G)\) pays the entire upper-tail excess.

To see that the finite comparison covers all placements, index the old leaves by the seven nonzero vectors of \(\mathbb F_2^3\). A template is determined by no change, one designated position with a fresh leaf, or one ordered pair of distinct nonzero vectors for a change to another old leaf. For two templates, all shared vertices outside the anchor are specified by a set partition of their two hubs and their zero, one or two fresh leaves, with a fresh leaf distinct from its own hub. This includes the case where it equals the other chart's hub. The two charts can be exchanged. Simultaneously applying one of the 168 linear automorphisms on \(H\) also preserves the old physical law and permutes the eight product positions. These actions and the renaming of external physical vertices are the entire quotient used by [star_pairs.py](star_pairs.py). The resulting 53 cases cover the 2,991 template placements prior to quotienting. The [transcript](star_product.jsonl) has 52 passing product bounds and one incompatible mean loss. It uses 41,144 endpoint-prefix checks. The known rank classes and their unique star normals are recorded in [star_profiles.json](star_profiles.json).

    python3 -B star_profiles.py
    python3 -B star_pairs.py

## Two disjoint stars

Suppose the seven interior edges make disjoint stars with three and four leaves. Their hubs \(h,b\) and their seven different leaves \(p_v\) are now fixed. Assume that the three positions at the degree-three hub form the nonzero vectors of a plane \(D\subset H\), and that in every large chart the position \(c\) of the hub edge is exterior. At \(v+c\) require the edge from the hub opposite the one at \(v\) to \(p'_v\), allowing at most one change to the old leaf list as in the preceding theorem. All fourteen non-hub edges point outwards after Walsh normalization.

Under these assumptions \(\mathbb E B\le16/5\). Use the same fourteen-edge price and the same pair estimate, now with the two hubs fixed and distinct. The chart bases may send \(c\) to the shared model value 6 independently. On \(H\) their common basis change can normalize the three degree-three positions to the even nonzero indices \(2,4,6\) inside the seven-slot indexing of the checker. Its stabilizer in \(\operatorname{GL}(3,2)\) has order 24: the plane has six invertible maps and a point outside the plane has four possible images. With the two hubs fixed, fresh leaves can be identified only with one another. The resulting 89 orbits cover 1,303 two-chart placements. The [exact transcript](two_star_product.jsonl) passes on every orbit after 89,008 prefix checks. The verifier recomputes each chart’s raw uniform price separately before forming the loss budget, including when the substitution moves to the other hub.

The [physical profile check](two_star_profiles.json) records 21 such hyperplanes among the 117 high canonical rank-one through rank-five classes. Seven are in the book and seven in the split-leaf class of raw value \(825/256\). The other seven are divided into four and three in two distinct classes, both of raw value \(411/128\). In each case the checker verifies the common plane and the complementary position \(v+c\) directly.

    python3 -B star_profiles.py --two
    python3 -B star_pairs.py --normal 3
