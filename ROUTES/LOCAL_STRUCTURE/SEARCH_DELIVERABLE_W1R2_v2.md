# LOCAL_STRUCTURE W1R2 structural deliverable — v2

**Status: candidate; paper self-check only.** Frozen extension of v1. No verifier-backed, promoted, independently audited, or campaign-success status is claimed. This is the same IW1-LOCAL-0001 assignment. The full S-0001 target remains unresolved.

## Result and exact scope

Two structural statements are proved below.

1. Arbitrary partitions on all fifteen rank-three frequency subspaces glue to a unique global partition if and only if their labelled rank-two overlaps agree exactly as equivalence relations.
2. Literal sharpness has an intrinsic cut characterization. A separated rank-three partition is sharp if and only if its unordered, frequency-labelled class graph is a transported catalog-template graph and every cut with frequency XOR zero has even selected-endpoint parity. Consequently, every nonsharp restriction with a catalog-template graph has a cut through exactly four frequencies spanning the restriction, with XOR-zero frequencies and odd endpoint parity. The corresponding class-selection score has range exactly two over the eight local rows.

The second statement retains the endpoint constants that the preparatory topology-only test lost. Neither statement is an upper bound for A_4.

## 1. Exact labelled gluing theorem

Let V = F_2^4 and T(H) = (H minus {0}) x F_2. For every three-dimensional H, let rho_H be an arbitrary partition of T(H). A global partition pi restricts exactly to all rho_H if and only if, for every H,K, rho_H and rho_K induce the same equivalence relation on T(H intersection K). The comparison is on the actual six labelled tokens, with no frequency relabelling, endpoint swap, or independent renaming that changes token equalities. If pi exists, it is unique.

**Proof.** Necessity follows by restricting the one global equivalence relation. Every pair of token frequencies spans dimension at most two, so lies in some three-dimensional H. Declare tokens s,t equivalent when a rho_H containing them identifies them. If two planes contain them, overlap agreement gives the same answer, so the declaration is well-defined. Reflexivity and symmetry follow locally. If s is equivalent to t and t to u, the three frequencies span dimension at most three and lie together in some H. Both asserted equalities hold in this H by well-definedness. Its transitivity identifies s,u. Hence the declared relation is an equivalence relation. Its restriction is exactly rho_H for every H by its definition; in particular the construction cannot merge distinct local classes. Every global pair has been prescribed in some H, proving uniqueness.

For any a, both (a,0),(a,1) lie in some H. Thus local separation implies global separation. Since induced restrictions are exactly the prescribed partitions, excluding the literal sharp catalog in each H is equivalent to global none-sharpness, using the admitted catalog identity. This proves a bijection between admissible global partitions and locally separated, literal-nonsharp families satisfying exact overlap agreement. Local classes are not assigned independent bits: after gluing, each resulting global class has its one shared bit. This proof allows every class count and all edge cases in AC-0001.

## 2. Intrinsic data of an oriented class graph

Work in one rank-three frequency space W, with its seven nonzero frequencies. For a separated partition rho, let its classes be the vertices of a multigraph. Frequency a gives an edge with ordered endpoints

    u_a = c_rho(a,0),    v_a = c_rho(a,1).

Thus the graph has no loops; it may have parallel edges or disconnected components. The unordered frequency-labelled graph forgets only which endpoint has b=0. Its vertices are the actual classes, without an imposed naming convention.

For a subset S of classes, let delta S be the frequencies whose edges have exactly one endpoint in S. For such an a, write b_S(a) for the constant label of its endpoint in S. Define

    D(S) = XOR over a in delta S of a,
    kappa_rho(S) = sum over a in delta S of b_S(a) mod 2.

Call S balanced when D(S)=0. The condition in the theorem is

    kappa_rho(S)=0 for EVERY balanced subset S of classes.       (BC)

