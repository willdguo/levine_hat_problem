# Theorem contract: full-labelled finite graphs

Version 1. Candidate theorem statement only. All logarithms are natural.

## Domain and definitions

Let d>=1 be an integer, N=2^d, q=N-1, A=F_2^d\{0}, and V any finite vertex set. For each a in A there is exactly one labelled oriented edge with ordered distinct endpoints (u_a,v_a) in V. Different labels may share an unordered endpoint pair. Orientations are arbitrary and fixed. Degrees and counts of edges include multiplicity. Isolated vertices are allowed.

Let (e_v)_{v in V} be independent fair F_2 bits. For every row x in the full space F_2^d, including zero, put

    L_e(x)=sum_{a in A}1{e_{u_a}=a dot x and e_{v_a}=1+a dot x},
    delta_e=min_{x in F_2^d}L_e(x).

Bit operations use F_2. E delta always means expectation of this realized minimum under the uniform distribution on all vertex-bit patterns. It is not a minimum of expectations.

For any fixed H subset V, selected independently of the random bits, let B, C, and M count edges with respectively two, one, and zero endpoints in H; thus B+C+M=q. Let S be the set of the C labels on crossing edges. Let D_v for v outside H be its degree after deleting only the B internal edges, equivalently its original degree. Set

    T=sum_{v outside H}D_v^2,
    W(S)=max_{t in F_2^d}|{a in S:a dot t=1}|,
    D(S)=|S|-W(S).

In particular W(empty)=D(empty)=0. For real z define z_+=max(z,0).

A graph is simple if at most one labelled edge has any given unordered endpoint pair. It is k-degenerate with multiplicities if every nonempty induced subgraph has a vertex of degree at most k within that subgraph, counting parallel edges separately.

## Universal fixed-set bound

For every object in the domain and every fixed H as defined above,

    E delta >= [M+D(S)]/4-sqrt(T log N/2)
             >= [M+(C-N/2)_+]/4-sqrt(T log N/2)
             >= (q-1)/8-B/4-sqrt(T log N/2).

These statements include T=0, empty H or S, repeated restricted row words, and all d>=1.

## Necessary core for low expectation

For every such object, E delta<q/20 implies, for every fixed H,

    B+sqrt(8T log N)>3q/10-1/2.

Define deterministically

    H_400={v in V:deg_G(v)>q/(400 log N)},
    B_400=|{a in A:u_a in H_400 and v_a in H_400}|.

Always |H_400|<800 log N. If E delta<q/20 then B_400>q/10-1/2. If r>0 and E delta<=q/20-r then B_400>=q/10-1/2+4r. These are necessary conditions, not sufficient ones. The core-edge counts include multiplicity.

## Simple-graph conclusions

Every simple object in this domain, with no degeneracy or maximum-degree hypothesis, satisfies E delta>=q/20 whenever d>=32. In every d>=1, it satisfies

    E delta>=q/20-(2^31-1)/20.

## Fixed-degeneracy conclusion

For each integer k>=1, every object in the domain that is k-degenerate with multiplicities satisfies, in every d>=1,

    E delta>=q/20-C(k),
    C(k)=200k[log(8000k)-1]+3/20.

This includes the usual k-degenerate simple graphs. For multigraphs, degeneracy of the underlying simple support alone is not the stated hypothesis.

## Boundary

These are finite-object claims. They assert neither the q/20 bound for unrestricted loopless multigraphs nor a correspondence to an infinite game. They confer no audit or promotion status. No expression involving log N in this contract is asserted for d=0.
