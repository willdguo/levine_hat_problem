# INCIDENCE W5 — nearly-simple graph cores and the full rank-nine case

Immutable version: `SEARCH_DELIVERABLE_W5_v1.md`. Status: **self-audited only**. This matured same-family continuation earns no new independent-wave credit. Cross-family review, proof-blind reconstruction, and claim promotion have not run. The original target S-0001 remains unresolved.

## Outcome and execution manifest

The following new paper bounds hold for every actual frequency labeling and all original components:

| Graph hypothesis | New proved support bound |
|---|---:|
| Exactly one doubled edge, m=14, arbitrary rank | p>=5/16 |
| Simple graph, q=6 | p>=3/8 |
| Simple disconnected graph, q=6 | p>=15/32 |
| Simple graph, q=7, with two bridges | p>=29/64 |
| Simple graph, q=8, with three bridges | p>=55/128 |
| m in {14,15}, q=9, all graphs | p>=99/256>3/8 |
| Simple q=9 with five bridges (K5 core) | p>=107/256 |

Thus the auxiliary p>=3/8 statement from the W5 brief is now proved for every q=9 graph and every simple q=6 graph. Its remaining family is confined to m=14 with q=6,7,8, and simple q=7 with at most one bridge or q=8 with at most two bridges. No violating graph has been found or asserted.

Only inputs recorded in `INPUT_MANIFEST_W5_v1.md` were used. The root expressly amended the allowlist to include `ROOT_LOW_SCORE_QUANTIZATION_v1.md`; its applicable facts are reconstructed below. No children, other route material, web search, current root state, candidates, or audits were used. No mathematical executable, compilation, empirical search, or verification run was performed or authorized. The named manifest and early working proof were saved before the substantive developments; this deliverable contains the completed arguments and their exact residual gap.

## Initial rank restrictions

Let W be the quotient of original class states by component-constant states. Then W has dimension q and is uniform. For a normal z, the good-state subspace U_z is the common kernel of the seven actual edge forms with frequency in H_z. In the simple case, a seven-edge subgraph has graphic rank at least four: a graph of total rank at most three has at most six distinct edges, since the edge maximum is the sum of r_i(r_i+1)/2 over component ranks r_i, and this is at most six. Thus dim(U_z) <= q-4. This retains all global vertices and does not assume connectedness.

In the nearly simple case with exactly one doubled edge, rank three permits at most six distinct edges and hence at most seven labelled edges. Equality requires the seven edges in H_z to consist of K4 plus one duplicate and all other vertices isolated in that local graph. The full rank-nine argument below proves that at most one hyperplane can have this exceptional form.

The new ingredients below bound local dense cores, triangle-line packings, bridge-frequency patterns, and low-dimensional cycle supports. The final good-subspace counts use these proved structural bounds and are not offered alone as progress.

## New complete lemma: a unique doubled edge gives p >= 5/16

Let a,b label the unique doubled edge u, and c=a+b label the distinct edge t. The event E={u=t=1} has probability 1/4 and is bad. I claim there is a frequency triangle T of three distinct original simple edges whose all-crossing event F is not contained in E. It suffices to find one such triangle that can cross while u=0.

Restrict the original state space to u=0, equivalently contract the endpoints of u and retain every other original vertex and edge label. Precisely the labels a,b become loops (zero forms); the other thirteen labels X=F2^4 minus {0,a,b} remain nonzero edge incidence vectors. Suppose no frequency triangle in X can all cross. Three nonzero binary linear forms admit the value (1,1,1) unless their sum is zero: a nonempty odd dependence can only involve all three, since none is zero. Consequently their incidence vectors f satisfy f(x)+f(y)=f(x+y) whenever x,y,x+y belong to X.