This is not a graph-only condition: kappa explicitly retains the b labels. Empty cuts have kappa=0. Subsets of all global classes can be used for induced restrictions without renaming class identities; only classes actually present in the restriction affect D and kappa.

Say that rho has a catalog-template graph when its unordered frequency-labelled class graph is obtained from the unordered graph of at least one of T0,...,T4 by an invertible linear frequency map and a bijection of its classes. This definition retains frequency labels up to the same linear transport used in S-0001. It does not mean abstract graph isomorphism alone.

### Algebra of endpoint parity

Let z_c be the indicator of S. All expressions in this paragraph are over F_2. Then

    D(z) = sum_c z_c s_c,
    s_c = XOR of the frequencies incident with c,

and

    kappa(z) = sum_a [z_(v_a) + z_(u_a) z_(v_a)].               (1)

For (1), an edge contributes one exactly when its b=1 endpoint is selected and its b=0 endpoint is not. When neither or both endpoints are selected it contributes zero. The polarization is the orientation-independent bilinear form

    B(z,w) = kappa(z+w)+kappa(z)+kappa(w)
           = sum_a [z_(u_a) w_(v_a) + z_(v_a) w_(u_a)].        (2)

Swapping the endpoints at the frequencies indicated by q changes kappa by

    kappa_q(S) = kappa_0(S) + sum_(a in delta S) q_a.           (3)

This follows edge by edge: the two terms z_v+z_u equal one precisely on a crossing edge. Thus orientation changes add a linear functional, leaving B unchanged.

## 3. Literal catalog criterion

**Theorem.** For every separated rank-three partition rho,

    rho is sharp
        if and only if
    rho has a catalog-template graph and satisfies (BC).

The characterization is intrinsic: it does not depend on which template realization or class renaming witnesses the graph condition.

### Complete template calculation

Use the low-bit-first labels 1,...,7 of S-0001. A mask m denotes the set of frequencies whose a-1 bits are set. Write J_D for the indicator of all vertices in a connected component D. A J_D gives an empty cut and kappa(J_D)=0 for every orientation. The following table supplies a basis of the kernel of D: its displayed subsets together with one J_D for each graph component.

| Template | Vertex frequency sums s_c in class-name order | Additional balanced basis subsets S | Masks of delta S | Base kappa values |
|---|---|---|---|---|
| T0 | (0,0,2,2) | {0}; {1} | 75; 51 | 0; 0 |
| T1 | (3,0,3,0) | {1}; {3} | 51; 120 | 0; 0 |
| T2 | (0,0,3,3,0) | {0}; {1} | 75; 51 | 0; 0 |
| T3 | (4,4,4,4,0) | {0,3}; {0,2}; {0,1} | 75; 45; 30 | 0; 0; 0 |
| T4 | (4,4,4,3,0,7) | {0,3,5}; {0,2}; {0,1} | 75; 45; 30 | 1; 0; 0 |

Here T2 has components {0,1,4} and {2,3}; each other graph is connected. For completeness, the rank and independence checks are as follows. In T0, D(z)=2(z_2+z_3), so ker D has dimension three; e_0,e_1,J are independent and balanced. In T1, D(z)=3(z_0+z_2), so ker D has dimension three; e_1,e_3,J are independent and balanced. In T2, D(z)=3(z_2+z_3), so ker D has dimension four; e_0,e_1,J_{014},J_{23} are independent and balanced. In T3, D(z)=4(z_0+z_1+z_2+z_3), so ker D has dimension four; the three displayed pair indicators and J are independent, since the coefficient of class 4 first fixes the J coefficient and then classes 3,2,1 fix the others. In T4,

    D(z)=4(z_0+z_1+z_2+z_5)+3(z_3+z_5).

The vectors 4 and 3 are independent, so ker D has dimension four. The displayed three indicators and J are balanced and independent: class 4 fixes the J coefficient, then classes 3,2,1 fix the other three. This verifies that the table spans every balanced subset, including complement and component ambiguities.

