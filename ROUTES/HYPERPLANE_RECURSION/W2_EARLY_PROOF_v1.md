# HYPERPLANE_RECURSION W2 early proof v1

Status: working proof, self-audited only. No executable mathematics has run.

## Proposed substantive bound

For every all-separated two-peak partition described in W1, including every
sharing of its two coset endpoint pairs with all seven H pairs,

    A_4 <= 171/16.

The proof does not require any nonsharpness hypothesis. It does not cover
arbitrary coset patterns. Every premise from W1 will be freshly proved in the
immutable deliverable.

## New deterministic estimate

Let K count the active H coefficients with u dot w=1; there are four such
coefficients. Let h=|F(0)-F(w)|, and let alpha,beta be the gaps above and below
the two selected rows. Every row difference of F has magnitude at most eight,
so alpha+beta+h<=8. Consequently at most one of alpha,beta exceeds four and

    Q=h+(alpha-4)_+ +(beta-4)_+ <=max(4,h)<=4+K.

The last step uses h=2|sum_(u dot w=1)d_u|<=2K and 0<=K<=4.

## New event-N range estimate

Write F=F_even+F_odd according as u dot w is zero or one. The even part has
three coefficients. Each pair of rows differs at exactly two of its three
nonzero characters, so range(F_even)<=2 K_even. Also
range(F_odd)<=2 K. Therefore

    R<=2 K_even+2 K.

Conditional on N, endpoint bits of the coset collapse to independent fair
bits: one common fair bit for three endpoint classes, and two independent
fair bits for four endpoint classes. All other original class bits remain
independent fair. Thus every H coefficient has conditional activity zero or
one half, and E[K_even|N]<=3/2. In particular

    E[R|N]<=3+2 E[K|N].

## Three endpoint classes

Let s be the number of the four odd H pairs not wholly contained in the
three coset endpoint classes. Such an H pair is active with probability one
half on both N and I. A pair wholly contained in these classes has activity
zero on N and at most one on I. Hence

    E[K|N]=s/2,       E[K|I]<=4-s/2,
    E[R|N]<=3+s,      E[Q|I]<=8-s/2.

As Pr(N)=1/4 and Pr(I)=1/2, the weighted sum is

    E[1_N R+1_I Q] <=(3+s)/4+(8-s/2)/2=19/4.

## Four endpoint classes

Every pair of distinct original endpoint classes is unequal with conditional
probability one half on I, even if both belong to the four coset classes.
For a coset pair this follows from its conditional activation probability
one half; for a cross-pair it follows by conditioning on which coset pair
is active and on the two independent fair base bits. Hence

    E[K|I]=2,       E[Q|I]<=6.

On N, E[K|N]<=2, so E[R|N]<=7. Therefore

    E[1_N R+1_I Q] <=7/4+6/2=19/4.

## Two endpoint classes

I is empty; Pr(N)=1/2; R<=8, giving residual at most four and
A_4<=21/2.

## Remaining checks

The exact folding/residual identity must be reproved; all conditional claims
must be checked with original class identities and orientations; the general
S-0001 target remains outside this special family. The bound above is a new
coefficient tradeoff rather than a restatement of the residual identity.
