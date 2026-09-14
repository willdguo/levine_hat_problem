# COMPONENT-AVERAGING-001: immutable proof-blind reconstruction v1

Date: 2026-09-11. Status: completed independent reconstruction within the current
agent family; not a promotion and not a judgment on the unseen candidate proof.
The mathematical claim is exactly contract v1, with no changes.

## Contract proved

For every all-separated partition pi of the thirty labelled tokens Omega_4,
there is a finite convex combination, with nonnegative rational weights, of
scores A_4(pi_t) equal to A_4(pi), where every pi_t is an all-separated partition
of those same thirty tokens, has connected class graph, and has at most sixteen
nonempty classes. No preservation of sharpness is asserted or needed.

## 1. Definitions and an explicit construction

Write V for the classes of pi, and C=|V|. For each nonzero frequency a in F_2^4,
let v(a,b) be the class of token (a,b). The class graph has vertex set V and one
edge occurrence a with endpoints v(a,0),v(a,1). Separation says that these two
vertices are distinct. Every vertex is incident to at least one edge because
every class contains a token. There are exactly fifteen edge occurrences;
parallel edges are retained as separate occurrences.

Let V_1,...,V_k be the vertex sets of its connected components, and choose a
root r_j in each V_j. There is at least one component. For any edge a, both
endpoints belong to the same component; denote its index by j(a).

Let T be the set of vectors t=(t_1,...,t_k) of bits with t_1=0. When k=1, T
consists of its single zero vector. Define a map q on V by sending all roots
r_1,...,r_k to one new vertex R, and sending every nonroot vertex to its own
distinct vertex, different from R.

For t in T, define the class assignment of a partition pi_t by

    c_t(a,b) = q(v(a, b XOR t_(j(a)))).                 (1)

Thus every edge in a component with t_j=1 has its endpoint class assignments
reversed, and then the chosen roots of all components are identified. This
formula assigns every one of the original thirty labelled tokens to exactly
one class. The definition changes neither the set of tokens nor the sixteen
rows on which their prescribed functions L_(a,b) are evaluated.

## 2. Graph properties, nonempty classes, and class count

For a fixed t, the map on tokens sending (a,b) to
(a,b XOR t_(j(a))) is a bijection: applying it twice returns (a,b). Hence before
applying q, reversal preserves the nonempty class at every original vertex.
Applying q replaces the k nonempty root classes by their nonempty union and
leaves every other class nonempty. Consequently pi_t has exactly C-k+1
nonempty classes.

The restriction of q to any one component V_j is injective: its only root is
r_j, and every other vertex has a distinct image different from R. Both
endpoints of any original edge lie in a single component and are distinct, so
their q-images remain distinct. Formula (1), which merely reverses their order
when needed, therefore preserves all separation requirements.

The original component V_j was connected. Its image under q is connected and
contains R; reversing the order of an edge's endpoints does not change that
undirected graph. Every new vertex belongs to one of these images. Any such
vertex can be joined to R within its component image. Thus their union, the
class graph of pi_t, is connected.

For completeness, a connected finite graph with n vertices and m edge
occurrences satisfies m >= n-1. Start with one vertex. If the current chosen
vertex set is not the whole graph, connectivity supplies an edge from it to
its complement: take the first edge leaving the set along a path from a
chosen vertex to an unchosen one. Add its endpoint outside the set and record
that edge occurrence. After n-1 additions all vertices are chosen. The
recorded edge occurrences are distinct, because both endpoints of a previously
recorded occurrence were already chosen at every later step. This proves the
bound, including for graphs with parallel edges.

Apply this fact to the k original components. If V_j has n_j vertices and
m_j edge occurrences, then

    15 = sum_j m_j >= sum_j (n_j-1) = C-k.

It follows that every pi_t has C-k+1 <= 16 classes.

## 3. The conditional distribution gives independent fair new class bits

Let e=(e_v)_(v in V) be the independent fair bits of the original partition.
For t in T, define the event

    E_t = {e_(r_j) XOR e_(r_1) = t_j for all j=2,...,k}.

Every assignment e belongs to exactly one E_t. There are two ways to choose
the common reference bit e_(r_1), after which all other root bits are fixed
by these equations. The C-k nonroot bits are free. Thus E_t contains exactly
2^(C-k+1) of the 2^C equally likely assignments, and

    P(E_t) = 2^(-(k-1)).                              (2)

On E_t, for v in V_j set

    f_v = e_v XOR t_j.                               (3)

The root values f_(r_j) are all equal to e_(r_1), because t_1=0 and the
relative-root equations hold. Therefore the rule

    F_R = f_(r_1),
    F_(q(v)) = f_v for each nonroot v

defines one bit F at every class of pi_t, with f_v=F_(q(v)) for all v.

These C-k+1 bits are mutually independent and fair under conditioning on E_t.
Here is a direct proof, avoiding any assumption that conditioning generally
preserves independence. Given arbitrary values for F_R and the nonroot F
bits, put f_(r_j)=F_R at every root, and put f_v=F_(q(v)) at every nonroot.
Equation (3) can then be inverted uniquely by e_v=f_v XOR t_j for v in V_j.
The reconstructed root bits satisfy e_(r_j) XOR e_(r_1)=t_j, so the resulting
assignment belongs to E_t. Conversely, this inversion recovers the original
e from any e in E_t. It is a bijection between assignments in E_t and all
bit assignments to the C-k+1 classes of pi_t. Conditional on E_t, every
original assignment has the same probability. Hence every new assignment
has probability 2^(-(C-k+1)), exactly the product law of independent fair
bits. In particular, each f_v has conditional mean 1/2. The repeated use of
a root or any other class across edges creates no obstacle to this marginal
statement.

