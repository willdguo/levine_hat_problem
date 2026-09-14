# CODING W2 candidate working notes

Assignment CODING-W2-0001; new claims candidate. Exact input manifest is INPUT_MANIFEST_W2_v1.md. This is a mutable working file, not a frozen deliverable.

Task: resolve the exact state-dependent fractional packing and integral decoder averages of the six-class K6 witness in CD-W1R2-001, then use the result to attack a concrete universal inequality or give an exact obstruction. Static circuit weights are known in W1 to fall short; W2 must supply new substantive work.

K6 vertices are 0,...,5, carrying p_0=0, p_i=e_i (1<=i<=4), p_5=e_1+e_2+e_3+e_4. Edge ij (i<j) has frequency p_i+p_j, with token 0 assigned to i and token 1 to j. For a six-bit state e, active edges cross the bit cut and the desired bit on ij is e_i. A bad frequency circuit is active and has odd desired syndrome. The fractional packing maximizes total circuit weight under unit edge capacities. Integral decoding minimizes errors among all sixteen rows.

No executable mathematical computation is authorized yet. Prefer a direct graph-and-parity proof. If computation becomes useful, save a named versioned source and a complete runtime/complexity/timeout/log/output/certificate plan, notify root, and await registration before execution. Never inline stdin.

## Early substantive candidate derivation (paper)

The even-cardinality subsets U of the six vertices for which sum_(i in U) p_i=0 are exactly empty and all six. Indeed the four coordinate equations force indicators at vertices 1,...,4 to equal the indicator at 5; even cardinality then forces the indicator at 0 to equal them. Therefore an edge set has zero frequency sum iff its odd-degree vertex set is empty or all six. In particular every simple 4-cycle is a frequency circuit, and every perfect matching on the six vertices is a frequency circuit.

The image of x -> (p_i dot x)_i is exactly {t: t_0=0, sum_i t_i=0}. Modding out the simultaneous flip t -> t+1 removes t_0=0 without changing edges or parity, so the decoder is the minimum disagreement count for t_i+t_j on the active complete bipartite cut graph, under the sole constraint sum_i t_i=0.

Switching the desired edge labels by g_i+g_j and replacing t by t+g changes the parity constraint to sum t=sum g. It preserves the decoder exactly; a zero-frequency circuit has either all-even or all-odd vertex degrees, so this change preserves its corrected bad syndrome as well. This is a labelled algebraic transformation, not an unproved symmetry reduction.

### Cut size one

The active graph is a 5-edge star at vertex k with minority bit b. Its only frequency circuit is the full star; syndrome k+b modulo two. Thus 6 of the 12 states have packing=decoder=1 and the other 6 have zero. The active rank is four, and deleting one edge makes independent frequencies, so syndrome one costs exactly one error.

### Cut size two

Take minority vertices a<b with minority bit 1; complement does not change the decoder or circuit badness, since complementing active labels is switching at the two minority vertices, an even switch. Put m=b-a-1 and r=5-b. After switching each majority vertex above b, the two-row by four-column desired matrix has first row 1 exactly on the m columns between a and b and second row zero; the parity constraint is h=r modulo two.

If 1<=m<=3, set the two row potentials equal or unequal. Respectively m or 4-m columns are inconsistent and each contributes exactly one error; at least one inconsistent column permits its potential to be chosen freely to meet parity. Hence decoder=min(m,4-m). Bad 4-cycles are formed by one between-column and one outside-column. Pairing distinct columns across these two sets gives min(m,4-m) edge-disjoint bad circuits, so packing equals decoder.

If m=0, the matrix is zero and decoder=0 for h=0 and 2 for h=1: with equal row potentials a parity adjustment at one column costs two, while unequal row potentials cost four. For h=1 the complementary edge sets consisting of a 3-star at one row plus the remaining edge at the other row are two disjoint bad frequency circuits, proving packing=2. For m=4, switch the first row to make the matrix zero; the parity becomes h+1=1 (a=0,b=5), so both values are 2. Over the fifteen unordered minority pairs: m=0 gives 0,2,0,2,0; m=1 gives four values 1; m=2 gives three values 2; m=3 gives two values 1; m=4 gives one value 2. Sum=18, and complements double this to 36.

### Cut size three: provisional completed calculation

There are 20 states. Around the cyclic order 0,...,5 the bit word has 2,4,or6 transitions. Counts are 6,12,2. Cyclically rotating a word permutes the graph and flips the labels on the star at the vertex crossing the order boundary; this is an odd switch and exchanges the two parity sectors. Complementation also exchanges those sectors because the cut side has size three. Thus the sum of values for a complementary pair can be derived from a representative.

For two transitions the desired matrix can be switched to zero. Its even parity decoder is 0 and odd parity decoder 3. The latter lower bound follows because every odd-cardinality vertex cut of K3,3 has at least three edges; three edge-disjoint perfect matchings are bad and attain packing 3. There are three complementary pairs, contributing 9.

For four transitions the desired 3x3 matrix is switching-equivalent to a single 1. The even parity decoder is 1, and odd parity decoder 2 (flip an endpoint of that 1). In the even sector one bad 4-cycle gives packing 1; in the odd sector two disjoint perfect matchings avoiding the 1 give packing 2. All matrix normal forms and the lower bounds still need explicit final proof. There are six complementary pairs, contributing 18.

For six transitions a representative is 101010, with upper triangular desired matrix R=[[1,1,1],[0,1,1],[0,0,1]]. The even decoder is 2 and odd decoder 3. At even parity the identity matching and the matching with column sequence (3,1,2) are disjoint bad circuits; at odd parity the three transposition matchings are pairwise disjoint and bad. Explicit row-potential upper certificates give 2 and 3. The unique complementary pair contributes 5.

If the provisional final checks hold, every state has integral packing= fractional packing=decoder, total=6+36+32=74 over all 64 states. Thus average=37/32 and score A_4=45/4-37/32=323/32. This is substantially above the needed average defect 9/16, and resolves the K6 obstruction for state-dependent packing without any executable calculation.
