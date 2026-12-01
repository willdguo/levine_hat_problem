# Separating the repeated triangle at the sharp cutoff

Fix the seven physical witnesses of a maximizing three-generator anchor. Suppose one of its extensions is one of the 102 repeated-triangle classes in the full rank-one through rank-five catalogue and has $B>16/5$. None of the other fifteen surviving classes in that catalogue can then occur at the same anchor with $B>16/5$.

Let $Z$ be the common plane whose three other cosets carry the repeated triangle. On the mixed words of its three physical hats the ideal frequency makes each repeated half-difference times its character nonnegative. For each of the 102 classes its unconditional error on those words satisfies
$$
 q\le \tfrac34(M-B)<\tfrac34(13/4-16/5)=3/80 .
$$
Here $M$ is the exact raw value; the twelve-normal certificate and the ideal signs are checked by triangle_structure.py. On the twelve repeated positions every observed score is at least $1/2-2q$. Thus the anchor cannot contain $Z$, since otherwise its eight exterior scores would sum to more than $8(1/2-2(3/80))=17/5>13/4$. The seven interior pairs contain each repeated triangle edge twice and one distinct edge.

Of all fifteen possible hyperplanes in each of the fifteen other surviving types, only one has this incidence pattern. It is the hyperplane with normal $a=6$ in the seven-hat chart whose stored raw record is shown in check_collision.py. Its repeated interior positions are $J=\{1,6,7,8,14,15\}$, numbering positions from one. All these statements are invariant under relabelling physical hats and applying a linear transformation to the formal positions. Walsh shifts translate the frequencies and their matching orientation signs together; global reversal is absorbed by $X\mapsto-X$.

Write $I_x(r)=1$ if at least one of the six products $A_j(x)(-1)^{r\cdot j}$, $j\in J$, is negative, and zero otherwise. On each input, the restricted frequency on the physical anchor is common to both extensions because both use the same physical output label $g(X)$. The half-differences on the anchor are also fixed. A correct mixed triangle prescription forces $I_x=0$, and on a monochromatic triangle all six contrasts vanish. Consequently the seven-hat chart's actual decoder satisfies $\mathbb E I_X(r(X))\le q$.

In formal normal order $1,\ldots,15$ use the vector $n=(1,0,0,0,2,0,1,1,0,0,0,2,0,1,0)$, with mass eight, and let $b_j$ be the sum of its weights on exteriors containing $j$. Exact summation over the 128 words of the seven hats gives
$$
 \mathbb E_X\max_{r\in\mathbb F_2^4}
 \left(\sum_j b_j A_j(X)(-1)^{r\cdot j} -12 I_X(r)\right)
 =3208/128=401/16 .
$$
Thus $8B\le401/16+12q$, giving $B\le2041/640<16/5$. In particular the one profile collision cannot occur together with a large triangle. The calculation uses a common-decoder error forced by the other chart. Imposing only the requirement that the apparently colliding anchor be a minimizing exterior still allows the full $205/64$, as witnessed by classes/colliding-anchor.json.

Run check_collision.py for all profile tests and the integer price. Ranks six and seven remain open. The separate rank-eight exclusion leaves no charts above the threshold there.

The rank-six census subsequently produced four more classes, each with at most one repeated physical edge. These fail the triangle interior profile on every hyperplane. Ranks seven and eight yield none. Consequently the separation above applies to the entire sharp catalogue of 121 classes. check_collision.py now verifies this full scope.
