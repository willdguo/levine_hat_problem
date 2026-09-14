# CUT_FOURIER working kill derivation — v1

Input scope is exactly `KILL_INPUT_MANIFEST_v1.md`. This proof-only working file
will record the class-bit derivation, the cut-space normalization, and any
literal auxiliary obstruction. New claims are self-audited at most.

The graph has one vertex for each nonempty token class and one edge labelled by
each original nonzero frequency a. Its endpoints are the classes containing
(a,0) and (a,1); all separation excludes loops, but not parallel edges or
disconnected components. A random class-bit assignment produces a uniformly
random binary cut, with a kernel consisting of independently constant vertex
assignments on each connected component.

## Direct score derivation

Write chi_a(x)=(-1)^(a dot x), N_e=sum_(a,b)e_c(a,b), and
t_a=e_c(a,1)-e_c(a,0). Then S_e(x)=N_e/2+W_e(x)/2 with
W_e(x)=sum_a t_a chi_a(x). Complementing all class bits negates W, so
A_d=(2^d-1)/2+E range(W)/4. If D is the cut support of t, then
range(W)=max_(x,z) 2 sum_(a dot z=1)t_a chi_a(x)
<=2 R(D), where R(D)=max_z |D intersect {a:a dot z=1}|.

Thus the d=4 target would follow from E_cut R<=51/8. With the Fourier
normalization hat R(T)=2^-15 sum_D R(D)(-1)^|D intersect T|, averaging
over the uniform graph cut space gives E_cut R=sum_(T in cycle space)hat R(T).
This is an exact identity and cannot improve a value of the relaxation.

## Literal obstruction derived by hand

Use classes 0,1,2,3. Write each nonzero frequency as u+8t, u in F_2^3.
For u=1,2,3,4,5,6,7, unordered edges are respectively
01,02,12,03,13,23,01; the frequency 8 is edge 23. Rooted graph incidence
columns are u except that u=7 is replaced by 1 and column 8 is 6.
For a uniform rooted cut r in F_2^3, R values in order r=0,...,7 are
0,8,6,8,6,8,8,8. Hence E R=52/8=13/2>51/8.

To ensure every restriction is nonsharp, orient every edge from its smaller
class to its larger class except frequencies 1,9,11,13, whose endpoints are
reversed. Hyperplanes not containing frequency 8 have one point per nonzero u;
their unordered graph is T0, and the transported first T0 parity constraint is
the sum of flips at u=1,7,2,4, always 1. The eight restrictions therefore fail
that constraint. Of the seven hyperplanes containing 8, three have an edge of
multiplicity at least 3, two have a four-cycle graph, and the remaining two have
a T1 graph whose three doubled-edge orientation parities are 0,0,1. These all
fail catalog membership. Catalog invariance details and the exact table appear
in the frozen deliverable.

This disproves the named auxiliary assertion E_cut R<=51/8 under the exact
target hypotheses. It does not determine the original score of this partition,
refute the target, close the route, or confer independent credit. No executable
mathematical computation was used. A decisive future test for any refined
envelope is to exhibit at least 1/8 reduction in expected R on this same graph,
equivalently at least 1/16 reduction in the resulting score bound.