## 4. Exact score comparison for every row and bit assignment

For any original bit assignment e, define its row score

    S_pi(x,e) = sum_(a != 0, b in F_2) e_(v(a,b)) L_(a,b)(x).

The definition in S-0001 is A_4(pi)=E_e[max_(x in F_2^4) S_pi(x,e)]. Define
S_(pi_t)(x,F) by the same formula using c_t and the class bits F.

Fix t and an assignment e in E_t, and use the associated f,F just
constructed. At a given frequency a, abbreviate u=v(a,0), v=v(a,1), and
L_b=L_(a,b)(x). Because adding 1 modulo two interchanges the integer values
0 and 1, for every row x one has

    L_0 + L_1 = 1.                                   (4)

If t_(j(a))=0, then e_u=f_u and e_v=f_v, and formula (1) does not reverse
this edge's endpoints. The old and new contributions are both
f_u L_0 + f_v L_1.

If t_(j(a))=1, then e_u=1-f_u and e_v=1-f_v. Formula (1) makes the new
contribution f_v L_0 + f_u L_1. The old contribution minus the new one is

    (1-f_u)L_0 + (1-f_v)L_1 - f_v L_0 - f_u L_1
      = (1-f_u-f_v)(L_0+L_1)
      = 1-f_u-f_v,                                  (5)

where (4) gives the last equality. In particular, this difference does not
depend on x. Summing (5) over exactly the reversed edge occurrences yields
the simultaneous identity for every x in F_2^4,

    S_pi(x,e) = S_(pi_t)(x,F) + D_t(F),

    D_t(F) = sum_(a: t_(j(a))=1)
                  (1-f_(v(a,0))-f_(v(a,1))).         (6)

All sixteen rows, including zero, are present. Since D_t(F) is the same for
each of them, taking their maximum gives

    max_x S_pi(x,e) = max_x S_(pi_t)(x,F) + D_t(F).   (7)

Each f_v has conditional mean 1/2 by Section 3. Linearity of expectation in
the finite sum (6) therefore gives E[D_t(F) | E_t]=0. This uses no
independence between edge contributions. The full independent fair class-bit
law proved in Section 3 identifies the other expectation in (7) with the
definition of A_4(pi_t). We conclude that

    E[max_x S_pi(x,e) | E_t] = A_4(pi_t).             (8)

## 5. Convex representation

Partition the original finite uniform assignment space into the events E_t.
The finite average defining A_4(pi) is the sum over these disjoint events of
each event's probability times its conditional average. Equations (2) and (8)
give

    A_4(pi) = sum_(t in T) 2^(-(k-1)) A_4(pi_t).      (9)

There are exactly 2^(k-1) vectors in T, so these weights are nonnegative
rational numbers summing to one. Enumeration of T gives the requested
finite list pi_1,...,pi_m and weights lambda_i, with m=2^(k-1). The contract
does not require list entries to be distinct; if desired, repeated
partitions can be combined by adding their rational weights. When k=1,
equations (1) and (9) simply give the original connected partition with
weight one. Its class count is at most sixteen by Section 2.

Sections 1 and 2 establish every required structural property of each term,
and Sections 3 through 5 prove the equality with the required independent
fair class bits. This proves the exact contract for all permitted class
counts, component counts, edge orientations, class sizes, cross-frequency
identifications, and parallel edges.

## Dependencies and actual input manifest

Promoted mathematical dependencies: none.

The only external mathematical definitions used are the thirty labelled
tokens, prescribed binary functions L_(a,b), all-separated partitions,
independent fair class-bit scoring over all sixteen rows, and the class
graph definition in the authorized statement and contract. The statement's
rank-three catalog, sharpness equivalence, supplied-source results, target
conjecture, and infinite-game reduction were read as part of that file but
are not used in this proof. No referenced source was opened.

Elementary ingredients are established in the argument: the token
permutation and root quotient (Sections 1-2), the connected-graph edge bound
(Section 2), the conditional-uniformity bijection (Section 3), the binary
complement and row-independent score identities (Section 4), and the
decomposition of a finite average over a partition of its sample space
(Section 5). The remaining manipulations are definitions of finite sums,
uniform averages, XOR of bits, and maximum of a nonempty finite set.

Complete filesystem inputs actually read, with SHA-256 hashes:

| Path relative to workspace | SHA-256 |
| --- | --- |
| `STATEMENT.md` (S-0001; complete file) | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md` | `5289efdb4eed18034caebb7b64b253dff59b06107905be06e9bede28095576c8` |
| `CANDIDATES/COMPONENT_AVERAGING_v1/PREAUDIT_BRIEF_v1.md` | `f840904c3af6fac4b1e8952e311899fef5a66711582975b33089e538194b02fe` |

The parent task's administrative assignment was also received directly. An
exact UTF-8 transcription, with a terminating newline, is saved as
`AUDITS/COMPONENT_AVERAGING_v1/RECONSTRUCTION_ASSIGNMENT_v1.txt`, SHA-256
`7ced66e77e4a73ff32a9e5ff35da998461290c7c3ec98f491b799eb99022681f`.
It supplies the restricted input list, artifact paths, and workflow rules,
not an additional mathematical premise. The assignment reports an earlier
leakage check; its verdict file was not read and its result is not a
mathematical dependency.

No candidate proof, other candidate or route, audit, root registry, searched
conversation, external source, or subagent was consulted. No mathematical
computation was executed. Tools performed only the authorized file reads,
hashing, and creation of this reconstruction and its administrative
artifacts. The working draft was created before this final artifact and is
the author's own intermediate output, not an external input. No claim has
been weakened, strengthened, or replaced. Version 1 is frozen on creation;
any later correction requires a new versioned artifact.