This punctured additivity extends to a linear map g on F2^4. For x outside P=span(a,b), define g(a)=f(x)+f(a+x). The value is independent of x: for x,y outside P with x+y not in {0,a,b}, the two triangle identities with common third entry x+y equate the values. In the remaining cases choose z outside P with both x+z and y+z outside {0,a,b}; at most six of the twelve available z are excluded. The same argument defines g(b). Put g=f on X and g(0)=0. For x outside P the definitions give additivity with a or b; using the pairs (x,a+x), (a+x,c+x), and (x,c+x) gives g(a)+g(b)=f(c). This verifies all previously missing pairs and hence full additivity.

The kernel of g contains no element of X, so it is either zero, span(a), or span(b). If the kernel is zero, its four-dimensional image contains thirteen distinct weight-two vectors. If the kernel is span(a) or span(b), its three-dimensional image contains all seven nonzero vectors, each of weight two. Both are impossible. Indeed, in any r-dimensional binary vector subspace the graph of its weight-two vectors is a union of cliques: connected edges generate every pair-vector in that component. If the clique component ranks are r_i, then sum r_i <= r and the number of weight-two vectors is sum binom(r_i+1,2) <= binom(r+1,2). The relevant maxima are ten and six.

Thus the claimed triangle exists. Its three original edges are distinct (it avoids a,b), have a simultaneous crossing state, and form a three-edge forest; therefore F has probability 1/8. Since F contains a state with u=0 it is not contained in E, and its intersection with E is empty or has codimension at least four. Hence Pr(E union F) >= 1/4+1/8-1/16=5/16.

This is an original-class proof, valid for all components and all endpoint orientations. It proves the root note's formerly unproved one-parallel forest-event test and gives a new quantitative support bound. It does not establish p >= 3/8.

## New complete lemma: simple q=6 implies p >= 3/8

Write n4 for the number of seven-edge hyperplane subgraphs of graphic rank four. Every such local simple graph has either one connected seven-edge component on five vertices, or components K4 and K2. Indeed its component ranks total four, and the edge maxima for every other rank partition are less than seven. All local ranks are at least four.

First let the full graph be connected. It has seven vertices and fifteen simple edges. Let I count pairs (v,H) for which v is isolated in G[H]. If the global degree of v is d, its d incident frequency labels must all lie in Q_z for such a plane. If this is consistent and their frequency span has rank s, there are 2^(4-s) normals solving these equations. An affine subset of an s-dimensional binary vector space has at most 2^(s-1) points. It follows that the number is at most phi(d), where phi(1)=8, phi(2)=4, phi(3)=phi(4)=2, and phi(5)=phi(6)=1.

We have I<=16. For minimum degree at least three, phi(d)<=(8-d)/2 and the degree sum30 gives I<=13. For minimum degree two, delete such a vertex: the remaining graph is K6 minus two edges, so every other original degree is at least three; hence I<=4+6*2=16. For minimum degree one, deleting that leaf leaves K6 minus one edge xy. If the leaf attaches at x or y, the degree multiset is {1,4,5,5,5,5,5}, giving I<=15. Otherwise it is {1,4,4,5,5,5,6}, giving I<=16.

The number K of global K4 subgraphs is at most nine. With minimum degree one, deletion leaves K6 minus an edge, which has 15-6=9 K4s. With minimum degree two, deleting that vertex loses no K4 and leaves K6 minus two edges, which has at most 15-6-6+3=6 K4s. With minimum degree three or four, deletion leaves at most twelve edges on six vertices and loses at most binom(4,3)=4 K4s. A six-vertex graph with at most twelve edges has at most five K4s: add edges until exactly three edges of K6 are missing. If A is the number of intersecting pairs among these three missing edges and B the number of four-sets containing all three, inclusion-exclusion gives 2A-B surviving K4s. If A<=2 this is at most four. If A=3 the missing edges form a star (B=1) or triangle (B=3), giving at most five. Thus K<=5+4=9 in the remaining cases as well.

