# First-nonmonochromatic five-hat blocks

For each side fix an ordered partition of its physical hats into disjoint blocks of size five. Suppose each player, on seeing that the other's first nonmonochromatic block is numbered $m$, selects a hat in block $m$ on their own stack. The choice of position inside that block may depend measurably on the entire observed stack. Under this block-selection rule, the sharp value is $7/20$.

Write $m,n$ for the first nonmonochromatic blocks in $Y,X$ respectively. These indices are unchanged by global sign reversal. If $m<n$, Alice's two output hats lie in the monochromatic $X$ block $m$, so her half-difference vanishes. If $n<m$ Bob's half-difference vanishes. Thus $u=\mathbb E AB$ receives contributions only when $m=n$.

Fix $j$. Condition on the event that all of the first $j-1$ blocks on both stacks are monochromatic. This event has probability $256^{-(j-1)}$. In this conditional experiment each old monochromatic block can be represented by one independent fair sign, while all the remaining hats retain their independent fair law. The representation commutes with global negation.

Within this experiment complete each rule to a fixed five-output rule. On seeing a mixed block $j$ use the original choice, and on seeing a monochromatic block $j$ use a fixed label in the corresponding output block $j$. The product of the completed directed half-differences equals the original one when $m=n=j$. It vanishes on every remaining current-block configuration because a monochromatic physical output block makes every arrow in it vanish. Thus the local completed correlation is exactly the conditional contribution from $m=n=j$. The sharp one-sided five-output bound applies even though each completed rule may inspect the rest of its stack, and gives at most $51/128$.

Sum over the disjoint events $m=n=j$ to obtain
$$
 u\le \frac{51}{128}\sum_{j\ge1}256^{-(j-1)}
   =\frac{2}{5}.
$$
Almost surely both stopping indices are finite, since a block is monochromatic with probability $1/16$. Repeating the explicit five-output bow-tie rule within the first observed nonmonochromatic block attains every local bound. Its stand-alone correlation already vanishes whenever either current block is monochromatic. Hence $P=(1+u)/4=7/20$ is sharp.

This result permits arbitrary inspection for the within-block choice. Its hypothesis prescribes the output block on each input.
