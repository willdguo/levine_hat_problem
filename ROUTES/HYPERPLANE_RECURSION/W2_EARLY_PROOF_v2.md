# HYPERPLANE_RECURSION W2 early proof v2

Status: self-audited working refinement of v1. No computation or additional
input was used. Version v1 remains preserved.

The even-on-w field has deterministic range at most four, because a row
difference changes either zero or two of its three characters. Put
B=sum_(u dot w=1)d_u and let K count the nonzero summands. The selected even
field values agree at 0,w, while every odd-field value has magnitude at most K.
Thus alpha,beta<=4+K-|B|. The total rank-three range is at most eight, so at
most one of alpha,beta can exceed four. It follows that

    Q <= 2|B|+(K-|B|)=K+|B|<=2K.

For three coset endpoint classes let their common endpoint be A and the other
two B,C. Among the four odd H pairs, let t count unordered pair BC, r count
AB or AC, and s count pairs with at least one endpoint outside {A,B,C}.
Then t+r+s=4 and the exact activity means are

    E[K|N]=s/2,       E[K|I]=t+(r+s)/2=2+t/2.

Together with E[R|N]<=3+s, this yields

    E Z<=19/4-r/2-s/4,
    A_4<=171/16-r/8-s/16.

For four coset endpoint classes, E[K|I]=2 and E[R|N]<=7, giving

    E Z<=15/4,        A_4<=167/16.

The full two-peak theorem therefore holds without nonsharpness. A direct
matching example is the fifteen-pair tuple

    (BC,AD,BC,DE,BC,EA,BC,AB,AC,AB,AC,AB,AC,AB,AC),

with five distinct classes. On N its even H triangle has expected range three;
on I its four odd H differences agree and are active, so Q=8. Thus E Z=19/4
and A_4=171/16. This example is not none-sharp: its three hyperplanes containing
{s=v=0} have score 39/8, and its other twelve have score 81/16.

There is also a strict none-sharp corollary A_4<=85/8. The only case not already
below this by the t/r/s estimate is t=4. Mixed orientations of the four BC
pairs give Q<=6 on I and A_4<=167/16. If all four have the same orientation,
any even H pair with an endpoint outside {A,B,C} creates a rank-three sharp
restriction: choose a hyperplane meeting the two-dimensional even subspace in
that pair's frequency. Its remaining six pairs are two copies each of AB,AC,BC.
The centered range is eight unless A=B=C, and has conditional mean one when
A=B=C, hence mean 25/4 and A_3=81/16. Thus none-sharpness forces every even H
pair to lie wholly in {A,B,C}; on N then F=0, giving A_4=21/2.

The immutable deliverable will prove the score and range identities afresh and
spell out this hyperplane calculation. Arbitrary coset patterns remain open.
