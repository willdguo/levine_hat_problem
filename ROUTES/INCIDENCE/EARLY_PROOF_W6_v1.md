# INCIDENCE W6 early derivation v1

Status: working, self-audited only. Paper derivation; no mathematical executable run.

Let G be connected with C=8 or 9 and fifteen labelled edges. Its cut quotient has q=C-1 uniformly distributed dimensions. For each frequency hyperplane H, U_H consists of cuts vanishing on H and has dimension q-r_H. The good-cut count is the cardinality of the union of the fifteen U_H, with all intersections retaining original vertices.

For a simple graph, each r_H>=4. Thus for C8 the crude count is at most 46+4n4, and n4<=8 suffices for p>=3/8. For C9 it is at most 106+8n4, and n4<=6 suffices. These are sufficient tests, not established universal bounds.

There is another source of exact overlap: U_H intersect U_J is the cut space vanishing on the eleven labels in H union J. Its dimension equals q-r(H union J), or, directly for connected G, the number of components of that eleven-edge spanning subgraph minus one. It is nonzero precisely when deleting the four labels outside H union J disconnects G. Those four labels form an affine plane (a coset of the two-dimensional frequency intersection H intersect J).

For a local simple rank-four graph, its nontrivial components are a connected seven-edge graph on five vertices, or K4 plus K2. Thus on C vertices it has C-5 or C-6 isolated vertices, respectively. If I counts vertex/hyperplane isolations and J counts rank-four planes of type K4+K2, then (C-5)n4-J<=I. Each vertex of degree d can be isolated in at most phi(d) planes, where phi(1)=8, phi(2)=4, phi(3)=phi(4)=2 and phi(d)=1 for 5<=d<=8; a degree above eight gives zero. This follows from requiring all incident distinct labels to lie in an affine eight-set. Any use of this bound must couple I and J rather than substitute an unproved rank histogram.

Exact full own-route reread completed: SEARCH_DELIVERABLE_W5_v1.md. The originally batched W4 files were truncated and are not used for unstated premises; W5 reconstructs the required setup and paired-loss implication.
