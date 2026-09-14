# Proof-blind reconstruction report — ALL-LOW-CONNECTED-001 v2

**Status: candidate; incomplete reconstruction of the full contract.** The arguments below prove the subcases C<=5 and C>=14. The C=6,...,13 cases remain unresolved. This report gives no verdict on the candidate proof, which I did not read, and does not establish PASS, promotion, or an independent cross-family audit.

## Version binding and dependencies

The exact externally authored mathematical inputs were:

| Input | SHA256 |
| --- | --- |
| `STATEMENT.md` S-0001 | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/ALL_LOW_CONNECTED_v2/CLAIM_CONTRACT.md` | `35ec42693af94e92d57e9aaf91cb5f151723d25d17bddc8c3170f5bab647ed2f` |
| `CANDIDATES/ALL_LOW_CONNECTED_v2/RECONSTRUCTION_BRIEF.md` | `53e8108fb54e46e998b54a5842ac4ac6071b95d4b56276c4a81e41019b446932` |
| `AUDITS/ALL_LOW_CONNECTED_v2/RECONSTRUCTION_ASSIGNMENT_v1.md` | `9f34e4b0875f064d325f1a1d20d47d6622c54b12e7ccdd8c2fcef4eb40cb58fc` |

Promoted dependencies: none. I read no other externally authored mathematical files, including no candidate proof, prior version, author manifest/change record, other audit, registry, checklist, source, route, or external evidence. I used no web search, child agent, or outside mathematical help. Root supplied operational authorization only for my two explicitly authored finite computations, after their source/runner/plan packets and hashes had been supplied for advance registration. No registry contents were read.

The two completed computations are my own rank-three enumeration source versions under `EVIDENCE/ALL_LOW_RECON_v2`. Source v1 SHA256 is `6df9015b012dfe413416412fb940e397396be1b55be93a58bf48605f059edbed`, and its exact output SHA256 is `1a537e0d3581a9d4bb32e5fc651343f1a35d2f71380c5a91045a8fecf29beedc`. Source v2 SHA256 is `02b30c419cdb1908be52e41541df068d07af2a7a7e30b266aa1a9db17b4adf79`, and its exact output SHA256 is `4e29fd5af34adcc0b5423e5bdbe00ad507192258de5a0bf2ae3d1919d4ef08eb`. Both completed successfully within actual registered timeouts, with DEVNULL standard input and fresh immutable outputs. Full packet, binary, log, and receipt hashes are in `RECON_INPUT_MANIFEST_v2.md`.

The forest bound in Section 5 depends explicitly on the completed v1 finite enumeration. All other assertions proved below are handwritten deductions from the exact definitions. The v2 enumeration is exploratory and not needed for the two proved subcases. Earlier work is preserved in immutable `RECON_WORK_v1.md` through `RECON_WORK_v5.md`.

## 1. Exact scope

Let V=F2^4. Partition the thirty labelled tokens (a,b), with a a nonzero vector of V and b in F2, into C nonempty original classes, where 2<=C<=16. The endpoints at a are in different classes. Their loopless multigraph G, with one edge labelled a for each nonzero frequency, is connected. Parallel edges and arbitrary endpoint orientations are allowed.

For independent uniform original bits e_c and every row x in V, including zero, define

    f_e(x)=sum_(a!=0,b) e_(c(a,b)) (a dot x+b mod 2),
    M(e)=max_(x in V) f_e(x),
    A4=E M.

For each nonzero z, put H_z={a:a dot z=0}. The induced partition intersects each original class with the fourteen tokens at H_z minus zero and deletes empty intersections, without splitting or merging surviving classes. Its score is A(H_z), averaging over every linear functional on H_z. The hypothesis is A(H_z)<=5 for all fifteen z. The desired conclusion is A4<=171/16 for every such original partition. No conclusion about disconnected graphs, scores above 5, the full global optimum, or the infinite game is claimed here.

## 2. Original probability law and exact incidence identity

For the same original assignment e, write f_(e,H)(x) for the sum restricted to frequencies in H. It depends only on the restriction of the functional x dot (-) to H. Every functional on H extends to V: choose a basis of H, extend it to a basis of V, and choose the value on the extra basis vector arbitrarily. The nondegenerate standard dot product identifies each resulting functional on V with a row x. Hence the maximum over all global rows is exactly the maximum over the eight local rows.

The marginal distribution of the surviving original bits is independent and uniform, because these are a subset of the original independent bits. Deleted classes contribute no term and do not change the marginal distribution. Thus E max_x f_(e,H)(x)=A(H) under this common original probability space. No independence of the different hyperplane restrictions is used or asserted.

A nonzero frequency a belongs to seven of the fifteen H_z: the solutions z to a dot z=0 form a three-dimensional space, containing seven nonzero vectors. Consequently, for every e and x,

    sum_H f_(e,H)(x)=7 f_e(x).

The nonnegative integer

    D(e)=sum_H max_x f_(e,H)(x)-7M(e)

is therefore well-defined. To prove nonnegativity, choose a global maximizing row; each local maximum is at least its score at that row. Averaging gives the exact identity

    E D=sum_H A(H)-7A4.

In particular A4<=75/7. More precisely the desired bound is equivalent to

    sum_H (5-A(H))+E D >= 3/16,                 (R)

since the left side equals 75-7A4 and 75-7*(171/16)=3/16.

## 3. Complete proof when C<=5

Each M(e) is an integer, and A4 is their sum divided by 2^C. For C<=5 the quantity 32A4 is therefore an integer. The incidence bound gives

    32A4 <= 2400/7 = 342+6/7.

Hence 32A4<=342 and A4<=171/16. This proves the C=2,3,4,5 subcases, with no computational dependency and without needing connectedness.

This rounding does not cover C=6: the bound would only give 64A4<=685, whereas the desired bound is 64A4<=684.

## 4. Graph representations preserving the original bits

At each frequency the two affine tokens sum to one. Thus f_(1-e)(x)=15-f_e(x). If R(e)=max_x f_e(x)-min_x f_e(x), averaging complement pairs gives

    A4=15/2+(1/2)E R.

The analogous local identity is A(H)=7/2+(1/2)E R_H. These identities are exact, including zero rows and absent local classes.

Define chi_a(x)=(-1)^(a dot x) and d_a(e)=e_(c(a,1))-e_(c(a,0)). Direct expansion gives

    f_e(x)=(1/2)sum_c deg(c)e_c+(1/2)sum_(a!=0)d_a(e)chi_a(x).

The characters chi_a are linearly independent as real functions: their product is chi_(a+a'), whose mean is zero unless a=a'. For nonzero t, choose y with t dot y=1 and pair x with x+y to prove that chi_t has mean zero. It follows that f_e is constant precisely when every edge has equal endpoint bits. Connectedness makes this equivalent to all original bits being equal. Therefore R(e)=0 for exactly two assignments.

The binary edge-cut vector also determines e up to global complementation. Fixing one vertex bit determines all others along paths in a connected graph; compatibility on cycles follows because an actual assignment is given. Hence actual cuts are uniform over 2^(C-1) possibilities, each corresponding to two complementary original assignments. This does not make different edge variables independent.

There is an equivalent minimum-error representation. Let K(e) be the edges whose endpoint bits differ, and let U(e) count edges having at least one selected endpoint bit. For a row x, let n_e(x) count edges of K whose selected endpoint token evaluates to zero, and put m(e)=min_x n_e(x). Edges with both bits one contribute one, edges with both zero contribute zero, and cut edges contribute one except precisely at these errors. Thus M(e)=U(e)-m(e). Distinct endpoint bits are independent, so E U=15*(3/4). Therefore

    A4=45/4-E m,
    A(H)=21/4-E m_H,
    D(e)=7m(e)-sum_H m_H(e).

The local hypotheses say E m_H>=1/4, and the target says E m>=9/16. This is an exact reformulation; it is not an unproved lower bound being used as a lemma.

## 5. Exhaustive local forest lemma

The v1 source enumerates all restricted-growth class strings in the fourteen-token scan. Its first token has class zero. With C classes already introduced, each next token is placed in one of 0,...,C; the last choice introduces exactly one new class. At every odd token position the previous token's class is excluded. By induction this generates every canonicalized separated partition exactly once and no other partition. There is no further pruning. The completed output counts 65,766,991 partitions.

For each partition, all eight row weights of every class are computed by the exact dot-product parity definition. A binary reflected Gray-code traversal visits every assignment of C fair bits once. Consecutive assignments differ in one class, so adding or subtracting its eight integer row weights updates every row score exactly. The all-zero assignment, whose maximum is zero, is the only score not explicitly added. The sum of integer maxima is scaled by 2^(14-C), giving the score with common denominator 16384; all mathematical arithmetic is integer arithmetic.

For each of the seven graph edges, a disjoint-set merge is performed exactly when its endpoints lie in different existing components. The number r of merges is the graphic rank, namely the size of a spanning forest. Thus the seven-edge graph is a forest precisely when r=7. The complete r=7 output rows are:

| Surviving classes | Partitions | Maximum score numerator, denominator 16384 |
| --- | --- | --- |
| 8 | 4194304 | 81344 |
| 9 | 2104256 | 81344 |
| 10 | 438592 | 80704 |
| 11 | 47600 | 80704 |
| 12 | 2800 | 80384 |
| 13 | 84 | 80224 |
| 14 | 1 | 80224 |

Consequently every separated local forest, connected or disconnected and with arbitrary orientations, satisfies

    A(H)<=81344/16384=1271/256=5-9/256.          (F)

This is the explicit finite computational dependency of the next section. Its scope is exactly the complete rank-three enumeration, not the global theorem.

## 6. Complete proof when C>=14, using (F)

A connected fifteen-edge graph with C vertices has binary cycle-space dimension 16-C. To prove this with parallel edges allowed, choose a spanning tree. Every non-tree edge has a unique fundamental cycle. The resulting cycle vectors are independent, since each contains its own non-tree edge and no other non-tree edge. Eliminating non-tree edges expresses any even-degree edge subset as their sum plus an even-degree subset of the tree. A tree has no nonempty even-degree edge subset, as leaf deletion proves inductively. This proves the dimension formula.

For C>=14 the cycle space has dimension at most two and therefore at most three nonzero vectors. Each nonzero vector contains at least two edges: a single edge has two odd-degree vertices because the graph is loopless. Different edges have different nonzero frequency labels; two such vectors are linearly independent in F2^4. Thus the frequency span of each nonzero cycle vector has dimension at least two.

A frequency subspace of dimension r is contained in exactly 2^(4-r)-1 of the fifteen hyperplanes. Indeed its annihilator in the z-variable has dimension 4-r, and the nonzero elements of that annihilator are exactly the containing hyperplane labels. Each nonzero cycle vector is therefore supported in at most three hyperplanes.

If a restriction graph is cyclic, it contains a nonzero even-degree edge subset. This is also a global cycle-space vector, supported inside that hyperplane. Since there are at most three nonzero global vectors and each is supported in at most three hyperplanes, at most nine restriction graphs are cyclic. At least six are forests.

Apply (F) to six such restrictions and the hypothesis A(H)<=5 to all others. The incidence bound then gives

    A4 <= (sum_H A(H))/7
       <= (75-6*(9/256))/7
        = 9573/896
        < 9576/896 =171/16.

This proves C=14,15,16, subject to the explicit finite lemma (F). It retains original bits and original local classes throughout.

## 7. Exact remaining gap

No argument above proves (R) for all connected graphs with C=6,...,13. The v2 local enumeration confirms that score 5 is attained in several relevant class-count/graphic-rank cells, including connected local graphs with C=3,4,5,6,7. Thus those cells do not supply a uniform positive local deficit merely from class count and rank. The independent zero-slack characterization recorded in `RECON_WORK_v3.md` gives assignment-level necessary conditions, but no sufficient probability bound for (R) has been established.

A complete reconstruction still requires an argument that proves (R), or equivalently E m>=9/16, for **every** remaining connected original graph and endpoint orientation meeting the fifteen actual score hypotheses. Neither a compatible global counterexample nor such a universal proof has been obtained. This is a theorem-strength missing step. The exact contract has therefore not been reconstructed in full, and no PASS, promotion, or verdict about the unseen candidate proof follows from this report.