The table's s_c entries follow by XOR of the listed incident frequencies. Its cut and base-parity entries can be checked directly as follows. T0 cuts {0},{1} cross respectively 1,2,4,7 and 1,2,5,6; the first selects only b=0 endpoints and the second selects two b=1 endpoints. T1 cuts {1},{3} cross respectively 1,2,5,6 and 4,5,6,7 and select respectively two and four b=1 endpoints. T2 has the same displayed cuts and selected constants as T0. In T3, {0,3}, {0,2}, {0,1} cross respectively 1,2,4,7; 1,3,4,6; and 2,3,4,5, selecting b=0 on every crossing edge. The corresponding T4 cuts are the same frequency sets. Its {0,3,5} cut selects b=1 only at frequency 7, while its other two displayed cuts select only b=0. These facts yield every mask and base-parity entry.

It remains to check that kappa is linear on ker D, rather than silently assuming parity at the displayed basis implies parity everywhere. By (2), it suffices to show B vanishes on the kernel basis pairs. In T0, the two non-component generators are single vertices 0,1 with two edges between them, giving B=0. In T1 the single vertices 1,3 also have two edges; in T2 vertices 0,1 have two edges. In T3, two distinct generators e_0+e_i,e_0+e_j, with i,j in {1,2,3}, have B=1+1=0: edges 0-i and 0-j contribute, and no edge i-j exists. In T4, the generators e_0+e_2 and e_0+e_1 have B=1+1=0. Pairing e_0+e_3+e_5 with either e_0+e_2 or e_0+e_1 also gives 1+1=0, from edge 0-2 (respectively 0-1) and edge 3-0; vertex 5 has no edge to any selected vertex in the other generator. Every diagonal B(z,z) vanishes directly from (2).

For a component generator J_D, (2) gives

    B(J_D,z) = sum_(c in D) deg(c) z_c mod 2.

In T0 the odd-degree vertices are 2,3, whose indicators agree on ker D. In T1 they are 0,2, again equal on ker D. In T2 the component {0,1,4} has only even degrees, and the other component's two odd-degree indicators agree on ker D. T3 has only even degrees. T4 has odd-degree vertices 3,5, equal on ker D by its displayed formula for D. Thus all pairings with component generators vanish. Consequently B is zero on ker D for every template and every orientation. Since kappa(0)=0, its restriction to ker D is a linear functional.

Equation (3) and the table now show that (BC) is equivalent to the following equations on the endpoint-swap vector q:

- T0,T2: q dot 75 = q dot 51 = 0.
- T1: q dot 51 = q dot 120 = 0. Since 120 XOR 51 = 75, these are exactly q dot 75 = q dot 51 = 0.
- T3: q dot 75 = q dot 45 = q dot 30 = 0.
- T4: q dot 75 = 1, q dot 45 = q dot 30 = 0.

These are precisely the literal endpoint-parity rules in S-0001. This calculation includes all balanced subsets, not only the basis subsets.

### Proof of the theorem, including transport

If rho is sharp, the admitted SRC-CATALOG identity supplies a template, allowed endpoint swaps, an invertible linear frequency transport, and a class renaming that produce rho. The template calculation proves (BC) before transport. A linear frequency map preserves whether D(S) is zero, and class renaming only renames S. Both preserve the endpoint constants of the corresponding crossing tokens and therefore kappa. Thus rho has the stated graph and satisfies (BC).

Conversely, suppose rho has a catalog-template graph and satisfies (BC). Choose any witnessing template realization and transport rho back to that frequency-labelled graph. Its actual ordered endpoints differ from the template by some swap vector q: at every frequency the unordered pair is already the prescribed one. The invariant condition (BC), the table, and (3) impose precisely that template's allowed equations on q. Therefore rho belongs to the literal sharp catalog and is sharp by SRC-CATALOG. This also proves the characterization cannot depend on a different possible template realization. No assumption that a disallowed q remains disallowed under other catalog symmetries is used.

