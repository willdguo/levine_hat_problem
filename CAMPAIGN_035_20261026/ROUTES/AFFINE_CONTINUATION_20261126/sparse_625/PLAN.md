# Sparse target \(S\le5/8\)

**Active, November 26.** Work with the affine sources in Git commit
`51b697fce5d26401c8dc0ab347434a75cc94a484`. The sparse alternative
means \(w\le1/4\) or that \(E\) is contained in no exterior hyperplane,
where \(w\) is its density on the entire pair quotient. At a hypothetical
\(S>5/8\) the crossed-plane lemma makes \(E\) sum-free, and this
alternative gives \(w\le5/16\). The checkpoint expressly proves the
target for \(M\le357/500\) via its sparse-low corollary. Its
four coefficient bands above this threshold are only certified at
\(313/500\). Their old witnesses are not proof of the new threshold.

For \(M\ge3/4\), put \(d=1-M/2,T=M-d\). If \(w\le1/4\), the score
is at most \(d+wT\). If \(w>1/4\) in the sparse alternative, the
checkpoint's five-deficit lemma gives
\[
 S\le d+wT-(w-1/4)(7M-5)/2
    =3/8+3M/8+w(3/2-2M).
\]
The first expression increases with \(w\), and the last one decreases
for \(M\ge3/4\). They agree at \(w=1/4\), giving
\(S\le3/4-M/8\) on the whole sparse branch. This already proves
\(S\le5/8\) at \(M=1\); the existing r29 global-excess theorem at
the maximum anchor also gives the same envelope without sparsity.
For \(3/4<M<1\), any remaining
counterexample must satisfy the two-sided density window
\[
 \frac{4M-3}{4(3M-2)}< w <
 \frac{3M-2}{16M-12}.
\]
The lower threshold follows by solving \(d+wT\le5/8\), the upper by
solving the five-deficit bound in the other direction. Both sides
equal \(1/4\) at \(M=1\). The common affine estimate does not alone
settle a neighborhood of \(1\).

On \(M\ge3/4\) one also has \(d\le5/8<S\) and \(w>0\).
For the maximal two-high line, the pinned inequality \(wA\le2h+l\)
gives \(A\le2T+2(d-S)/w\). In particular \(A<(2-M)/5\) by
\(w\le5/16\), and \(A<1-M\) if \(w\le1/4\). These formulas
strengthen the domain sent to a small LP without modifying its rows.
For the entire sparse alternative and \(M>3/4\), substitution of the
upper density threshold gives the sharper bound
\[
 A<(1-M)(7M-5)/(3M-2).
\]
Indeed \((3M-2)^2-(4M-3)^2=(1-M)(7M-5)\). The bound is useful
together with \(U\le A\): the complete parameter domain near
\(M=1\) contracts to \(A=U=0,\ w=1/4\).

The initial computation is allowed one worker and one BLAS thread.
Try the fixed \(23\)-variable full Fano and type-17 line comparison
on a bounded new coefficient interval. Candidate prices may come from
HiGHS. Exact acceptance uses the archive's rational residual test
and closed interval endpoints. Save proof leaves and unresolved
boxes separately. Reconstruct the physical supports from pinned source
before treating a newly discovered interval as verified.