Let J count rank-four local graphs of type K4+K2. Every other rank-four local graph has two isolated vertices, while these have one. Hence I>=2n4-J. Each global K4 can occur in at most one hyperplane: its six distinct frequency labels cannot lie in two different three-dimensional hyperplanes, whose intersection has just three nonzero vectors. Therefore J<=K<=9. Consequently 2n4<=16+9, so n4<=12.

The quotient has 64 equally likely original cut states. A rank-four H gives a two-dimensional good subspace and thus three nonzero states; a rank-five H gives one; a rank-six H gives none. All subspaces share zero. Thus the number of good states is at most 1+3n4+n5 <=16+2n4<=40, proving p>=24/64=3/8. The structural bound n4<=12, proved above for every labeling, is the new ingredient; the last counting step alone is not the claimed progress.

Now allow disconnected graphs. Component ranks total six. If there is more than one component, achieving fifteen simple edges forces component ranks five and one: every other split has at most binom(5,2)+binom(3,2)=13 edges. Thus the graph is K6 minus one edge, together with a separate K2 edge. Seven hyperplanes contain the label of that separate edge. Any such plane of rank four must have a K4 on the six-vertex component plus the separate edge. Two distinct such planes would have exactly three common labels, but two distinct four-vertex sets on six vertices share either two or three vertices and hence their K4 edges, together with the separate edge, intersect in two or four labels. This is impossible. Therefore at most one of those seven planes has rank four. At most the other eight planes can also have rank four, giving n4<=9 and good count at most34. In fact this case has p>=30/64=15/32.

This proof retains all global components and actual original-class state multiplicities. No denominator for A4 is inferred from q.

## Further proved bridge-core cases

A bridge belongs to no nonempty even-edge subset, and deleting b bridges reduces graphic rank and edge count by b. In a simple q=7 graph with at least two bridges, there are exactly two bridges and the remaining nontrivial core is K6 minus two edges. Indeed b>=3 would leave at least 12 edges at rank at most4, exceeding the simple-graph maximum10 (and the same inequality only worsens for further bridges). At b=2 the remaining thirteen edges have rank5, which forces one nontrivial component on six vertices. Likewise a simple q=8 graph with at least three bridges has exactly three and a six-vertex twelve-edge core; b>=4 would exceed the rank-four edge maximum, and at b=3 the twelve-edge rank-five core must be connected.

In either case a rank-four local hyperplane can contain at most one bridge: two would leave five simple nonbridge edges of rank at most two, impossible. If it contains exactly one bridge, the other six edges form K4 in the six-vertex core. For a fixed bridge, at most one hyperplane can have this form, because two K4 edge sets on six vertices intersect in one or three edges, so adding the common bridge gives intersection two or four, never the required three.

For q=7 the two bridge labels are independent. Exactly four normals put neither bridge in H (both labels have dot product one), so n4<=4+2=6. The number of good quotient states is at most 1+7n4+3n5+n6 <=46+4n4<=70. Hence p>=58/128=29/64.

For q=8, the three distinct bridge labels either are independent, in which case exactly two normals put none in H, or form a frequency triangle, in which case none does. Thus n4<=2+3=5. The number of good states is at most 1+15n4+7n5+3n6+n7 <=106+8n4<=146, giving p>=110/256=55/128. These bounds prove p>=3/8 on the stated bridge families for arbitrary label assignments and arbitrary attachment of the bridges, including bridges forming their own global components.

For simple q=9 with at least five bridges, there are exactly five bridges and the nontrivial core is K5. Removing five bridges leaves ten edges of rank four, forcing K5; removing more is impossible by the simple edge maximum. The cycle space therefore is the six-dimensional even-edge space of K5. Its weight distribution follows directly: there are ten triangles, fifteen four-cycles, twelve five-cycles, and their complements in the even graph K5 give fifteen six-edge sets, ten seven-edge sets, and the full ten-edge set. With the empty set this is 64 sets, exhausting the cycle space.