## 4. Forced four-frequency parity defect

**Corollary.** Let rho be any separated, nonsharp rank-three partition with a catalog-template graph. In every chosen template realization of its graph, at least one of the displayed non-component balanced basis subsets S has

    |delta S|=4,    XOR_(a in delta S) a=0,
    kappa_rho(S)=1.                                           (4)

All four frequencies are distinct and span the rank-three frequency space. If f_S(x) is the local score from selecting exactly the classes in S, then for some integer I_S,

    {f_S(x): x ranges over all eight local rows}
        = {I_S+1, I_S+3},

with each value attained four times. In particular, its range is exactly two. The same is true for the complementary class subset.

**Proof.** Nonsharpness and the graph condition violate (BC) by the theorem. Since kappa is linear on the balanced-subset space for this graph and vanishes on the component generators, one of the additional displayed basis subsets has kappa=1. All their cut masks have four entries and XOR zero, and linear transport preserves these facts. Four distinct nonzero vectors with XOR zero in a rank-three space must span rank three: if they had rank at most two, their containing two-dimensional space would have only three nonzero vectors.

At each frequency with both endpoint classes in S, the two affine forms add to one. Let I_S be the number of these internal edges. Edges with neither endpoint selected contribute zero, so

    f_S(x)=I_S + sum_(a in delta S) L_(a,b_S(a))(x).

The four displayed affine bits have XOR one by (4). Their frequency map has rank three and its only linear dependence is the sum of all four coordinates, so as x ranges over all eight rows their four-bit output runs bijectively over the eight odd-parity words. Four of these words have weight one and four have weight three. This proves the stated two values and multiplicities. Complementing S replaces each of the four selected crossing constants by its opposite, leaving their parity odd because the cut has even size. Equivalently f_(S^c)=7-f_S, which also preserves the range. Every row, including zero, is included.

For an induced restriction of a global partition pi, S is a subset of surviving original classes and specifies actual shared class bits. If that restriction has C_H classes, the two complementary assignments just constructed have total probability 2^(1-C_H), and on both the local row range is exactly two. For a catalog-template graph C_H is 4,5,or 6, so this probability is at least 1/32. Classes absent from the restriction remain unconstrained. This statement concerns a single restriction's event; no independence between different H is asserted.

Every none-sharp all-separated global partition therefore has the following exhaustive local decomposition at each H: either the unordered frequency-labelled graph lies outside all template graph orbits, or the restriction possesses the explicit four-frequency, odd-endpoint cut defect (4). The second alternative describes an actual union of global classes, not a collection of independently chosen endpoints.

## 5. Structural limitations and decisive next test

The exact attempted bridge was to derive an intrinsic, orientation-sensitive obstruction from each forbidden sharp restriction while retaining genuine global class unions. Sections 2–4 establish that bridge for every restriction whose graph has a catalog-template shape. Section 1 establishes the precise overlap criterion for global equivalence relations. No score upper bound is inferred merely from these structural facts.

**Exact remaining gap:** a universal quantitative argument must handle both local graph alternatives and combine their constraints on the same global classes to gain at least the missing 3/32 beyond the admitted local-gap incidence bound. Even for the second alternative, the defect events across H may heavily overlap, and the local two-point range statement alone has not been converted into a sufficient bound on the global expected maximum. No unproved bound on that overlap, and no independence assumption, is made here. The first alternative includes arbitrarily many local classes and has no defect certificate supplied by this theorem.

**Smallest known obstruction:** none is known to either proved structural lemma, and their paper proofs claim universal coverage. No auxiliary quantitative inequality is asserted, so no counterexample to one is claimed. The preparatory orientation-forgetting obstruction is accepted as a warning, not re-counted as this assignment's result.

