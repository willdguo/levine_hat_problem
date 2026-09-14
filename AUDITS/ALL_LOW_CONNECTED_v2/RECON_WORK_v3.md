# Independent reconstruction work v3 — ALL-LOW-CONNECTED-001 v2

Status: candidate, incomplete for the full contract. This immutable version records a new exact representation and a characterization of zero incidence slack. It makes no judgment concerning the unseen candidate proof.

## Input and execution record

Mathematical inputs remain exactly the four pinned files in `RECON_INPUT_MANIFEST_v1.md` and my own newly created artifacts. No outside mathematical advice or additional file inputs have been received. Root supplied operational authorization only for the exact proposed `local_spectrum_v1` source/runner/plan packet; that single run has begun, with no results yet used here. Its result will not by itself prove the global theorem.

## Unsatisfied-cut representation

For an original bit assignment e, let K(e) be the set of edges whose endpoint bits differ, and let U(e) count edges with at least one endpoint bit equal to one. An edge with both bits zero contributes zero at every row; an edge with both bits one contributes one at every row; an edge in K contributes one exactly when its selected endpoint's token equals one at the row. For a row x let n_e(x) be the number of edges of K failing this last condition, and let

    m(e)=min_x n_e(x).

Then M(e)=U(e)-m(e). Distinct endpoints receive independent fair bits, so each of the fifteen edges belongs to U with probability 3/4, irrespective of dependencies between different edges. Hence

    A4 = 45/4 - E m.

The same exact argument on a hyperplane gives

    A(H)=21/4-E m_H.

The hypotheses are therefore E m_H>=1/4 for every H, and the desired conclusion is E m>=9/16. This is merely an equivalent representation, not an assumption supplying the conclusion.

For a global optimal row x, summing its unsatisfied-edge counts over H counts every edge seven times. Consequently

    D(e)=7m(e)-sum_H m_H(e)>=0.

The incidence bound follows again from 15/4<=sum_H E m_H<=7 E m. Its remaining loss is the same 3/16 expected incidence slack or local deficit identified in v1.

## Zero-slack characterization and consequences

Fix e and a row x minimizing n_e. For each frequency a define w_a=0 if a is not in K, w_a=1 if its selected endpoint succeeds at x, and w_a=-1 if that endpoint fails at x. Let N and Z be the negative and zero frequency sets, respectively; |N|=m(e) and |Z|=15-|K|.

A nonzero row change on a hyperplane flips exactly a four-point affine two-dimensional plane B that excludes zero. Conversely every such B in V lies in the three-dimensional linear span of B, and is the set where a suitable nonzero functional on that span equals one. To see the converse, write B=u+W with dim W=2 and u outside W; define the functional to vanish on W and equal one on u. Such a row change increases the number of unsatisfied edges by sum_(a in B) w_a.

The equality D(e)=0 holds precisely when the chosen global row is optimal on every H, since each term n_(e,H)(x)-m_H(e) is nonnegative and their sum is D(e). By the preceding paragraph this is equivalent to

    sum_(a in B) w_a >= 0

for every four-point affine two-plane B excluding zero.

Suppose D(e)=0 and N contains distinct n1,n2. Put t=n1+n2. For every u outside {0,t,n1,n2}, the four distinct nonzero points n1,n2,u,u+t form an affine two-plane. The preceding inequality forces w_u+w_(u+t)>=2, so both entries equal one. These twelve points exhaust V outside {0,t,n1,n2}. Therefore N is contained in {n1,n2,t}; if there are two negative entries then at least fourteen frequencies are active, and if there are three then all fifteen are active. There cannot be four negative entries.

Suppose instead D(e)=0 and N={n}. If three distinct points z1,z2,z3 of Z sum to n, then {n,z1,z2,z3} is an affine two-plane with total weight -1, a contradiction. The translated set Z+n therefore contains no distinct triple summing to zero. It contains neither zero nor n. In F2^4 this means it is sum-free: if two elements sum to a third, the three would necessarily be distinct because zero is absent. For any nonempty sum-free set B choose b in B. The sets B and B+b are disjoint, since an intersection would contradict sum-freeness (and the potential repeated-element case would put zero in B). Thus 2|B|<=16. Applied to B=Z+n, this gives |Z|<=8 and hence |K|>=7.

It follows that D(e)>=1 in each of the following circumstances:

- m(e)>=4;
- m(e)=3 and |K|<=14;
- m(e)=2 and |K|<=13;
- m(e)=1 and |K|<=6.

These are exact assignment-level statements. No lower bound on the probabilities of these circumstances sufficient to finish the theorem has yet been proved. In particular they do not justify replacing the remaining quantitative gap by an asserted universal slack bound.