Let N2,N3 count nonempty even-edge sets of frequency rank two and three. Only the ten triangles can contribute to N2. Among the fifteen six-edge even sets, at most five have frequency rank three. To see this, their complements are four-cycles. The three four-cycles omitting any fixed K5 vertex pairwise share two edges, so their six-edge complements intersect in four edges and have union of size eight. Two such complements cannot both have frequency rank three: their unique containing hyperplanes would either be different, contradicting intersection size at least four, or identical, contradicting union size eight. There is at most one choice for each of five omitted vertices. Similarly at most one seven-edge even set has frequency rank three, since any two seven-subsets of the ten core labels intersect in at least four labels but distinct hyperplanes intersect in three. The full ten-edge set has frequency rank four. Thus

    3N2+N3 <= 3N2+(10-N2)+15+12+5+1 <=63.

For completeness, each local seven-edge graph has 2^(7-r_H) even-edge subsets. Summing over H counts the empty subset fifteen times, a frequency-rank-two nonempty subset three times, a rank-three subset once, and a rank-four subset zero times. Therefore sum_H 2^(-r_H)=(15+3N2+N3)/128<=78/128. Every good event includes the zero quotient state of probability 1/512, so subtracting its fourteen extra copies yields p>=1-78/128+14/512=107/256>3/8. The bound on six- and seven-edge cycle supports is the new structural step, and applies to every assignment of the fifteen actual frequency labels.

## New complete lemma: every remaining q=9 graph has p >= 3/8

This section covers both m=14 and m=15, including all components. There is at most one doubled edge. Every three-edge subgraph has cycle dimension at most one. Let n3,n4 denote the counts of local graphic ranks three and four. We first complete the earlier exceptional-plane observation: n3<=1. A rank-three seven-label local graph must be K4 with the unique duplicate. Two such local graphs must share the duplicated endpoints, and their labelled intersections have sizes 2,4, or7 according as the underlying K4 vertex sets meet in 2,3, or4 vertices. Distinct frequency hyperplanes instead intersect in exactly three labels. This proves uniqueness.

The global cycle dimension is 15-q=6. A rank-four hyperplane has a three-dimensional cycle space. Two such local cycle spaces intersect precisely in the cycle space on their three common frequency labels. If that intersection has dimension zero, their sum already is the full global cycle space. Every one of the four edges outside their eleven-label union then belongs to no cycle, and hence is a bridge. Thus, when the full graph has at most three bridges, the intersection of every two rank-four hyperplanes is a cyclic frequency line.

Three rank-four hyperplanes cannot share a frequency line. Their respective four-label parts outside that line are disjoint. Hence the intersection of the third local cycle space with the sum of the first two is exactly the cycle space on the common line, of dimension at most one. Their sum would have dimension at least 3+3+3-1-1=7, contradicting the global dimension six.

Every seven-edge rank-four local graph has at most four cyclic frequency lines. If the local graph is simple, it has at most four graph triangles: the K4+K2 case has four; in the connected five-vertex case a degree-one deletion leaves at most K4, and a degree-two deletion leaves five edges on four vertices (at most two triangles) plus at most one triangle at the deleted vertex. A five-vertex seven-edge graph has some vertex of degree at most two. If both copies of the duplicate are present, the underlying simple graph has six edges and rank four and at most two triangles. To check the latter bound, component ranks 3+1 give at most a five-edge four-vertex graph, component ranks 2+2 give at most two triangles, and the connected five-vertex case follows by deleting a vertex of degree at most two: degree one leaves at most two triangles, and degree two leaves at most one triangle plus at most one through that vertex. Each underlying triangle can give at most one zero-xor frequency triangle, since changing just its duplicate label changes its xor. There is in addition at most one frequency line containing the duplicated pair. Thus this case has at most three cyclic lines.

