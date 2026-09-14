# CUT_FOURIER preparatory kill deliverable — immutable v1

Status: **self-audited**. Fresh isolated preparatory kill, zero independent
credit. No route closure or target resolution is claimed. Frozen for the exact
S-0001 / AC-0001 / F-0001 / P-0001 input versions listed below.

## Input contract and method

The first read was this route's `KILL_BRIEF_v1.md`. The only subsequent input
files were `STATEMENT.md` S-0001 and this route's `BASELINE_AUDIT_AC0001.md`,
`BASELINE_FAILED_F0001.md`, and `BASELINE_PROVED_P0001.md`. Exact input hashes
are in `KILL_INPUT_MANIFEST_v1.md`. No root motivation/current root record,
sibling route, candidate, outside audit, source/archive, previous conversation
mathematics, external mathematical source, web, subagent, or executable
mathematical computation was used. Only text reads/writes and integrity hashes
were executed. The working derivation is `KILL_DERIVATION_v1.md`.

This deliverable uses the original class-bit definition and the literal sharp
catalog in S-0001. It does not invoke the rank-three gap theorem.

## Claim labels

- **CF-K1, self-audited:** the score has the exact range representation below,
  with a valid orientation-free cut-support envelope.
- **CF-K2, self-audited:** uniform class bits induce the uniform graphic cut
  space, and its envelope average is exactly a cycle-space Fourier sum with the
  normalization below.
- **CF-K3, self-audited:** the explicit separated, all-fifteen-nonsharp partition
  below has envelope expectation 13/2. It refutes the named auxiliary assertion
  `AUX-CUT-RANGE-51/8`: every partition in the target subcase has E_cut R<=51/8.
- **CF-K4, self-audited:** a Fourier transform of this same envelope cannot by
  itself imply that false auxiliary assertion. This is an obstruction to that
  specific relaxation, not a closure of the Fourier route.

## 1. Deriving the envelope from the original score

Set m=2^d-1 and chi_a(x)=(-1)^(a dot x). For fixed class bits e, define

    N_e = sum_(a!=0,b) e_c(a,b),
    t_a = e_c(a,1)-e_c(a,0),
    W_e(x) = sum_(a!=0) t_a chi_a(x).

The original row score is exactly

    S_e(x) = N_e/2 + W_e(x)/2.

Each class bit is fair even when repeated across many tokens, so E N_e=m.
Complementing every class bit sends W_e to -W_e and preserves the product law.
Consequently E max W_e = E(max W_e-min W_e)/2, and

    A_d(pi) = m/2 + (1/4) E range(W_e).                 (1)

For a separated partition form the loop-free multigraph G with token classes
as vertices and edge a joining the classes of (a,0) and (a,1). Parallel edges and
disconnected components are allowed. The support D_e={a:t_a!=0} is precisely
the binary cut of the vertex-bit assignment e. For each frequency set D define

    Q_z = {a!=0 : a dot z=1},
    R(D) = max_(z in F_2^d) |D intersect Q_z|.

The zero vector z is harmless. For every x,z,

    W_e(x)-W_e(x+z)
       = 2 sum_(a dot z=1) t_a chi_a(x)
       <= 2 |D_e intersect Q_z|.

Taking the maximum over all x,z proves range(W_e)<=2R(D_e). Combining this with
(1) gives

    A_d(pi) <= m/2 + (1/2) E R(D_e).                  (2)

All original frequency labels remain in Q_z. This does not replace frequencies
by arbitrary edge numbers. It does not introduce independence among shared
class bits or hyperplane restrictions.

For an individual cut support D, the bound range(W)<=2R(D) is attained by some
assignment of the nonzero coefficient signs: choose a maximizing z and make
t_a=chi_a(x) on D intersect Q_z. Thus a pointwise argument that discards all
orientation information cannot simply lower this envelope. A single globally
fixed token orientation across all cuts is an additional constraint.

At d=4, (2) would yield A_4<=171/16 from E R<=51/8. The counterexample below
shows that auxiliary inequality is false even under all target hypotheses.

## 2. Exact graphic Fourier identity

