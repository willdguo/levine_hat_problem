# CUT-ENVELOPE-OBSTRUCTION-001 proof v2

Status: candidate. This proves only the auxiliary obstruction in the exact contract, not a violation of A4<=171/16. No promoted dependencies are used. The argument was reconstructed by root from a self-audited isolated kill deliverable; every mathematical detail needed is included below.

The ordered pairs for a1,...,15 are

    10,02,12,03,13,23,01,23,10,02,21,03,31,23,01.

Each pair assigns exactly the two tokens of its nonzero frequency; all endpoints differ and all four class labels occur. Thus all thirty tokens form four nonempty classes with every complementary pair separated. Write a=u+8t with u in F2^3. For u=1,...,7 the unordered edges are01,02,12,03,13,23,01, independent of t; frequency8 has edge23. Relative to ascending endpoint order, exactly1,9,11,13 are reversed.

## Exact envelope expectation

Put r=(e1+e0,e2+e0,e3+e0), with addition mod2. This vector is uniform on F2^3, each value having two preimages in the sixteen original assignments. The edge-incidence vectors relative to root class0 are u for u1,...,6, vector1 foru7, and vector6 forfrequency8. Therefore edgesu+8t are cut when r dot u=1, except u7 where the condition is r dot1=1; edge8 is cut when r dot6=1.

If the second and third coordinates of r agree, the exceptional u7 agrees with its usual condition and8 is uncut. If r=0 the cut is empty. For the three nonzero such r, the cut is exactly Q_(r,0)={a:a dot(r,0)=1}, so R=8. Every nonzero Q_z has exactly eight members, giving both the lower and upper bound.

If the second and third coordinates differ and the first is1, the ordinary Q_(r,0) is still contained in the cut: the two points withu7, formerly excluded, are added, and8 is added. Thus R=8 again. There are two such r.

The only remaining r are2 and4. Their cut consists of three complete pairs {u,u+8} and frequency8: the usual four pairs with r dot u=1 have lostu7. A vectorz with 8 dot z=0 captures at most all six paired points and misses8; z=(r,0) captures all six. A vectorz with8 dot z=1 captures exactly one point of each pair and also8, totaling four. The zero vector gives zero. Thus R=6. All vectorsz and all cuts have been considered, giving the complete table by r0,...,7:

    0,8,6,8,6,8,8,8.

Consequently E R=(5*8+2*6)/8=13/2>51/8. This is an expectation of the envelope only; it is not the original score.

## Eight planes not containing frequency8

Each is a graph t=ell(u) for a linear functional ell:F2^3->F2 and contains one frequencyu+8ell(u) for each nonzerou. Its unordered graph is T0. An explicit linear map from T0's frequenciesj1,...,7 to theseu values is

    1,7,6,2,3,5,4.

The basis images1,7,2 are independent and have exactly the displayed sums, verifying linearity and all labels. The map retains class names. The endpoint-flip mask on theseu is q(u)=1_(u=1)+ell(u)[1_(u=3)+1_(u=5)] mod2. The first T0 constraint set{1,2,4,7}, from mask75, maps to{1,7,2,4}, on which the flip parity is always1. Thus this representation fails a sharp constraint.

To justify exclusion of every representation, consider frequency/class automorphisms of the unordered T0 graph. Its unique doubled edge has verticesA,B; its other vertices areC,D. A class automorphism can only swapA,B and/orC,D. A frequency automorphism fixing every class fixes the five single edges, whose frequency labels span F2^3; it is therefore the identity. Each allowed vertex swap has a unique linear realization: swappingA,B fixes frequencies1,2,3 and exchanges4 with5 and6 with7; swappingC,D fixes1,2,3 and exchanges4 with7 and5 with6. The first interchanges the two constraint sets{1,2,4,7} and{1,2,5,6}; its endpoint reversals affect only1,2, adding even parity to both. The second preserves both sets and reverses onlyfrequency3, outside them. These maps are linear as checked on basis1,2,4 and their sums. Hence satisfaction of both constraints is invariant under every alternative T0 representation. A failed constraint cannot become a sharp representation. T1 has a different unordered graph; T2,T3,T4 have more than four classes. The eight planes are all nonsharp by the literal catalog.

## Seven planes containing frequency8

Such a plane contains8 and both t-values foru in a two-dimensional subspaceK ofF2^3. Its nonzero triples are exactly

    {1,2,3},{1,4,5},{1,6,7},{2,4,6},{2,5,7},{3,4,7},{3,5,6}.

These are all triples {a,b,a+b}; there are seven, as each of seven nonzeroa has six choices ofb and each triple is counted six times. For triple{2,4,6}, the restriction has only classes0,2,3, and for triple{3,5,6} it has only classes1,2,3. Both are nonsharp because every catalog template has at least four nonempty classes. The other five triples retain all four classes, as their edge lists show. No absent local class is retained artificially.

The three triples containing6 produce edge23 at least three times after inclusion of8. None of the five catalog templates has multiplicity at least three. The triples{2,5,7} and{3,4,7} give a four-cycle with three doubled edges and one single edge. T0 has six distinct edges and T1 is a triangle with a pendant edge, so neither matches this graph; the other templates have more classes. Thus these five planes are nonsharp regardless of orientation.

The remaining triples{1,2,3} and{1,4,5} give a triangle with each of its three edges doubled and a pendant edge, the T1 graph. In T1 the two sharp constraints mean that all three doubled-edge reversal parities agree: their groups are{1,2},{4,7},{5,6}, and masks75 and51 give the first group's parity plus each of the other two. This necessity is invariant under class relabeling, because changing endpoint reference order reverses both occurrences of an edge, and under any frequency transport, which permutes the doubled groups. It therefore holds for every possible T1 catalog representation.

ForK={1,2,3}, the doubled edges01,02,12 have parities0,0,1: frequencies1,9 are both reversed,2,10 are unreversed, and only11 of3,11 is reversed. ForK={1,4,5}, edges01,03,13 again have parities0,0,1, with only13 of5,13 reversed. Both fail the necessary equal-parity condition. Other templates cannot match this four-class unordered graph. These final two planes are nonsharp.

Every one of the fifteen actual induced restrictions has now been checked without splitting or merging inherited classes. Together with the exact cut expectation and token checks, this proves the entire contract and refutes only its named auxiliary assertion. No actual A4 value, minimality, or target violation is asserted.
