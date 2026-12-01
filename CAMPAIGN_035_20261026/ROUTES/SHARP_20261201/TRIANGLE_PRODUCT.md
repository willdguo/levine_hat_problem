# A sharp-level obstruction to a pointwise product comparison

The product of two exceptionally high exteriors can have a strict ordinary-coset deficit; the amount needed to pay for their excess at the endpoint can nevertheless fail pointwise, even for the cyclic strategy. A failure at the third block already suffices.

Use three disjoint triples, with the cyclic first-mixed selector and a fixed fallback on all monochromatic triples. Write a sign word as a binary mask, with a one for a negative sign. If the first mixed triple of an observed output word is its \(k\)-th, its half-range is
\[
 R(y)=\tfrac12 4^{1-k},\qquad k=1,2,3.
\]
It is zero if every triple is monochromatic. In fact the first-moment row for input position \(i\) on block \(k\) has two nonzero coefficients \(\pm 4^{1-k}/4\) on the associated output triple. Previous triples are seen only through their mixed flags and contribute zero conditional means; a monochromatic selected block gives no contrast. The fallback cell is even under negation and has no first moments. The range on a mixed triple therefore has the given magnitude, with every later contribution strictly smaller.

Take the three-generator anchor that flips the first two coordinates of the first triple and the first coordinate of the second triple separately. Its seven nonzero interior points have six mixed first words and one mixed second word, for interior sum \(25/8\). This is maximal for the specified rule: for any three-generator anchor the first-head contrast map has rank at most two. If its rank is at most one, at most four of the eight positions have range \(1/2\), with all others at most \(1/8\). At rank two the two positions with monochromatic first head include the zero position with zero range, leaving at most \(1/8\) from the other. Thus the bound is attained, including among noninjective maps.

Let \(y\) flip just the second coordinate of the second triple, and let \(z\) additionally flip the first coordinate of the third triple. In both translated anchors the two positions with monochromatic first head have mixed second head, hence
\(B(y)=B(z)=13/4\). The product \(yz\) flips just the specified third-block coordinate. Its exterior sum is
\[
 B(yz)=6(1/2)+1/8+1/32=101/32 .
\]
In particular
\[
 B(y)+B(z)+2B(yz)=205/16=4(16/5)+1/80 .
\]
The universal pointwise product inequality with right side \(4(16/5)\), which by averaging would compensate a high coset by products of pairs of high cosets, thus fails. The example also defeats a version using any fixed even number of high factors and only their average exterior value: take all factors equal to \(y\) except for one \(z\). This is an obstruction to that proposed proof route. It provides no counterexample to the hat conjecture, nor to a product argument confined to the nine-hat book. At the sharp threshold an additional average or a physical conditional repair is needed in the repeated-triangle branch.