Suppose first that n3=0 and there are at most three bridges. Fix any rank-four hyperplane. Its intersections with the other rank-four hyperplanes are distinct cyclic frequency lines by the preceding two paragraphs. There are at most four of them, so n4<=5. A local rank-four good subspace has 31 nonzero quotient states; every remaining local rank, at least five, has at most15. There are therefore at most 1+31n4+15(15-n4)<=306 good states among512, giving p>=103/256.

There can be at most five bridges. Removing b bridges leaves rank9-b and at least14-b distinct simple edges; b>=6 contradicts the simple edge maximum binom(10-b,2). A rank-four local hyperplane contains at most one bridge: if it contained two, its remaining five labels would have rank at most two, which allows at most three distinct edges and one duplicate, hence at most four labels.

For b=4, the four distinct bridge frequency labels have rank three or four. If rank four, exactly five normals have at most one bridge in H: their four dot products have weight three or four. If rank three, there is a unique relation, of length three or four. For a length-three relation, exactly three allowed dot-product patterns have weight at least three, each with two ambient normal preimages, giving six planes. For a length-four relation, only the all-one pattern qualifies, giving two planes. Thus n4<=6. If n4=6, the bridge labels have rank three; the nonzero normal annihilating their span gives a hyperplane containing all four bridges, of local rank at least six (the other three labels have rank at least two). Relative to the preceding nonzero-state count, this replaces an upper bound15 by7. Hence the good-state count is at most 306 when n4<=5, or 1+31*6+15*9-8=314 when n4=6. Therefore p>=99/256 in this case.

For b=5, at most five hyperplanes can contain at most one bridge. Here is an exact frequency-only verification. If the five labels have rank four, their one relation has length L=3,4, or5. For odd L, exactly L dot-product patterns of weight four or five obey the relation; for even L=4, exactly two do. If the five labels have rank three, identify their span with F2^3; its two omitted nonzero labels determine one plane, and only the complementary affine four-set can be contained in the five labels. That normal has two ambient preimages, giving at most two hyperplanes with at most one bridge. Thus n4<=5 and the good count is at most306. This completes every n3=0 case.

Finally suppose n3=1, and denote the exceptional hyperplane by H*. Its cycle space has dimension four. If H is any rank-four hyperplane, their cycle spaces must intersect in dimension one, since their sum has dimension at most six and the three-label intersection has cycle dimension at most one. The sum then is the full global cycle space, forcing all four edges outside H* union H to be bridges. Consequently n4>0 requires at least four bridges. H* contains no bridges, since every edge of K4 with a duplicate lies on a cycle.

If there are exactly four bridges, every rank-four H also avoids all four. Four distinct labels can be affine-contained in at most two hyperplanes, one already being H*, so n4<=1. If there are five bridges, their labels lie in Q_(H*) and have frequency rank four: a rank-three affine set has at most four elements. View them as five points of the affine three-space Q_(H*). Its three omitted points lie in exactly one affine plane. Every other global hyperplane cuts Q_(H*) in an affine four-point plane; to contain just one of the five bridge labels it must contain all three omitted points, so there is exactly one possible such plane. Rank-four H can have at most one bridge, and H* is the unique plane avoiding all five, so again n4<=1.

With one rank-three plane and at most one rank-four plane, the good-state count is at most 1+63+31+13*15=290. Thus p>=111/256 in the exceptional case. All cases together prove the uniform remaining-rank-nine bound p>=99/256>3/8, for both m=14 and m=15. The stronger K5-core bound above remains valid.

## Coupling to the original target, reconstructed with actual class bits

Let f_e be the selected global score, let f_(H,e) be the selected score in a restriction using precisely the same original class bits, and put Delta(e)=sum_H max f_(H,e)-7 max f_e. Evaluating all local deficits at a global maximizing row proves Delta>=0. Complementing all original class bits gives f_e+f_(1-e)=15 and f_(H,e)+f_(H,1-e)=7, whence Delta(e)+Delta(1-e)=sum_H range(f_(H,e))-7 range(f_e).

