# The low-rank triangle endpoint at 4921/1524

Let $\ell=4921/1524$, $M=13/4$, and $T=155/48$. For all physical charts of quotient ranks one through five, the classes with raw minimax value strictly exceeding $\ell$ are exactly the original fourteen and the 48 secondary repeated triangles of value $T$. The next largest value is $361/112=\ell-247/42672$. This follows by comparing the exact class prices and attaining decoder tables against $\ell$ in the two complete censuses. The eight-rank obstruction independently excludes quotient rank eight above $16/5$. The rank-six and rank-seven census portions are separate requirements for a global classification.

**Physical anchor.** The 59 triangle classes have three physical sides, each repeated four times on the three cosets outside a common formal plane $Z$. Let $B>\ell$ be the actual least exterior. The twelve equally weighted normals off $Z^\perp$ give an ideal frequency on each mixed head word, with score gap at least 16 in their unnormalized sum. Consequently their unconditional full mixed error $p$ satisfies $p\le(3/4)(M-B)$ for the old eleven and $p\le(3/4)(T-B)$ for the new 48. These certificates also give ideal score $1/2$ at each repeated position. If the fixed anchor contained $Z$, the eight exterior scores would give
$$
 B>8(1/2-2e)=476/127>M,\qquad e=(3/4)(M-\ell)=2/127,
$$
which is impossible. Every admissible triangle interior thus has each repeated triangle side twice and one other edge. The three ideal restricted frequencies are distinct, since their pairwise differences lie in $Z^\perp$ while the anchor normal does not. Two triangle charts with the same fixed anchor therefore have the same physical heads and agree on every projected mixed word: disagreement on one such pattern has probability $1/8>2e$. This reproduces the same three quarter-cylinders and the same three projected label classes. The two cycle classes and the book are exactly the original ones, whose anchor profiles are different from the triangle profile as in the pinned anchor verifier.

**The projected estimate.** Use the notation of the November triangle proof. On the common three mixed cylinders, $\eta$ is the mass of a wrong anchor restriction and $q'(y)$ counts a wrong lift of the correct restriction. These errors partition the mixed error, so $q'(y)+\eta=p$. For each original class the original 132 integer certificates therefore apply with their existing bound $q'(y)+\eta/4\le(13/32)(M-B)$. For any secondary class use $\ell<B\le T$ to get
$$
 q'(y)+\eta/4\le p\le\tfrac34(T-B)
 <\tfrac34(T-\ell)=1/8128
 <13/1536=\tfrac{13}{32}(M-T)
 \le\tfrac{13}{32}(M-B).
$$
This uses the same common ceiling $M$ as the original triangle proof. Every old or secondary triangle above $\ell$ now satisfies both required estimates with that ceiling.

**Endpoint constants.** If all extensions with $B>\ell$ are triangles from these 59 classes, their common-cylinder compression gives $8w\le T$. Indeed replace the numerical constants of the November argument by $d=M-\ell=8/381$, $e=2/127$, $\kappa=13d/32=13/1524$, and $s=\min(e-\eta,\kappa-\eta/4)$. In the no-heavy class, $1/4-\eta>23s$ follows from $1/4-e-23\kappa=29/762>0$, allowing eight disjoint sign tests. In the light-mass branch, $\eta+7s\le7\kappa<1/16$, with slack $17/6096$; hence the same convex transfer gives the factor $2^{-7}$. In the repair branch $3/8+(13/32)/16<\ell/8$. The resulting value is exactly $\ell+d/128=155/48$. For $s=0$ with a nonempty high set, the strict $B>\ell$ and both actual error inequalities would force $s>0$; the empty high set obeys the bound immediately.

Run check_triangle_endpoint.py for the pinned low-rank receipts, complete interval checks, the mixed-word and ideal-score tables for all 59 triangles, and exact endpoint arithmetic. The numeric census can be regenerated using the entry points in STATUS.md.
