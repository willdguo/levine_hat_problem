# The rank-eight quotient at \(16/5\)

**Proposition.** Suppose all fifteen positions are active. In the quotient orbit with basis \((1,2,4,8,16,32,64,1920)\), every physical chart with a common decoder has minimum exterior \(B\le16/5\). This applies to every physical rank in that orbit. The sharp quotient census identifies this orbit as its sole rank-eight survivor of the ordinary leader test.

Let \(S\) be the physical cut space and \(D=\{H_a:a\in\mathbb F_2^4\}\), where \(H_a=\{v:a\cdot v=1\}\). Identify binary vectors with subsets of the fifteen formal positions. A fair physical sign assignment gives a uniform cut \(c\in S\). For a given assignment, the sign of each active contrast is \(\epsilon_v\in\{-1,1\}\), and the contrasts outside \(c\) vanish. Put \(M_r=\sum_{v\in c}\epsilon_v(-1)^{r\cdot v}\). Pair the assignment with its global sign reversal. The largest achievable signed total averaged over this pair is
\[
 \tfrac12(\max_r M_r-\min_s M_s)
 =\max_{a,r}\sum_{v\in c\cap H_a}\epsilon_v(-1)^{r\cdot v}.
\]
Consequently \(h(c)=\max_{a\ne0}|c\cap H_a|\) bounds the paired total. Since each position occurs in eight exteriors, mean signed total at most six implies \(B\le 8(6)/15=16/5\).

### The two physical cores

Put \(C=\{1,2,12,13,14,15\}\), with the remaining nine positions \(O=(3,4,5,6,7,8,9,10,11)\). The quotient's eleven coordinates, after setting positions \(1,2,4,8\) to zero by adding a unique simplex word, are \(3,5,6,7,9,10,11,12,13,14,15\). The first seven are free and the last four are equal. Restoring \(D\), the space \(V=S+D\) is defined by even parity on
\[
 (1,12,13),\quad(1,14,15),\quad(2,12,14),\quad(2,13,15).
\]
Indeed each triple sums to zero formally, and the four parity equations have rank three. Thus \(V\) is a three-bit cut space on \(C\) times the full nine-bit space on \(O\).

Each triple is a physical triangle. Its three nonloop edges have even degree at every vertex, forcing them to be the three distinct sides of a triangle. Write \(ab\) for edge 1. The first two triangles have third vertices \(c,d\). If \(c\ne d\), edges 12 and 14 of the third triangle must meet at the same endpoint of \(ab\). Their other endpoints are \(c,d\), so edge 2 is \(cd\). The six edges form a genuine \(K_4\). If \(c=d\), those same two edges must instead be different sides of the physical triangle. Edge 2 is then \(ab\). The three opposite pairs of formal edges coincide physically in pairs, and the core is a doubled \(K_3\). Its nonzero cuts are precisely the three size-four core cuts. This exhausts both cases even when outside edges coincide or share endpoints with the core.

### Genuine \(K_4\)

For at least one of its three \(2+2\) splits \(U\), the four crossing physical contrasts have sign product \(-1\) whenever the core cut is \(U\). To see this, order the four vertices \(0,1,2,3\) and first orient each edge in increasing order. Orienting the cut by placing vertex 0 on its positive side, the three splits have respectively zero, one, and two crossings oriented towards that side. Reversing an edge switches the crossing parity for exactly two of the splits. Reversing all four vertex signs preserves the fourfold product. This proves the assertion for every initial orientation.

Any permutation of the four vertices is induced on the six formal labels by a linear automorphism. Represent the four vertices as \(0,1,12,14\) in their three-dimensional affine span. Their six differences are the core positions. Every vertex permutation is an affine automorphism of this span and its linear part extends to the ambient four-dimensional space. We can therefore take \(U=\{1,2,13,14\}\). The formal XOR of its four positions is zero, so \(\prod_{v\in U}(-1)^{r\cdot v}=1\) for all \(r\). On this physical cut, any candidate \(H_a\) whose restriction to the core equals \(U\) loses at least two in the signed sum. The function
\[
 f(c)=\max_{a\ne0}\left(|c\cap H_a|-2\,1_{\{c\cap C=H_a\cap C=U\}}\right)
\]
bounds the paired total on every assignment. Although the physical signs can vary conditional on \(c\), this penalty holds for all of them.