Let B be the vertex-edge incidence matrix over F_2, using one 1 at each endpoint.
Let C=im(B^T) be the cut space in F_2^m, and Z=ker(B)=C^perp the cycle space.
If G has v vertices and k connected components, the kernel of e mapsto B^T e
consists of assignments constant on each component and has size 2^k. Uniform
independent vertex bits therefore induce the uniform distribution on C, with
each cut having probability 2^-(v-k). This includes disconnected graphs and
parallel edges without alteration.

For every T subset of the original labelled edge set define

    hat R(T) = 2^-m sum_(D subset E) R(D) (-1)^|D intersect T|.

Finite Boolean Fourier inversion gives

    R(D) = sum_(T subset E) hat R(T) (-1)^|D intersect T|.

A character averages to 1 on C precisely for T in C^perp; otherwise translation
by a cut where the character is -1 cancels the sum. Hence

    E_class-bits R(D_e) = E_(D uniform C) R(D)
                       = sum_(T in Z) hat R(T).       (3)

There is no additional factor of |C| or |Z| in (3). It is exact for the product
law from S-0001. For a partition whose envelope expectation exceeds 51/8, the
right side has the same excess; a correct transformation does not remove it.

## 3. A literal four-class partition

Use the low-bit-first frequency labels 1,...,15. The ordered pair in the second
row gives the classes of (a,0),(a,1), respectively:

| a | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
|---|---|---|---|---|---|---|---|---|---|----|----|----|----|----|----|
| ordered classes | 10 | 02 | 12 | 03 | 13 | 23 | 01 | 23 | 10 | 02 | 21 | 03 | 31 | 23 | 01 |

This assigns all thirty labelled tokens to exactly four nonempty classes,
0,1,2,3, and separates every complementary pair. Equivalently, write a=u+8t,
where u in F_2^3 and t in F_2. For u=1,...,7, the unordered edge types are

    01,02,12,03,13,23,01,

independently of t, and edge 8 is 23. Relative to ascending endpoint order,
exactly frequencies 1,9,11,13 are reversed.

### 3a. Its exact envelope expectation

Root vertex bits at class 0 and put r=(e_1+e_0,e_2+e_0,e_3+e_0) in F_2^3.
The vector r is uniform over eight values, each with two preimages among the
sixteen equally likely original bit assignments. Incidence columns for the
seven nonzero u are u, except that u=7 has column 1; the column at frequency 8
is 6. Thus for u!=7 edge u+8t is cut when r dot u=1, for u=7 when r dot 1=1,
and edge 8 when r dot 6=1.

If r has equal second and third coordinates, the exceptional pair u=7 behaves
exactly as r dot u, and edge 8 is uncut. For the three nonzero such r, D is the
whole eight-point Q_(r,0), so R=8. If the second and third coordinates differ
and the first coordinate is 1, D contains that whole Q_(r,0) and possibly other
points. Again R=8, since every nonzero Q_z in dimension four has size 8.

In the remaining two cases, r=2 or r=4, D consists of three complete pairs
{u,u+8}, together with frequency 8. The pairs are those with r dot u=1 after
deleting u=7. A Q_z with 8 dot z=0 captures at most all six paired points and
does not capture frequency 8; Q_(r,0) captures those six. A Q_z with 8 dot z=1
captures one point of each pair and frequency 8, giving four points. Thus R=6.

The eight exact values, obtained by the preceding case proof, are

| r | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|
| R(D_r) | 0 | 8 | 6 | 8 | 6 | 8 | 8 | 8 |

Therefore

    E R = (5*8+2*6)/8 = 13/2 > 51/8,

and the envelope score bound is 15/2+13/4=43/4=172/16, exceeding the target
by 1/16. This is not a computation or claim of the original partition score.

### 3b. The eight hyperplanes not containing frequency 8

Such a hyperplane is a graph t=ell(u) of a linear functional on F_2^3. It has
one frequency u+8ell(u) for every nonzero u. Its unordered class graph is T0:
the explicit linear transport from T0 frequency labels j to u is

    j=1,2,3,4,5,6,7  mapsto  u=1,7,6,2,3,5,4.

This is linear because the images of basis labels 1,2,4 are 1,7,2; these are
independent, and their sums give the displayed remaining images. It preserves
the named classes of T0. The orientation flip at u is

    q(u) = 1_(u=1) + ell(u) [1_(u=3)+1_(u=5)] mod 2.

