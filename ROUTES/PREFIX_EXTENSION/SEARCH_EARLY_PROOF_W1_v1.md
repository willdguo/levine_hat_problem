# PREFIX_EXTENSION W1 early proof v1

Status: candidate working proof, saved 2026-09-11. Inputs are exactly `SEARCH_INPUT_MANIFEST_W1_v1.md`; no mathematical execution or extra source was used.

## A nonsharp seed below the target loss with zero two-pair growth

Take independent nonzero p,q in the seed space H. Give both frequencies p,q endpoint classes (A,B), and each of the other five nonzero seed frequencies endpoint classes (A,C), where A,B,C are distinct original classes. All complementary pairs are separated.

For an assignment with e_A=0, every active seed equation demands zero, so the zero functional is a minimizer. For e_A=1 there are four cases: no active seed frequencies, only {p,q} active, its five-frequency complement active, or all seven active. Their minimum losses are respectively 0,0,1,3. In the two-frequency case choose y(p)=y(q)=1. In the five-frequency case choose the unique nonzero functional z annihilating p and q: its four ones lie in the complement, and no nonzero functional has more than four ones. In the seven-frequency case every nonzero functional has four ones. Consequently the expected seed loss is (1+3)/8=1/2, and its score is 21/4-1/2=19/4, so the seed is nonsharp by the literal score criterion.

Put h=p+q. Every bit assignment has a seed minimizer y with y(h)=0: use zero when e_A=0 or no edge is active; use a functional with y(p)=y(q)=1 for the two-frequency case; use z for the five-frequency or seven-frequency cases. Assign two outside frequencies a,a+h the same ordered pair of distinct endpoint classes (U,V), where U,V can be old or legally born fresh classes. If they are active, both demands are e_U, so their compatibility condition is y(h)=0. A seed minimizer therefore meets both demands after selecting the fourth row coordinate. If they are inactive there is nothing to meet. Thus the extension loss remains exactly 1/2, pointwise after adjoining any new class bits. This refutes strictly positive universal two-pair growth in a seed family whose initial loss has not yet met 9/16.

## Exact extension compression beyond minimizers

Choose any a outside H and write outside frequencies a+h for h in H. At a fixed full original/new class-bit assignment let F(y) be the seed loss at the eight seed functionals, m=min F, and g=F-m. For each assigned active outside frequency, write its demand r_h. At row (y,t), that frequency asks t=r_h+y(h). Let n_0(y),n_1(y) count these requests. Minimizing t gives p(y)=min(n_0,n_1), hence exact total loss m+min_y(g(y)+p(y)). All sixteen original rows have been represented, two over every y.

For k assigned outside frequencies, p(y)<=floor(k/2), so replacing g(y) by min(g(y),floor(k/2)) preserves this exact minimum. For all eight outside frequencies it suffices to retain seed excess levels zero through three and one saturated level four. This supplies a safe exact compression with the actual endpoint-bit coordinates and an exact threshold certificate; it is stronger than retaining seed minimizers alone.

The immutable deliverable will include full proofs, a sharper four-pair obstruction if the current derivation closes, the exact integer certificate, and an explicit demonstration of why a minimizer-only update loses necessary near-minimizer information.