Use the three low bits of a 12-bit argument to index the eight core patterns \(H_i\cap C\), \(0\le i<8\), and use its next nine bits for \(O\) in the order above. Write \(b(z)=\lfloor z/8\rfloor\) for the exterior bits of a dual frequency \(z\), and \(s(z)\in\mathbb F_2^4\) for its restriction to \(D\), evaluating on the words \(H_1,H_2,H_4,H_8\) in low-to-high bit order. Write \(L=S^\perp\) in this 12-dimensional coordinate space. Both maps \(z\mapsto b(z)\) and \(z\mapsto s(z)\) are injective on \(L\). The first follows because the physical signs on the four distinct core vertices realize every core cut, and the second because \(S+D=V\).

Define \(\widehat f(z)=\sum_{c\in V}(-1)^{z\cdot c}f(c)\). Character orthogonality gives \(4096\,\mathbb E_S f=\sum_{z\in L}\widehat f(z)\). The fixed 4096-value transform gives \(\widehat f(0)=24138\) and these bounds at \(b(z)\ne0\).

| Syndrome \(s(z)\) | Upper bound on \(\widehat f(z)\) |
|---|---|
| \(1,2,13,14\) | \(112\) at \(b=1\), \(48\) at \(b=511\), \(36\) otherwise |
| \(3\) | \(50\) |
| \(12,15\) | \(46\) |
| Other nonzero syndromes | \(12\) |

If \(\dim L\le3\), at most one of its nonzero terms exceeds 50, so their sum is at most \(112+6(50)=412\). If \(\dim L=4\), every syndrome occurs exactly once. In the absence of a term of 112 their sum is at most \(8(12)+50+2(46)+48+3(36)=394\). Here all four exceptional entries in the table at \(b=1\) equal 112 exactly.

Otherwise let \(c_*\in L\) be the unique frequency of value 112. The seven nonzero syndromes of the span of \(3,12,s(c_*)\) consist of \(s(c_*)\) itself and the syndromes of three pairs \((z,z+c_*)\), with \(s(z)=3,12,15\). The respective pair-sum bounds from the same transform are \(86,82,82\). In each pair a sum greater than 60 requires
\[
 b(z)\in E=\{13,19,193,289,510\}.
\]
No XOR of two members of \(E\) belongs to \(E\). Since the three \(z\)'s sum to zero by injectivity on \(L\), one of the three pair sums is at most 60. The sum of all fifteen terms is therefore at most \(8(12)+112+86+82+60=436\). In every rank,
\[
 \mathbb E_S f\le(24138+436)/4096=6-2/4096.
\]

### Doubled \(K_3\)

Here use the rank-eleven ambient space \(V_\triangle\subset V\) whose allowed core patterns are \(0,U,T,U+T\), \(T=\{12,13,14,15\}\), indexed \(0,1,2,3\) in that order. Use the same nine outside bits above them, so \(b(z)=\lfloor z/4\rfloor\). Now \(D'=D\cap V_\triangle\) has basis \(H_3,H_4,H_8\); the allowed covectors are those with \(a\cdot3=0\). We have \(S+D'=V_\triangle\), because subtracting the \(S\)-term of any element of \(V_\triangle\subset S+D\) leaves a simplex word still in \(V_\triangle\). Thus restriction to \(D'\) is again injective on the annihilator of \(S\). Projection to outside character bits is also injective since all four physical triangle cuts occur.

The unpenalized \(h\) on \(V_\triangle\) has Walsh constant 12201. For the syndrome in the displayed basis of \(D'\), every coefficient of nonzero exterior frequency is at most 9 for \(s=2,3,4,5\). For \(s=1,6,7\) it is at most 11, except for an upper bound of 25 at \(b=510\) and 15 at \(b=511\). At \(b=1\) it is at most \(-65\) in these three syndromes. If both exceptions occur, their sum must be the character of the third syndrome in \(\{1,6,7\}\), since \(1+6=7\) in binary XOR. Its exterior bits are \(510+511=1\) in the same sense. These three terms thus total at most \(25+15-65\). If at most one exception occurs, they total at most \(25+2(11)\). Orthogonality on this 2048-element cube gives
\[
 \mathbb E_S h\le(12201+4(9)+25+2(11))/2048=6-4/2048 .
\]

The companion source \(\texttt{verify_rank8.py}\) builds both truth tables directly from the fifteen dot products, computes their integer Walsh transforms, and checks every bound used above. It also checks the five-element XOR assertion and the final integer sums. It requires only Python 3.10 or newer. Runtime is \(O(15\cdot 2^{12}+12\cdot 2^{12})\) with \(O(2^{12})\) storage.
