# PREFIX_EXTENSION W2 early proof v1

Status: **self-audited**, 2026-09-11; early proof only. Exact inputs are the W2 manifest. No executable mathematics, child, other route, or web source was used.

## Four-equation witness lemma

Let H have dimension three, let a lie outside H, let M be any nonempty subset of H*, and let R=M x F_2 be its sixteen-row lift. Take any collection of affine equations x(a+h)=r_h, with distinct h in H. If their full intersection with R is empty, some subset of at most four equations already has empty intersection with R.

Proof: if the full system is consistent in the entire rank-four row space, choose a basis of its coefficient vectors, of size at most four. The equations on that basis imply all the equations: the common solution guarantees that every coefficient dependence has the corresponding right-hand-side dependence. Thus the basis system has the same solutions and avoids R. If the full system is inconsistent, choose an inclusion-minimal inconsistent subsystem. Its coefficient vectors have exactly one dependence involving all of them, since any proper dependent subset with consistent right sides can be reduced without changing the solution set. Equivalently, fixing one deleted equation, the remaining independent equations have a nonempty solution set but imply its negation. The subsystem therefore has size at most five. Every dependence among vectors a+h has even cardinality, since its a coordinate is the cardinality modulo two. Its size is consequently at most four. The witness has been proved simultaneously inconsistent; pairwise compatibility is not used.

The bound four is optimal even for an actual seed minimizing set. Take all seven seed equations active with right side one. Their minimum loss is three, and the minimizing set is all seven nonzero y: each nonzero y is one on four of the seven frequencies, while zero is one on none. For a basis p,q,r of H, the four equations at a,a+p,a+q,a+r with right side zero have unique solution x=0 and hence avoid R. Every proper subset has a nonzero homogeneous solution with nonzero H restriction: its coefficient rank is at most three, and a nonzero vector supported only on the free fourth row coordinate violates every nonempty outside equation. Thus every proper subset meets R. Singleton endpoint classes realize this bit slice as a legal separated partition; the final deliverable will give a low-loss nonsharp seed realization with retained shared bits.

## A quantitative construction independent of descendant enumeration

For any seed and any four outside frequencies whose H labels form an affine basis, assign the same ordered pair of distinct class identities U,V to all four. Fix actual original/new class bits. If e_U=e_V the increment is zero. Otherwise the outside minimum at y=0 is zero, and at every nonzero y is either one or two: an affine basis spans all of H, so a nonzero functional cannot be constant on all four labels. Therefore the total loss increment is at least

    1[e_U != e_V] 1[zero is not a seed minimizer].

This is an exact shared-bit event, not a product of event probabilities. A sharp bounded witness now yields a genuine whole-extension certificate whenever the seed loss plus this event probability reaches 9/16. The full deliverable will prove the exact second-layer correction, a finite witness/deletion formula for all excess layers, and adaptive frequency coverage.