T0's constraint par(q&75)=0 is transported to the parity of flips at
u=1,7,2,4. That parity is always 1. This excludes the displayed T0 transport.
To exclude every alternative catalog transport, the following invariance
check is required and holds.

The unordered T0 graph has a unique doubled edge AB, with the other vertices
C,D. Its class automorphism group can only swap A,B and/or C,D. An automorphism
fixing all classes would have to fix the five singly labelled edges, whose
frequency labels span F_2^3, so its frequency map is the identity. The two
vertex swaps are realized on T0 frequencies as follows:

- Swapping A,B fixes 1,2,3 and interchanges 4 with 5 and 6 with 7. It interchanges
  the two constraint sets {1,2,4,7} and {1,2,5,6}. Its orientation changes reverse
  both frequencies 1,2, adding even parity to each constraint.
- Swapping C,D fixes 1,2,3 and interchanges 4 with 7 and 5 with 6. It preserves
  both constraint sets. Its only endpoint reversal is at frequency 3, outside
  both constraints.

Thus satisfaction of both T0 constraints is invariant under every possible
catalog representation of this unordered frequency graph. The parity failure
proved above certifies nonmembership. T1 has a different unordered graph and
T2,T3,T4 have more than four classes, so they cannot represent these restrictions.
All eight restrictions are nonsharp by the literal S-0001 catalog.

### 3c. The seven hyperplanes containing frequency 8

They contain 8 and both t-values for u in a two-dimensional subspace K of
F_2^3. The seven possible nonzero triples of K are

    {1,2,3}, {1,4,5}, {1,6,7}, {2,4,6},
    {2,5,7}, {3,4,7}, {3,5,6}.

The triples containing 6 give edge 23 multiplicity at least three, which no
sharp template has. The triples {2,5,7} and {3,4,7} give a four-cycle with
three doubled edges and one single edge. This differs from both four-class
catalog graphs: T0 has six distinct edges and T1 is a triangle with a pendant
edge. These five restrictions therefore cannot be sharp, regardless of signs.

The remaining triples {1,2,3} and {1,4,5} give a triangle with all three edges
doubled and a pendant edge. For any T1 representation, let p_AB,p_AD,p_BD be
the parity of endpoint reversals on each of its three doubled graph edges.
The literal constraints for T1 are exactly

    p_AB+p_AD=0,  p_AB+p_BD=0.

Hence all three doubled-edge parities must agree. This condition is invariant
under class relabelling (reversing both occurrences changes parity by zero)
and frequency transport (which can only permute the doubled-edge groups).
It is therefore necessary for every T1 catalog representation.

For K={1,2,3}, the three doubled edges 01,02,12 have reversal parities 0,0,1:
frequencies 1 and 9 are both reversed, neither 2 nor 10 is reversed, and only
11 of the pair 3,11 is reversed. For K={1,4,5}, edges 01,03,13 likewise have
parities 0,0,1, with only 13 of the pair 5,13 reversed. Neither restriction can
be T1-sharp. The other templates cannot match its unordered four-class graph.

This proves all fifteen restrictions of the explicit partition are nonsharp.

## 4. Exact obstruction and decisive next test

The named auxiliary assertion `AUX-CUT-RANGE-51/8` is false by sections 3a–3c.
Equivalently, for this admissible graph the exact cycle-space sum (3) is 13/2,
so a universal upper bound of 51/8 on that sum is false. The excess is 1/8 in
envelope expectation and 1/16 in score units.

This leaves the original target unresolved. It also leaves room for a Fourier
method that keeps globally shared orientation information or subtracts a
proved average gap between 2R(D_e) and range(W_e). For this witness any such
method must recover at least 1/16 in the score bound, equivalently prove

    E [2R(D_e)-range(W_e)] >= 1/4

to reach the target using (1). This is a decisive first test for a proposed
refinement. Passing it would not prove a universal bound.

No transform computation is necessary to establish this obstruction. None was
executed or proposed as indispensable. The exact true score of the witness is
not asserted, and no target counterexample, independent audit, maturity credit,
or route closure follows from this deliverable.