**Next decisive test:** for a catalog-template restriction, retain its complete labelled equivalence relation on each rank-two overlap and the identity of each four-frequency defect cut. Determine exactly which pairs of such local defect certificates can arise from two restrictions that agree on their six-token overlap, using actual class equalities rather than only graph isomorphism. Any pairwise rule must then be checked for full fifteen-plane overlap agreement; Section 1 proves this sufficient for an actual global partition. The desired new output is either a proved overlap inequality for the defect events, with shared-bit probabilities computed from the glued classes, or a smallest explicit compatible pair showing that proposed inequality false. A computation, if chosen later, needs a frozen named source, runtime estimate, timeout, log/output plan, and root registration before execution. No such computation has yet been run.

This test remains within the literal-equivalence-relation mechanism. A family covering the graph-outside-catalog alternative is also necessary before a universal target proof can result.

## 6. Dependencies, checks, and status

- S-0001 supplies the fixed definitions, five ordered templates, masks, and exact target. No alteration of its target is made.
- SRC-CATALOG, as admitted in BASELINE_PROVED_P0001.md P-0001, has inherited promoted status. It is used exactly to identify the literal catalog with A_3=81/16. The finite graph/parity arguments are proved here.
- AC-0001/F-0001/P-0001 are the only baseline revisions read. The new statements remain candidate, irrespective of inherited dependency status.
- KD-LS-0001-v1 is candidate preparatory material. None of its numerical calculations is a premise of the new theorems.
- The external rank-three numerical gap theorem is not used in any new proof; the statement about the known 3/32 gap is context from AC-009, not a derived score result.
- Separation, labelled orientation, GL transport, disconnected T2, component indicators, singleton/absent classes, arbitrary global class counts, and all eight/sixteen rows are addressed explicitly. No restriction bits are made independent of their global identities.

All new claims are candidate with paper self-check only. No executable mathematical computation, external search, verifier, or independent cross-family audit has run. No proof of A_4 <= 171/16 or refutation of that target has been produced.

## 7. Full actual input manifest and exact outputs

Actual mathematical inputs read:

1. `STATEMENT.md` — S-0001.
2. `ROUTES/LOCAL_STRUCTURE/RESTART_W1_v2.md` — replacement operational amendment.
3. `ROUTES/LOCAL_STRUCTURE/SEARCH_BRIEF_W1_v1.md` — IW1-LOCAL-0001.
4. `ROUTES/LOCAL_STRUCTURE/BASELINE_AUDIT_AC0001.md` — AC-0001.
5. `ROUTES/LOCAL_STRUCTURE/BASELINE_FAILED_F0001.md` — F-0001.
6. `ROUTES/LOCAL_STRUCTURE/BASELINE_PROVED_P0001.md` — P-0001.
7. `ROUTES/LOCAL_STRUCTURE/KILL_BRIEF_v1.md` — KB-0001.
8. `ROUTES/LOCAL_STRUCTURE/KILL_DELIVERABLE_v1.md` — KD-LS-0001-v1, candidate.

The root's assignment and resumption messages were administrative inputs. Earlier W1R2 artifacts listed below were authored during this assignment and were not imported mathematical premises. No sibling route, current root record, source archive, CANDIDATES, AUDITS, external mathematical source, or existing agent conversation was read. No subagent was used.

Exact output versions:

- `ROUTES/LOCAL_STRUCTURE/INPUT_MANIFEST_W1R2_v1.md` — initial frozen manifest.
- `ROUTES/LOCAL_STRUCTURE/WORKING_W1R2_v1.md` — initial candidate/incomplete draft.
- `ROUTES/LOCAL_STRUCTURE/SEARCH_DELIVERABLE_W1R2_v1.md` — frozen first gluing proof.
- `ROUTES/LOCAL_STRUCTURE/SEARCH_DELIVERABLE_W1R2_v2.md` — this frozen self-contained extension, including the full gluing proof and intrinsic literal-catalog criterion.

No finished prior version was mathematically edited. Any correction requires a new version. No independent-wave credit or stronger mathematical status is awarded by this artifact.