For a bad support, choose global maximizing and minimizing rows whose difference is z!=0. Every local range dominates their local endpoint difference, and those differences sum to seven times the global range. The endpoint difference in H_z is zero. Since the active support is not contained in Q_z, it meets H_z; the local Fourier polynomial then has a nonzero coefficient and its integer-valued score is nonconstant, so its range is at least one. This gives Delta(e)+Delta(1-e)>=1 on bad supports and nonnegativity everywhere. Complementation preserves the original fair product law and support, proving E Delta>=p/2. No averaging over independently selected endpoint orientations or local bits is used.

For none-sharp partitions, invoke the admitted external rank-three gap theorem A3<=161/32 and define D=sum_H(161/32-A3). The exact identity is D+E Delta=2415/32-7A4. Thus p>=3/8 proves the target whenever D>=15/32. The universal one-duplicate improvement p>=5/16 proves it whenever D>=1/2. The full q9 result p>=99/256 improves its sufficient strip to D>=237/512. None of these statements alone excludes smaller deficits.

In particular, when all fifteen actual local scores are at most5, D>=15/32, so every new p>=3/8 family in the table satisfies the original target directly. For a connected one-duplicate q=6 graph there are exactly C=7 actual classes, and the weaker p>=5/16 suffices by exact score quantization in this all-local-scores<=5 branch: set N=128 A4, which is an integer because it sums the 128 integer state maxima. Then 7N<=75*128-20=9580, giving N<=1368 and A4<=171/16. This denominator is the actual class count C, not the quotient rank q. A disconnected q=6 graph can have C=8, and this last rounding argument is not asserted there.

The separate original-target residual remains max(0,21/32-D-p_lower/2). The probability theorem does not classify small-D partitions, prove an unsupported local ceiling5, or increase the sharp one-unit paired loss. The supplied source's sharpness catalog and the orientation-dependent local scores remain separate requirements when applying any target conclusion.

## Exact obstruction and decisive next test

The unclosed auxiliary cases are now exactly confined to:

* m=14, q=6,7,8;
* m=15, q=7 with at most one bridge;
* m=15, q=8 with at most two bridges.

The new one-duplicate proof guarantees one forest-triangle event outside the parallel-pair event and hence p>=5/16, but does not guarantee enough additional distinct bad states to reach3/8. The rank-nine argument depends specifically on global cycle dimension six: two disjoint three-dimensional local cycle spaces fill the whole space and force every outside edge to be a bridge. At q=8 or7, the respective extra one or two cycle dimensions prevent that inference. This is the exact structural obstruction to extending that proof verbatim.

A decisive next structural test is the following strictly sufficient, not target-equivalent, packing claim for m=14,q=6: if n3 is the number of exceptional K4-plus-duplicate hyperplanes and n4 the number of rank-four hyperplanes, then n4+3n3<=12. The proved uniqueness gives n3 in {0,1}. Establishing n4<=12 when n3=0 and n4<=9 when n3=1 would bound the number of good states by 1+7n3+3n4+n5<=16+6n3+2n4<=40 and close that probability case. A counterexample to this packing claim would obstruct this particular sufficient certificate only; its actual good states would still have to be counted to refute p>=3/8.

In the n3=1 branch this test has a concrete fixed core: one actual K4 with its unique doubled edge occupies precisely the seven labels of a hyperplane H*. Every other hyperplane meets that seven-label core in exactly a frequency line of three labels and has four labels outside it. The next proof or registered enumeration should classify the rank-four completions of these fourteen prescribed intersections while retaining all eight outside labels, components, and class vertices. No enumeration, finite coverage, runtime claim, source, or execution approval is asserted here.

The deliverable is frozen as substantive same-family partial progress. It neither proves nor refutes S-0001, and no claim has been promoted. All mathematical runs remain unperformed; any computational continuation requires a separately named source, proved count/runtime bound, timeout, evidence logs and outputs, and advance root registration.
