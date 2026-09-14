# LOCAL_STRUCTURE W4 analytic refinement — v3

Status: self-audited paper proof only. No executable calculation is needed for the following claim. The v1 classifier attempt failed during compilation; its mathematical source never ran. A compiler-corrected runner is awaiting separate root registration.

**Bipartite class-graph bound.** For any separated rank-three partition whose class graph is bipartite, put d=C-k. Then

`A3 <= 5 - 2^(-d) < 5`.

This permits arbitrary parallel edges, disconnected components, and singleton classes. In particular every high-cycle graph with eight vertices is excluded analytically: beta>=3 forces k=4, and all four components have two vertices.

Proof. For a crossing-frequency set A, let r0(A) be the largest possible score range over all choices of its endpoint constants. Every range is at most four: two distinct rank-three rows differ on exactly four of the seven nonzero frequencies. Also r0(A)<=|A|. Thus when |A| is 0,1,2, the pair r0(A)+r0(A complement) is at most 4,5,6 respectively.

It remains to consider a three-set A and its four-set complement B. If A is a frequency line, its three affine values have fixed XOR, and their possible Hamming weights have range exactly two, so r0(A)=2 and r0(B)<=4. If A is independent, B is unbalanced because the XOR of all seven frequencies is zero. An unbalanced four-set contains exactly one frequency line: with no dependent triple, any three elements would be a basis and the fourth, distinct from them and their pair sums, would be their sum, making the four-set balanced. The remaining frequency lies outside that line's two-dimensional span. Its one output together with the three line outputs therefore has range at most three. Hence r0(A)<=3 and r0(B)<=3. In every case,

`r0(A)+r0(A complement) <= 6`,

with the empty/full pair summing exactly four. (The full seven-set has range four in at least the zero orientation and never greater than four.)

For a bipartite graph the all-seven-edge vector is a cut: select one side of each bipartition. Its cut space of dimension d is consequently closed under complementation and partitions into 2^(d-1) complementary pairs. The empty/full pair improves the generic upper bound six by two. It follows that

`sum_(A in cut space) r0(A) <= 3*2^d - 2`.

Uniform independent class bits give a uniform cut, since their kernel consists of the k component indicators. Finally, the exact identity A3=7/2+(1/2)E(range), from class complementation f_(S complement)=7-f_S, yields the stated inequality. Actual endpoint parities can only lower the r0 bound. No catalog or external numerical rank-three theorem enters this proof.

This excludes a genuine class of high-cycle graphs, but it does not classify the remaining nonbipartite graphs or prove the global target.
